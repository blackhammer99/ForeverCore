/*
 * mod-book-of-knowledge for ForeverCore (TrinityCore).
 *
 * The Book of Knowledge: the Attributes and Elements chapters.
 *
 * Attributes:
 * - Every stat scroll (Scroll of Agility, Strength, Intellect, Spirit, Stamina, ranks I to IV) adds 1 permanent point of its
 *   stat to the character's book. Points are always active, have no limit and stay through death and logout.
 * - Scroll of Protection I to IV works the same: 1 point is 8 Armor, whatever the rank.
 * - Scrolls can be used from the bags as before (spells 80899-80903 and 1422003), or added all at once from the book window.
 * - The old stacking scroll buffs (mod-stacking-scrolls) are turned into book points, one for one, when the character logs in.
 *
 * Elements (Fire, Frost, Nature, Shadow and Arcane Resistance):
 * - Points of all five are collected, but only the attuned element's points count. Attuning is free, outside combat. The first
 *   point ever collected attunes its element.
 * - Which items give points (metro_book_page) and which creatures drop them (metro_book_page_source) are world tables, read at
 *   server start. One roll per kill or skinning; then one of the creature's items is picked by weight. A boss can have an item
 *   and a chance of its own there. The roll is made when the corpse or skinning loot is filled (hook in Loot.cpp).
 *
 * Window: the BookOfKnowledge addon. The addon sends ".bok ..." as a normal chat line (as LazyKey and ForeverGM Panel do);
 * OnCommand below answers it, so a normal player account needs no extra permission. The answer is a system message starting
 * with [BOK], which the addon reads and hides from the chat:
 *   .bok sync                   -> [BOK]1:STATE:<strength>:<agility>:<stamina>:<intellect>:<spirit>:<armor points>
 *   .bok add <item id>          -> adds every scroll of that item in the bags, then the same STATE answer
 *   .bok all                    -> the same for every scroll and resistance item in the bags
 *   .bok attune <1-5>           -> attunes an element (1 Fire, 2 Frost, 3 Nature, 4 Shadow, 5 Arcane)
 *   with every STATE            -> [BOK]1:ELEMENTS:<attuned, 0 = none>:<fire>:<frost>:<nature>:<shadow>:<arcane>
 *   with every sync             -> [BOK]1:PAGES:<element 1-5>:<item id>:<item id>...   one line per element
 *   errors                      -> [BOK]1:ERROR:<text>
 *   add, all and attune first answer [BOK]1:CAST:<seconds>: the server casts a spell on the player (1422014 for adding, 5 sec;
 *   1422009-1422013 for attuning, 10 sec) and does the work when the cast is finished. Moving or combat stops it.
 *
 * Storage: characters.character_book_of_knowledge (guid, chapter, entry, points). Chapter 1 = Attributes, entry = the stat
 * (0 Strength, 1 Agility, 2 Stamina, 3 Intellect, 4 Spirit, 5 Armor). Chapter 2 = Elements, entry = the element (0 Fire,
 * 1 Frost, 2 Nature, 3 Shadow, 4 Arcane). Chapter 0 = choices: entry 2 holds the attuned element (1-5) as its points.
 *
 * Scrolls are rarer now that they are permanent (settings in conf/mod_book_of_knowledge.conf.dist):
 * - Drops: Loot::AddItem in src/server/game/Loot/Loot.cpp keeps only BookOfKnowledge.ScrollDropPercent (33.33) % of them.
 * - Vendors: OnStartup below takes every one of these scrolls off every vendor. Only the loaded lists change, not the
 *   npc_vendor table, so an upstream update can't bring them back and turning the setting off restores them.
 *
 * The points are added the way item stats are (HandleStatFlatModifier, TOTAL_VALUE), so they show as green bonus stats.
 * Armor is added the way an armor buff is, so druid forms do not multiply it.
 *
 * Data: sql/custom/characters/2026_12_26_90_characters_metro_book_of_knowledge.sql (table)
 *       sql/custom/world/2026_12_26_90_world_metro_book_of_knowledge.sql (script name)
 *       sql/custom/hotfixes/2026_12_26_90_hotfixes_metro_book_of_knowledge.sql (scroll tooltips)
 *       sql/custom/{world,hotfixes}/2026_12_26_91_..._book_of_knowledge_armor.sql (armor scrolls, spell 1422003)
 *       sql/custom/{world,hotfixes}/2026_12_26_92_..._book_of_knowledge_elements.sql (resistance items, spells 1422004-1422008)
 *       sql/custom/{world,hotfixes}/2026_12_26_95_..._book_of_knowledge_cast_times.sql (cast times, spells 1422009-1422014)
 *       sql/custom/world/2026_12_26_93_world_metro_book_of_knowledge_nature_rate.sql (chance multiplier per creature)
 */

#include "Chat.h"
#include "Config.h"
#include "Creature.h"
#include "DatabaseEnv.h"
#include "Item.h"
#include "ItemTemplate.h"
#include "Log.h"
#include "Loot.h"
#include "LootMgr.h"
#include "ObjectAccessor.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "Random.h"
#include "ScriptMgr.h"
#include "SpellAuraEffects.h"
#include "SpellAuras.h"
#include "SpellInfo.h"
#include "SpellScript.h"
#include "StringConvert.h"
#include "Util.h"
#include "WorldSession.h"
#include <algorithm>
#include <array>
#include <cmath>
#include <map>
#include <mutex>
#include <string>
#include <unordered_map>
#include <vector>

