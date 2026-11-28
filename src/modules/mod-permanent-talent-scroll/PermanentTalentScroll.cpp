/*
 * mod-permanent-talent-scroll for ForeverCore (TrinityCore).
 * Port of Metro's AzerothCore lua_scripts/permanent_talent_scroll.lua: same item, same spell, same rules, same messages.
 *
 * - Scroll of Ancient Portents (item 64005) casts Talent (spell 81012, 3 sec cast).
 * - When the cast finishes, the caster gains 1 permanent talent point, up to 255 in total.
 * - Only a cast from item 64005 grants the point; spell 81012 cast any other way does nothing.
 * - At 255 the cast is refused, so the scroll is not used up.
 *
 * Storage: AzerothCore kept the count in characters.extraBonusTalentCount. ForeverCore's talent points are trait currency
 * 3820, which the server and the client both add up from TraitCurrencySource rows. Rows 991001-991255 each give 1 point
 * for one hidden quest (991001-991255), so each scroll marks the next of those quests rewarded. That is saved per
 * character (character_queststatus_rewarded), survives talent resets, and the client sees it through the quest's
 * completed bit (QuestV2), so the new point shows up and is spendable at once.
 */

#include "Chat.h"
#include "Item.h"
#include "Log.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "SpellScript.h"
#include "WorldSession.h"

namespace
{
    constexpr uint32 ITEM_ID = 64005;
    constexpr uint32 POINTS_PER_SCROLL = 1;
    constexpr uint32 MAX_BONUS_POINTS = 255;

    // Hidden quests 991001-991255: quest 991000 + n is the n-th bonus point.
    constexpr uint32 BONUS_QUEST_FIRST = 991001;
    constexpr uint32 BONUS_QUEST_LAST = BONUS_QUEST_FIRST + MAX_BONUS_POINTS - 1;

    uint32 GetBonusTalentCount(Player const* player)
    {
        uint32 count = 0;
        for (uint32 questId = BONUS_QUEST_FIRST; questId <= BONUS_QUEST_LAST; ++questId)
            if (player->IsQuestRewarded(questId))
                ++count;

        return count;
    }

    uint32 GetNextBonusQuest(Player const* player)
    {
        for (uint32 questId = BONUS_QUEST_FIRST; questId <= BONUS_QUEST_LAST; ++questId)
            if (!player->IsQuestRewarded(questId))
                return questId;

        return 0;
    }
}

// 81012 - Talent
class spell_permanent_talent_scroll : public SpellScript
{
    // Set when the cast starts from item 64005 (the Lua's pendingUses token).
    bool _fromScroll = false;

    SpellCastResult CheckCast()
    {
        Player* player = GetCaster()->ToPlayer();
        if (!player)
            return SPELL_CAST_OK;

        Item* castItem = GetCastItem();
        _fromScroll = castItem && castItem->GetEntry() == ITEM_ID;
        if (!_fromScroll)
            return SPELL_CAST_OK;

        if (GetBonusTalentCount(player) + POINTS_PER_SCROLL > MAX_BONUS_POINTS)
        {
            _fromScroll = false;
            player->GetSession()->SendNotification("You cannot gain any more permanent talent points.");

            // Prevent both the cast and item consumption.
            return SPELL_FAILED_DONT_REPORT;
        }

        return SPELL_CAST_OK;
    }

    void HandleDummy(SpellEffIndex /*effIndex*/)
    {
        // Prevent spell 81012 from granting a point when invoked by anything other than item 64005.
        if (!_fromScroll)
            return;

        _fromScroll = false;

        Player* player = GetCaster()->ToPlayer();
        if (!player)
            return;

        // Recheck after the cast in case another system changed the player's bonus points during the three-second cast.
        uint32 const currentBonus = GetBonusTalentCount(player);
        uint32 const questId = GetNextBonusQuest(player);
        if (currentBonus + POINTS_PER_SCROLL > MAX_BONUS_POINTS || !questId)
        {
            // The core has already consumed the scroll at this stage, so return it to the player.
            player->AddItem(ITEM_ID, 1);
            player->SaveToDB();

            player->GetSession()->SendNotification("You cannot gain any more permanent talent points.");
            return;
        }

        // Permanent value: the hidden quest is saved in character_queststatus_rewarded, and its TraitCurrencySource row
        // makes the new point spendable at once in every talent loadout.
        player->SetRewardedQuest(questId);

        // Saves the permanent bonus and the consumed item together.
        player->SaveToDB();

        uint32 const newBonus = currentBonus + POINTS_PER_SCROLL;

        ChatHandler(player->GetSession()).SendSysMessage("You have gained 1 permanent talent point.");

        TC_LOG_INFO("scripts", "[PermanentTalentScroll] {} gained 1 permanent talent point. Bonus total: {}", player->GetName(), newBonus);
    }

    void Register() override
    {
        OnCheckCast += SpellCheckCastFn(spell_permanent_talent_scroll::CheckCast);
        OnEffectHitTarget += SpellEffectFn(spell_permanent_talent_scroll::HandleDummy, EFFECT_0, SPELL_EFFECT_DUMMY);
    }
};

void AddSC_mod_permanent_talent_scroll()
{
    RegisterSpellScript(spell_permanent_talent_scroll);

    TC_LOG_INFO("server.loading", "[PermanentTalentScroll] Loaded for item 64005 and spell 81012.");
}
