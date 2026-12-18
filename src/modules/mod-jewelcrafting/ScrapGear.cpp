/*
 * mod-jewelcrafting for ForeverCore (TrinityCore): Jewelcrafting's systems that are not plain recipes.
 *
 * Scrap Gear (spell 1420207) breaks a weapon or piece of armor into glass, picked by the item's quality (Dec 2026):
 *   - Uncommon (green): Murky Glass (990173) at a chance set by the item's own item level, otherwise 1-3 Shards of Glass
 *     (990108) instead: item level 1-15 20%, 16-30 35%, 31-45 50%, 46-55 65%, 56+ 80%.
 *   - Rare (blue): Brilliant Glass (990109), always.
 *   - Epic or better: Radiant Glass (990174), always.
 *   Each glass opens into 1-3 Shards of Glass plus one Stone of Empowerment from its own loot table
 *   (world file 2026_12_08_10_world_metro_scrap_glass_tiers.sql).
 * - An item with an area effect (Ancient Orbs, AncientOrbs.cpp) also gives that orb's design, unless the player already knows
 *   the orb or has its design in the bags or bank.
 * - An item with an on-use effect that has an Ancient Charm (AncientCharms.cpp) also gives that charm, unless the player
 *   already has it in the bags or bank.
 * - An item whose effect is a shield enchant (ShieldEnchants.cpp) also gives that Enchanting formula, unless the player
 *   already knows it or has the formula in the bags or bank. One item can give several designs and formulas.
 *
 * - Which items: the same as Disenchanting. Weapons and armor of uncommon quality or better that the core's disenchant rules
 *   accept (Item::GetBaseDisenchantLoot: not conjured, not "no disenchant", not quest bound, not zone or map bound, does not
 *   stack, has a sell price, and the client's ItemDisenchantLoot table has a row for its class, quality and item level).
 *   The item level checked is the item's own (template) item level, so Stones of Empowerment never change what can be scrapped.
 * - Skill: like Disenchanting, Jewelcrafting (skill line 2933) must be at least the row's SkillRequired. Each scrap can raise
 *   Jewelcrafting: orange below required + 25, yellow to + 50, green to + 100, grey after (the classic gathering ranks).
 * - Only items in the backpack or bags: not equipped, not in the bank, not in a trade window.
 * - Socketed gems come back to the bags with their own bonus lists. Enchantments are lost, as with Disenchanting.
 *   The Eternal Belt Buckle socket (bonus list 60010) is lost with the item; the buckle is not refunded.
 * - An item empowered with Stones of Empowerment (mod-item-upgrade, bonus list 61000 + N = +N item levels) refunds a random
 *   50-100% of those N item levels, rounded to the nearest whole level, paid in the fewest stones that add up to exactly that
 *   amount (+25, +15, +10, +5, +2). Every amount from 2 up can be paid exactly; only 1 and 3 cannot. Those become 2 and 4,
 *   or 0 and 2 when rounding up would refund more than was invested.
 * - Anything that does not fit in the bags is mailed to the player.
 * - The spell keeps SPELL_EFFECT_ENCHANT_ITEM_PRISMATIC (156) with misc value 0 only for its item targeting, like the Eternal
 *   Belt Buckle and the Stones of Empowerment; its default effect is prevented.
 */

#include "Chat.h"
#include "DatabaseEnv.h"
#include "Item.h"
#include "ItemTemplate.h"
#include "Log.h"
#include "Mail.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "Random.h"
#include "ScriptMgr.h"
#include "SpellInfo.h"
#include "SpellScript.h"
#include "World.h"
#include "WorldSession.h"
#include <array>
#include <cmath>
#include <string>
#include <vector>

void GetAncientOrbDesignsForScrap(Player const* player, uint32 itemEntry, std::vector<std::pair<uint32, std::string>>& designs); // AncientOrbs.cpp
void GetShieldEnchantFormulasForScrap(Player const* player, uint32 itemEntry, std::vector<std::pair<uint32, std::string>>& formulas); // ShieldEnchants.cpp
uint32 GetAncientCharmForScrap(Player const* player, uint32 itemEntry, std::string* charmName); // AncientCharms.cpp

