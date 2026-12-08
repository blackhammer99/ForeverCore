/*
 * mod-random-enchants for ForeverCore (TrinityCore).
 * Port of Metro's AzerothCore mod-random-enchants: same rules, same tables, same chances.
 *
 * - Rolls on looted items (loot window and auto-store), crafted items and quest reward items.
 *   Group rolls in this core end in the loot window, so they are covered by the loot hook.
 * - Weapons and armor of quality white to legendary; up to 3 enchants (70% / 65% / 60%, chained)
 *   in the three enchantment slots set by RandomEnchants.Slots (default 0,1,5 as on AzerothCore).
 * - Item level below 51: item_enchantment_random_early_pool. 51 and up: quality tier roll on
 *   item_enchantment_random_tiers.
 * - Reroll: Ancient Orb of Arcana (item 990172, Jewelcrafting recipe 1420305) casts spell 1420304 on a weapon or piece of
 *   armor: the three random enchant slots are wiped and rolled again exactly as on loot (same tables, same chances, so a
 *   reroll can also come up empty). The spell keeps SPELL_EFFECT_ENCHANT_ITEM_PRISMATIC (156) with misc value 0 only for its
 *   item targeting, like the Stones of Empowerment; its default effect is prevented. Bound through spell_script_names.
 *
 * Slots: 0 = permanent (Enchanting), 1 = temporary (oils, stones, poisons, imbues), 5 = socket bonus. Slots 8-12 are
 * unused by this core (random item stats are bonus lists here), are saved with the item, sent to the client and applied
 * like any other slot, so RandomEnchants.Slots = "8,9,10" keeps the random enchants clear of all of those.
 */

#include "Chat.h"
#include "Config.h"
#include "DB2Stores.h"
#include "DatabaseEnv.h"
#include "Item.h"
#include "ItemTemplate.h"
#include "Log.h"
#include "Player.h"
#include "Random.h"
#include "ScriptMgr.h"
#include "Spell.h"
#include "SpellScript.h"
#include "WorldSession.h"
#include <array>
#include <sstream>
#include <string>

namespace
{
    enum RandomEnchantQuality : uint32
    {
        RE_GREY = 0,
        RE_WHITE,
        RE_GREEN,
        RE_BLUE,
        RE_PURPLE,
        RE_ORANGE
    };

    constexpr std::array<EnchantmentSlot, 3> RE_DEFAULT_SLOTS =
    {
        EnchantmentSlot(0), // PERM_ENCHANTMENT_SLOT
        EnchantmentSlot(1), // TEMP_ENCHANTMENT_SLOT
        EnchantmentSlot(5)  // BONUS_ENCHANTMENT_SLOT
    };

    // RandomEnchants.Slots: three different enchantment slots, comma separated (default "0,1,5").
    // Gem socket slots 2-4 are not allowed. Anything invalid falls back to 0,1,5 with an error in the log.
    std::array<EnchantmentSlot, 3> GetEnchantSlots()
    {
        std::string const setting = sConfigMgr->GetStringDefault("RandomEnchants.Slots", "0,1,5");

        std::array<EnchantmentSlot, 3> slots = RE_DEFAULT_SLOTS;
        std::stringstream stream(setting);
        std::string token;
        uint32 count = 0;
        bool valid = true;
        while (std::getline(stream, token, ','))
        {
            uint32 value = 0;
            try
            {
                value = uint32(std::stoul(token));
            }
            catch (...)
            {
                valid = false;
                break;
            }

            if (count >= 3 || value >= MAX_ENCHANTMENT_SLOT || (value >= SOCK_ENCHANTMENT_SLOT && value <= SOCK_ENCHANTMENT_SLOT_3))
            {
                valid = false;
                break;
            }

            for (uint32 i = 0; i < count; ++i)
                if (slots[i] == EnchantmentSlot(value))
                    valid = false;

            slots[count++] = EnchantmentSlot(value);
        }

        if (!valid || count != 3)
        {
            TC_LOG_ERROR("scripts", "mod-random-enchants: RandomEnchants.Slots = \"{}\" is not three different slots (0-1, 5-12); using 0,1,5", setting);
            return RE_DEFAULT_SLOTS;
        }

        return slots;
    }