// src/server/game/Loot/Loot.cpp calls this whenever a corpse or skinning loot was filled
TC_GAME_API extern void (*MetroLootFilled)(Loot& loot, Player* lootOwner);

namespace
{
    constexpr uint8 CHAPTER_CHOICES = 0;
    constexpr uint8 CHAPTER_ATTRIBUTES = 1;
    constexpr uint8 CHAPTER_ELEMENTS = 2;
    constexpr uint32 BOOK_STATS = 6;

    struct BookStat
    {
        UnitMods Mod;                       // what the points raise
        uint32 PerPoint;                    // how much one point (one scroll) gives
        char const* Name;
        uint32 ScrollSpell;                 // use spell of all four scroll ranks
        std::array<uint32, 4> ScrollItems;  // ranks I to IV
    };

    // Index = the entry in the table and the order in the STATE answer. 0 to 4 are the Stats enum. Never reorder, only add.
    constexpr std::array<BookStat, BOOK_STATS> BOOK =
    {{
        { UNIT_MOD_STAT_STRENGTH,  1, "Strength",    80900, {  954, 2289, 4426, 10310 } },
        { UNIT_MOD_STAT_AGILITY,   1, "Agility",     80899, { 3012, 1477, 4425, 10309 } },
        { UNIT_MOD_STAT_STAMINA,   1, "Stamina",     80903, { 1180, 1711, 4422, 10307 } },
        { UNIT_MOD_STAT_INTELLECT, 1, "Intellect",   80901, {  955, 2290, 4419, 10308 } },
        { UNIT_MOD_STAT_SPIRIT,    1, "Spirit",      80902, { 1181, 1712, 4424, 10306 } },
        { UNIT_MOD_ARMOR,          8, "Armor",     1422003, { 3013, 1478, 4421, 10305 } }
    }};

    constexpr uint32 BOOK_ELEMENTS = 5;

    constexpr uint32 SPELL_ATTUNE_FIRST = 1422009;      // Fire; the other elements follow in the order of ELEMENTS
    constexpr uint32 SPELL_ADD_FROM_BAGS = 1422014;

    struct BookElement
    {
        UnitMods Mod;
        char const* Name;
        uint32 PageSpell;                   // use spell of every item that adds this resistance
    };

    // Index = the entry in chapter 2 and metro_book_page.element. Never reorder.
    constexpr std::array<BookElement, BOOK_ELEMENTS> ELEMENTS =
    {{
        { UNIT_MOD_RESISTANCE_FIRE,   "Fire",   1422004 },
        { UNIT_MOD_RESISTANCE_FROST,  "Frost",  1422005 },
        { UNIT_MOD_RESISTANCE_NATURE, "Nature", 1422006 },
        { UNIT_MOD_RESISTANCE_SHADOW, "Shadow", 1422007 },
        { UNIT_MOD_RESISTANCE_ARCANE, "Arcane", 1422008 }
    }};

    // metro_book_page: an item that adds resistance
    struct BookPage
    {
        uint32 Element = 0;
        uint32 Points = 1;
    };

    // metro_book_page_source: what a creature can give, on its corpse or by skinning
    struct PageSource
    {
        std::vector<std::pair<uint32, uint32>> Items;   // item, weight
        uint32 TotalWeight = 0;
        bool Boss = false;
        float Chance = 0.0f;                            // 0 = by level and rank
        float Factor = 1.0f;                            // multiplies the chance by level and rank
    };

    constexpr uint32 LEVEL_BANDS = 6;                   // 1-10, 11-20, 21-30, 31-40, 41-49, 50 and up

    // Filled once at server start, only read afterwards.
    std::map<uint32, BookPage> Pages;
    std::unordered_map<uint32, PageSource> CorpseSources;
    std::unordered_map<uint32, PageSource> SkinningSources;
    std::array<float, LEVEL_BANDS> LevelChance = {{ 0.25f, 0.5f, 0.75f, 1.25f, 2.5f, 5.0f }};
    float EliteFactor = 2.0f;
    float RareFactor = 5.0f;
    float BossFactor = 20.0f;

    struct BookData
    {
        std::array<uint32, BOOK_STATS> Points = { };
        std::array<uint32, BOOK_ELEMENTS> Elements = { };
        uint32 Attuned = 0;                 // 0 = none, else the element's index + 1
        uint32 PendingItem = 0;             // what the running "add" cast will add: an item, or 0 = everything
        bool HasAddon = false;              // the addon asked for its data since login, so it can be sent updates
    };

    // Books of the characters that are online. Hooks can run on several map threads at once.
    std::mutex BookLock;
    std::unordered_map<ObjectGuid, BookData> Books;

    // Empty when the character's book is not loaded.
    Optional<BookData> GetBook(Player const* player)
    {
        std::lock_guard<std::mutex> lock(BookLock);
        auto itr = Books.find(player->GetGUID());
        if (itr == Books.end())
            return {};

        return itr->second;
    }

