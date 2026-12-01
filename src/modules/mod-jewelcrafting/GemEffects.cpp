/*
 * mod-jewelcrafting: gem effects the core does not have.
 *
 * Renewal (Jade of Renewal, later Emerald of Renewal): a share of the damage you deal heals you.
 *   The core has no working lifesteal (SPELL_AURA_MOD_LEECH 443 is NYI, the lifesteal rating heals nothing), so the gem's equip
 *   spell carries a passive SPELL_AURA_DUMMY (4) with misc value RENEWAL_MISC_VALUE and the percent as its amount (0.5 = 0.5%).
 *   Every hit a player deals (melee, ranged, spells, damage over time: UnitScript::OnDamage, called from Unit::DealDamage) heals
 *   the player for the sum of those amounts, as a percent of the damage that actually lands (never more than the target's health).
 *   Self-damage and damage while dead do not count. A fraction of a health point is rolled: 0.3 heals 1 point 30% of the time,
 *   so small hits still add up correctly over time without keeping any state.
 */

#include "Log.h"
#include "Player.h"
#include "Random.h"
#include "ScriptMgr.h"
#include "SpellAuraDefines.h"
#include "Unit.h"
#include <algorithm>
#include <cmath>

namespace
{
    constexpr int32 RENEWAL_MISC_VALUE = 990;   // SPELL_AURA_DUMMY misc value of the Renewal gem auras (1420248 Jade of Renewal)
}

class mod_jewelcrafting_gem_effects_unit : public UnitScript
{
public:
    mod_jewelcrafting_gem_effects_unit() : UnitScript("mod_jewelcrafting_gem_effects_unit") { }

    void OnDamage(Unit* attacker, Unit* victim, uint32& damage) override
    {
        if (!attacker || !victim || attacker == victim || !damage)
            return;

        Player* player = attacker->ToPlayer();
        if (!player || !player->IsAlive())
            return;

        float const percent = player->GetTotalAuraModifierByMiscValue(SPELL_AURA_DUMMY, RENEWAL_MISC_VALUE);
        if (percent <= 0.0f)
            return;

        // only the damage that lands counts
        uint64 const landed = std::min<uint64>(damage, victim->GetHealth());
        float const heal = float(landed) * percent / 100.0f;

        int64 whole = int64(std::floor(heal));
        if (rand_norm() < heal - float(whole))
            ++whole;

        if (whole > 0)
            player->ModifyHealth(whole);
    }
};

void AddSC_mod_jewelcrafting_gem_effects()
{
    new mod_jewelcrafting_gem_effects_unit();

    TC_LOG_INFO("server.loading", "[Jewelcrafting] Loaded gem effects (Renewal: dummy aura misc {} heals for a share of damage dealt).", RENEWAL_MISC_VALUE);
}