    bool IsEnabled()
    {
        return sConfigMgr->GetBoolDefault("RandomEnchants.Enable", true);
    }

    bool IsEligible(ItemTemplate const* proto)
    {
        if (!proto)
            return false;

        uint32 quality = proto->GetQuality();
        uint32 itemClass = proto->GetClass();

        // eliminates enchanting anything that isn't a recognized quality, and anything but weapons/armor
        if (quality > ITEM_QUALITY_LEGENDARY || quality < ITEM_QUALITY_NORMAL)
            return false;

        return itemClass == ITEM_CLASS_WEAPON || itemClass == ITEM_CLASS_ARMOR;
    }

    // Returns -1 when no enchantment was found (same sentinel as the AzerothCore module)
    int32 GetRandEnchantment(Item* item)
    {
        ItemTemplate const* proto = item->GetTemplate();
        uint32 itemClass = proto->GetClass();
        uint32 itemQuality = proto->GetQuality();
        uint32 subClass = proto->GetSubClass();
        std::string classQueryString;

        switch (itemClass)
        {
            case ITEM_CLASS_WEAPON:
                classQueryString = "WEAPON";
                break;
            case ITEM_CLASS_ARMOR:
                classQueryString = "ARMOR";
                break;
            default:
                return -1;
        }

        // Early gear uses the curated item-level pool. At 51+, use the quality/tier selector below.
        uint32 itemLevel = proto->GetBaseItemLevel();
        if (itemLevel < 51)
        {
            QueryResult earlyResult = WorldDatabase.PQuery(
                "SELECT `enchantID` FROM `item_enchantment_random_early_pool` "
                "WHERE `enabled`=1 AND `min_item_level`<={} AND `max_item_level`>={} "
                "AND (`class`='{}' OR `class`='ANY') "
                "AND (`exclusiveSubClass` IS NULL OR `exclusiveSubClass`={}) "
                "AND (`subclass_mask`=0 OR (`subclass_mask` & (1 << {}))<>0) "
                "ORDER BY RAND() LIMIT 1",
                itemLevel, itemLevel, classQueryString, subClass, subClass);

            if (!earlyResult)
                return -1;

            return int32(earlyResult->Fetch()[0].GetUInt32());
        }

        int32 rarityRoll = -1;
        switch (itemQuality)
        {
            case RE_GREY:
                rarityRoll = int32(rand_norm() * 25);
                break;
            case RE_WHITE:
                rarityRoll = int32(rand_norm() * 50);
                break;
            case RE_GREEN:
                rarityRoll = int32(45 + (rand_norm() * 20));
                break;
            case RE_BLUE:
                rarityRoll = int32(65 + (rand_norm() * 15));
                break;
            case RE_PURPLE:
                rarityRoll = int32(80 + (rand_norm() * 14));
                break;
            case RE_ORANGE:
                rarityRoll = 93;
                break;
            default:
                break;
        }

        if (rarityRoll < 0)
            return -1;

        uint8 tier;
        if (rarityRoll <= 44)
            tier = 1;
        else if (rarityRoll <= 64)
            tier = 2;
        else if (rarityRoll <= 79)
            tier = 3;
        else if (rarityRoll <= 92)
            tier = 4;
        else
            tier = 5;

        // Group both filters so class/ANY rows cannot bypass the selected tier.
        // NULL means unrestricted; numeric restrictions apply to the item's subclass.
        QueryResult result = WorldDatabase.PQuery(
            "SELECT `enchantID` FROM `item_enchantment_random_tiers` "
            "WHERE `tier`={} AND (`class`='{}' OR `class`='ANY') "
            "AND (`exclusiveSubClass` IS NULL OR `exclusiveSubClass`={}) "
            "ORDER BY RAND() LIMIT 1",
            tier, classQueryString, subClass);

        if (!result)
            return -1;

        return int32(result->Fetch()[0].GetUInt32());
    }