namespace
{
    constexpr uint32 SKILL_JEWELCRAFTING_FOREVER = 2933;   // the client's prototype Jewelcrafting (parent line)
    constexpr uint32 ITEM_BRILLIANT_GLASS = 990109;        // from rare (blue) items
    constexpr uint32 ITEM_MURKY_GLASS = 990173;            // from uncommon (green) items, by chance
    constexpr uint32 ITEM_RADIANT_GLASS = 990174;          // from epic or better items
    constexpr uint32 ITEM_SHARD_OF_GLASS = 990108;         // a green item that misses Murky Glass gives 1-3 of these
    constexpr uint32 FAILED_SHARDS_MIN = 1;
    constexpr uint32 FAILED_SHARDS_MAX = 3;

    constexpr int32 UPGRADE_BONUS_LIST_BASE = 61000;       // mod-item-upgrade: 61000 + N = +N item levels
    constexpr int32 UPGRADE_BONUS_LIST_MAX_DELTA = 290;

    constexpr uint32 REFUND_MIN_PERCENT = 50;
    constexpr uint32 REFUND_MAX_PERCENT = 100;

    // Stones of Empowerment, biggest first: item, item levels.
    struct StoneTier
    {
        uint32 ItemId;
        int32 ItemLevels;
    };

    constexpr std::array<StoneTier, 5> STONES =
    { {
        { 990107, 25 },  // Grand Stone of Empowerment
        { 990106, 15 },  // Major Stone of Empowerment
        { 990105, 10 },  // Superior Stone of Empowerment
        { 990104, 5 },   // Greater Stone of Empowerment
        { 990103, 2 },   // Stone of Empowerment
    } };

    // Classic gathering ranks above the required skill (Player::UpdateGatherSkill).
    constexpr uint32 SKILLUP_YELLOW = 25;
    constexpr uint32 SKILLUP_GREEN = 50;
    constexpr uint32 SKILLUP_GREY = 100;

    // Chance (percent) that a green item gives Murky Glass, by the item's own (template) item level.
    uint32 GetMurkyGlassChance(uint32 itemLevel)
    {
        if (itemLevel <= 15)
            return 20;
        if (itemLevel <= 30)
            return 35;
        if (itemLevel <= 45)
            return 50;
        if (itemLevel <= 55)
            return 65;
        return 80;
    }

    struct ItemToGive
    {
        uint32 ItemId = 0;
        uint32 Count = 0;
        ItemContext Context = ItemContext::NONE;
        std::vector<int32> BonusListIDs;
    };

    bool IsUpgradeBonusList(int32 bonusListId)
    {
        return bonusListId > UPGRADE_BONUS_LIST_BASE && bonusListId <= UPGRADE_BONUS_LIST_BASE + UPGRADE_BONUS_LIST_MAX_DELTA;
    }

    int32 GetUpgradeDelta(Item const* item)
    {
        for (int32 bonusListId : item->GetBonusListIDs())
            if (IsUpgradeBonusList(bonusListId))
                return bonusListId - UPGRADE_BONUS_LIST_BASE;

        return 0;
    }

    // Jewelcrafting needed to scrap the item, or nothing when Disenchanting would refuse it.
    Optional<uint32> GetScrapSkillRequired(Item const* item)
    {
        ItemTemplate const* proto = item->GetTemplate();
        if (proto->GetClass() != ITEM_CLASS_WEAPON && proto->GetClass() != ITEM_CLASS_ARMOR)
            return {};

        if (item->GetQuality() < ITEM_QUALITY_UNCOMMON)
            return {};

        if (ItemDisenchantLootEntry const* disenchantLoot = Item::GetBaseDisenchantLoot(proto, item->GetQuality(), proto->GetBaseItemLevel()))
            return uint32(disenchantLoot->SkillRequired);

        // an item with a disenchant loot entry of its own needs no skill (as Item::GetDisenchantSkillRequired)
        if (Item::HasOwnDisenchantLoot(proto))
            return 0u;

        return {};
    }

