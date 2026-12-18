/*
 * mod-jewelcrafting: creature families and the creature-type bonuses (Dec 2026).
 *
 * Many item effects are stronger against some enemies: "Deals $s2 times as much damage to Earth Elementals, Golems, and Titan-forged",
 * "Naga are Stunned", "Damage is tripled against Undead". The client data holds the factor as a dummy effect that nothing read, so
 * these never applied. This file applies them, on the original items and on every orb, charm and enchant that casts the same spell.
 * World file 2026_12_17_97_world_metro_creature_families.sql:
 *   metro_creature_family         family_id, name
 *   metro_creature_family_member  entry (creature_template), family_id
 *   metro_creature_bonus          spell_id, effect_index, kind, value, target_type, target_id, comment
 * Upstream (0.1.42) has its own versus bonuses (SpellMgr::LoadClassicVersusBonus: spell_versus_bonus, creature_versus_group) with
 * smaller creature lists. Kinds 1 and 2 here only fill in: a row is skipped for a target upstream already multiplies (its factor for
 * `upstream_spell` (0 = this spell) and `upstream_kind` (ClassicVersusBonus::Kind) is above 1). When upstream_spell is another spell
 * (Fist of Stone: the equip aura 1294794 holds upstream's Restore row for the mana of 21951), upstream only counts when that spell
 * triggered this cast; the weapon's own proc of 21951 is not upstream's, so ours applies there.
 * Families are hand-built lists of creature entries (from the client's creature labels, model files and display races), because
 * the core's own label check (Creature::HasLabel) looks labels up by CreatureDifficultyID, which does not match this client's labels.
 *
 * target_type: 0 every target, 1 creature type (CreatureType: 1 Beast ... 9 Mechanical), 2 family (metro_creature_family).
 * Kinds:
 *   1 multiply the damage of effect `effect_index` by the base points of effect `value` of the same spell (the tooltip's $s2)
 *   2 multiply the damage or amount of effect `effect_index` by `value`
 *   3 also cast spell `value` on each target hit that matches
 *   4 effect `effect_index` does nothing unless the target matches
 *   5 multiply the aura's duration by `value` when it lands on a matching target
 *   6 the proc aura only procs on a matching enemy; `value` 1: and only when killing it gives experience
 * Rows with the same spell, effect, kind and value but different targets mean "any of these", applied once.
 * When the effect lands on the caster (Fist of Stone's mana), the caster's current victim is the one checked.
 * Script name: spell_metro_creature_bonus (spell_script_names).
 */

#include "Creature.h"
#include "DatabaseEnv.h"
#include "Log.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "SpellAuraEffects.h"
#include "SpellAuras.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "ClassicVersusBonus.h"
#include "SpellScript.h"
#include <algorithm>
#include <unordered_map>
#include <unordered_set>
#include <utility>
#include <vector>

namespace
{
    enum CreatureBonusKind : uint8
    {
        CREATURE_BONUS_MULTIPLY_BY_EFFECT   = 1,
        CREATURE_BONUS_MULTIPLY             = 2,
        CREATURE_BONUS_ALSO_CAST            = 3,
        CREATURE_BONUS_ONLY_VERSUS          = 4,
        CREATURE_BONUS_MULTIPLY_DURATION    = 5,
        CREATURE_BONUS_PROC_ONLY_VERSUS     = 6
    };

    enum CreatureBonusTargetType : uint8
    {
        CREATURE_BONUS_TARGET_ANY       = 0,
        CREATURE_BONUS_TARGET_TYPE      = 1,
        CREATURE_BONUS_TARGET_FAMILY    = 2
    };

    struct CreatureBonus
    {
        uint8 EffectIndex = 0;
        uint8 Kind = 0;
        float Value = 0.0f;
        uint32 UpstreamSpell = 0;      // 0 = the row's own spell
        uint8 UpstreamKind = 0;        // ClassicVersusBonus::Kind
        std::vector<std::pair<uint8, uint32>> Targets;  // any of these (target_type, target_id)
    };

    // loaded once at server start, read only afterwards
    std::unordered_map<uint32, std::unordered_set<uint8>> familiesByEntry;
    std::unordered_map<uint32, std::vector<CreatureBonus>> creatureBonusesBySpell;

