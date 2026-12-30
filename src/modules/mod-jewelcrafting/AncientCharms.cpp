/*
 * mod-jewelcrafting: Ancient Charms and the biome bonuses (Dec 2026).
 *
 * Ancient Charms (hotfix file 2026_12_13_94_hotfixes_metro_ancient_charms.sql, world file 2026_12_13_94_world_metro_ancient_charms.sql)
 *   A charm is a bag item that casts the same spell as an on-use item ("Ancient Charm of Chthonic Power" casts Chthonic Power).
 *   All charms share one spell category (4700 "Item - Ancient Charm"): using one puts every charm on cooldown for that charm's own
 *   cooldown. Trinkets are not in that category. A charm and its own original item cast the same spell, so they share that spell's
 *   cooldown and their buffs never stack.
 *   Scrapping an item that has a charm gives the charm (ScrapGear.cpp asks GetAncientCharmForScrap()), unless the player already has
 *   that charm in the bags or bank. Charms are unique.
 *     metro_ancient_charm         charm_item, spell_id, name
 *     metro_ancient_charm_source  item_id (the original item), charm_item
 *
 * Biome bonuses ("This effect is doubled in Snowy areas" and the like)
 *   The client text of these effects names a biome, but the client data has no area rule for them, so the core never applied them.
 *     metro_biome                 biome_id, name, area_group (client AreaGroup, 0 = none), water (1 = in or on water instead of areas)
 *     metro_biome_area            biome_id, area_id: areas added to a biome by hand (Cavernous and City follow the Wowhead biome guide)
 *     metro_biome_spell_bonus     spell_id, biome_id, effect_index, kind, value, out_of_combat
 *   The caster's position when the spell is cast decides. Several rows with the same spell, effect, kind and value but different
 *   biomes mean "in any of these" (Sanctified Orb: Wasteland or Haunted), applied once.
 *   Kinds:
 *     1 multiply the effect's amount by `value`
 *     2 set the effect's amount to the base points of effect `value` (Desert Winds: 50% slow becomes the 80% of effect 1)
 *     3 add the base points of effect `value` to the effect's amount (Mirage Mirror: +25% speed more)
 *     4 multiply the aura's duration by `value` (applied when the aura effect `effect_index` is applied)
 *     5 also cast spell `value` on the target (Yjn'raathma: the extra Fire damage)
 *   Script name for these spells: spell_metro_biome_bonus (spell_script_names).
 *
 * Effects with their own script here:
 *   23595   Luffa: in or on water, also removes every Bleed, Disease and Poison.
 *   1295271 Everlook Delivery Bot: the mark counts the caster's landed hits; after 6 to 8 (half, rounded up, in Snowy areas) it
 *           deals the delivery (1295633) and ends.
 *   1298497 Restore Essence: lays the nearest looted (or loot-free) Undead corpse in range to rest and heals the caster (1298498).
 *   Wastewanderer Rations (1302968 on the trinket, 1421501 on the charm): Well Fed buffs (spell label 4697) wear off 50% slower,
 *           and do not wear off at all in Wasteland areas.
 *   Proc orbs (2026_12_13_95 files): the aura's amount is the orb count x the value (or the trinket's own value), and the biome
 *   bonus doubles it where it applies.
 *     spell_metro_orb_proc_chance  Uther's Light: proc chance = amount %.
 *     spell_metro_orb_proc_ppm     Yjn'raathma orb: amount x the sword's procs per minute (item_template_addon of 278224).
 *
 * Every second, Ancient Orb Resonance (AncientOrbs.cpp) calls UpdateBiomeEffects(): Wastewanderer Rations, and lasting auras
 * with a biome bonus (equip effects, orbs) are recalculated when the player moves in or out of the biome.
 *
 * Upstream scripts for the same items (since 0.1.45)
 *   Upstream has its own scripts (classic_spell_item_...) for 15 spells handled here and in CharmEffects.cpp. With both running, the
 *   bonus counts twice. DisableUpstreamDuplicates() switches upstream's off at every server start, so ours is the only one, also when
 *   a later upstream SQL file binds them again. It also reports any other spell that has a script of ours and one of upstream's.
 */