    // Fewest stones whose item levels add up to exactly `amount`. Empty when no mix of stones makes it (1 and 3).
    std::vector<uint32> GetStoneCounts(int32 amount)
    {
        std::vector<int32> best(amount + 1, -1);   // fewest stones for each total, -1 = cannot be made
        std::vector<int32> lastStone(amount + 1, -1);
        best[0] = 0;
        for (int32 total = 1; total <= amount; ++total)
        {
            for (size_t i = 0; i < STONES.size(); ++i)
            {
                int32 const rest = total - STONES[i].ItemLevels;
                if (rest < 0 || best[rest] < 0)
                    continue;

                if (best[total] < 0 || best[rest] + 1 < best[total])
                {
                    best[total] = best[rest] + 1;
                    lastStone[total] = int32(i);
                }
            }
        }

        std::vector<uint32> counts(STONES.size(), 0);
        if (best[amount] < 0)
            return {};

        for (int32 total = amount; total > 0; total -= STONES[lastStone[total]].ItemLevels)
            ++counts[lastStone[total]];

        return counts;
    }

    // Item levels refunded for `invested` item levels at `percent`, moved to an amount the stones can pay exactly.
    int32 GetRefundItemLevels(int32 invested, uint32 percent)
    {
        int32 refund = int32(std::lround(invested * double(percent) / 100.0));
        if (refund == 1 || refund == 3)
            refund = (refund + 1 <= invested) ? refund + 1 : refund - 1;

        return std::max(refund, 0);
    }

    // Most different stone kinds any roll can give for `invested` item levels (for the bag space check).
    uint32 GetMostStoneKinds(int32 invested)
    {
        uint32 most = 0;
        for (uint32 percent = REFUND_MIN_PERCENT; percent <= REFUND_MAX_PERCENT; ++percent)
        {
            int32 const refund = GetRefundItemLevels(invested, percent);
            if (!refund)
                continue;

            uint32 kinds = 0;
            for (uint32 count : GetStoneCounts(refund))
                if (count)
                    ++kinds;

            most = std::max(most, kinds);
        }

        return most;
    }

    uint32 GetSocketedGemCount(Item const* item)
    {
        uint32 count = 0;
        for (uint16 slot = 0; slot < MAX_GEM_SOCKETS; ++slot)
            if (UF::SocketedGem const* gem = item->GetGem(slot))
                if (gem->ItemID)
                    ++count;

        return count;
    }

    int SkillGainChanceForScrap(uint32 skillValue, uint32 required)
    {
        if (skillValue >= required + SKILLUP_GREY)
            return sWorld->getIntConfig(CONFIG_SKILL_CHANCE_GREY) * 10;
        if (skillValue >= required + SKILLUP_GREEN)
            return sWorld->getIntConfig(CONFIG_SKILL_CHANCE_GREEN) * 10;
        if (skillValue >= required + SKILLUP_YELLOW)
            return sWorld->getIntConfig(CONFIG_SKILL_CHANCE_YELLOW) * 10;
        return sWorld->getIntConfig(CONFIG_SKILL_CHANCE_ORANGE) * 10;
    }