    void LoadCreatureFamilies()
    {
        familiesByEntry.clear();
        std::unordered_set<uint8> families;
        if (QueryResult result = WorldDatabase.Query("SELECT `family_id` FROM `metro_creature_family`"))
        {
            do
                families.insert(result->Fetch()[0].GetUInt8());
            while (result->NextRow());
        }

        uint32 count = 0;
        if (QueryResult result = WorldDatabase.Query("SELECT `entry`, `family_id` FROM `metro_creature_family_member`"))
        {
            do
            {
                Field* fields = result->Fetch();
                uint8 const familyId = fields[1].GetUInt8();
                if (!families.count(familyId))
                {
                    TC_LOG_ERROR("sql.sql", "[CreatureBonus] metro_creature_family_member: entry {} names family {}, which is not in metro_creature_family.", fields[0].GetUInt32(), familyId);
                    continue;
                }
                familiesByEntry[fields[0].GetUInt32()].insert(familyId);
                ++count;
            } while (result->NextRow());
        }

        TC_LOG_INFO("server.loading", "[CreatureBonus] Loaded {} creature families with {} members ({} creatures).", families.size(), count, familiesByEntry.size());
    }

    void LoadCreatureBonuses()
    {
        creatureBonusesBySpell.clear();
        uint32 count = 0;
        if (QueryResult result = WorldDatabase.Query("SELECT `spell_id`, `effect_index`, `kind`, `value`, `target_type`, `target_id`, `upstream_spell`, `upstream_kind` FROM `metro_creature_bonus`"))
        {
            do
            {
                Field* fields = result->Fetch();
                uint32 const spellId = fields[0].GetUInt32();
                CreatureBonus row;
                row.EffectIndex = fields[1].GetUInt8();
                row.Kind = fields[2].GetUInt8();
                row.Value = fields[3].GetFloat();
                uint8 const targetType = fields[4].GetUInt8();
                uint32 const targetId = fields[5].GetUInt32();
                row.UpstreamSpell = fields[6].GetUInt32();
                row.UpstreamKind = fields[7].GetUInt8();
                if (row.UpstreamKind >= uint8(ClassicVersusBonus::Kind::Max))
                {
                    TC_LOG_ERROR("sql.sql", "[CreatureBonus] metro_creature_bonus: spell {} has unknown upstream_kind {}.", spellId, row.UpstreamKind);
                    continue;
                }

                SpellInfo const* spellInfo = sSpellMgr->GetSpellInfo(spellId, DIFFICULTY_NONE);
                if (!spellInfo)
                {
                    TC_LOG_ERROR("sql.sql", "[CreatureBonus] metro_creature_bonus: spell {} does not exist.", spellId);
                    continue;
                }
                if (row.Kind < CREATURE_BONUS_MULTIPLY_BY_EFFECT || row.Kind > CREATURE_BONUS_PROC_ONLY_VERSUS)
                {
                    TC_LOG_ERROR("sql.sql", "[CreatureBonus] metro_creature_bonus: spell {} has unknown kind {}.", spellId, row.Kind);
                    continue;
                }
                if (row.Kind != CREATURE_BONUS_ALSO_CAST && row.Kind != CREATURE_BONUS_PROC_ONLY_VERSUS && row.EffectIndex >= spellInfo->GetEffects().size())
                {
                    TC_LOG_ERROR("sql.sql", "[CreatureBonus] metro_creature_bonus: spell {} has no effect {}.", spellId, row.EffectIndex);
                    continue;
                }
                if (row.Kind == CREATURE_BONUS_MULTIPLY_BY_EFFECT && uint32(row.Value) >= spellInfo->GetEffects().size())
                {
                    TC_LOG_ERROR("sql.sql", "[CreatureBonus] metro_creature_bonus: spell {} has no effect {} to take the factor from.", spellId, uint32(row.Value));
                    continue;
                }
                if (row.Kind == CREATURE_BONUS_ALSO_CAST && !sSpellMgr->GetSpellInfo(uint32(row.Value), DIFFICULTY_NONE))
                {
                    TC_LOG_ERROR("sql.sql", "[CreatureBonus] metro_creature_bonus: spell {} also casts spell {}, which does not exist.", spellId, uint32(row.Value));
                    continue;
                }
                if (targetType > CREATURE_BONUS_TARGET_FAMILY)
                {
                    TC_LOG_ERROR("sql.sql", "[CreatureBonus] metro_creature_bonus: spell {} has unknown target_type {}.", spellId, targetType);
                    continue;
                }

                // same spell, effect, kind and value: one more target for the same bonus
                std::vector<CreatureBonus>& list = creatureBonusesBySpell[spellId];
                auto same = std::find_if(list.begin(), list.end(), [&row](CreatureBonus const& other)
                {
                    return other.EffectIndex == row.EffectIndex && other.Kind == row.Kind && other.Value == row.Value
                        && other.UpstreamSpell == row.UpstreamSpell && other.UpstreamKind == row.UpstreamKind;
                });
                if (same != list.end())
                    same->Targets.emplace_back(targetType, targetId);
                else
                {
                    row.Targets.emplace_back(targetType, targetId);
                    list.push_back(std::move(row));
                }
                ++count;
            } while (result->NextRow());
        }

        TC_LOG_INFO("server.loading", "[CreatureBonus] Loaded {} creature bonus rows for {} spells.", count, creatureBonusesBySpell.size());
    }