#include "Creature.h"
#include "DB2Stores.h"
#include "DatabaseEnv.h"
#include "Item.h"
#include "ItemTemplate.h"
#include "Log.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "Random.h"
#include "ScriptMgr.h"
#include "SpellAuraEffects.h"
#include "SpellAuras.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "SpellScript.h"
#include <algorithm>
#include <cstdlib>
#include <iterator>
#include <list>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>

namespace
{
    constexpr uint32 SPELL_WASTEWANDERER_RATIONS        = 1302968;  // the trinket's equip aura
    constexpr uint32 SPELL_WASTEWANDERER_CHARM          = 1421501;  // the charm's buff (until death)
    constexpr uint32 SPELL_LABEL_WELL_FED               = 4697;
    constexpr uint32 SPELL_RESTORE_ESSENCE_HEAL         = 1298498;
    constexpr uint32 ITEM_YJNRAATHMA                    = 278224;   // its procs-per-minute rate is the orb's rate
    constexpr float YJNRAATHMA_DEFAULT_PPM              = 2.05f;

    enum MetroBiome : uint8
    {
        BIOME_SNOWY         = 1,
        BIOME_WASTELAND     = 5,
        BIOME_WATER         = 11
    };

    enum BiomeBonusKind : uint8
    {
        BONUS_MULTIPLY              = 1,
        BONUS_SET_FROM_EFFECT       = 2,
        BONUS_ADD_FROM_EFFECT       = 3,
        BONUS_MULTIPLY_DURATION     = 4,
        BONUS_ALSO_CAST             = 5
    };

    struct BiomeInfo
    {
        std::string Name;
        bool Water = false;
        std::unordered_set<uint32> Areas;
    };

    struct BiomeBonus
    {
        uint8 EffectIndex = 0;
        uint8 Kind = 0;
        float Value = 0.0f;
        bool OutOfCombat = false;
        std::vector<uint8> Biomes;     // any of these
    };

    struct AncientCharm
    {
        uint32 CharmItem = 0;
        uint32 SpellId = 0;
        std::string Name;
    };

    // loaded once at server start, read only afterwards
    std::unordered_map<uint8, BiomeInfo> biomes;
    std::unordered_map<uint32, std::vector<BiomeBonus>> bonusesBySpell;
    std::vector<uint32> lastingBonusSpells;     // passive or permanent auras with a bonus: recalculated every second
    std::unordered_map<uint32, AncientCharm> charmBySourceItem;

    void LoadBiomes()
    {
        biomes.clear();
        if (QueryResult result = WorldDatabase.Query("SELECT `biome_id`, `name`, `area_group`, `water` FROM `metro_biome`"))
        {
            do
            {
                Field* fields = result->Fetch();
                BiomeInfo& biome = biomes[fields[0].GetUInt8()];
                biome.Name = fields[1].GetString();
                biome.Water = fields[3].GetUInt8() != 0;
                if (uint32 const areaGroup = fields[2].GetUInt32())
                {
                    std::vector<uint32> areas = sDB2Manager.GetAreasForGroup(areaGroup);
                    if (areas.empty())
                        TC_LOG_ERROR("sql.sql", "[Biomes] Biome {} ({}): area group {} has no areas.", fields[0].GetUInt8(), biome.Name, areaGroup);
                    biome.Areas.insert(areas.begin(), areas.end());
                }
            } while (result->NextRow());
        }

        if (QueryResult result = WorldDatabase.Query("SELECT `biome_id`, `area_id` FROM `metro_biome_area`"))
        {
            do
            {
                Field* fields = result->Fetch();
                auto itr = biomes.find(fields[0].GetUInt8());
                if (itr == biomes.end())
                {
                    TC_LOG_ERROR("sql.sql", "[Biomes] metro_biome_area: biome {} is not in metro_biome.", fields[0].GetUInt8());
                    continue;
                }
                itr->second.Areas.insert(fields[1].GetUInt32());
            } while (result->NextRow());
        }
    }

