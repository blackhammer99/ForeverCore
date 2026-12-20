/*
 * mod-mystic-tome for ForeverCore (TrinityCore).
 * Port of Metro's AzerothCore Mystic Tome (item 43515, bank spell 81007, BankAnywhere.lua) as an Enchanting book.
 *
 * - Using the Mystic Tome (item 997930) casts 1422002 "Mystic Tome" (3 sec, dummy effect on yourself).
 * - This script opens your bank. The Forever client ignores a bank opened on the player itself (AzerothCore's way, and
 *   what .bank does), so the bank is opened on an invisible helper instead: creature 990002, a banker with the client's
 *   invisible model that can't be selected, clicked or attacked, seen only by you. It sits on you and follows you, so the
 *   bank stays open while you move (as on AzerothCore), and goes away after 10 min. Using the tome again replaces it,
 *   so there is never more than one.
 *
 * Data: sql/custom/hotfixes/2026_12_19_20_hotfixes_metro_mystic_tome.sql (item, spells, recipe)
 *       sql/custom/world/2026_12_19_20_world_metro_mystic_tome.sql (script name, creature 990002, trainers)
 */

#include "Common.h"
#include "Creature.h"
#include "DBCEnums.h"
#include "Log.h"
#include "ObjectAccessor.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "SpellScript.h"
#include "MotionMaster.h"
#include "TemporarySummon.h"
#include "WorldSession.h"
#include <mutex>
#include <unordered_map>

namespace
{
    constexpr uint32 NPC_MYSTIC_TOME_BANKER = 990002;
    constexpr Milliseconds HELPER_DURATION     = 10min;
    constexpr Milliseconds HELPER_OPEN_DELAY   = 500ms;

    // the helper each player has out (maps update on several threads, hence the lock)
    std::mutex HelperLock;
    std::unordered_map<ObjectGuid, ObjectGuid> HelperByPlayer;
}

// 1422002 - Mystic Tome
class spell_metro_mystic_tome : public SpellScript
{
    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        Player* player = GetCaster() ? GetCaster()->ToPlayer() : nullptr;
        if (!player)
            return;

        // send the previous helper away
        ObjectGuid oldHelper;
        {
            std::lock_guard<std::mutex> lock(HelperLock);
            auto itr = HelperByPlayer.find(player->GetGUID());
            if (itr != HelperByPlayer.end())
                oldHelper = itr->second;
        }
        if (!oldHelper.IsEmpty())
            if (Creature* old = ObjectAccessor::GetCreature(*player, oldHelper))
                old->DespawnOrUnsummon();

        // on the player, seen only by them, following them
        TempSummon* helper = player->SummonCreature(NPC_MYSTIC_TOME_BANKER, player->GetPosition(), TEMPSUMMON_TIMED_DESPAWN, HELPER_DURATION, 0, 0, player->GetGUID());
        if (!helper)
        {
            TC_LOG_ERROR("scripts", "[MysticTome] Could not summon creature {} for {}. Check DBErrors.log for entry {}.", NPC_MYSTIC_TOME_BANKER, player->GetName(), NPC_MYSTIC_TOME_BANKER);
            return;
        }

        helper->GetMotionMaster()->MoveFollow(player, 0.0f);

        {
            std::lock_guard<std::mutex> lock(HelperLock);
            HelperByPlayer[player->GetGUID()] = helper->GetGUID();
        }

        // open the bank a moment later, once the client has the helper (it ignores an interaction with a unit it doesn't know yet)
        ObjectGuid playerGuid = player->GetGUID();
        helper->m_Events.AddEventAtOffset([helper, playerGuid]()
        {
            if (Player* owner = ObjectAccessor::GetPlayer(*helper, playerGuid))
                owner->GetSession()->SendShowBank(helper->GetGUID(), PlayerInteractionType::Banker);
        }, HELPER_OPEN_DELAY);
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_metro_mystic_tome::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

class mod_mystic_tome_player : public PlayerScript
{
public:
    mod_mystic_tome_player() : PlayerScript("mod_mystic_tome_player") { }

    void OnLogout(Player* player) override
    {
        std::lock_guard<std::mutex> lock(HelperLock);
        HelperByPlayer.erase(player->GetGUID());
    }
};

void AddSC_mod_mystic_tome()
{
    RegisterSpellScript(spell_metro_mystic_tome);
    new mod_mystic_tome_player();

    TC_LOG_INFO("server.loading", "[MysticTome] Loaded for spell 1422002 (helper creature {}).", NPC_MYSTIC_TOME_BANKER);
}