    std::vector<CreatureBonus> const* GetCreatureBonuses(uint32 spellId)
    {
        auto itr = creatureBonusesBySpell.find(spellId);
        return itr != creatureBonusesBySpell.end() ? &itr->second : nullptr;
    }

    bool IsInFamily(Unit const* unit, uint32 familyId)
    {
        Creature const* creature = unit ? unit->ToCreature() : nullptr;
        if (!creature)
            return false;

        auto itr = familiesByEntry.find(creature->GetEntry());
        return itr != familiesByEntry.end() && itr->second.count(uint8(familyId));
    }

    bool Matches(Unit const* target, CreatureBonus const& bonus)
    {
        if (!target)
            return false;

        for (auto const& [targetType, targetId] : bonus.Targets)
        {
            switch (targetType)
            {
                case CREATURE_BONUS_TARGET_ANY:
                    return true;
                case CREATURE_BONUS_TARGET_TYPE:
                    if (target->GetCreatureType() == targetId)
                        return true;
                    break;
                case CREATURE_BONUS_TARGET_FAMILY:
                    if (IsInFamily(target, targetId))
                        return true;
                    break;
                default:
                    break;
            }
        }
        return false;
    }

    // The enemy an effect is checked against: the target, or the caster's victim when the effect lands on the caster.
    Unit* EnemyFor(Unit* caster, Unit* target)
    {
        if (caster && target == caster)
            return caster->GetVictim();
        return target;
    }

    // Whether upstream's own versus bonus already multiplies this effect against `enemy`. `triggeringSpell`: the spell that triggered
    // this cast (0 = none or unknown).
    bool UpstreamApplies(uint32 spellId, uint32 triggeringSpell, CreatureBonus const& bonus, Unit const* enemy)
    {
        if (!enemy)
            return false;

        uint32 const upstreamSpell = bonus.UpstreamSpell ? bonus.UpstreamSpell : spellId;
        if (upstreamSpell != spellId && upstreamSpell != triggeringSpell)
            return false;

        return sSpellMgr->GetClassicVersusFactor(upstreamSpell, ClassicVersusBonus::Kind(bonus.UpstreamKind), enemy) > 1.0f;
    }

    float FactorOf(SpellInfo const* spellInfo, Unit* caster, CreatureBonus const& bonus)
    {
        if (bonus.Kind == CREATURE_BONUS_MULTIPLY)
            return bonus.Value;

        SpellEffectInfo const& factorEffect = spellInfo->GetEffect(SpellEffIndex(uint32(bonus.Value)));
        float factor = float(factorEffect.CalcValue(caster));
        if (factor <= 0.0f)
            factor = float(factorEffect.BasePoints);
        return factor;
    }
}