    void LoadBiomeBonuses()
    {
        bonusesBySpell.clear();
        uint32 count = 0;
        if (QueryResult result = WorldDatabase.Query("SELECT `spell_id`, `biome_id`, `effect_index`, `kind`, `value`, `out_of_combat` FROM `metro_biome_spell_bonus`"))
        {
            do
            {
                Field* fields = result->Fetch();
                uint32 const spellId = fields[0].GetUInt32();
                uint8 const biomeId = fields[1].GetUInt8();
                BiomeBonus row;
                row.EffectIndex = fields[2].GetUInt8();
                row.Kind = fields[3].GetUInt8();
                row.Value = fields[4].GetFloat();
                row.OutOfCombat = fields[5].GetUInt8() != 0;

                SpellInfo const* spellInfo = sSpellMgr->GetSpellInfo(spellId, DIFFICULTY_NONE);
                if (!spellInfo)
                {
                    TC_LOG_ERROR("sql.sql", "[Biomes] metro_biome_spell_bonus: spell {} does not exist.", spellId);
                    continue;
                }
                if (!biomes.count(biomeId))
                {
                    TC_LOG_ERROR("sql.sql", "[Biomes] metro_biome_spell_bonus: spell {} names biome {}, which is not in metro_biome.", spellId, biomeId);
                    continue;
                }
                if (row.Kind != BONUS_ALSO_CAST && row.EffectIndex >= spellInfo->GetEffects().size())
                {
                    TC_LOG_ERROR("sql.sql", "[Biomes] metro_biome_spell_bonus: spell {} has no effect {}.", spellId, row.EffectIndex);
                    continue;
                }
                if ((row.Kind == BONUS_SET_FROM_EFFECT || row.Kind == BONUS_ADD_FROM_EFFECT) && uint32(row.Value) >= spellInfo->GetEffects().size())
                {
                    TC_LOG_ERROR("sql.sql", "[Biomes] metro_biome_spell_bonus: spell {} has no effect {} to take the value from.", spellId, uint32(row.Value));
                    continue;
                }

                // same spell, effect, kind and value: one more biome for the same bonus
                std::vector<BiomeBonus>& list = bonusesBySpell[spellId];
                auto same = std::find_if(list.begin(), list.end(), [&row](BiomeBonus const& other)
                {
                    return other.EffectIndex == row.EffectIndex && other.Kind == row.Kind && other.Value == row.Value && other.OutOfCombat == row.OutOfCombat;
                });
                if (same != list.end())
                    same->Biomes.push_back(biomeId);
                else
                {
                    row.Biomes.push_back(biomeId);
                    list.push_back(std::move(row));
                }
                ++count;
            } while (result->NextRow());
        }

        lastingBonusSpells.clear();
        for (auto const& [spellId, list] : bonusesBySpell)
            if (SpellInfo const* spellInfo = sSpellMgr->GetSpellInfo(spellId, DIFFICULTY_NONE))
                if (spellInfo->IsPassive() || spellInfo->GetMaxDuration() == -1)
                    lastingBonusSpells.push_back(spellId);

        TC_LOG_INFO("server.loading", "[Biomes] Loaded {} biomes and {} biome bonus rows for {} spells.", biomes.size(), count, bonusesBySpell.size());
    }

    void LoadAncientCharms()
    {
        charmBySourceItem.clear();
        std::unordered_map<uint32, AncientCharm> charms;
        if (QueryResult result = WorldDatabase.Query("SELECT `charm_item`, `spell_id`, `name` FROM `metro_ancient_charm`"))
        {
            do
            {
                Field* fields = result->Fetch();
                AncientCharm charm;
                charm.CharmItem = fields[0].GetUInt32();
                charm.SpellId = fields[1].GetUInt32();
                charm.Name = fields[2].GetString();
                if (!sObjectMgr->GetItemTemplate(charm.CharmItem))
                    TC_LOG_ERROR("sql.sql", "[Jewelcrafting] Ancient Charm {} ({}): the item does not exist (hotfix file not applied?).", charm.CharmItem, charm.Name);
                if (!sSpellMgr->GetSpellInfo(charm.SpellId, DIFFICULTY_NONE))
                    TC_LOG_ERROR("sql.sql", "[Jewelcrafting] Ancient Charm {} ({}): spell {} does not exist.", charm.CharmItem, charm.Name, charm.SpellId);
                charms[charm.CharmItem] = std::move(charm);
            } while (result->NextRow());
        }

        if (QueryResult result = WorldDatabase.Query("SELECT `item_id`, `charm_item` FROM `metro_ancient_charm_source`"))
        {
            do
            {
                Field* fields = result->Fetch();
                auto itr = charms.find(fields[1].GetUInt32());
                if (itr != charms.end())
                    charmBySourceItem[fields[0].GetUInt32()] = itr->second;
                else
                    TC_LOG_ERROR("sql.sql", "[Jewelcrafting] metro_ancient_charm_source: item {} names charm {}, which is not in metro_ancient_charm.", fields[0].GetUInt32(), fields[1].GetUInt32());
            } while (result->NextRow());
        }

        TC_LOG_INFO("server.loading", "[Jewelcrafting] Loaded {} Ancient Charms from {} source items.", charms.size(), charmBySourceItem.size());
    }