    Optional<uint32> FindStatByItem(uint32 itemId)
    {
        for (uint32 i = 0; i < BOOK_STATS; ++i)
            for (uint32 scroll : BOOK[i].ScrollItems)
                if (scroll == itemId)
                    return i;

        return {};
    }

    Optional<uint32> FindStatBySpell(uint32 spellId)
    {
        for (uint32 i = 0; i < BOOK_STATS; ++i)
            if (BOOK[i].ScrollSpell == spellId)
                return i;

        return {};
    }

    // Adds points of a stat to the character sheet, the same way an item's stat is added.
    void ApplyStat(Player* player, uint32 index, uint32 amount)
    {
        if (!amount)
            return;

        UnitMods const mod = BOOK[index].Mod;
        player->HandleStatFlatModifier(mod, TOTAL_VALUE, float(amount * BOOK[index].PerPoint), true);

        // the green bonus number on the character sheet (armor updates its own)
        if (mod >= UNIT_MOD_STAT_START && mod < UNIT_MOD_STAT_END)
            player->UpdateStatBuffMod(Stats(mod - UNIT_MOD_STAT_START));
    }

    // Adds or takes away the resistance of an element, the way a resistance buff does.
    void ApplyElement(Player* player, uint32 index, uint32 amount, bool apply)
    {
        if (amount)
            player->HandleStatFlatModifier(ELEMENTS[index].Mod, TOTAL_VALUE, float(amount), apply);
    }

    BookPage const* FindPage(uint32 itemId)
    {
        auto itr = Pages.find(itemId);
        return itr != Pages.end() ? &itr->second : nullptr;
    }

    void SendState(Player* player)
    {
        Optional<BookData> book = GetBook(player);
        if (!book || !book->HasAddon)
            return;

        std::string line = "[BOK]1:STATE";
        for (uint32 points : book->Points)
            line += ":" + std::to_string(points);

        ChatHandler(player->GetSession()).SendSysMessage(line);

        line = "[BOK]1:ELEMENTS:" + std::to_string(book->Attuned);
        for (uint32 points : book->Elements)
            line += ":" + std::to_string(points);

        ChatHandler(player->GetSession()).SendSysMessage(line);
    }

    // Tells the addon which items belong to which element, so new items need no new addon.
    void SendPages(Player* player)
    {
        for (uint32 i = 0; i < BOOK_ELEMENTS; ++i)
        {
            std::string line = "[BOK]1:PAGES:" + std::to_string(i + 1);
            for (auto const& [itemId, page] : Pages)
                if (page.Element == i)
                    line += ":" + std::to_string(itemId);

            ChatHandler(player->GetSession()).SendSysMessage(line);
        }
    }

    void SendError(Player* player, std::string const& text)
    {
        ChatHandler(player->GetSession()).SendSysMessage("[BOK]1:ERROR:" + text);
    }

    // Saves the character (used up scrolls, removed buffs) and the given points in one transaction, so a crash can neither
    // lose nor double them.
    void SaveBook(Player* player, BookData const& book)
    {
        CharacterDatabaseTransaction trans = CharacterDatabase.BeginTransaction();
        LoginDatabaseTransaction loginTrans = LoginDatabase.BeginTransaction();

        for (uint32 i = 0; i < BOOK_STATS; ++i)
            if (book.Points[i])
                trans->PAppend("REPLACE INTO character_book_of_knowledge (guid, chapter, entry, points) VALUES ({}, {}, {}, {})",
                    player->GetGUID().GetCounter(), uint32(CHAPTER_ATTRIBUTES), i, book.Points[i]);

        for (uint32 i = 0; i < BOOK_ELEMENTS; ++i)
            if (book.Elements[i])
                trans->PAppend("REPLACE INTO character_book_of_knowledge (guid, chapter, entry, points) VALUES ({}, {}, {}, {})",
                    player->GetGUID().GetCounter(), uint32(CHAPTER_ELEMENTS), i, book.Elements[i]);

        if (book.Attuned)
            trans->PAppend("REPLACE INTO character_book_of_knowledge (guid, chapter, entry, points) VALUES ({}, {}, {}, {})",
                player->GetGUID().GetCounter(), uint32(CHAPTER_CHOICES), uint32(CHAPTER_ELEMENTS), book.Attuned);

        player->SaveToDB(loginTrans, trans);

        CharacterDatabase.CommitTransaction(trans);
        LoginDatabase.CommitTransaction(loginTrans);
    }

    // Adds points to the book, the character sheet and the database. The scrolls must already be used up.
    bool AddPoints(Player* player, std::array<uint32, BOOK_STATS> const& amounts)
    {
        BookData book;
        {
            std::lock_guard<std::mutex> lock(BookLock);
            auto itr = Books.find(player->GetGUID());
            if (itr == Books.end())
                return false;

            for (uint32 i = 0; i < BOOK_STATS; ++i)
                itr->second.Points[i] += amounts[i];
            book = itr->second;
        }

        for (uint32 i = 0; i < BOOK_STATS; ++i)
            ApplyStat(player, i, amounts[i]);

        SaveBook(player, book);

        for (uint32 i = 0; i < BOOK_STATS; ++i)
        {
            if (!amounts[i])
                continue;

            ChatHandler(player->GetSession()).PSendSysMessage("|cffffd100Book of Knowledge:|r +%u %s (%u in total).",
                amounts[i] * BOOK[i].PerPoint, BOOK[i].Name, book.Points[i] * BOOK[i].PerPoint);
            TC_LOG_INFO("scripts", "[BookOfKnowledge] {} added {} point(s) of {}, now {}.", player->GetName(), amounts[i], BOOK[i].Name, book.Points[i]);
        }

        SendState(player);
        return true;
    }