// Damage, healing and amounts of spell effects; extra casts; effects that only work on some enemies
class spell_metro_creature_bonus : public SpellScript
{
    void CalcDamageOrHealing(SpellEffectInfo const& spellEffectInfo, Unit* victim, int32& /*damage*/, int32& /*flatMod*/, float& pctMod)
    {
        std::vector<CreatureBonus> const* bonuses = GetCreatureBonuses(GetSpellInfo()->Id);
        if (!bonuses)
            return;

        Unit* caster = GetCaster();
        Unit* enemy = EnemyFor(caster, victim);
        for (CreatureBonus const& bonus : *bonuses)
        {
            if (bonus.Kind != CREATURE_BONUS_MULTIPLY_BY_EFFECT && bonus.Kind != CREATURE_BONUS_MULTIPLY)
                continue;
            if (bonus.EffectIndex != spellEffectInfo.EffectIndex || !Matches(enemy, bonus))
                continue;
            if (UpstreamApplies(GetSpellInfo()->Id, GetTriggeringSpell() ? GetTriggeringSpell()->Id : 0, bonus, enemy))
                continue;

            float const factor = FactorOf(GetSpellInfo(), caster, bonus);
            if (factor > 0.0f)
                pctMod *= factor;
        }
    }

    // Effects that are not damage or healing (mana): the amount is set here
    void HandleAmount(SpellEffIndex effIndex)
    {
        SpellEffectInfo const& effectInfo = GetEffectInfo();
        if (!effectInfo.IsEffect(SPELL_EFFECT_ENERGIZE))
            return;

        std::vector<CreatureBonus> const* bonuses = GetCreatureBonuses(GetSpellInfo()->Id);
        if (!bonuses)
            return;

        Unit* caster = GetCaster();
        Unit* enemy = EnemyFor(caster, GetHitUnit());
        for (CreatureBonus const& bonus : *bonuses)
        {
            if (bonus.Kind != CREATURE_BONUS_MULTIPLY_BY_EFFECT && bonus.Kind != CREATURE_BONUS_MULTIPLY)
                continue;
            if (bonus.EffectIndex != uint8(effIndex) || !Matches(enemy, bonus))
                continue;
            if (UpstreamApplies(GetSpellInfo()->Id, GetTriggeringSpell() ? GetTriggeringSpell()->Id : 0, bonus, enemy))
                continue;

            float const factor = FactorOf(GetSpellInfo(), caster, bonus);
            if (factor > 0.0f)
                SetEffectValue(GetEffectValue() * factor);
        }
    }

    void HandleOnlyVersus(SpellEffIndex effIndex)
    {
        std::vector<CreatureBonus> const* bonuses = GetCreatureBonuses(GetSpellInfo()->Id);
        if (!bonuses)
            return;

        Unit* enemy = EnemyFor(GetCaster(), GetHitUnit());
        for (CreatureBonus const& bonus : *bonuses)
            if (bonus.Kind == CREATURE_BONUS_ONLY_VERSUS && bonus.EffectIndex == uint8(effIndex) && !Matches(enemy, bonus))
                PreventHitDefaultEffect(effIndex);
    }

    void HandleAfterHit()
    {
        std::vector<CreatureBonus> const* bonuses = GetCreatureBonuses(GetSpellInfo()->Id);
        Unit* target = GetHitUnit();
        Unit* caster = GetCaster();
        if (!bonuses || !target || !caster)
            return;

        Unit* enemy = EnemyFor(caster, target);
        for (CreatureBonus const& bonus : *bonuses)
            if (bonus.Kind == CREATURE_BONUS_ALSO_CAST && Matches(enemy, bonus))
                caster->CastSpell(enemy, uint32(bonus.Value), TRIGGERED_FULL_MASK);
    }

    void Register() override
    {
        CalcDamage += SpellCalcDamageFn(spell_metro_creature_bonus::CalcDamageOrHealing);
        CalcHealing += SpellCalcHealingFn(spell_metro_creature_bonus::CalcDamageOrHealing);
        OnEffectHitTarget += SpellEffectFn(spell_metro_creature_bonus::HandleAmount, EFFECT_ALL, SPELL_EFFECT_ANY);
        OnEffectLaunchTarget += SpellEffectFn(spell_metro_creature_bonus::HandleOnlyVersus, EFFECT_ALL, SPELL_EFFECT_ANY);
        OnEffectHitTarget += SpellEffectFn(spell_metro_creature_bonus::HandleOnlyVersus, EFFECT_ALL, SPELL_EFFECT_ANY);
        AfterHit += SpellHitFn(spell_metro_creature_bonus::HandleAfterHit);
    }
};

