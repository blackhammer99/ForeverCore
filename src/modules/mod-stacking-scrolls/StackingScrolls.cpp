/*
 * mod-stacking-scrolls for ForeverCore (TrinityCore).
 * Port of Metro's AzerothCore stat scrolls, plus no upper limit.
 *
 * - Every rank of Scroll of Agility, Strength, Intellect, Spirit and Stamina casts one spell per stat:
 *   80899 Agility, 80900 Strength, 80901 Intellect, 80902 Spirit, 80903 Stamina (hotfix file
 *   sql/custom/hotfixes/2026_12_03_10_hotfixes_metro_stacking_scrolls.sql).
 * - Each read adds one stack (+1 to the stat), with no time limit; the buff is lost on death, as on AzerothCore.
 * - The core and the client count at most 255 stacks (Aura::m_stackAmount and AuraDataInfo.Applications are uint8).
 *   Up to 255 the core stacks the buff by itself. This script only takes over at 255: each further read adds one more
 *   point to the buff's amount, so the stat keeps growing while the icon keeps showing 255.
 *
 * How: when a scroll hits a target whose buff is already at its stack limit, the core refreshes the buff and resets its
 * amount to 255 x 1. BeforeHit remembers the amount the buff had, AfterHit puts it back plus one read's worth.
 * The tooltip shows the real total because the spells carry SPELL_ATTR8_AURA_POINTS_ON_CLIENT (the core then sends
 * the amount to the client).
 */

#include "Log.h"
#include "ScriptMgr.h"
#include "SpellAuraEffects.h"
#include "SpellAuras.h"
#include "SpellInfo.h"
#include "SpellScript.h"
#include "Unit.h"

// 80899 Agility, 80900 Strength, 80901 Intellect, 80902 Spirit, 80903 Stamina
class spell_metro_stacking_scroll : public SpellScript
{
    // Amount of the buff before this read, set only when the buff was already at its stack limit.
    bool _atStackLimit = false;
    SpellEffectValue _amountBefore = 0;

    void HandleBeforeHit(SpellMissInfo missInfo)
    {
        _atStackLimit = false;

        if (missInfo != SPELL_MISS_NONE)
            return;

        Unit* target = GetHitUnit();
        if (!target)
            return;

        Aura* aura = target->GetAura(GetSpellInfo()->Id, GetCaster()->GetGUID());
        if (!aura)
            return;

        if (aura->GetStackAmount() < aura->CalcMaxStackAmount())
            return;

        AuraEffect* effect = aura->GetEffect(EFFECT_0);
        if (!effect)
            return;

        _amountBefore = effect->GetAmount();
        _atStackLimit = true;
    }

    void HandleAfterHit()
    {
        if (!_atStackLimit)
            return;

        _atStackLimit = false;

        Unit* target = GetHitUnit();
        if (!target)
            return;

        Aura* aura = target->GetAura(GetSpellInfo()->Id, GetCaster()->GetGUID());
        if (!aura)
            return;

        AuraEffect* effect = aura->GetEffect(EFFECT_0);
        if (!effect)
            return;

        // One read's worth: the effect's base points (1), the same as one stack.
        SpellEffectValue const perRead = GetEffectInfo(EFFECT_0).CalcValue(GetCaster());

        effect->ChangeAmount(_amountBefore + perRead);
        aura->SetNeedClientUpdateForTargets();
    }

    void Register() override
    {
        BeforeHit += BeforeSpellHitFn(spell_metro_stacking_scroll::HandleBeforeHit);
        AfterHit += SpellHitFn(spell_metro_stacking_scroll::HandleAfterHit);
    }
};

void AddSC_mod_stacking_scrolls()
{
    RegisterSpellScript(spell_metro_stacking_scroll);

    TC_LOG_INFO("server.loading", "[StackingScrolls] Loaded for spells 80899-80903.");
}