    // The same for resistance points. The items must already be used up.
    bool AddElementPoints(Player* player, std::array<uint32, BOOK_ELEMENTS> const& amounts)
    {
        BookData book;
        bool firstAttunement = false;
        {
            std::lock_guard<std::mutex> lock(BookLock);
            auto itr = Books.find(player->GetGUID());
            if (itr == Books.end())
                return false;

            for (uint32 i = 0; i < BOOK_ELEMENTS; ++i)
            {
                itr->second.Elements[i] += amounts[i];
                if (amounts[i] && !itr->second.Attuned)
                {
                    itr->second.Attuned = i + 1;
                    firstAttunement = true;
                }
            }
            book = itr->second;
        }

        // without an attunement nothing was applied before, so the element's whole total is new
        if (book.Attuned)
            ApplyElement(player, book.Attuned - 1, firstAttunement ? book.Elements[book.Attuned - 1] : amounts[book.Attuned - 1], true);

        SaveBook(player, book);

        for (uint32 i = 0; i < BOOK_ELEMENTS; ++i)
        {
            if (!amounts[i])
                continue;

            ChatHandler(player->GetSession()).PSendSysMessage("|cffffd100Book of Knowledge:|r +%u %s Resistance (%u in total%s).",
                amounts[i], ELEMENTS[i].Name, book.Elements[i], book.Attuned == i + 1 ? "" : ", not attuned");
            TC_LOG_INFO("scripts", "[BookOfKnowledge] {} added {} point(s) of {} Resistance, now {}.", player->GetName(), amounts[i], ELEMENTS[i].Name, book.Elements[i]);
        }

        SendState(player);
        return true;
    }

    // The old scroll buffs: reads how much each one gives (also past the 255 the icon shows), removes them and returns the points.
    std::array<uint32, BOOK_STATS> TakeOldBuffs(Player* player)
    {
        std::array<uint32, BOOK_STATS> found = { };

        for (AuraEffect const* effect : player->GetAuraEffectsByType(SPELL_AURA_MOD_STAT))
            if (Optional<uint32> index = FindStatBySpell(effect->GetId()))
                if (effect->GetAmount() > 0)
                    found[*index] += uint32(std::lround(effect->GetAmount()));

        for (uint32 i = 0; i < BOOK_STATS; ++i)
            if (found[i])
                player->RemoveAurasDueToSpell(BOOK[i].ScrollSpell);

        return found;
    }

    // Checks shared by .bok add and .bok all. Tells the player what is wrong.
    bool CanAddFromBags(Player* player)
    {
        if (!GetBook(player))
        {
            SendError(player, "Your book could not be loaded. Log out and back in.");
            return false;
        }

        if (!player->IsAlive() || player->IsInCombat())
        {
            SendError(player, "You can't do that while dead or in combat.");
            return false;
        }

        return true;
    }

    // Same rule as using the scroll from the bags (required level).
    bool CanUseScroll(Player* player, uint32 itemId)
    {
        ItemTemplate const* proto = sObjectMgr->GetItemTemplate(itemId);
        return proto && player->CanUseItem(proto) == EQUIP_ERR_OK;
    }

    // Uses up every scroll of that item in the bags (not the bank). Returns how many really left the bags.
    uint32 TakeScrolls(Player* player, uint32 itemId)
    {
        uint32 const count = player->GetItemCount(itemId);
        if (!count)
            return 0;

        player->DestroyItemCount(itemId, count, true);

        uint32 const left = player->GetItemCount(itemId);
        return left < count ? count - left : 0;
    }

    // the finished cast of .bok attune
    void HandleAttune(Player* player, uint32 choice)
    {
        if (choice < 1 || choice > BOOK_ELEMENTS)
        {
            SendError(player, "Unknown element.");
            return;
        }

        if (!CanAddFromBags(player))
            return;

        BookData book;
        uint32 previous = 0;
        {
            std::lock_guard<std::mutex> lock(BookLock);
            auto itr = Books.find(player->GetGUID());
            if (itr == Books.end())
                return;

            previous = itr->second.Attuned;
            itr->second.Attuned = choice;
            book = itr->second;
        }

        if (previous != choice)
        {
            if (previous)
                ApplyElement(player, previous - 1, book.Elements[previous - 1], false);
            ApplyElement(player, choice - 1, book.Elements[choice - 1], true);

            SaveBook(player, book);

            ChatHandler(player->GetSession()).PSendSysMessage("|cffffd100Book of Knowledge:|r attuned to %s (+%u %s Resistance).",
                ELEMENTS[choice - 1].Name, book.Elements[choice - 1], ELEMENTS[choice - 1].Name);
        }

        SendState(player);
    }