// Damage over time, durations and proc auras
class spell_metro_creature_bonus_aura : public AuraScript
{
    void CalcPeriodic(AuraEffect const* aurEff, Unit* victim, int32& /*damage*/, int32& /*flatMod*/, float& pctMod)
    {
        std::vector<CreatureBonus> const* bonuses = GetCreatureBonuses(GetId());
        if (!bonuses)
            return;

        Unit* caster = GetCaster();
        for (CreatureBonus const& bonus : *bonuses)
        {
            if (bonus.Kind != CREATURE_BONUS_MULTIPLY_BY_EFFECT && bonus.Kind != CREATURE_BONUS_MULTIPLY)
                continue;
            if (bonus.EffectIndex != aurEff->GetEffIndex() || !Matches(victim, bonus))
                continue;
            if (UpstreamApplies(GetId(), 0, bonus, victim))
                continue;

            float const factor = FactorOf(GetSpellInfo(), caster, bonus);
            if (factor > 0.0f)
                pctMod *= factor;
        }
    }

    void AfterApply(AuraEffect const* aurEff, AuraEffectHandleModes /*mode*/)
    {
        std::vector<CreatureBonus> const* bonuses = GetCreatureBonuses(GetId());
        if (!bonuses)
            return;

        for (CreatureBonus const& bonus : *bonuses)
        {
            if (bonus.Kind != CREATURE_BONUS_MULTIPLY_DURATION || bonus.EffectIndex != aurEff->GetEffIndex() || !Matches(GetUnitOwner(), bonus))
                continue;

            Aura* aura = GetAura();
            int32 const maxDuration = aura->GetMaxDuration();
            if (maxDuration <= 0)
                continue;

            int32 const newDuration = int32(maxDuration * bonus.Value);
            aura->SetMaxDuration(newDuration);
            aura->SetDuration(newDuration);
        }
    }

    bool CheckProc(ProcEventInfo& eventInfo)
    {
        std::vector<CreatureBonus> const* bonuses = GetCreatureBonuses(GetId());
        if (!bonuses)
            return true;

        Unit* enemy = eventInfo.GetActionTarget();
        for (CreatureBonus const& bonus : *bonuses)
        {
            if (bonus.Kind != CREATURE_BONUS_PROC_ONLY_VERSUS)
                continue;

            if (!Matches(enemy, bonus))
                return false;

            if (bonus.Value >= 1.0f)
            {
                Player* player = GetUnitOwner() ? GetUnitOwner()->ToPlayer() : nullptr;
                if (!player || !player->isHonorOrXPTarget(enemy))
                    return false;
            }
        }
        return true;
    }

    void Register() override
    {
        DoEffectCalcDamageAndHealing += AuraEffectCalcDamageFn(spell_metro_creature_bonus_aura::CalcPeriodic, EFFECT_ALL, SPELL_AURA_PERIODIC_DAMAGE);
        DoEffectCalcDamageAndHealing += AuraEffectCalcDamageFn(spell_metro_creature_bonus_aura::CalcPeriodic, EFFECT_ALL, SPELL_AURA_PERIODIC_LEECH);
        AfterEffectApply += AuraEffectApplyFn(spell_metro_creature_bonus_aura::AfterApply, EFFECT_ALL, SPELL_AURA_ANY, AURA_EFFECT_HANDLE_REAL);
        DoCheckProc += AuraCheckProcFn(spell_metro_creature_bonus_aura::CheckProc);
    }
};

class mod_jewelcrafting_creature_bonus_world : public WorldScript
{
public:
    mod_jewelcrafting_creature_bonus_world() : WorldScript("mod_jewelcrafting_creature_bonus_world") { }

    void OnStartup() override
    {
        LoadCreatureFamilies();
        LoadCreatureBonuses();
    }
};

void AddSC_mod_jewelcrafting_creature_bonuses()
{
    RegisterSpellAndAuraScriptPair(spell_metro_creature_bonus, spell_metro_creature_bonus_aura);
    new mod_jewelcrafting_creature_bonus_world();
}
