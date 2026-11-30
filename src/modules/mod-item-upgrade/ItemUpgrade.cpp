/*
 * mod-item-upgrade for ForeverCore (TrinityCore).
 *
 * Stones of Empowerment cast an Empower Item spell on a piece of gear and add a flat number of item levels, up to
 * ItemUpgrade.MaxItemLevel (default and hard limit 300). Each stone has its own spell, and the item levels it adds are that
 * spell's effect base points, so a new stone tier is only hotfix data (a spell, an item) plus a spell_script_names row:
 *   990103 Stone of Empowerment           spell 1420202   +2
 *   990104 Greater Stone of Empowerment   spell 1420203   +5
 *   990105 Superior Stone of Empowerment  spell 1420204   +10
 *   990106 Major Stone of Empowerment     spell 1420205   +15
 *   990107 Grand Stone of Empowerment     spell 1420206   +25
 *
 * Why 300: the client's stat table (RandPropPoints) ends at item level 300. Its weapon damage tables (ItemDamageOneHand,
 * ItemDamageTwoHand and the caster versions), armor tables (ItemArmorQuality, ItemArmorTotal, ItemArmorShield) and
 * DurabilityCosts stop at 100 in the client; sql/custom/hotfixes/2026_11_29_96_hotfixes_metro_item_level_tables_to_300.sql
 * adds their rows 101-300. Without that file a weapon above 100 crashes the server (ItemTemplate::GetTableDPS asserts the row
 * exists) and armor above 100 becomes 0.
 * A spell with base points 0 uses ItemUpgrade.ItemLevelPerStone (default 5).
 *
 * - The upgrade is one item bonus list per item: 61000 + N gives +N item levels (61001-61290, ItemBonus type 1).
 *   Each stone swaps the item's current list for the next one, so an item never carries more than one upgrade list.
 * - In the WoW Forever client stats are StatPercentEditor x RandPropPoints[item level], and armor and weapon damage come from
 *   item level tables too, so a higher item level raises everything on the item, on the tooltip and on the character sheet.
 * - Every other bonus list on the item (Forever's random suffixes, the Eternal Belt Buckle socket 60010, ...) is kept.
 *   Enchantments, gems and random enchants are not touched.
 * - Gear only: weapons and armor that can be equipped, except shirts and tabards (no stats).
 * - The spell keeps SPELL_EFFECT_ENCHANT_ITEM_PRISMATIC (156) only for its item targeting; its default effect is prevented.
 * - The bonus lists are saved with the item (item_instance.bonusListIDs) and survive relogs.
 */

#include "Chat.h"
#include "Config.h"
#include "Item.h"
#include "ItemTemplate.h"
#include "Log.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "SpellInfo.h"
#include "SpellScript.h"
#include "WorldSession.h"
#include <algorithm>
#include <cmath>
#include <vector>

namespace
{
    constexpr int32 UPGRADE_BONUS_LIST_BASE = 61000;   // 61000 + N = +N item levels
    constexpr int32 UPGRADE_BONUS_LIST_MAX_DELTA = 290; // lists 61001-61290 exist in the hotfix file
    constexpr int32 CLIENT_MAX_ITEM_LEVEL = 300;        // last RandPropPoints row; damage/armor/durability rows 101-300 come from hotfix file 96

    // Item levels one cast adds: the spell's effect 0 base points, or the config value when they are 0.
    int32 GetItemLevelPerStone(SpellInfo const* spellInfo)
    {
        int32 const basePoints = int32(std::lround(spellInfo->GetEffect(EFFECT_0).BasePoints));
        if (basePoints > 0)
            return basePoints;

        return std::max(1, sConfigMgr->GetIntDefault("ItemUpgrade.ItemLevelPerStone", 5));
    }

    int32 GetMaxItemLevel()
    {
        return std::clamp(sConfigMgr->GetIntDefault("ItemUpgrade.MaxItemLevel", CLIENT_MAX_ITEM_LEVEL), 1, CLIENT_MAX_ITEM_LEVEL);
    }

    bool IsUpgradeBonusList(int32 bonusListId)
    {
        return bonusListId > UPGRADE_BONUS_LIST_BASE && bonusListId <= UPGRADE_BONUS_LIST_BASE + UPGRADE_BONUS_LIST_MAX_DELTA;
    }

    // Item levels already added by this module (0 when the item was never empowered).
    int32 GetCurrentUpgradeDelta(Item const* item)
    {
        for (int32 bonusListId : item->GetBonusListIDs())
            if (IsUpgradeBonusList(bonusListId))
                return bonusListId - UPGRADE_BONUS_LIST_BASE;

        return 0;
    }