    // the finished cast of .bok add <item id>
    void HandleAdd(Player* player, uint32 itemId)
    {
        Optional<uint32> index = FindStatByItem(itemId);
        BookPage const* page = FindPage(itemId);
        if (!index && !page)
        {
            SendError(player, "That item can't be added to the book.");
            return;
        }

        if (!CanAddFromBags(player))
            return;

        if (!CanUseScroll(player, itemId))
        {
            SendError(player, "You can't use that scroll yet.");
            return;
        }

        if (page)
        {
            std::array<uint32, BOOK_ELEMENTS> elements = { };
            elements[page->Element] = TakeScrolls(player, itemId) * page->Points;
            if (elements[page->Element])
                AddElementPoints(player, elements);
            else
                SendError(player, "You have none of those in your bags.");
            return;
        }

        std::array<uint32, BOOK_STATS> amounts = { };
        amounts[*index] = TakeScrolls(player, itemId);
        if (!amounts[*index])
        {
            SendError(player, "You have none of those in your bags.");
            return;
        }

        AddPoints(player, amounts);
    }

    // the finished cast of .bok all: scrolls and resistance items the character can't use yet stay in the bags
    void HandleAddAll(Player* player)
    {
        if (!CanAddFromBags(player))
            return;

        std::array<uint32, BOOK_STATS> amounts = { };
        bool any = false;
        for (uint32 i = 0; i < BOOK_STATS; ++i)
        {
            for (uint32 itemId : BOOK[i].ScrollItems)
                if (CanUseScroll(player, itemId))
                    amounts[i] += TakeScrolls(player, itemId);

            if (amounts[i])
                any = true;
        }

        std::array<uint32, BOOK_ELEMENTS> elements = { };
        bool anyElement = false;
        for (auto const& [itemId, page] : Pages)
        {
            if (!CanUseScroll(player, itemId))
                continue;

            if (uint32 const taken = TakeScrolls(player, itemId))
            {
                elements[page.Element] += taken * page.Points;
                anyElement = true;
            }
        }

        if (!any && !anyElement)
        {
            SendError(player, "You have nothing you can add.");
            return;
        }

        if (any)
            AddPoints(player, amounts);
        if (anyElement)
            AddElementPoints(player, elements);
    }

    // Starts the cast that does the work when it is finished (spell_metro_book_request).
    void StartCast(Player* player, uint32 spellId, uint32 seconds)
    {
        if (player->CastSpell(player, spellId) == SPELL_CAST_OK)
            ChatHandler(player->GetSession()).SendSysMessage("[BOK]1:CAST:" + std::to_string(seconds));
        else
            SendError(player, "You can't do that right now. Stand still and finish what you are casting.");
    }

    // .bok add <item id> and .bok all (item 0): the checks that can be made before the cast
    void RequestAdd(Player* player, uint32 itemId)
    {
        if (itemId && !FindStatByItem(itemId) && !FindPage(itemId))
        {
            SendError(player, "That item can't be added to the book.");
            return;
        }

        if (!CanAddFromBags(player))
            return;

        bool found = false;
        if (itemId)
        {
            if (!CanUseScroll(player, itemId))
            {
                SendError(player, "You can't use that scroll yet.");
                return;
            }

            found = player->GetItemCount(itemId) > 0;
        }
        else
        {
            for (BookStat const& stat : BOOK)
                for (uint32 scroll : stat.ScrollItems)
                    found = found || (player->GetItemCount(scroll) > 0 && CanUseScroll(player, scroll));

            for (auto const& [pageItem, page] : Pages)
                found = found || (player->GetItemCount(pageItem) > 0 && CanUseScroll(player, pageItem));
        }

        if (!found)
        {
            SendError(player, "You have nothing you can add.");
            return;
        }

        // a cast that is already running keeps its own request
        if (player->IsNonMeleeSpellCast(false))
        {
            SendError(player, "You are already casting.");
            return;
        }

        {
            std::lock_guard<std::mutex> lock(BookLock);
            auto itr = Books.find(player->GetGUID());
            if (itr != Books.end())
                itr->second.PendingItem = itemId;
        }

        StartCast(player, SPELL_ADD_FROM_BAGS, 5);
    }

    // .bok attune <1-5>
    void RequestAttune(Player* player, uint32 choice)
    {
        if (choice < 1 || choice > BOOK_ELEMENTS)
        {
            SendError(player, "Unknown element.");
            return;
        }

        if (!CanAddFromBags(player))
            return;

        Optional<BookData> book = GetBook(player);
        if (book && book->Attuned == choice)
        {
            SendState(player);
            return;
        }

        StartCast(player, SPELL_ATTUNE_FIRST + choice - 1, 10);
    }