    // Puts the items in the bags; whatever does not fit is mailed.
    void GiveItems(Player* player, std::vector<ItemToGive> const& items)
    {
        std::vector<Item*> toMail;
        for (ItemToGive const& give : items)
        {
            uint32 left = give.Count;
            while (left)
            {
                uint32 noSpaceCount = 0;
                ItemPosCountVec dest;
                InventoryResult msg = player->CanStoreNewItem(NULL_BAG, NULL_SLOT, dest, give.ItemId, left, &noSpaceCount);
                uint32 const stored = left - noSpaceCount;
                if (msg == EQUIP_ERR_OK || (stored && !dest.empty()))
                {
                    if (Item* newItem = player->StoreNewItem(dest, give.ItemId, true, 0, GuidSet(), give.Context,
                        give.BonusListIDs.empty() ? nullptr : &give.BonusListIDs))
                        player->SendNewItem(newItem, stored, true, false);
                    left -= stored;
                    continue;
                }

                // no room: mail the rest, one item (or stack) per mail item
                ItemTemplate const* proto = sObjectMgr->GetItemTemplate(give.ItemId);
                uint32 const stackSize = proto ? std::max<uint32>(1, proto->GetMaxStackSize()) : 1;
                while (left)
                {
                    uint32 const count = std::min(left, stackSize);
                    if (Item* mailItem = Item::CreateItem(give.ItemId, count, give.Context, player))
                    {
                        if (!give.BonusListIDs.empty())
                            mailItem->SetBonuses(give.BonusListIDs);
                        toMail.push_back(mailItem);
                    }
                    left -= count;
                }
            }
        }

        if (toMail.empty())
            return;

        CharacterDatabaseTransaction trans = CharacterDatabase.BeginTransaction();
        // a mail holds at most MAX_MAIL_ITEMS items
        for (size_t first = 0; first < toMail.size(); first += MAX_MAIL_ITEMS)
        {
            MailDraft draft("Scrapped gear", "Your bags were full, so these were sent by mail.");
            for (size_t i = first; i < toMail.size() && i < first + MAX_MAIL_ITEMS; ++i)
            {
                toMail[i]->SaveToDB(trans);
                draft.AddItem(toMail[i]);
            }
            draft.SendMailTo(trans, MailReceiver(player), MailSender(MAIL_NORMAL, 0, MAIL_STATIONERY_GM), MAIL_CHECK_MASK_COPIED);
        }
        CharacterDatabase.CommitTransaction(trans);

        ChatHandler(player->GetSession()).PSendSysMessage("Your bags were full: %u item(s) were sent to your mailbox.", uint32(toMail.size()));
    }
}

// 1420207 - Scrap Gear
class spell_jewelcrafting_scrap_gear : public SpellScript
{
    SpellCastResult CheckCast()
    {
        Player* player = GetCaster()->ToPlayer();
        if (!player)
            return SPELL_FAILED_DONT_REPORT;

        Item* target = GetExplTargetItem();
        if (!target)
            return SPELL_FAILED_ITEM_NOT_FOUND;

        // only the caster's own items, in the backpack or a bag (not equipped, not the bank, not a trade window)
        if (target->GetOwnerGUID() != player->GetGUID() || !Player::IsInventoryPos(target->GetPos()))
            return SPELL_FAILED_CANT_BE_SALVAGED;

        // the loot window of a disenchant or prospect on this item is still open
        if (target->m_loot)
            return SPELL_FAILED_ALREADY_OPEN;

        Optional<uint32> skillRequired = GetScrapSkillRequired(target);
        if (!skillRequired)
            return SPELL_FAILED_CANT_BE_SALVAGED;

        if (*skillRequired > player->GetSkillValue(SKILL_JEWELCRAFTING_FOREVER))
        {
            player->GetSession()->SendNotification("Requires Jewelcrafting (%u).", *skillRequired);
            return SPELL_FAILED_DONT_REPORT;
        }

        // room for the glass, the gems, the stones, the designs and formulas, and an Ancient Charm; the scrapped item's own slot is freed
        std::vector<std::pair<uint32, std::string>> discoveries;
        GetAncientOrbDesignsForScrap(player, target->GetEntry(), discoveries);
        GetShieldEnchantFormulasForScrap(player, target->GetEntry(), discoveries);
        uint32 const designSlots = uint32(discoveries.size());
        uint32 const charmSlots = GetAncientCharmForScrap(player, target->GetEntry(), nullptr) ? 1 : 0;
        uint32 const slotsNeeded = 1 + GetSocketedGemCount(target) + GetMostStoneKinds(GetUpgradeDelta(target)) + designSlots + charmSlots;
        if (slotsNeeded > player->GetFreeInventorySlotCount() + 1)
        {
            player->SendEquipError(EQUIP_ERR_INV_FULL, nullptr, nullptr, ITEM_BRILLIANT_GLASS);
            return SPELL_FAILED_DONT_REPORT;
        }

        return SPELL_CAST_OK;
    }

