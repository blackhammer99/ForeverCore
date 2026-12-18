/*
 * mod-jewelcrafting: Ancient Orb procs (Dec 2026).
 *
 * The creature-type orbs (2026_12_18_99 world and hotfix files) copy an item's proc: the orb's "always" spell is a
 * proc-trigger aura that casts the item's own effect spell (Lightning Bolt 1292851, Drain Life 16414 ...), so the bonus
 * against a creature type that spell already has (upstream's classic_spell_item_versus_bonus, or our metro_creature_bonus
 * rows) works the same from the orb.
 *
 * AncientOrbs.cpp casts that aura with each effect's base points x the number of orbs worn, so the aura's amount is the
 * orb count. spell_metro_orb_proc reads `metro_jc_ancient_orb_proc` for the rate (spell_proc Chance stays 100):
 *   ppm > 0       procs per minute x orb count, by the attacker's weapon speed (the same formula the core uses for PPM).
 *   chance > 0    chance % x orb count per eligible hit. With a ppm too, spell hits roll this chance flat and weapon hits use the
 *                 ppm (as upstream's PROC_ATTR_CLASSIC_SPELL_FLAT_CHANCE does for the Highborne Research Tablet).
 *   both 0        every eligible event (cooldowns and other checks still apply).
 *   scale_trigger 1: the chance is NOT multiplied; instead the triggered spell's first effect is cast at base points x orb
 *                 count (on-kill heals like Bark of the Scale, which a cooldown would otherwise cap).
 */

#include "DatabaseEnv.h"
#include "Log.h"
#include "Random.h"
#include "ScriptMgr.h"
#include "SpellAuraEffects.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "SpellScript.h"
#include "Unit.h"
#include <algorithm>
#include <unordered_map>

namespace
{
    struct OrbProc
    {
        float Ppm = 0.0f;
        float Chance = 0.0f;
        bool ScaleTrigger = false;
    };

    std::unordered_map<uint32, OrbProc> OrbProcs;

    void LoadOrbProcs()
    {
        OrbProcs.clear();
        if (QueryResult result = WorldDatabase.Query("SELECT `spell_id`, `ppm`, `chance`, `scale_trigger` FROM `metro_jc_ancient_orb_proc`"))
        {
            do
            {
                Field* fields = result->Fetch();
                OrbProc& proc = OrbProcs[fields[0].GetUInt32()];
                proc.Ppm = fields[1].GetFloat();
                proc.Chance = fields[2].GetFloat();
                proc.ScaleTrigger = fields[3].GetUInt8() != 0;
            } while (result->NextRow());
        }

        TC_LOG_INFO("server.loading", ">> Loaded {} Ancient Orb proc rates", OrbProcs.size());
    }


    OrbProc const* GetOrbProc(uint32 spellId)
    {
        auto itr = OrbProcs.find(spellId);
        return itr != OrbProcs.end() ? &itr->second : nullptr;
    }
}

class spell_metro_orb_proc : public AuraScript
{
    bool CheckProc(AuraEffect const* aurEff, ProcEventInfo& eventInfo)
    {
        OrbProc const* proc = GetOrbProc(GetId());
        if (!proc)
            return true;

        float const orbs = float(std::max<int32>(1, aurEff->GetAmount()));
        float const multiplier = proc->ScaleTrigger ? 1.0f : orbs;

        if (proc->Ppm > 0.0f)
        {
            // a rate with a chance too (Highborne Research Tablet): spells roll that chance flat, weapon hits use the rate
            SpellInfo const* hitBy = eventInfo.GetSpellInfo();
            bool const spellHit = hitBy && hitBy->DmgClass != SPELL_DAMAGE_CLASS_MELEE && hitBy->DmgClass != SPELL_DAMAGE_CLASS_RANGED;
            if (proc->Chance > 0.0f && spellHit)
                return roll_chance(proc->Chance * multiplier);

            Unit* actor = eventInfo.GetActor();
            if (!actor)
                return false;

            WeaponAttackType attackType = BASE_ATTACK;
            if (DamageInfo* damageInfo = eventInfo.GetDamageInfo())
                attackType = damageInfo->GetAttackType();

            return roll_chance(actor->GetPPMProcChance(actor->GetBaseAttackTime(attackType), proc->Ppm * multiplier, GetSpellInfo()));
        }

        if (proc->Chance > 0.0f)
            return roll_chance(proc->Chance * multiplier);

        return true;
    }

    void HandleProc(AuraEffect* aurEff, ProcEventInfo& eventInfo)
    {
        OrbProc const* proc = GetOrbProc(GetId());
        if (!proc || !proc->ScaleTrigger)
            return;

        PreventDefaultAction();

        Unit* caster = GetTarget();
        SpellInfo const* triggerInfo = sSpellMgr->GetSpellInfo(aurEff->GetSpellEffectInfo().TriggerSpell, GetCastDifficulty());
        if (!caster || !triggerInfo || triggerInfo->GetEffects().empty())
            return;

        Unit* target = triggerInfo->NeedsExplicitUnitTarget() ? eventInfo.GetActionTarget() : caster;
        if (!target)
            return;

        CastSpellExtraArgs args(aurEff);
        args.AddSpellMod(SpellValueModFloat(SPELLVALUE_BASE_POINT0), SpellEffectValue(triggerInfo->GetEffect(EFFECT_0).BasePoints) * std::max<int32>(1, aurEff->GetAmount()));
        caster->CastSpell(target, triggerInfo->Id, args);
    }

    void Register() override
    {
        DoCheckEffectProc += AuraCheckEffectProcFn(spell_metro_orb_proc::CheckProc, EFFECT_0, SPELL_AURA_PROC_TRIGGER_SPELL);
        OnEffectProc += AuraEffectProcFn(spell_metro_orb_proc::HandleProc, EFFECT_0, SPELL_AURA_PROC_TRIGGER_SPELL);
    }
};

class mod_jewelcrafting_orb_procs_world : public WorldScript
{
public:
    mod_jewelcrafting_orb_procs_world() : WorldScript("mod_jewelcrafting_orb_procs_world") { }

    void OnStartup() override
    {
        LoadOrbProcs();
    }
};

void AddSC_mod_jewelcrafting_orb_procs()
{
    RegisterSpellScript(spell_metro_orb_proc);
    new mod_jewelcrafting_orb_procs_world();
}