    bool IsInBiome(WorldObject const* object, uint8 biomeId)
    {
        if (!object)
            return false;

        auto itr = biomes.find(biomeId);
        if (itr == biomes.end())
            return false;

        if (itr->second.Water)
        {
            Unit const* unit = object->ToUnit();
            return unit && unit->IsInWater();
        }

        uint32 const areaId = object->GetAreaId();
        for (uint32 biomeArea : itr->second.Areas)
            if (DB2Manager::IsInArea(areaId, biomeArea))
                return true;

        return false;
    }

    bool BonusApplies(WorldObject const* caster, BiomeBonus const& bonus)
    {
        if (!caster)
            return false;

        if (bonus.OutOfCombat)
            if (Unit const* unit = caster->ToUnit())
                if (unit->IsInCombat())
                    return false;

        for (uint8 biomeId : bonus.Biomes)
            if (IsInBiome(caster, biomeId))
                return true;

        return false;
    }

    std::vector<BiomeBonus> const* GetBonuses(uint32 spellId)
    {
        auto itr = bonusesBySpell.find(spellId);
        return itr != bonusesBySpell.end() ? &itr->second : nullptr;
    }

    // The spells where our script replaces upstream's.
    constexpr uint32 SPELLS_WITH_OUR_SCRIPT_ONLY[] =
    {
        8397,       // Uther's Light (Uther's Strength)
        15604,      // Second Wind
        24352,      // Devilsaur Glare (Devilsaur Eye)
        24865,      // Sanctified Orb
        1249110,    // Chthonic Power (Frozen Heart of the Mountain)
        1249113,    // Molten Fury (Molten Heart of the Mountain)
        1287571,    // Monkey Business (Golden Banana)
        1291105,    // Stabilized (Defender's Grip Stabilizer)
        1295271,    // Everlook Delivery Bot
        1298497,    // Restore Essence (Spectral Essence)
        1302833,    // Mirage Mirror
        1308816,    // Stillwater Striders
        1315878,    // Flamebreak Talisman
        1320579,    // Desert Winds (Winds of Tanaris)
        1324685     // Unearthed Barrier
    };

    void DisableUpstreamDuplicates()
    {
        // every spell with a script of ours, except the Book of Knowledge ones: those only add a percentage and are made to run beside others
        QueryResult result = WorldDatabase.Query("SELECT DISTINCT ABS(`spell_id`) FROM `spell_script_names` "
            "WHERE LEFT(`ScriptName`, 12) = 'spell_metro_' AND LEFT(`ScriptName`, 17) <> 'spell_metro_book_'");
        if (!result)
            return;

        uint32 disabled = 0;
        do
        {
            uint32 const spellId = uint32((*result)[0].GetInt64());
            bool const oursOnly = std::find(std::begin(SPELLS_WITH_OUR_SCRIPT_ONLY), std::end(SPELLS_WITH_OUR_SCRIPT_ONLY), spellId) != std::end(SPELLS_WITH_OUR_SCRIPT_ONLY);

            // ours has to be running, or the item would be left without any script
            SpellScriptsBounds const bounds = sObjectMgr->GetSpellScriptsBounds(spellId);
            bool oursRuns = false;
            for (auto itr = bounds.first; itr != bounds.second; ++itr)
                if (itr->second.second && sObjectMgr->GetScriptName(itr->second.first).starts_with("spell_metro_"))
                    oursRuns = true;

            if (!oursRuns)
                continue;

            for (auto itr = bounds.first; itr != bounds.second; ++itr)
            {
                std::string const& scriptName = sObjectMgr->GetScriptName(itr->second.first);
                if (!itr->second.second || scriptName.starts_with("spell_metro_"))
                    continue;

                if (oursOnly && scriptName.starts_with("classic_spell_item_"))
                {
                    itr->second.second = false;
                    ++disabled;
                }
                else if (scriptName != "classic_spell_item_versus_bonus")   // CreatureTypeBonuses.cpp works together with that one
                    TC_LOG_ERROR("server.loading", "[Jewelcrafting] Spell {} has our script and upstream's {}: its effect may count twice. Send this line to Claude.", spellId, scriptName);
            }
        } while (result->NextRow());

        TC_LOG_INFO("server.loading", "[Jewelcrafting] Switched off {} upstream item scripts that ours replace.", disabled);
    }
}

