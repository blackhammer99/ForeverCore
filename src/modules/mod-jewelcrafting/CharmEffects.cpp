/*
 * mod-jewelcrafting: the rules of the creature-type Ancient Charms that no data row covers (Dec 2026).
 * They are scripts on the original spells, so the original trinkets get them too.
 *
 *   24352   Devilsaur Glare (Devilsaur Eye): the next melee or ranged attack within the buff roots the target (1300493), doubled
 *           if the target was moving. Only against Beasts. spell_proc gives the buff its procs and its single charge.
 *   1315878 Flamebreak Talisman: the second Agility effect only counts if an elemental is within 30 yards when you use it
 *           (nobody knows the real range; 30 yards was chosen).
 *   1315557 Charm (Sayaad Charm): only Humanoids can be targeted, so the cooldown is not spent on anything else.
 *   1317288 Tidal Charm (the Naga stun): replaces the normal Tidal Charm stun, keeps its full 5 sec and refunds $s2% of the remaining cooldown. The Naga stun itself is a
 *           metro_creature_bonus row (2026_12_17_97 file: 835 also casts 1317288 on Naga).
 */

#include "CellImpl.h"
#include "GridNotifiersImpl.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "SpellAuraEffects.h"
#include "SpellAuras.h"
#include "SpellHistory.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "SpellScript.h"
#include "Unit.h"

namespace
{
    constexpr uint32 SPELL_DEVILSAUR_GLARE_ROOT = 1300493;
    constexpr uint32 SPELL_TIDAL_CHARM          = 835;
    constexpr float FLAMEBREAK_ELEMENTAL_RANGE  = 30.0f;

    struct LivingElementalInRange
    {
        LivingElementalInRange(Unit const* source, float range) : _source(source), _range(range) { }

        bool operator()(Unit* unit) const
        {
            return unit != _source && unit->IsAlive() && unit->GetCreatureType() == CREATURE_TYPE_ELEMENTAL
                && _source->IsWithinDistInMap(unit, _range);
        }

    private:
        Unit const* _source;
        float _range;
    };
}

// 24352 - Devilsaur Glare
class spell_metro_devilsaur_glare : public AuraScript
{
    bool CheckProc(ProcEventInfo& eventInfo)
    {
        Unit* target = eventInfo.GetActionTarget();
        return target && target->IsAlive() && target->GetCreatureType() == CREATURE_TYPE_BEAST;
    }

    void HandleProc(AuraEffect* /*aurEff*/, ProcEventInfo& eventInfo)
    {
        Unit* caster = GetTarget();
        Unit* target = eventInfo.GetActionTarget();
        if (!caster || !target)
            return;

        bool const wasMoving = target->isMoving();
        caster->CastSpell(target, SPELL_DEVILSAUR_GLARE_ROOT, CastSpellExtraArgs(TRIGGERED_FULL_MASK));
        if (!wasMoving)
            return;

        if (Aura* root = target->GetAura(SPELL_DEVILSAUR_GLARE_ROOT, caster->GetGUID()))
        {
            int32 const doubled = root->GetMaxDuration() * 2;
            root->SetMaxDuration(doubled);
            root->SetDuration(doubled);
        }
    }

    void Register() override
    {
        DoCheckProc += AuraCheckProcFn(spell_metro_devilsaur_glare::CheckProc);
        OnEffectProc += AuraEffectProcFn(spell_metro_devilsaur_glare::HandleProc, EFFECT_0, SPELL_AURA_DUMMY);
    }
};

// 1315878 - Flamebreak Talisman
class spell_metro_flamebreak_talisman : public AuraScript
{
    void CalcElementalBonus(AuraEffect const* /*aurEff*/, SpellEffectValue& amount, bool& /*canBeRecalculated*/)
    {
        Unit* caster = GetCaster();
        if (!caster)
        {
            amount = 0;
            return;
        }

        Unit* elemental = nullptr;
        LivingElementalInRange check(caster, FLAMEBREAK_ELEMENTAL_RANGE);
        Trinity::UnitSearcher searcher(caster, elemental, check);
        Cell::VisitAllObjects(caster, searcher, FLAMEBREAK_ELEMENTAL_RANGE);

        if (!elemental)
            amount = 0;
    }

    void Register() override
    {
        DoEffectCalcAmount += AuraEffectCalcAmountFn(spell_metro_flamebreak_talisman::CalcElementalBonus, EFFECT_1, SPELL_AURA_MOD_STAT);
    }
};

// 1315557 - Charm (Sayaad Charm)
class spell_metro_sayaad_charm : public SpellScript
{
    SpellCastResult CheckTarget()
    {
        Unit* target = GetExplTargetUnit();
        if (!target || target->GetCreatureType() != CREATURE_TYPE_HUMANOID)
            return SPELL_FAILED_BAD_TARGETS;

        return SPELL_CAST_OK;
    }

    void Register() override
    {
        OnCheckCast += SpellCheckCastFn(spell_metro_sayaad_charm::CheckTarget);
    }
};

// 1317288 - Tidal Charm (Naga stun): refund part of the Tidal Charm cooldown
class spell_metro_tidal_charm_naga : public AuraScript
{
    void AfterApply(AuraEffect const* /*aurEff*/, AuraEffectHandleModes /*mode*/)
    {
        Unit* caster = GetCaster();
        if (!caster)
            return;

        // the Naga stun replaces the normal 3 sec one: one stun, one icon, one water column
        GetTarget()->RemoveAurasDueToSpell(SPELL_TIDAL_CHARM, caster->GetGUID());

        // landing right after the normal stun, diminishing returns cut it to about 3 sec: give it its full 5 sec
        int32 const fullDuration = GetSpellInfo()->GetMaxDuration();
        if (Aura* stun = GetAura(); stun && fullDuration > 0 && stun->GetMaxDuration() < fullDuration)
        {
            stun->SetMaxDuration(fullDuration);
            stun->SetDuration(fullDuration);
        }

        SpellInfo const* tidalCharm = sSpellMgr->GetSpellInfo(SPELL_TIDAL_CHARM, DIFFICULTY_NONE);
        if (!tidalCharm || GetSpellInfo()->GetEffects().size() < 2)
            return;

        int32 const refundPct = GetSpellInfo()->GetEffect(EFFECT_1).CalcValueAsInt(caster);
        Milliseconds const remaining = std::chrono::duration_cast<Milliseconds>(caster->GetSpellHistory()->GetRemainingCooldown(tidalCharm));
        if (refundPct <= 0 || remaining <= Milliseconds::zero())
            return;

        caster->GetSpellHistory()->ModifyCooldown(tidalCharm, -Milliseconds(remaining.count() * refundPct / 100));
    }

    void Register() override
    {
        AfterEffectApply += AuraEffectApplyFn(spell_metro_tidal_charm_naga::AfterApply, EFFECT_0, SPELL_AURA_MOD_STUN, AURA_EFFECT_HANDLE_REAL);
    }
};

void AddSC_mod_jewelcrafting_charm_effects()
{
    RegisterSpellScript(spell_metro_devilsaur_glare);
    RegisterSpellScript(spell_metro_flamebreak_talisman);
    RegisterSpellScript(spell_metro_sayaad_charm);
    RegisterSpellScript(spell_metro_tidal_charm_naga);
}