    void HandleScrap(SpellEffIndex effIndex)
    {
        // The effect is only used for its item targeting.
        PreventHitDefaultEffect(effIndex);

        Player* player = GetCaster()->ToPlayer();
        Item* item = GetHitItem();
        if (!player || !item || item->GetOwnerGUID() != player->GetGUID() || !Player::IsInventoryPos(item->GetPos()) || item->m_loot)
            return;

        Optional<uint32> skillRequired = GetScrapSkillRequired(item);
        if (!skillRequired)
            return;

        // everything that comes back is read before the item is destroyed
        std::vector<ItemToGive> rewards;

        // the glass, picked by quality; a green item that misses its Murky Glass roll gives 1-3 Shards of Glass instead
        ItemToGive glass;
        glass.Count = 1;
        std::string glassText;
        uint32 const quality = item->GetQuality();
        if (quality >= ITEM_QUALITY_EPIC)
        {
            glass.ItemId = ITEM_RADIANT_GLASS;
            glassText = "Radiant Glass";
        }
        else if (quality == ITEM_QUALITY_RARE)
        {
            glass.ItemId = ITEM_BRILLIANT_GLASS;
            glassText = "Brilliant Glass";
        }
        else
        {
            uint32 const baseItemLevel = item->GetTemplate()->GetBaseItemLevel();
            if (urand(1, 100) <= GetMurkyGlassChance(baseItemLevel))
            {
                glass.ItemId = ITEM_MURKY_GLASS;
                glassText = "Murky Glass";
            }
            else
            {
                glass.ItemId = ITEM_SHARD_OF_GLASS;
                glass.Count = urand(FAILED_SHARDS_MIN, FAILED_SHARDS_MAX);
                glassText = std::to_string(glass.Count) + " Shard(s) of Glass";
            }
        }
        rewards.push_back(glass);

        uint32 gemCount = 0;
        for (uint16 slot = 0; slot < MAX_GEM_SOCKETS; ++slot)
        {
            UF::SocketedGem const* gem = item->GetGem(slot);
            if (!gem || !gem->ItemID)
                continue;

            ItemToGive gemItem;
            int32 const gemItemId = gem->ItemID;
            gemItem.ItemId = uint32(gemItemId);
            gemItem.Count = 1;
            uint8 const gemContext = gem->Context;
            gemItem.Context = ItemContext(gemContext);
            for (uint16 bonusListId : gem->BonusListIDs)
                if (bonusListId)
                    gemItem.BonusListIDs.push_back(int32(bonusListId));
            rewards.push_back(gemItem);
            ++gemCount;
        }

        int32 const invested = GetUpgradeDelta(item);
        uint32 const percent = urand(REFUND_MIN_PERCENT, REFUND_MAX_PERCENT);
        int32 const refund = invested ? GetRefundItemLevels(invested, percent) : 0;
        uint32 stoneCount = 0;
        if (refund)
        {
            std::vector<uint32> counts = GetStoneCounts(refund);
            for (size_t i = 0; i < counts.size(); ++i)
            {
                if (!counts[i])
                    continue;

                ItemToGive stone;
                stone.ItemId = STONES[i].ItemId;
                stone.Count = counts[i];
                rewards.push_back(stone);
                stoneCount += counts[i];
            }
        }

        // Ancient Orb designs and shield enchant formulas the player has not learned yet
        std::vector<std::pair<uint32, std::string>> discoveries;
        GetAncientOrbDesignsForScrap(player, item->GetEntry(), discoveries);
        GetShieldEnchantFormulasForScrap(player, item->GetEntry(), discoveries);
        for (auto const& [discoveryItem, discoveryName] : discoveries)
        {
            ItemToGive designItem;
            designItem.ItemId = discoveryItem;
            designItem.Count = 1;
            rewards.push_back(designItem);
        }

        // an Ancient Charm, when the item has an on-use effect the player does not carry as a charm yet
        std::string charmName;
        if (uint32 const charm = GetAncientCharmForScrap(player, item->GetEntry(), &charmName))
        {
            ItemToGive charmItem;
            charmItem.ItemId = charm;
            charmItem.Count = 1;
            rewards.push_back(charmItem);
        }

        std::string const name = item->GetTemplate()->GetName(player->GetSession()->GetSessionDbcLocale());
        uint32 const entry = item->GetEntry();
        std::string const guid = item->GetGUID().ToString();

        // destroy first: its slot is then free for what comes back (as the core's Decipher spells do)
        player->DestroyItem(item->GetBagSlot(), item->GetSlot(), true);
        item = nullptr;

        GiveItems(player, rewards);

        // skill-up: orange / yellow / green / grey by the item's disenchant skill
        if (player->HasSkill(SKILL_JEWELCRAFTING_FOREVER))
        {
            uint32 const skillValue = player->GetPureSkillValue(SKILL_JEWELCRAFTING_FOREVER);
            player->UpdateSkillPro(SKILL_JEWELCRAFTING_FOREVER, SkillGainChanceForScrap(skillValue, *skillRequired),
                sWorld->getIntConfig(CONFIG_SKILL_GAIN_CRAFTING));
        }

        ChatHandler handler(player->GetSession());
        if (invested)
            handler.PSendSysMessage("|cff1eff00%s|r scrapped: %s, %u gem(s) returned, %u stone(s) refunded (+%d of +%d item levels, %u%% rolled).",
                name.c_str(), glassText.c_str(), gemCount, stoneCount, refund, invested, percent);
        else
            handler.PSendSysMessage("|cff1eff00%s|r scrapped: %s, %u gem(s) returned.", name.c_str(), glassText.c_str(), gemCount);

        for (auto const& [discoveryItem, discoveryName] : discoveries)
            handler.PSendSysMessage("|cffa335eeYou discovered %s!|r", discoveryName.c_str());

        if (!charmName.empty())
            handler.PSendSysMessage("|cffa335eeYou recovered %s!|r", charmName.c_str());

        TC_LOG_INFO("scripts", "[Jewelcrafting] {} scrapped {} (entry {}, quality {}): {}, {} gem(s), upgrade +{} -> refund +{} ({}%) in {} stone(s).",
            player->GetName(), guid, entry, quality, glassText, gemCount, invested, refund, percent, stoneCount);
    }

