/*
 * mod-eternal-belt-buckle for ForeverCore (TrinityCore).
 *
 * Eternal Belt Buckle (item 990102) casts spell 1420201 on a piece of gear and adds one prismatic socket.
 *
 * - The spell keeps SPELL_EFFECT_ENCHANT_ITEM_PRISMATIC (156) with enchant 8902, so the core still does the target checks:
 *   armor only (no weapons), the SpellEquippedItems slot list (no trinkets, relics, shirts or tabards), and "max sockets"
 *   when the item already has 3 sockets.
 * - The default effect (enchant 8902 in enchant slot 6) is prevented: the WoW Forever client does not draw socket
 *   enchantments. Instead the item gets bonus list 60010 (ItemBonus type 6: 1 prismatic socket), the way retail adds
 *   sockets today. The client draws it and Blizzard's socketing window uses it.
 * - One buckle per item: an item that already has bonus list 60010 is refused with "max sockets".
 * - The bonus list is saved with the item (item_instance.bonusListIDs) and survives relogs.
 */

#include "Item.h"
#include "Log.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "SpellScript.h"

namespace
{
    constexpr int32 BUCKLE_BONUS_LIST_ID = 60010;

    bool HasBuckleSocket(Item const* item)
    {
        for (int32 bonusListId : item->GetBonusListIDs())
            if (bonusListId == BUCKLE_BONUS_LIST_ID)
                return true;

        return false;
    }
}

// 1420201 - Eternal Belt Buckle
class spell_eternal_belt_buckle : public SpellScript
{
    SpellCastResult CheckCast()
    {
        Item* target = GetExplTargetItem();
        if (!target)
            return SPELL_FAILED_ITEM_NOT_FOUND;

        // One buckle per item.
        if (HasBuckleSocket(target))
            return SPELL_FAILED_MAX_SOCKETS;

        return SPELL_CAST_OK;
    }

    void HandleAddSocket(SpellEffIndex effIndex)
    {
        // Never put enchant 8902 in enchant slot 6: the client does not draw it.
        PreventHitDefaultEffect(effIndex);

        Item* item = GetHitItem();
        if (!item)
            return;

        Player* owner = item->GetOwner();
        if (!owner)
            return;

        if (HasBuckleSocket(item))
            return;

        // An equipped item's stats and enchantments are taken off and put back around the change, so socket bonuses and
        // meta gems are counted again with the new socket.
        bool const equipped = item->IsEquipped();
        uint8 const slot = item->GetSlot();

        if (equipped)
            owner->_ApplyItemMods(item, slot, false);

        item->AddBonuses(BUCKLE_BONUS_LIST_ID);

        if (equipped)
            owner->_ApplyItemMods(item, slot, true);

        item->SetState(ITEM_CHANGED, owner);
        owner->RemoveTradeableItem(item);
        item->ClearSoulboundTradeable(owner);

        TC_LOG_INFO("scripts", "[EternalBeltBuckle] {} added a prismatic socket to {} (entry {}).",
            owner->GetName(), item->GetGUID().ToString(), item->GetEntry());
    }

    void Register() override
    {
        OnCheckCast += SpellCheckCastFn(spell_eternal_belt_buckle::CheckCast);
        OnEffectHitTarget += SpellEffectFn(spell_eternal_belt_buckle::HandleAddSocket, EFFECT_0, SPELL_EFFECT_ENCHANT_ITEM_PRISMATIC);
    }
};

void AddSC_mod_eternal_belt_buckle()
{
    RegisterSpellScript(spell_eternal_belt_buckle);

    TC_LOG_INFO("server.loading", "[EternalBeltBuckle] Loaded for item 990102, spell 1420201 and bonus list 60010.");
}