// For Scrap Gear: the charm a scrapped item gives, or 0. Fills `charmName` with the charm's name when there is one.
uint32 GetAncientCharmForScrap(Player const* player, uint32 itemEntry, std::string* charmName)
{
    auto itr = charmBySourceItem.find(itemEntry);
    if (itr == charmBySourceItem.end())
        return 0;

    if (player->HasItemCount(itr->second.CharmItem, 1, true))
        return 0;

    if (charmName)
        *charmName = itr->second.Name;

    return itr->second.CharmItem;
}

namespace
{
    // Wastewanderer Rations slows the player's Well Fed buffs.
    void UpdateWastewandererRations(Player* player)
    {
        uint32 spellId = 0;
        if (player->HasAura(SPELL_WASTEWANDERER_CHARM))
            spellId = SPELL_WASTEWANDERER_CHARM;
        else if (player->HasAura(SPELL_WASTEWANDERER_RATIONS))
            spellId = SPELL_WASTEWANDERER_RATIONS;
        else
            return;

        SpellInfo const* spellInfo = sSpellMgr->GetSpellInfo(spellId, DIFFICULTY_NONE);
        if (!spellInfo || spellInfo->GetEffects().size() < 2)
            return;

        // effect 1: slower everywhere ($s2), effect 0: the extra in Wasteland areas ($s1); both -50 in the client data
        int32 slowerPercent = std::abs(int32(spellInfo->GetEffect(EFFECT_1).BasePoints));
        if (IsInBiome(player, BIOME_WASTELAND))
            slowerPercent += std::abs(int32(spellInfo->GetEffect(EFFECT_0).BasePoints));
        slowerPercent = std::min(slowerPercent, 100);
        if (slowerPercent <= 0)
            return;

        // one second passed: give back that share of it
        int32 const giveBackMs = 1000 * slowerPercent / 100;
        for (auto const& [auraId, aurApp] : player->GetAppliedAuras())
        {
            Aura* aura = aurApp->GetBase();
            if (!aura->GetSpellInfo()->HasLabel(SPELL_LABEL_WELL_FED))
                continue;

            int32 const duration = aura->GetDuration();
            if (duration <= 0)
                continue;

            aura->SetDuration(std::min(aura->GetMaxDuration(), duration + giveBackMs));
        }
    }

    // Lasting auras with a biome bonus: recalculated when the player moved in or out of the biome.
    void UpdateLastingBiomeAuras(Player* player)
    {
        for (uint32 spellId : lastingBonusSpells)
        {
            Aura* aura = player->GetAura(spellId, player->GetGUID());
            if (!aura)
                continue;

            // RecalculateAmount changes nothing when the amount is the same. It keeps the effect recalculable: a plain
            // ChangeAmount(amount) marks it fixed (SetAmount), so the first change would have been the last.
            for (AuraEffect* aurEff : aura->GetAuraEffects())
                if (aurEff)
                    aurEff->RecalculateAmount(player);
        }
    }
}

// Called every second by Ancient Orb Resonance (AncientOrbs.cpp).
void UpdateBiomeEffects(Player* player)
{
    if (!player || !player->IsInWorld() || !player->IsAlive())
        return;

    UpdateWastewandererRations(player);
    UpdateLastingBiomeAuras(player);
}