    void Register() override
    {
        OnCheckCast += SpellCheckCastFn(spell_jewelcrafting_scrap_gear::CheckCast);
        OnEffectHitTarget += SpellEffectFn(spell_jewelcrafting_scrap_gear::HandleScrap, EFFECT_0, SPELL_EFFECT_ENCHANT_ITEM_PRISMATIC);
    }
};

void AddSC_mod_jewelcrafting_gem_effects(); // GemEffects.cpp
void AddSC_mod_jewelcrafting_ancient_orbs(); // AncientOrbs.cpp
void AddSC_mod_jewelcrafting_ancient_charms(); // AncientCharms.cpp
void AddSC_mod_jewelcrafting_shield_enchants(); // ShieldEnchants.cpp
void AddSC_mod_jewelcrafting_creature_bonuses(); // CreatureTypeBonuses.cpp
void AddSC_mod_jewelcrafting_orb_procs(); // AncientOrbProcs.cpp
void AddSC_mod_jewelcrafting_charm_effects(); // CharmEffects.cpp

void AddSC_mod_jewelcrafting()
{
    RegisterSpellScript(spell_jewelcrafting_scrap_gear);
    AddSC_mod_jewelcrafting_gem_effects();
    AddSC_mod_jewelcrafting_ancient_orbs();
    AddSC_mod_jewelcrafting_ancient_charms();
    AddSC_mod_jewelcrafting_shield_enchants();
    AddSC_mod_jewelcrafting_creature_bonuses();
    AddSC_mod_jewelcrafting_orb_procs();
    AddSC_mod_jewelcrafting_charm_effects();

    TC_LOG_INFO("server.loading", "[Jewelcrafting] Loaded Scrap Gear (spell 1420207 -> Murky 990173 / Brilliant 990109 / Radiant 990174 Glass by quality, stone refunds, gems returned).");
}