    void LoadPages()
    {
        Pages.clear();
        CorpseSources.clear();
        SkinningSources.clear();

        if (QueryResult result = WorldDatabase.Query("SELECT `item`, `element`, `points` FROM `metro_book_page`"))
        {
            do
            {
                Field* fields = result->Fetch();
                uint32 const itemId = fields[0].GetUInt32();
                BookPage page;
                page.Element = fields[1].GetUInt8();
                page.Points = fields[2].GetUInt16();
                if (page.Element >= BOOK_ELEMENTS || !page.Points || !sObjectMgr->GetItemTemplate(itemId))
                {
                    TC_LOG_ERROR("sql.sql", "[BookOfKnowledge] metro_book_page: item {} does not exist or its row is wrong, skipped.", itemId);
                    continue;
                }

                Pages[itemId] = page;
            } while (result->NextRow());
        }

        uint32 rows = 0;
        if (QueryResult result = WorldDatabase.Query("SELECT `creature`, `method`, `item`, `weight`, `boss`, `chance`, `factor` FROM `metro_book_page_source`"))
        {
            do
            {
                Field* fields = result->Fetch();
                uint32 const itemId = fields[2].GetUInt32();
                uint32 const weight = fields[3].GetUInt16();
                if (!Pages.count(itemId) || !weight)
                    continue;

                PageSource& source = (fields[1].GetUInt8() ? SkinningSources : CorpseSources)[fields[0].GetUInt32()];
                source.Items.emplace_back(itemId, weight);
                source.TotalWeight += weight;
                source.Boss = source.Boss || fields[4].GetUInt8() != 0;
                source.Chance = std::max(source.Chance, fields[5].GetFloat());
                source.Factor = fields[6].GetFloat();
                ++rows;
            } while (result->NextRow());
        }

        std::string const chances = sConfigMgr->GetStringDefault("BookOfKnowledge.ResistanceChance", "0.25 0.5 0.75 1.25 2.5 5", true);
        std::vector<std::string_view> const words = Trinity::Tokenize(chances, ' ', false);
        for (uint32 i = 0; i < LEVEL_BANDS && i < words.size(); ++i)
            if (Optional<float> chance = Trinity::StringTo<float>(words[i]))
                LevelChance[i] = *chance;

        EliteFactor = sConfigMgr->GetFloatDefault("BookOfKnowledge.ResistanceChance.Elite", 2.0f, true);
        RareFactor = sConfigMgr->GetFloatDefault("BookOfKnowledge.ResistanceChance.Rare", 5.0f, true);
        BossFactor = sConfigMgr->GetFloatDefault("BookOfKnowledge.ResistanceChance.Boss", 20.0f, true);

        TC_LOG_INFO("server.loading", "[BookOfKnowledge] Elements: {} items, {} creatures drop them, {} can be skinned for them ({} rows).",
            Pages.size(), CorpseSources.size(), SkinningSources.size(), rows);
    }

    // Chance in percent for one kill or skinning.
    float GetPageChance(Creature const* creature, PageSource const& source)
    {
        if (source.Chance > 0.0f)
            return source.Chance;

        uint32 const level = creature->GetLevel();
        float const chance = source.Factor * LevelChance[level >= 50 ? 5 : level > 40 ? 4 : level > 30 ? 3 : level > 20 ? 2 : level > 10 ? 1 : 0];

        if (source.Boss)
            return chance * BossFactor;

        switch (creature->GetCreatureClassification())
        {
            case CreatureClassifications::Rare:
            case CreatureClassifications::RareElite:
                return chance * RareFactor;
            case CreatureClassifications::Elite:
            case CreatureClassifications::Obsolete:
                return chance * EliteFactor;
            default:
                return chance;
        }
    }

    // Called by Loot.cpp while a loot is filled, before the looters get their access. Runs on several map threads at once.
    void OnLootFilled(Loot& loot, Player* lootOwner)
    {
        bool const skinning = loot.loot_type == LOOT_SKINNING;
        if ((!skinning && loot.loot_type != LOOT_CORPSE) || !loot.GetOwnerGUID().IsCreatureOrVehicle())
            return;

        Creature const* creature = ObjectAccessor::GetCreature(*lootOwner, loot.GetOwnerGUID());
        if (!creature)
            return;

        std::unordered_map<uint32, PageSource> const& sources = skinning ? SkinningSources : CorpseSources;
        auto itr = sources.find(creature->GetEntry());
        if (itr == sources.end())
            return;

        // no endless farming of creatures that other creatures or players summon; summoned bosses count
        PageSource const& source = itr->second;
        if (creature->IsSummon() && !source.Boss)
            return;

        if (!roll_chance(GetPageChance(creature, source)))
            return;

        uint32 pick = urand(1, source.TotalWeight);
        for (auto const& [itemId, weight] : source.Items)
        {
            if (pick <= weight)
            {
                loot.AddItem(LootStoreItem(itemId, LootStoreItem::Type::Item, 100.0f, false, LOOT_MODE_DEFAULT, 0, 1, 1));
                return;
            }

            pick -= weight;
        }
    }
}

class mod_book_of_knowledge_world : public WorldScript
{
public:
    mod_book_of_knowledge_world() : WorldScript("mod_book_of_knowledge_world") { }