    bool IsUpgradeableGear(Item const* item)
    {
        ItemTemplate const* proto = item->GetTemplate();
        if (proto->GetClass() != ITEM_CLASS_WEAPON && proto->GetClass() != ITEM_CLASS_ARMOR)
            return false;

        switch (proto->GetInventoryType())
        {
            case INVTYPE_NON_EQUIP:
            case INVTYPE_BODY:      // shirt
            case INVTYPE_TABARD:
                return false;
            default:
                return true;
        }
    }

    // Item levels the next stone adds: the full step, or what is left below the cap. 0 = the item is at the cap.
    int32 GetNextStep(Item const* item, Player const* owner, SpellInfo const* spellInfo)
    {
        int32 const currentDelta = GetCurrentUpgradeDelta(item);
        int32 const currentItemLevel = int32(item->GetItemLevel(owner));
        int32 step = GetItemLevelPerStone(spellInfo);
        step = std::min(step, GetMaxItemLevel() - currentItemLevel);
        step = std::min(step, UPGRADE_BONUS_LIST_MAX_DELTA - currentDelta);
        return std::max(step, 0);
    }
}

// 1420202-1420206 - Empower Item (one spell per stone tier)
class spell_item_upgrade_empower : public SpellScript
{
    SpellCastResult CheckCast()
    {
        Item* target = GetExplTargetItem();
        if (!target)
            return SPELL_FAILED_ITEM_NOT_FOUND;

        Player* owner = target->GetOwner();
        if (!owner)
            return SPELL_FAILED_ITEM_NOT_FOUND;

        if (!IsUpgradeableGear(target))
            return SPELL_FAILED_BAD_TARGETS;

        if (!GetNextStep(target, owner, GetSpellInfo()))
        {
            if (Player* caster = GetCaster()->ToPlayer())
                caster->GetSession()->SendNotification("This item cannot be empowered any further.");

            // Refused without using the stone.
            return SPELL_FAILED_DONT_REPORT;
        }

        return SPELL_CAST_OK;
    }

    void HandleEmpower(SpellEffIndex effIndex)
    {
        // The effect is only used for its item targeting.
        PreventHitDefaultEffect(effIndex);

        Item* item = GetHitItem();
        if (!item)
            return;

        Player* owner = item->GetOwner();
        if (!owner || !IsUpgradeableGear(item))
            return;

        int32 const step = GetNextStep(item, owner, GetSpellInfo());
        if (!step)
            return;

        int32 const oldDelta = GetCurrentUpgradeDelta(item);
        int32 const newDelta = oldDelta + step;
        uint32 const oldItemLevel = item->GetItemLevel(owner);

        // Every bonus list except the old upgrade list, plus the new one.
        std::vector<int32> bonusListIds;
        for (int32 bonusListId : item->GetBonusListIDs())
            if (!IsUpgradeBonusList(bonusListId))
                bonusListIds.push_back(bonusListId);
        bonusListIds.push_back(UPGRADE_BONUS_LIST_BASE + newDelta);

        // An equipped item's stats come off and go back on around the change.
        bool const equipped = item->IsEquipped();
        uint8 const slot = item->GetSlot();

        if (equipped)
            owner->_ApplyItemMods(item, slot, false);

        // ClearBonuses resets the item to its template before the lists are added again; SetBonuses alone would add them on
        // top of the bonuses the item already has.
        item->ClearBonuses();
        item->SetBonuses(std::move(bonusListIds));

        if (equipped)
            owner->_ApplyItemMods(item, slot, true);

        item->SetState(ITEM_CHANGED, owner);
        owner->RemoveTradeableItem(item);
        item->ClearSoulboundTradeable(owner);

        uint32 const newItemLevel = item->GetItemLevel(owner);
        std::string const name = item->GetTemplate()->GetName(owner->GetSession()->GetSessionDbcLocale());
        ChatHandler(owner->GetSession()).PSendSysMessage("|cff1eff00%s|r empowered: item level %u -> %u (+%d total).",
            name.c_str(), oldItemLevel, newItemLevel, newDelta);

        TC_LOG_INFO("scripts", "[ItemUpgrade] {} empowered {} (entry {}): item level {} -> {}, upgrade +{}.",
            owner->GetName(), item->GetGUID().ToString(), item->GetEntry(), oldItemLevel, newItemLevel, newDelta);
    }

    void Register() override
    {
        OnCheckCast += SpellCheckCastFn(spell_item_upgrade_empower::CheckCast);
        OnEffectHitTarget += SpellEffectFn(spell_item_upgrade_empower::HandleEmpower, EFFECT_0, SPELL_EFFECT_ENCHANT_ITEM_PRISMATIC);
    }
};

void AddSC_mod_item_upgrade()
{
    RegisterSpellScript(spell_item_upgrade_empower);

    TC_LOG_INFO("server.loading", "[ItemUpgrade] Loaded for stones 990103-990107, spells 1420202-1420206 and bonus lists 61001-61290.");
}