// Biome bonuses: aura effects (amount and duration)
class spell_metro_biome_bonus_aura : public AuraScript
{
    void CalcAmount(AuraEffect const* aurEff, SpellEffectValue& amount, bool& /*canBeRecalculated*/)
    {
        std::vector<BiomeBonus> const* bonuses = GetBonuses(GetId());
        if (!bonuses)
            return;

        Unit* caster = GetCaster();
        for (BiomeBonus const& bonus : *bonuses)
        {
            if (bonus.EffectIndex != aurEff->GetEffIndex() || !BonusApplies(caster, bonus))
                continue;

            switch (bonus.Kind)
            {
                case BONUS_MULTIPLY:
                    amount *= bonus.Value;
                    break;
                case BONUS_SET_FROM_EFFECT:
                    amount = SpellEffectValue(GetSpellInfo()->GetEffect(SpellEffIndex(uint32(bonus.Value))).BasePoints);
                    break;
                case BONUS_ADD_FROM_EFFECT:
                    amount += SpellEffectValue(GetSpellInfo()->GetEffect(SpellEffIndex(uint32(bonus.Value))).BasePoints);
                    break;
                default:
                    break;
            }
        }
    }

    void AfterApply(AuraEffect const* aurEff, AuraEffectHandleModes /*mode*/)
    {
        std::vector<BiomeBonus> const* bonuses = GetBonuses(GetId());
        if (!bonuses)
            return;

        Unit* caster = GetCaster();
        for (BiomeBonus const& bonus : *bonuses)
        {
            if (bonus.Kind != BONUS_MULTIPLY_DURATION || bonus.EffectIndex != aurEff->GetEffIndex() || !BonusApplies(caster, bonus))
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

    void Register() override
    {
        DoEffectCalcAmount += AuraEffectCalcAmountFn(spell_metro_biome_bonus_aura::CalcAmount, EFFECT_ALL, SPELL_AURA_ANY);
        AfterEffectApply += AuraEffectApplyFn(spell_metro_biome_bonus_aura::AfterApply, EFFECT_ALL, SPELL_AURA_ANY, AURA_EFFECT_HANDLE_REAL);
    }
};

// Biome bonuses: effects that are not auras (mana, damage, healing) and extra casts
class spell_metro_biome_bonus : public SpellScript
{
    void HandleEffect(SpellEffIndex effIndex)
    {
        if (GetEffectInfo().IsAura())
            return;

        std::vector<BiomeBonus> const* bonuses = GetBonuses(GetSpellInfo()->Id);
        if (!bonuses)
            return;

        Unit* caster = GetCaster();
        for (BiomeBonus const& bonus : *bonuses)
        {
            if (bonus.EffectIndex != uint8(effIndex) || !BonusApplies(caster, bonus))
                continue;

            switch (bonus.Kind)
            {
                case BONUS_MULTIPLY:
                    SetEffectValue(GetEffectValue() * bonus.Value);
                    break;
                case BONUS_SET_FROM_EFFECT:
                    SetEffectValue(SpellEffectValue(GetSpellInfo()->GetEffect(SpellEffIndex(uint32(bonus.Value))).BasePoints));
                    break;
                case BONUS_ADD_FROM_EFFECT:
                    SetEffectValue(GetEffectValue() + SpellEffectValue(GetSpellInfo()->GetEffect(SpellEffIndex(uint32(bonus.Value))).BasePoints));
                    break;
                default:
                    break;
            }
        }
    }

    void HandleAfterHit()
    {
        std::vector<BiomeBonus> const* bonuses = GetBonuses(GetSpellInfo()->Id);
        Unit* target = GetHitUnit();
        if (!bonuses || !target)
            return;

        Unit* caster = GetCaster();
        for (BiomeBonus const& bonus : *bonuses)
            if (bonus.Kind == BONUS_ALSO_CAST && BonusApplies(caster, bonus))
                caster->CastSpell(target, uint32(bonus.Value), TRIGGERED_FULL_MASK);
    }

    void Register() override
    {
        // damage is worked out at launch, mana and healing at hit: each mode works out its own value, so both are needed
        OnEffectLaunchTarget += SpellEffectFn(spell_metro_biome_bonus::HandleEffect, EFFECT_ALL, SPELL_EFFECT_ANY);
        OnEffectHitTarget += SpellEffectFn(spell_metro_biome_bonus::HandleEffect, EFFECT_ALL, SPELL_EFFECT_ANY);
        AfterHit += SpellHitFn(spell_metro_biome_bonus::HandleAfterHit);
    }
};

// 23595 - Luffa
class spell_metro_luffa : public SpellScript
{
    void HandleAfterCast()
    {
        Unit* caster = GetCaster();
        if (!caster || !IsInBiome(caster, BIOME_WATER))
            return;

        caster->RemoveAppliedAuras([](AuraApplication const* aurApp)
        {
            if (aurApp->IsPositive())
                return false;

            SpellInfo const* info = aurApp->GetBase()->GetSpellInfo();
            return info->Dispel == DISPEL_DISEASE || info->Dispel == DISPEL_POISON
                || (info->GetAllEffectsMechanicMask() & (UI64LIT(1) << MECHANIC_BLEED)) != 0;
        });
    }

    void Register() override
    {
        AfterCast += SpellCastFn(spell_metro_luffa::HandleAfterCast);
    }
};

// 1295271 - Everlook Delivery Bot (the mark on the enemy)
class spell_metro_everlook_delivery_bot : public AuraScript
{
    uint32 _hitsNeeded = 0;
    uint32 _hitsLanded = 0;

    void HandleApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        SpellInfo const* spellInfo = GetSpellInfo();
        int32 minHits = int32(spellInfo->GetEffect(EFFECT_0).BasePoints);
        int32 maxHits = int32(spellInfo->GetEffect(EFFECT_1).BasePoints);
        minHits = std::max(minHits, 1);
        maxHits = std::max(maxHits, minHits);
        _hitsNeeded = urand(uint32(minHits), uint32(maxHits));
        _hitsLanded = 0;

        if (IsInBiome(GetCaster(), BIOME_SNOWY))
            _hitsNeeded = std::max<uint32>(1, (_hitsNeeded + 1) / 2);
    }

    bool CheckProc(AuraEffect const* /*aurEff*/, ProcEventInfo& eventInfo)
    {
        // only the hits of whoever placed the mark
        Unit* actor = eventInfo.GetActor();
        return actor && actor->GetGUID() == GetCasterGUID();
    }

    void HandleProc(AuraEffect* aurEff, ProcEventInfo& /*eventInfo*/)
    {
        PreventDefaultAction();
        if (++_hitsLanded < _hitsNeeded)
            return;

        if (Unit* caster = GetCaster())
            caster->CastSpell(GetTarget(), aurEff->GetSpellEffectInfo().TriggerSpell, CastSpellExtraArgs(aurEff));

        Remove();
    }

    void Register() override
    {
        OnEffectApply += AuraEffectApplyFn(spell_metro_everlook_delivery_bot::HandleApply, EFFECT_2, SPELL_AURA_DUMMY, AURA_EFFECT_HANDLE_REAL);
        DoCheckEffectProc += AuraCheckEffectProcFn(spell_metro_everlook_delivery_bot::CheckProc, EFFECT_2, SPELL_AURA_DUMMY);
        OnEffectProc += AuraEffectProcFn(spell_metro_everlook_delivery_bot::HandleProc, EFFECT_2, SPELL_AURA_DUMMY);
    }
};

// 1298497 - Restore Essence
class spell_metro_restore_essence : public SpellScript
{
    Creature* FindCorpse() const
    {
        Unit* caster = GetCaster();
        if (!caster)
            return nullptr;

        SpellEffectInfo const& effect = GetSpellInfo()->GetEffect(EFFECT_0);
        float range = effect.CalcRadius(caster, SpellTargetIndex::TargetB).Max;
        if (range <= 0.0f)
            range = effect.CalcRadius(caster, SpellTargetIndex::TargetA).Max;
        if (range <= 0.0f)
            range = 10.0f;

        FindCreatureOptions options;
        options.IsAlive = FindCreatureAliveState::Dead;
        std::list<Creature*> corpses;
        caster->GetCreatureListWithOptionsInGrid(corpses, range, options);

        Creature* nearest = nullptr;
        float nearestDistance = 0.0f;
        for (Creature* corpse : corpses)
        {
            if (corpse->GetCreatureType() != CREATURE_TYPE_UNDEAD)
                continue;

            // loot it first: a corpse that still has loot is not laid to rest
            if (corpse->HasDynamicFlag(UNIT_DYNFLAG_LOOTABLE))
                continue;

            float const distance = caster->GetDistance(corpse);
            if (!nearest || distance < nearestDistance)
            {
                nearest = corpse;
                nearestDistance = distance;
            }
        }
        return nearest;
    }