    void RollPossibleEnchant(Player* player, Item* item)
    {
        if (!IsEnabled() || !player || !item)
            return;

        // Allow bag items (owner exists). Still reject truly invalid/unowned items.
        if (!item->GetOwner() && !item->IsInWorld())
            return;

        ItemTemplate const* proto = item->GetTemplate();
        if (!IsEligible(proto))
            return;

        int32 slotRand[3] = { -1, -1, -1 };
        std::array<EnchantmentSlot, 3> const enchantSlots = GetEnchantSlots();

        float enchantChance1 = sConfigMgr->GetFloatDefault("RandomEnchants.EnchantChance1", 70.0f);
        float enchantChance2 = sConfigMgr->GetFloatDefault("RandomEnchants.EnchantChance2", 65.0f);
        float enchantChance3 = sConfigMgr->GetFloatDefault("RandomEnchants.EnchantChance3", 60.0f);

        if (rand_chance() < enchantChance1)
            slotRand[0] = GetRandEnchantment(item);
        if (slotRand[0] != -1 && rand_chance() < enchantChance2)
            slotRand[1] = GetRandEnchantment(item);
        if (slotRand[1] != -1 && rand_chance() < enchantChance3)
            slotRand[2] = GetRandEnchantment(item);

        for (uint8 i = 0; i < 3; ++i)
        {
            if (slotRand[i] == -1)
                continue;

            // Make sure the enchantment id exists in this client's data (DB2 + hotfixes)
            if (!sSpellItemEnchantmentStore.LookupEntry(uint32(slotRand[i])))
            {
                TC_LOG_DEBUG("scripts", "mod-random-enchants: enchantment {} rolled for item {} does not exist on this server, slot left empty",
                    slotRand[i], proto->GetId());
                continue;
            }

            player->ApplyEnchantment(item, enchantSlots[i], false);
            item->SetEnchantment(enchantSlots[i], uint32(slotRand[i]), 0, 0);
            player->ApplyEnchantment(item, enchantSlots[i], true);
        }

        std::string name = proto->GetName(player->GetSession()->GetSessionDbcLocale());
        ChatHandler chat(player->GetSession());

        if (slotRand[2] != -1)
            chat.PSendSysMessage("Newly Acquired |cffFF0000 %s |rhas received|cffFF0000 3 |rrandom enchantments!", name.c_str());
        else if (slotRand[1] != -1)
            chat.PSendSysMessage("Newly Acquired |cffFF0000 %s |rhas received|cffFF0000 2 |rrandom enchantments!", name.c_str());
        else if (slotRand[0] != -1)
            chat.PSendSysMessage("Newly Acquired |cffFF0000 %s |rhas received|cffFF0000 1 |rrandom enchantment!", name.c_str());
    }

    // Startup report: which enchantment ids in the two tables this client does not have
    void ReportMissingEnchantments(char const* table)
    {
        QueryResult result = WorldDatabase.PQuery("SELECT DISTINCT `enchantID` FROM `{}`", table);
        if (!result)
        {
            TC_LOG_ERROR("server.loading", "mod-random-enchants: table `{}` is missing or empty", table);
            return;
        }

        uint32 total = 0;
        std::string missing;
        uint32 missingCount = 0;
        do
        {
            ++total;
            uint32 id = (*result)[0].GetUInt32();
            if (!sSpellItemEnchantmentStore.LookupEntry(id))
            {
                ++missingCount;
                if (!missing.empty())
                    missing += ",";
                missing += std::to_string(id);
            }
        } while (result->NextRow());

        if (missingCount)
            TC_LOG_INFO("server.loading", "mod-random-enchants: `{}`: {} of {} enchantment ids do not exist on this server (they roll as no enchant): {}",
                table, missingCount, total, missing);
        else
            TC_LOG_INFO("server.loading", "mod-random-enchants: `{}`: all {} enchantment ids exist on this server", table, total);
    }
}

class mod_random_enchants_world : public WorldScript
{
public:
    mod_random_enchants_world() : WorldScript("mod_random_enchants_world") { }

    void OnWorldInitialized() override
    {
        ReportMissingEnchantments("item_enchantment_random_early_pool");
        ReportMissingEnchantments("item_enchantment_random_tiers");
    }
};

class mod_random_enchants_player : public PlayerScript
{
public:
    mod_random_enchants_player() : PlayerScript("mod_random_enchants_player") { }