    // Server start (the vendor lists are loaded by then)
    void OnStartup() override
    {
        LoadPages();
        MetroLootFilled = &OnLootFilled;

        TC_LOG_INFO("server.loading", "[BookOfKnowledge] Scrolls drop at {}% of their normal chance.",
            sConfigMgr->GetFloatDefault("BookOfKnowledge.ScrollDropPercent", 33.33f, true));

        if (!sConfigMgr->GetBoolDefault("BookOfKnowledge.RemoveScrollsFromVendors", true, true))
            return;

        std::vector<uint32> scrolls;
        for (BookStat const& stat : BOOK)
            scrolls.insert(scrolls.end(), stat.ScrollItems.begin(), stat.ScrollItems.end());

        uint32 vendors = 0;
        uint32 offers = 0;
        for (auto const& [entry, creatureTemplate] : sObjectMgr->GetCreatureTemplates())
        {
            if (!sObjectMgr->GetNpcVendorItemList(entry))
                continue;

            uint32 removed = 0;
            for (uint32 scroll : scrolls)
                if (sObjectMgr->RemoveVendorItem(entry, scroll, ITEM_VENDOR_TYPE_ITEM, false))
                    ++removed;

            if (removed)
            {
                ++vendors;
                offers += removed;
            }
        }

        TC_LOG_INFO("server.loading", "[BookOfKnowledge] Took {} scroll offers off {} vendors.", offers, vendors);
    }
};

class mod_book_of_knowledge_player : public PlayerScript
{
public:
    mod_book_of_knowledge_player() : PlayerScript("mod_book_of_knowledge_player") { }

    void OnLogin(Player* player, bool /*firstLogin*/) override
    {
        BookData book;
        if (QueryResult result = CharacterDatabase.PQuery("SELECT entry, points FROM character_book_of_knowledge WHERE guid = {} AND chapter = {}",
            player->GetGUID().GetCounter(), uint32(CHAPTER_ATTRIBUTES)))
        {
            do
            {
                Field* fields = result->Fetch();
                uint32 const entry = fields[0].GetUInt32();
                if (entry < BOOK_STATS)
                    book.Points[entry] = fields[1].GetUInt32();
            } while (result->NextRow());
        }

        if (QueryResult result = CharacterDatabase.PQuery("SELECT chapter, entry, points FROM character_book_of_knowledge WHERE guid = {} AND chapter IN ({}, {})",
            player->GetGUID().GetCounter(), uint32(CHAPTER_CHOICES), uint32(CHAPTER_ELEMENTS)))
        {
            do
            {
                Field* fields = result->Fetch();
                uint32 const chapter = fields[0].GetUInt8();
                uint32 const entry = fields[1].GetUInt32();
                uint32 const points = fields[2].GetUInt32();
                if (chapter == CHAPTER_ELEMENTS && entry < BOOK_ELEMENTS)
                    book.Elements[entry] = points;
                else if (chapter == CHAPTER_CHOICES && entry == CHAPTER_ELEMENTS && points <= BOOK_ELEMENTS)
                    book.Attuned = points;
            } while (result->NextRow());
        }

        if (book.Attuned)
            ApplyElement(player, book.Attuned - 1, book.Elements[book.Attuned - 1], true);

        // The core has already capped health and mana without the book's Stamina and Intellect: a character that was full stays full.
        bool const alive = player->IsAlive();
        bool const fullHealth = alive && player->GetHealth() >= player->GetMaxHealth();
        bool const fullMana = alive && player->GetPower(POWER_MANA) >= player->GetMaxPower(POWER_MANA);

        std::array<uint32, BOOK_STATS> const converted = TakeOldBuffs(player);
        bool anyConverted = false;

        for (uint32 i = 0; i < BOOK_STATS; ++i)
        {
            if (converted[i])
            {
                book.Points[i] += converted[i];
                anyConverted = true;
            }

            ApplyStat(player, i, book.Points[i]);
        }

        if (fullHealth)
            player->SetFullHealth();
        if (fullMana)
            player->SetFullPower(POWER_MANA);

        {
            std::lock_guard<std::mutex> lock(BookLock);
            Books[player->GetGUID()] = book;
        }

        if (!anyConverted)
            return;

        SaveBook(player, book);

        for (uint32 i = 0; i < BOOK_STATS; ++i)
        {
            if (!converted[i])
                continue;

            ChatHandler(player->GetSession()).PSendSysMessage("|cffffd100Book of Knowledge:|r your scroll buff became +%u permanent %s.",
                converted[i], BOOK[i].Name);
            TC_LOG_INFO("scripts", "[BookOfKnowledge] {}: scroll buff turned into {} {}.", player->GetName(), converted[i], BOOK[i].Name);
        }
    }

    void OnLogout(Player* player) override
    {
        std::lock_guard<std::mutex> lock(BookLock);
        Books.erase(player->GetGUID());
    }

    void OnDelete(ObjectGuid guid, uint32 /*accountId*/) override
    {
        CharacterDatabase.PExecute("DELETE FROM character_book_of_knowledge WHERE guid = {}", guid.GetCounter());
    }

    // The addon's requests (the text comes without its leading '.'). Only "bok ..." is answered here.
    bool OnCommand(Player* player, std::string_view command) override
    {
        std::vector<std::string_view> const words = Trinity::Tokenize(command, ' ', false);
        if (words.empty() || words[0] != "bok")
            return false;

        if (words.size() == 2 && words[1] == "sync")
        {
            bool loaded = false;
            {
                std::lock_guard<std::mutex> lock(BookLock);
                auto itr = Books.find(player->GetGUID());
                if (itr != Books.end())
                {
                    itr->second.HasAddon = true;
                    loaded = true;
                }
            }

            if (loaded)
            {
                SendPages(player);
                SendState(player);
            }
            else
                SendError(player, "Your book could not be loaded. Log out and back in.");
            return true;
        }

        if (words.size() == 2 && words[1] == "all")
        {
            RequestAdd(player, 0);
            return true;
        }

        if (words.size() == 3 && words[1] == "add")
        {
            if (Optional<uint32> itemId = Trinity::StringTo<uint32>(words[2]))
            {
                if (*itemId)
                    RequestAdd(player, *itemId);
                else
                    SendError(player, "That item can't be added to the book.");
                return true;
            }
        }

        if (words.size() == 3 && words[1] == "attune")
        {
            if (Optional<uint32> choice = Trinity::StringTo<uint32>(words[2]))
            {
                RequestAttune(player, *choice);
                return true;
            }
        }

        SendError(player, "Unknown request.");
        return true;
    }
};