    SpellCastResult CheckCast()
    {
        return FindCorpse() ? SPELL_CAST_OK : SPELL_FAILED_NO_VALID_TARGETS;
    }

    void HandleAfterCast()
    {
        Unit* caster = GetCaster();
        if (!caster)
            return;

        if (Creature* corpse = FindCorpse())
        {
            corpse->DespawnOrUnsummon();
            caster->CastSpell(caster, SPELL_RESTORE_ESSENCE_HEAL, TRIGGERED_FULL_MASK);
        }
    }

    void Register() override
    {
        OnCheckCast += SpellCheckCastFn(spell_metro_restore_essence::CheckCast);
        AfterCast += SpellCastFn(spell_metro_restore_essence::HandleAfterCast);
    }
};

// 8397 Uther's Light, 1421138 Ancient Orb of Uther's Light: the chance is the aura's amount (spell_proc Chance 100)
class spell_metro_orb_proc_chance : public AuraScript
{
    bool CheckProc(AuraEffect const* aurEff, ProcEventInfo& /*eventInfo*/)
    {
        return roll_chance(float(aurEff->GetAmount()));
    }

    void Register() override
    {
        DoCheckEffectProc += AuraCheckEffectProcFn(spell_metro_orb_proc_chance::CheckProc, EFFECT_0, SPELL_AURA_PROC_TRIGGER_SPELL);
    }
};

// 1421139 Ancient Orb of Yjn'raathma: the sword's procs per minute x the orb count (the aura's amount)
class spell_metro_orb_proc_ppm : public AuraScript
{
    bool CheckProc(AuraEffect const* aurEff, ProcEventInfo& eventInfo)
    {
        Unit* actor = eventInfo.GetActor();
        if (!actor)
            return false;

        float ppm = YJNRAATHMA_DEFAULT_PPM;
        if (ItemTemplate const* proto = sObjectMgr->GetItemTemplate(ITEM_YJNRAATHMA))
            if (proto->SpellPPMRate > 0.0f)
                ppm = proto->SpellPPMRate;
        ppm *= float(std::max(1.0, double(aurEff->GetAmount())));

        WeaponAttackType attackType = BASE_ATTACK;
        if (DamageInfo* damageInfo = eventInfo.GetDamageInfo())
            attackType = damageInfo->GetAttackType();

        return roll_chance(actor->GetPPMProcChance(actor->GetBaseAttackTime(attackType), ppm, GetSpellInfo()));
    }

    void Register() override
    {
        DoCheckEffectProc += AuraCheckEffectProcFn(spell_metro_orb_proc_ppm::CheckProc, EFFECT_0, SPELL_AURA_PROC_TRIGGER_SPELL);
    }
};

class mod_jewelcrafting_ancient_charms_world : public WorldScript
{
public:
    mod_jewelcrafting_ancient_charms_world() : WorldScript("mod_jewelcrafting_ancient_charms_world") { }

    void OnStartup() override
    {
        LoadBiomes();
        LoadBiomeBonuses();
        LoadAncientCharms();
        DisableUpstreamDuplicates();
    }
};

void AddSC_mod_jewelcrafting_ancient_charms()
{
    RegisterSpellAndAuraScriptPair(spell_metro_biome_bonus, spell_metro_biome_bonus_aura);
    RegisterSpellScript(spell_metro_luffa);
    RegisterSpellScript(spell_metro_everlook_delivery_bot);
    RegisterSpellScript(spell_metro_restore_essence);
    RegisterSpellScript(spell_metro_orb_proc_chance);
    RegisterSpellScript(spell_metro_orb_proc_ppm);
    new mod_jewelcrafting_ancient_charms_world();
}