    void OnLogin(Player* player, bool /*firstLogin*/) override
    {
        if (IsEnabled() && sConfigMgr->GetBoolDefault("RandomEnchants.AnnounceOnLogin", true))
            ChatHandler(player->GetSession()).SendSysMessage(
                sConfigMgr->GetStringDefault("RandomEnchants.OnLoginMessage", "This server is running a RandomEnchants Module."));
    }

    void OnLootItem(Player* player, Item* item) override
    {
        if (sConfigMgr->GetBoolDefault("RandomEnchants.OnLoot", true))
            RollPossibleEnchant(player, item);
    }

    void OnCreateItem(Player* player, Item* item, uint32 /*count*/) override
    {
        if (sConfigMgr->GetBoolDefault("RandomEnchants.OnCreate", true))
            RollPossibleEnchant(player, item);
    }

    void OnQuestRewardItem(Player* player, Item* item, uint32 /*count*/) override
    {
        if (sConfigMgr->GetBoolDefault("RandomEnchants.OnQuestReward", true))
            RollPossibleEnchant(player, item);
    }
};

// 1420304 - Ancient Orb of Arcana: wipes the three random enchant slots (RandomEnchants.Slots) of the target item and rolls again.
// Bound through spell_script_names. Only the caster's own items; weapons and armor, white to legendary (same rule as the rolls).
class spell_random_enchants_reroll : public SpellScript
{
    SpellCastResult CheckCast()
    {
        Player* player = GetCaster() ? GetCaster()->ToPlayer() : nullptr;
        if (!player)
            return SPELL_FAILED_DONT_REPORT;

        Item* item = GetExplTargetItem();
        if (!item)
            return SPELL_FAILED_ITEM_NOT_FOUND;

        if (item->GetOwnerGUID() != player->GetGUID())
            return SPELL_FAILED_BAD_TARGETS;

        if (!IsEligible(item->GetTemplate()))
        {
            player->GetSession()->SendNotification("Only weapons and armor can be rerolled.");
            return SPELL_FAILED_DONT_REPORT;
        }

        return SPELL_CAST_OK;
    }

    void HandleReroll(SpellEffIndex effIndex)
    {
        // The effect is only used for its item targeting.
        PreventHitDefaultEffect(effIndex);

        Player* player = GetCaster() ? GetCaster()->ToPlayer() : nullptr;
        Item* item = GetHitItem();
        if (!player || !item || item->GetOwnerGUID() != player->GetGUID() || !IsEligible(item->GetTemplate()))
            return;

        std::array<EnchantmentSlot, 3> const enchantSlots = GetEnchantSlots();
        for (EnchantmentSlot slot : enchantSlots)
        {
            player->ApplyEnchantment(item, slot, false);
            item->SetEnchantment(slot, 0, 0, 0);
            player->ApplyEnchantment(item, slot, true);
        }

        RollPossibleEnchant(player, item);

        bool rolledAny = false;
        for (EnchantmentSlot slot : enchantSlots)
            if (item->GetEnchantmentId(slot))
                rolledAny = true;

        if (!rolledAny)
        {
            std::string name = item->GetTemplate()->GetName(player->GetSession()->GetSessionDbcLocale());
            ChatHandler(player->GetSession()).PSendSysMessage("|cffFF0000 %s |rwas rerolled but received no random enchantments.", name.c_str());
        }

        TC_LOG_INFO("scripts", "mod-random-enchants: {} rerolled {} (entry {}), enchants {} / {} / {}.",
            player->GetName(), item->GetGUID().ToString(), item->GetEntry(),
            item->GetEnchantmentId(enchantSlots[0]), item->GetEnchantmentId(enchantSlots[1]), item->GetEnchantmentId(enchantSlots[2]));
    }

    void Register() override
    {
        OnCheckCast += SpellCheckCastFn(spell_random_enchants_reroll::CheckCast);
        OnEffectHitTarget += SpellEffectFn(spell_random_enchants_reroll::HandleReroll, EFFECT_0, SPELL_EFFECT_ENCHANT_ITEM_PRISMATIC);
    }
};

void AddSC_mod_random_enchants()
{
    new mod_random_enchants_world();
    new mod_random_enchants_player();
    RegisterSpellScript(spell_random_enchants_reroll);
}