// 80899 Agility, 80900 Strength, 80901 Intellect, 80902 Spirit, 80903 Stamina, 1422003 Armor: a scroll used from the bags
class spell_metro_book_scroll : public SpellScript
{
    // set when the cast starts from one of the stat's own scrolls
    bool _fromScroll = false;

    SpellCastResult CheckCast()
    {
        Player* player = GetCaster() ? GetCaster()->ToPlayer() : nullptr;
        if (!player)
            return SPELL_FAILED_DONT_REPORT;

        Item* castItem = GetCastItem();
        Optional<uint32> itemStat = castItem ? FindStatByItem(castItem->GetEntry()) : Optional<uint32>();
        _fromScroll = itemStat && BOOK[*itemStat].ScrollSpell == GetSpellInfo()->Id;

        // refused before the scroll is used up
        if (_fromScroll && !GetBook(player))
            return SPELL_FAILED_DONT_REPORT;

        return SPELL_CAST_OK;
    }

    void HandleAfterHit()
    {
        // the stat scrolls no longer give a buff (the armor scroll's spell has none)
        PreventHitAura();

        if (!_fromScroll)
            return;

        _fromScroll = false;

        Player* player = GetCaster() ? GetCaster()->ToPlayer() : nullptr;
        Optional<uint32> index = FindStatBySpell(GetSpellInfo()->Id);
        if (!player || !index)
            return;

        std::array<uint32, BOOK_STATS> amounts = { };
        amounts[*index] = 1;
        AddPoints(player, amounts);
    }

    void Register() override
    {
        OnCheckCast += SpellCheckCastFn(spell_metro_book_scroll::CheckCast);
        AfterHit += SpellHitFn(spell_metro_book_scroll::HandleAfterHit);
    }
};

// 1422004 Fire, 1422005 Frost, 1422006 Nature, 1422007 Shadow, 1422008 Arcane Resistance: an item of metro_book_page used from the bags
class spell_metro_book_page : public SpellScript
{
    // the item's element and points, set when the cast starts
    Optional<BookPage> _page;

    SpellCastResult CheckCast()
    {
        Player* player = GetCaster() ? GetCaster()->ToPlayer() : nullptr;
        Item* castItem = GetCastItem();
        if (!player || !castItem)
            return SPELL_FAILED_DONT_REPORT;

        // refused before the item is used up
        BookPage const* page = FindPage(castItem->GetEntry());
        if (!page || ELEMENTS[page->Element].PageSpell != GetSpellInfo()->Id || !GetBook(player))
            return SPELL_FAILED_DONT_REPORT;

        _page = *page;
        return SPELL_CAST_OK;
    }

    void HandleAfterHit()
    {
        Player* player = GetCaster() ? GetCaster()->ToPlayer() : nullptr;
        if (!player || !_page)
            return;

        std::array<uint32, BOOK_ELEMENTS> amounts = { };
        amounts[_page->Element] = _page->Points;
        _page.reset();
        AddElementPoints(player, amounts);
    }

    void Register() override
    {
        OnCheckCast += SpellCheckCastFn(spell_metro_book_page::CheckCast);
        AfterHit += SpellHitFn(spell_metro_book_page::HandleAfterHit);
    }
};

// 1422009-1422013 attuning, 1422014 adding from the bags: cast by the server for the book window, does the work when finished
class spell_metro_book_request : public SpellScript
{
    void HandleAfterHit()
    {
        Player* player = GetCaster() ? GetCaster()->ToPlayer() : nullptr;
        if (!player)
            return;

        uint32 const spellId = GetSpellInfo()->Id;
        if (spellId != SPELL_ADD_FROM_BAGS)
        {
            HandleAttune(player, spellId - SPELL_ATTUNE_FIRST + 1);
            return;
        }

        Optional<BookData> book = GetBook(player);
        if (!book)
            return;

        if (book->PendingItem)
            HandleAdd(player, book->PendingItem);
        else
            HandleAddAll(player);
    }

    void Register() override
    {
        AfterHit += SpellHitFn(spell_metro_book_request::HandleAfterHit);
    }
};

void AddSC_mod_book_of_knowledge()
{
    new mod_book_of_knowledge_world();
    new mod_book_of_knowledge_player();
    RegisterSpellScript(spell_metro_book_scroll);
    RegisterSpellScript(spell_metro_book_page);
    RegisterSpellScript(spell_metro_book_request);

    TC_LOG_INFO("server.loading", "[BookOfKnowledge] Loaded: Attributes and Elements chapters, scroll spells 80899-80903 and 1422003-1422014.");
}
