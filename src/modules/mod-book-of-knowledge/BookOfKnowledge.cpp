/*
 * mod-book-of-knowledge for ForeverCore (TrinityCore).
 *
 * The Book of Knowledge: the Attributes, Elements, Class and Sets chapters.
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
 * Class (Warlock, Shaman and Paladin so far):
 * - Grimoires (metro_book_class_page; Shamans have Tablets, Paladins Librams, metro_book_class holds the word) each add 2% to one spell, demon or effect of the class. Only empowered spells count. Slots:
 *   1, a 2nd at level 40, a 3rd at 60, then 1 more for every 15 paragon levels (mod-paragon).
 * - The bonus is a hidden passive aura per spell, on the character or on the demon. SyncAuras checks once a second, between map
 *   updates, that exactly the right auras are there with the right amount; so logins, demons and slot changes need no code.
 * - Drops: any creature of a dungeon or raid that is not gray to the looter, only for the looter's own class and only for spells
 *   the character knows. Bosses: metro_book_dungeon_boss, plus what the server itself knows as a boss.
 * - Items that teach a spell (metro_book_spellbook, like Tablet of Flame Shock VI): when the looter already knows the spell, the drop
 *   becomes the empowered item for it. A spare copy in the bags is added to the book like one.
 * - Where a spell shares its class mask with others or has none (Searing Totem, Mana Tide Totem, Avenger's Shield), the aura is a dummy and spell_metro_book_exact_*
 *   raise the spells listed in metro_book_class_spell.
 * - A Grimoire in the book can be given up. 3 given up ones are turned into 1 for a spell of the player's choice.
 *
 * Sets (Warlock and Shaman so far):
 * - Pieces of item sets (metro_book_set, metro_book_set_piece, metro_book_set_bonus) are destroyed, one at a time, to write them
 *   into the book. Each set gives its own bonuses at its own piece counts, for good. A piece that is worn is never taken.
 * - The bonuses are the client's own set bonus spells, cast on the character the way Item.cpp does it for a worn set. The same
 *   spell counts once: from several sets of the book, or from the book and a worn set. SyncSetBonuses keeps it that way, once a
 *   second (the core removes a bonus by its spell when a worn set is taken off, and lets the same passive spell stack).
 * - 1301715 (Demonheart: 20% more mana from Life Tap) has no script in the server; spell_metro_book_life_tap does it, for the worn
 *   set too. Setting BookOfKnowledge.DemonheartLifeTap = 0 turns that off, for the day an upstream script does it.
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
 *   .bok empower <item>         -> 10 sec cast, then the Grimoire's spell takes a free slot
 *   .bok release <item>         -> frees the slot at once
 *   .bok give <item>            -> gives up one Grimoire of that spell
 *   .bok write <item>           -> 5 sec cast, turns 3 given up Grimoires into 1 of that spell
 *   with every STATE            -> [BOK]1:SPELLS:<slots>:<next slot>:<given up>:<item>,<points>,<0/1 empowered>:...
 *   with every sync             -> [BOK]1:CLASS:<class id>:<Grimoire>:<Grimoires>, then [BOK]1:GRIMOIRE:<item>:<spell>:<percent>:<name>:<text> per Grimoire
 *   .bok piece <item>           -> 10 sec cast (1422017), destroys that set piece from the bags and writes it into the book
 *   .bok sync sets              -> sync, and before it the sets: [BOK]1:SET:<set>:<name>:<source>,
 *                                  [BOK]1:PIECE:<set>:<slot>:<name>:<item>:<item>..., [BOK]1:BONUS:<set>:<pieces>:<spell>:<text>
 *   with every STATE            -> [BOK]1:SETS:<set>,<bits of the slots in the book>:...   (only sets with a piece)
 *                                  and [BOK]1:SPELLBOOK:<Grimoire's item>:<item> per teaching item that counts as one now
 *   errors                      -> [BOK]1:ERROR:<text>
 *   add, all and attune first answer [BOK]1:CAST:<seconds>: the server casts a spell on the player (1422014 for adding, 5 sec;
 *   1422009-1422013 for attuning, 10 sec) and does the work when the cast is finished. Moving or combat stops it.
 *
 * Storage: characters.character_book_of_knowledge (guid, chapter, entry, points). Chapter 1 = Attributes, entry = the stat
 * (0 Strength, 1 Agility, 2 Stamina, 3 Intellect, 4 Spirit, 5 Armor). Chapter 2 = Elements, entry = the element (0 Fire,
 * 1 Frost, 2 Nature, 3 Shadow, 4 Arcane). Chapter 0 = choices: entry 2 holds the attuned element (1-5) as its points.
 * Chapter 5 = Class, entry = the Grimoire's item, 0 = given up ones. Chapter 6 = empowered spells, entry = item, points 1 or 0.
 * Chapter 3 = Sets, entry = the set, points = one bit per slot in the book. (Chapter 4 is kept for Utility.)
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
 *       sql/custom/{world,hotfixes}/2026_12_26_96_..._book_of_knowledge_warlock.sql (Grimoires, bosses, spells 1422015-1422071)
 *       sql/custom/{world,hotfixes}/2026_12_26_98_..._book_of_knowledge_warlock_talents.sql (Conflagrate, Incinerate)
 *       sql/custom/{world,hotfixes}/2026_12_26_99_..._book_of_knowledge_sets.sql (sets, spell 1422017)
 *       sql/custom/{world,hotfixes}/2026_12_27_00_..._book_of_knowledge_shaman.sql (Tablets, spells 1422080-1422137, teaching items)
 *       sql/custom/world/2026_12_27_01_world_metro_book_of_knowledge_shaman_sets.sql (sets)
 *       sql/custom/world/2026_12_26_93_world_metro_book_of_knowledge_nature_rate.sql (chance multiplier per creature)
 */

#include "Chat.h"
#include "Config.h"
#include "Creature.h"
#include "DatabaseEnv.h"
#include "Formulas.h"
#include "InstanceScript.h"
#include "Item.h"
#include "ItemTemplate.h"
#include "Log.h"
#include "Loot.h"
#include "LootMgr.h"
#include "ObjectAccessor.h"
#include "Map.h"
#include "ObjectMgr.h"
#include "Pet.h"
#include "Player.h"
#include "Random.h"
#include "ScriptMgr.h"
#include "SpellAuraEffects.h"
#include "SpellAuras.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "SpellScript.h"
#include "StringConvert.h"
#include "Util.h"
#include "WorldSession.h"
#include <algorithm>
#include <array>
#include <cmath>
#include <map>
#include <mutex>
#include <set>
#include <string>
#include <unordered_map>
#include <unordered_set>
#include <vector>

// src/server/game/Loot/Loot.cpp calls this whenever a corpse or skinning loot was filled
TC_GAME_API extern void (*MetroLootFilled)(Loot& loot, Player* lootOwner);

namespace
{
    constexpr uint8 CHAPTER_CHOICES = 0;
    constexpr uint8 CHAPTER_ATTRIBUTES = 1;
    constexpr uint8 CHAPTER_ELEMENTS = 2;
    constexpr uint8 CHAPTER_SETS = 3;
    constexpr uint8 CHAPTER_CLASS = 5;
    constexpr uint8 CHAPTER_EMPOWERED = 6;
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
    constexpr uint32 SPELL_EMPOWER = 1422015;
    constexpr uint32 SPELL_WRITE_GRIMOIRE = 1422016;
    constexpr uint32 SPELL_WRITE_PIECE = 1422017;

    constexpr uint32 SPELL_DEMONHEART_LIFE_TAP = 1301715;

    constexpr uint32 GRIMOIRES_PER_WRITE = 3;

    // mod-paragon: hidden quest 993000 + n is rewarded when paragon level n is reached
    constexpr uint32 PARAGON_QUEST_FIRST = 993001;
    constexpr uint32 PARAGON_QUEST_LAST = 993500;
    constexpr uint32 PARAGON_LEVELS_PER_SLOT = 15;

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

    constexpr uint32 PET_ANY_BEAST = 1;     // metro_book_class_page.pet: a Hunter's pet can be almost any creature entry

    // metro_book_class_page: a Grimoire
    struct ClassPage
    {
        uint32 Item = 0;
        uint8 Class = 0;
        uint32 Sort = 0;
        uint32 Spell = 0;                   // must be known for the item to drop
        uint32 Aura = 0;                    // hidden passive aura with the bonus
        std::array<uint32, 2> Pets = { };   // demons the aura goes on, 0 = the character, PET_ANY_BEAST = any beast of a Hunter
        float Percent = 0.0f;
        uint32 Weight = 1;
        std::string Name;
        std::string Text;
    };

    std::vector<ClassPage> ClassPages;                  // in the order of the book, only read after server start
    std::unordered_set<uint32> DungeonBosses;

    // metro_book_spellbook: an item that teaches a spell and the page it counts for once the spell is known
    struct SpellBook
    {
        uint32 Spell = 0;
        uint32 Page = 0;
    };

    std::map<uint32, SpellBook> SpellBooks;             // by item
    std::unordered_map<uint32, uint32> ExactSpells;     // metro_book_class_spell: spell -> page's item
    std::map<uint8, std::pair<std::string, std::string>> ClassWords;    // metro_book_class: "Grimoire", "Grimoires"
    float GrimoireTrashChance = 0.05f;
    float GrimoireBossChance = 3.0f;

    struct SetSlot
    {
        std::string Name;
        std::vector<uint32> Items;          // versions of the piece, any of them fills the slot; lowest item level first
    };

    struct SetBonus
    {
        uint32 Pieces = 0;
        uint32 Spell = 0;
        std::string Text;
    };

    // metro_book_set with its pieces and bonuses
    struct BookSet
    {
        uint32 Id = 0;
        uint32 ClassMask = 0;
        std::string Name;
        std::string Source;
        std::map<uint8, SetSlot> Slots;
        std::vector<SetBonus> Bonuses;
    };

    std::vector<BookSet> BookSets;                      // in the order of the book, only read after server start
    bool DemonheartLifeTap = true;

    struct ClassEntry
    {
        uint32 Points = 0;
        bool Empowered = false;
    };

    struct BookData
    {
        std::array<uint32, BOOK_STATS> Points = { };
        std::array<uint32, BOOK_ELEMENTS> Elements = { };
        uint32 Attuned = 0;                 // 0 = none, else the element's index + 1
        uint32 PendingItem = 0;             // the item of the running cast; for adding, 0 = everything
        std::map<uint32, ClassEntry> Grimoires;         // by item
        uint32 GivenUp = 0;
        std::map<uint32, uint32> Sets;                  // by set, one bit per slot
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

    ClassPage const* FindClassPage(uint32 itemId)
    {
        for (ClassPage const& page : ClassPages)
            if (page.Item == itemId)
                return &page;

        return nullptr;
    }

    ClassPage const* FindClassPage(Player const* player, uint32 itemId)
    {
        ClassPage const* page = FindClassPage(itemId);
        return page && page->Class == player->GetClass() ? page : nullptr;
    }

    std::pair<std::string, std::string> GetClassWords(Player const* player)
    {
        auto itr = ClassWords.find(player->GetClass());
        return itr != ClassWords.end() ? itr->second : std::pair<std::string, std::string>("Grimoire", "Grimoires");
    }

    // The page a teaching item counts for, when the player already knows its spell.
    ClassPage const* FindSpellBookPage(Player const* player, uint32 itemId)
    {
        auto itr = SpellBooks.find(itemId);
        return itr != SpellBooks.end() && player->HasSpell(itr->second.Spell) ? FindClassPage(player, itr->second.Page) : nullptr;
    }

    // The bonus of an empowered page on a spell of the player, his pet or his totem, as a factor.
    float GetExactFactor(WorldObject const* caster, uint32 spellId)
    {
        Player const* player = caster ? caster->GetSpellModOwner() : nullptr;
        auto itr = ExactSpells.find(spellId);
        if (!player || itr == ExactSpells.end())
            return 1.0f;

        ClassPage const* page = FindClassPage(player, itr->second);
        AuraEffect const* effect = page ? player->GetAuraEffect(page->Aura, EFFECT_0) : nullptr;
        return effect ? 1.0f + float(effect->GetAmount()) / 100.0f : 1.0f;
    }

    uint32 GetParagonLevel(Player const* player)
    {
        uint32 level = 0;
        for (uint32 questId = PARAGON_QUEST_FIRST; questId <= PARAGON_QUEST_LAST && player->IsQuestRewarded(questId); ++questId)
            ++level;

        return level;
    }

    // 1 slot, 2 from level 40, 3 from level 60, then 1 more for every 15 paragon levels
    uint32 GetSlots(Player const* player)
    {
        if (player->GetLevel() < 40)
            return 1;
        if (player->GetLevel() < 60)
            return 2;

        return 3 + GetParagonLevel(player) / PARAGON_LEVELS_PER_SLOT;
    }

    std::string GetNextSlotText(Player const* player)
    {
        if (player->GetLevel() < 40)
            return "level 40";
        if (player->GetLevel() < 60)
            return "level 60";

        return "paragon level " + std::to_string((GetParagonLevel(player) / PARAGON_LEVELS_PER_SLOT + 1) * PARAGON_LEVELS_PER_SLOT);
    }

    uint32 CountEmpowered(BookData const& book)
    {
        uint32 count = 0;
        for (auto const& [itemId, entry] : book.Grimoires)
            if (entry.Empowered)
                ++count;

        return count;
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

        // at most 10 Grimoires per line, to stay below the length of a chat message
        std::string const spells = "[BOK]1:SPELLS:" + std::to_string(GetSlots(player)) + ":" + GetNextSlotText(player) + ":" + std::to_string(book->GivenUp);
        line = spells;
        uint32 count = 0;
        for (auto const& [itemId, entry] : book->Grimoires)
        {
            if (count && count % 10 == 0)
            {
                ChatHandler(player->GetSession()).SendSysMessage(line);
                line = spells;
            }

            line += ":" + std::to_string(itemId) + "," + std::to_string(entry.Points) + "," + (entry.Empowered ? "1" : "0");
            ++count;
        }

        ChatHandler(player->GetSession()).SendSysMessage(line);

        // about 10 characters per set
        line = "[BOK]1:SETS";
        for (auto const& [setId, setSlots] : book->Sets)
            line += ":" + std::to_string(setId) + "," + std::to_string(setSlots);

        ChatHandler(player->GetSession()).SendSysMessage(line + ":");
    }

    uint32 CountPieces(uint32 slots)
    {
        uint32 count = 0;
        for (; slots; slots &= slots - 1)
            ++count;

        return count;
    }

    // The set and slot of an item, for the player's class.
    std::pair<BookSet const*, uint8> FindPiece(Player const* player, uint32 itemId)
    {
        for (BookSet const& set : BookSets)
            if (set.ClassMask & player->GetClassMask())
                for (auto const& [slot, piece] : set.Slots)
                    if (std::find(piece.Items.begin(), piece.Items.end(), itemId) != piece.Items.end())
                        return { &set, slot };

        return { nullptr, uint8(0) };
    }

    // about 300 lines, so the addon asks for it only once after login or /reload
    void SendSets(Player* player)
    {
        ChatHandler handler(player->GetSession());
        for (BookSet const& set : BookSets)
        {
            if (!(set.ClassMask & player->GetClassMask()))
                continue;

            std::string const id = std::to_string(set.Id);
            handler.SendSysMessage("[BOK]1:SET:" + id + ":" + set.Name + ":" + set.Source);
            for (auto const& [slot, piece] : set.Slots)
            {
                std::string line = "[BOK]1:PIECE:" + id + ":" + std::to_string(uint32(slot)) + ":" + piece.Name;
                for (uint32 itemId : piece.Items)
                    line += ":" + std::to_string(itemId);
                handler.SendSysMessage(line);
            }

            for (SetBonus const& bonus : set.Bonuses)
                handler.SendSysMessage("[BOK]1:BONUS:" + id + ":" + std::to_string(bonus.Pieces) + ":" + std::to_string(bonus.Spell) + ":" + bonus.Text);
        }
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

        auto const words = GetClassWords(player);
        ChatHandler(player->GetSession()).SendSysMessage("[BOK]1:CLASS:" + std::to_string(uint32(player->GetClass())) + ":" + words.first + ":" + words.second);
        for (ClassPage const& page : ClassPages)
            if (page.Class == player->GetClass())
                ChatHandler(player->GetSession()).SendSysMessage("[BOK]1:GRIMOIRE:" + std::to_string(page.Item) + ":" + std::to_string(page.Spell)
                    + ":" + std::to_string(uint32(std::lround(page.Percent))) + ":" + page.Name + ":" + page.Text);

        for (auto const& [itemId, book] : SpellBooks)
            if (FindSpellBookPage(player, itemId))
                ChatHandler(player->GetSession()).SendSysMessage("[BOK]1:SPELLBOOK:" + std::to_string(book.Page) + ":" + std::to_string(itemId));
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

        // written also at 0: points can be given up and slots freed
        if (!book.Grimoires.empty())
            trans->PAppend("REPLACE INTO character_book_of_knowledge (guid, chapter, entry, points) VALUES ({}, {}, {}, {})",
                player->GetGUID().GetCounter(), uint32(CHAPTER_CLASS), 0, book.GivenUp);

        for (auto const& [itemId, entry] : book.Grimoires)
        {
            trans->PAppend("REPLACE INTO character_book_of_knowledge (guid, chapter, entry, points) VALUES ({}, {}, {}, {})",
                player->GetGUID().GetCounter(), uint32(CHAPTER_CLASS), itemId, entry.Points);
            trans->PAppend("REPLACE INTO character_book_of_knowledge (guid, chapter, entry, points) VALUES ({}, {}, {}, {})",
                player->GetGUID().GetCounter(), uint32(CHAPTER_EMPOWERED), itemId, uint32(entry.Empowered ? 1 : 0));
        }

        for (auto const& [setId, setSlots] : book.Sets)
            trans->PAppend("REPLACE INTO character_book_of_knowledge (guid, chapter, entry, points) VALUES ({}, {}, {}, {})",
                player->GetGUID().GetCounter(), uint32(CHAPTER_SETS), setId, setSlots);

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

    // Adds Grimoires (item, count) to the book. They must already be used up. A spell's first Grimoire takes a free slot by itself.
    bool AddGrimoires(Player* player, std::map<uint32, uint32> const& amounts)
    {
        uint32 const slots = GetSlots(player);
        BookData book;
        {
            std::lock_guard<std::mutex> lock(BookLock);
            auto itr = Books.find(player->GetGUID());
            if (itr == Books.end())
                return false;

            for (auto const& [itemId, amount] : amounts)
            {
                ClassEntry& entry = itr->second.Grimoires[itemId];
                if (!entry.Points && !entry.Empowered && CountEmpowered(itr->second) < slots)
                    entry.Empowered = true;
                entry.Points += amount;
            }
            book = itr->second;
        }

        SaveBook(player, book);

        for (auto const& [itemId, amount] : amounts)
        {
            ClassPage const* page = FindClassPage(itemId);
            if (!page)
                continue;

            ClassEntry const& entry = book.Grimoires[itemId];
            ChatHandler(player->GetSession()).PSendSysMessage("|cffffd100Book of Knowledge:|r %s +%u%% (%u%% in total%s).", page->Name.c_str(),
                uint32(std::lround(amount * page->Percent)), uint32(std::lround(entry.Points * page->Percent)), entry.Empowered ? "" : ", not empowered");
            TC_LOG_INFO("scripts", "[BookOfKnowledge] {} added {} Grimoire(s) of {}, now {}.", player->GetName(), amount, page->Name, entry.Points);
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
        // an item whose spell is already known can't be "used" any more, but it counts for the book
        if (FindSpellBookPage(player, itemId))
            return true;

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
        ClassPage const* classPage = FindClassPage(player, itemId);
        if (!classPage)
            classPage = FindSpellBookPage(player, itemId);
        if (!index && !page && !classPage)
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

        if (classPage)
        {
            if (uint32 const taken = TakeScrolls(player, itemId))
                AddGrimoires(player, { { classPage->Item, taken } });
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

        std::map<uint32, uint32> grimoires;
        for (ClassPage const& page : ClassPages)
            if (page.Class == player->GetClass() && CanUseScroll(player, page.Item))
                if (uint32 const taken = TakeScrolls(player, page.Item))
                    grimoires[page.Item] = taken;

        for (auto const& [itemId, book] : SpellBooks)
            if (FindSpellBookPage(player, itemId))
                if (uint32 const taken = TakeScrolls(player, itemId))
                    grimoires[book.Page] += taken;

        if (!any && !anyElement && grimoires.empty())
        {
            SendError(player, "You have nothing you can add.");
            return;
        }

        if (any)
            AddPoints(player, amounts);
        if (anyElement)
            AddElementPoints(player, elements);
        if (!grimoires.empty())
            AddGrimoires(player, grimoires);
    }

    // the finished cast of .bok empower <item>, and .bok release <item>
    void SetEmpowered(Player* player, uint32 itemId, bool empowered)
    {
        ClassPage const* page = FindClassPage(player, itemId);
        if (!page)
        {
            SendError(player, "Unknown spell.");
            return;
        }

        if (!CanAddFromBags(player))
            return;

        uint32 const slots = GetSlots(player);
        char const* error = nullptr;
        BookData book;
        {
            std::lock_guard<std::mutex> lock(BookLock);
            auto itr = Books.find(player->GetGUID());
            if (itr == Books.end())
                return;

            auto entry = itr->second.Grimoires.find(itemId);
            if (entry == itr->second.Grimoires.end() || (empowered && !entry->second.Points))
                error = "You have nothing in your book for that spell yet.";
            else if (empowered && !entry->second.Empowered && CountEmpowered(itr->second) >= slots)
                error = "All your slots are taken. Free one first.";
            else
                entry->second.Empowered = empowered;
            book = itr->second;
        }

        if (error)
        {
            SendError(player, error);
            return;
        }

        SaveBook(player, book);
        ChatHandler(player->GetSession()).PSendSysMessage(empowered ? "|cffffd100Book of Knowledge:|r %s is now empowered." : "|cffffd100Book of Knowledge:|r %s is no longer empowered.",
            page->Name.c_str());
        SendState(player);
    }

    // .bok give <item>: one Grimoire of that spell leaves the book
    void GiveUpGrimoire(Player* player, uint32 itemId)
    {
        ClassPage const* page = FindClassPage(player, itemId);
        if (!page)
        {
            SendError(player, "Unknown spell.");
            return;
        }

        if (!CanAddFromBags(player))
            return;

        bool done = false;
        BookData book;
        {
            std::lock_guard<std::mutex> lock(BookLock);
            auto itr = Books.find(player->GetGUID());
            if (itr == Books.end())
                return;

            auto entry = itr->second.Grimoires.find(itemId);
            if (entry != itr->second.Grimoires.end() && entry->second.Points)
            {
                if (!--entry->second.Points)
                    entry->second.Empowered = false;
                ++itr->second.GivenUp;
                done = true;
            }
            book = itr->second;
        }

        if (!done)
        {
            SendError(player, "You have nothing in your book for that spell yet.");
            return;
        }

        SaveBook(player, book);
        ChatHandler(player->GetSession()).PSendSysMessage("|cffffd100Book of Knowledge:|r you gave up a %s of %s. %u of %u for a new one.",
            GetClassWords(player).first.c_str(), page->Name.c_str(), book.GivenUp, GRIMOIRES_PER_WRITE);
        SendState(player);
    }

    // the finished cast of .bok write <item>
    void WriteGrimoire(Player* player, uint32 itemId)
    {
        if (!FindClassPage(player, itemId) || !CanAddFromBags(player))
            return;

        bool done = false;
        {
            std::lock_guard<std::mutex> lock(BookLock);
            auto itr = Books.find(player->GetGUID());
            if (itr != Books.end() && itr->second.GivenUp >= GRIMOIRES_PER_WRITE)
            {
                itr->second.GivenUp -= GRIMOIRES_PER_WRITE;
                done = true;
            }
        }

        if (done)
            AddGrimoires(player, { { itemId, 1 } });    // saves the given up ones too
        else
            SendError(player, "You need 3 given up " + GetClassWords(player).second + ".");
    }

    // One copy of the item in the bags (never a worn one), without an enchantment if there is a choice.
    Item* FindPieceInBags(Player* player, uint32 itemId)
    {
        Item* found = nullptr;
        player->ForEachItem(ItemSearchLocation::Inventory, [&](Item* item)
        {
            if (item->GetEntry() != itemId)
                return ItemSearchCallbackResult::Continue;

            found = item;
            return item->GetEnchantmentId(PERM_ENCHANTMENT_SLOT) ? ItemSearchCallbackResult::Continue : ItemSearchCallbackResult::Stop;
        });

        return found;
    }

    // Everything a piece needs to go into the book, checked when the cast starts and again when it is finished.
    bool CanWritePiece(Player* player, uint32 itemId)
    {
        auto const [set, slot] = FindPiece(player, itemId);
        Optional<BookData> book = GetBook(player);
        char const* error = nullptr;
        if (!set)
            error = "That item is not part of a set in your book.";
        else if (!CanAddFromBags(player) || !book)
            return false;
        else if (auto itr = book->Sets.find(set->Id); itr != book->Sets.end() && (itr->second & (1u << slot)))
            error = "That piece is already in your book.";
        else if (!CanUseScroll(player, itemId))
            error = "You can't use that item yet.";
        else if (!FindPieceInBags(player, itemId))
            error = "That piece is not in your bags. Take it off first if you are wearing it.";

        if (error)
            SendError(player, error);

        return !error;
    }

    // the finished cast of .bok piece <item>
    void WritePiece(Player* player, uint32 itemId)
    {
        if (!CanWritePiece(player, itemId))
            return;

        auto const [set, slot] = FindPiece(player, itemId);
        Item* item = FindPieceInBags(player, itemId);
        std::string const itemName = item->GetTemplate()->GetName(DEFAULT_LOCALE);
        BookData book;
        {
            std::lock_guard<std::mutex> lock(BookLock);
            auto itr = Books.find(player->GetGUID());
            if (itr == Books.end())
                return;

            itr->second.Sets[set->Id] |= 1u << slot;
            book = itr->second;
        }

        player->DestroyItem(item->GetBagSlot(), item->GetSlot(), true);
        SaveBook(player, book);

        uint32 const pieces = CountPieces(book.Sets[set->Id]);
        ChatHandler(player->GetSession()).PSendSysMessage("|cffffd100Book of Knowledge:|r %s is written into your book. %s: %u of %u pieces.",
            itemName.c_str(), set->Name.c_str(), pieces, uint32(set->Slots.size()));
        for (SetBonus const& bonus : set->Bonuses)
            if (bonus.Pieces == pieces)
                ChatHandler(player->GetSession()).PSendSysMessage("|cffffd100Book of Knowledge:|r set bonus: %s.", bonus.Text.c_str());

        TC_LOG_INFO("scripts", "[BookOfKnowledge] {} wrote {} ({}) into the book, {} now has {} pieces.", player->GetName(), itemName, itemId, set->Name, pieces);
        SendState(player);
    }

    // Starts the cast that does the work when it is finished (spell_metro_book_request).
    void StartCast(Player* player, uint32 spellId, uint32 seconds)
    {
        if (player->CastSpell(player, spellId) == SPELL_CAST_OK)
            ChatHandler(player->GetSession()).SendSysMessage("[BOK]1:CAST:" + std::to_string(seconds));
        else
            SendError(player, "You can't do that right now. Stand still and finish what you are casting.");
    }

    // Remembers the item for the cast that is about to start. False when a cast is running: that one keeps its own item.
    bool SetPending(Player* player, uint32 itemId)
    {
        if (player->IsNonMeleeSpellCast(false))
        {
            SendError(player, "You are already casting.");
            return false;
        }

        std::lock_guard<std::mutex> lock(BookLock);
        auto itr = Books.find(player->GetGUID());
        if (itr != Books.end())
            itr->second.PendingItem = itemId;

        return true;
    }

    // .bok empower <item>
    void RequestEmpower(Player* player, uint32 itemId)
    {
        Optional<BookData> book = GetBook(player);
        if (!book || !FindClassPage(player, itemId))
        {
            SendError(player, "Unknown spell.");
            return;
        }

        if (!CanAddFromBags(player))
            return;

        ClassEntry const entry = book->Grimoires[itemId];
        if (!entry.Points)
        {
            SendError(player, "You have nothing in your book for that spell yet.");
            return;
        }

        if (!entry.Empowered && CountEmpowered(*book) >= GetSlots(player))
        {
            SendError(player, "All your slots are taken. Free one first.");
            return;
        }

        if (SetPending(player, itemId))
            StartCast(player, SPELL_EMPOWER, 10);
    }

    // .bok write <item>
    void RequestWrite(Player* player, uint32 itemId)
    {
        Optional<BookData> book = GetBook(player);
        ClassPage const* page = FindClassPage(player, itemId);
        if (!book || !page)
        {
            SendError(player, "Unknown spell.");
            return;
        }

        if (!CanAddFromBags(player))
            return;

        if (book->GivenUp < GRIMOIRES_PER_WRITE)
        {
            SendError(player, "You need 3 given up " + GetClassWords(player).second + ".");
            return;
        }

        if (!player->HasSpell(page->Spell))
        {
            SendError(player, "You don't know that spell yet.");
            return;
        }

        if (SetPending(player, itemId))
            StartCast(player, SPELL_WRITE_GRIMOIRE, 5);
    }

    // .bok piece <item>
    void RequestPiece(Player* player, uint32 itemId)
    {
        if (CanWritePiece(player, itemId) && SetPending(player, itemId))
            StartCast(player, SPELL_WRITE_PIECE, 10);
    }

    // .bok add <item id> and .bok all (item 0): the checks that can be made before the cast
    void RequestAdd(Player* player, uint32 itemId)
    {
        if (itemId && !FindStatByItem(itemId) && !FindPage(itemId) && !FindClassPage(player, itemId) && !FindSpellBookPage(player, itemId))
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

            for (ClassPage const& classPage : ClassPages)
                found = found || (classPage.Class == player->GetClass() && player->GetItemCount(classPage.Item) > 0 && CanUseScroll(player, classPage.Item));

            for (auto const& [bookItem, book] : SpellBooks)
                found = found || (player->GetItemCount(bookItem) > 0 && FindSpellBookPage(player, bookItem));
        }

        if (!found)
        {
            SendError(player, "You have nothing you can add.");
            return;
        }

        if (SetPending(player, itemId))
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

    void LoadClassPages()
    {
        ClassPages.clear();
        DungeonBosses.clear();

        if (QueryResult result = WorldDatabase.Query("SELECT `item`, `class`, `sort`, `spell`, `aura`, `pet`, `pet2`, `percent`, `weight`, `name`, `text` FROM `metro_book_class_page` ORDER BY `class`, `sort`"))
        {
            do
            {
                Field* fields = result->Fetch();
                ClassPage page;
                page.Item = fields[0].GetUInt32();
                page.Class = fields[1].GetUInt8();
                page.Sort = fields[2].GetUInt16();
                page.Spell = fields[3].GetUInt32();
                page.Aura = fields[4].GetUInt32();
                page.Pets = { fields[5].GetUInt32(), fields[6].GetUInt32() };
                page.Percent = fields[7].GetFloat();
                page.Weight = fields[8].GetUInt16();
                page.Name = fields[9].GetString();
                page.Text = fields[10].GetString();
                if (!sObjectMgr->GetItemTemplate(page.Item) || !sSpellMgr->GetSpellInfo(page.Spell, DIFFICULTY_NONE) || !sSpellMgr->GetSpellInfo(page.Aura, DIFFICULTY_NONE))
                {
                    TC_LOG_ERROR("sql.sql", "[BookOfKnowledge] metro_book_class_page: item {}, its spell {} or its aura {} does not exist, skipped.", page.Item, page.Spell, page.Aura);
                    continue;
                }

                ClassPages.push_back(page);
            } while (result->NextRow());
        }

        if (QueryResult result = WorldDatabase.Query("SELECT `creature` FROM `metro_book_dungeon_boss`"))
        {
            do
                DungeonBosses.insert(result->Fetch()[0].GetUInt32());
            while (result->NextRow());
        }

        ClassWords.clear();
        if (QueryResult result = WorldDatabase.Query("SELECT `class`, `singular`, `plural` FROM `metro_book_class`"))
        {
            do
            {
                Field* fields = result->Fetch();
                ClassWords[fields[0].GetUInt8()] = { fields[1].GetString(), fields[2].GetString() };
            } while (result->NextRow());
        }

        SpellBooks.clear();
        if (QueryResult result = WorldDatabase.Query("SELECT `item`, `spell`, `page` FROM `metro_book_spellbook`"))
        {
            do
            {
                Field* fields = result->Fetch();
                uint32 const itemId = fields[0].GetUInt32();
                SpellBook book;
                book.Spell = fields[1].GetUInt32();
                book.Page = fields[2].GetUInt32();
                if (!sObjectMgr->GetItemTemplate(itemId) || !sSpellMgr->GetSpellInfo(book.Spell, DIFFICULTY_NONE) || !FindClassPage(book.Page))
                {
                    TC_LOG_ERROR("sql.sql", "[BookOfKnowledge] metro_book_spellbook: item {}, its spell {} or its page {} does not exist, skipped.", itemId, book.Spell, book.Page);
                    continue;
                }

                SpellBooks[itemId] = book;
            } while (result->NextRow());
        }

        ExactSpells.clear();
        if (QueryResult result = WorldDatabase.Query("SELECT `spell`, `item` FROM `metro_book_class_spell`"))
        {
            do
                ExactSpells[result->Fetch()[0].GetUInt32()] = result->Fetch()[1].GetUInt32();
            while (result->NextRow());
        }

        GrimoireTrashChance = sConfigMgr->GetFloatDefault("BookOfKnowledge.GrimoireChance.Trash", 0.05f, true);
        GrimoireBossChance = sConfigMgr->GetFloatDefault("BookOfKnowledge.GrimoireChance.Boss", 3.0f, true);

        TC_LOG_INFO("server.loading", "[BookOfKnowledge] Class: {} Grimoires and Tablets, {} teaching items, {} dungeon bosses. Chances {}% and {}%.",
            ClassPages.size(), SpellBooks.size(), DungeonBosses.size(), GrimoireTrashChance, GrimoireBossChance);
    }

    void LoadSets()
    {
        BookSets.clear();
        std::map<uint32, std::size_t> index;

        if (QueryResult result = WorldDatabase.Query("SELECT `id`, `classes`, `name`, `source` FROM `metro_book_set` ORDER BY `sort`, `id`"))
        {
            do
            {
                Field* fields = result->Fetch();
                BookSet set;
                set.Id = fields[0].GetUInt32();
                set.ClassMask = fields[1].GetUInt32();
                set.Name = fields[2].GetString();
                set.Source = fields[3].GetString();
                index[set.Id] = BookSets.size();
                BookSets.push_back(set);
            } while (result->NextRow());
        }

        uint32 items = 0;
        if (QueryResult result = WorldDatabase.Query("SELECT `set`, `slot`, `item`, `name` FROM `metro_book_set_piece` ORDER BY `set`, `slot`, `sort`, `item`"))
        {
            do
            {
                Field* fields = result->Fetch();
                uint32 const setId = fields[0].GetUInt32();
                uint8 const slot = fields[1].GetUInt8();
                uint32 const itemId = fields[2].GetUInt32();
                auto itr = index.find(setId);
                if (itr == index.end() || slot > 31 || !sObjectMgr->GetItemTemplate(itemId))
                {
                    TC_LOG_ERROR("sql.sql", "[BookOfKnowledge] metro_book_set_piece: set {}, slot {} or item {} does not exist, skipped.", setId, slot, itemId);
                    continue;
                }

                SetSlot& piece = BookSets[itr->second].Slots[slot];
                piece.Name = fields[3].GetString();
                piece.Items.push_back(itemId);
                ++items;
            } while (result->NextRow());
        }

        if (QueryResult result = WorldDatabase.Query("SELECT `set`, `pieces`, `spell`, `text` FROM `metro_book_set_bonus` ORDER BY `set`, `pieces`, `spell`"))
        {
            do
            {
                Field* fields = result->Fetch();
                uint32 const setId = fields[0].GetUInt32();
                SetBonus bonus;
                bonus.Pieces = fields[1].GetUInt8();
                bonus.Spell = fields[2].GetUInt32();
                bonus.Text = fields[3].GetString();
                auto itr = index.find(setId);
                SpellInfo const* spellInfo = sSpellMgr->GetSpellInfo(bonus.Spell, DIFFICULTY_NONE);
                if (itr == index.end() || !spellInfo || !spellInfo->IsPassive())
                {
                    TC_LOG_ERROR("sql.sql", "[BookOfKnowledge] metro_book_set_bonus: set {} does not exist or spell {} is not a passive spell, skipped.", setId, bonus.Spell);
                    continue;
                }

                BookSets[itr->second].Bonuses.push_back(bonus);
            } while (result->NextRow());
        }

        DemonheartLifeTap = sConfigMgr->GetBoolDefault("BookOfKnowledge.DemonheartLifeTap", true, true);

        TC_LOG_INFO("server.loading", "[BookOfKnowledge] Sets: {} sets, {} items.", BookSets.size(), items);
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

    bool IsGrimoireBoss(Creature const* creature)
    {
        if (DungeonBosses.count(creature->GetEntry()) || creature->IsDungeonBoss() || creature->isWorldBoss())
            return true;

        InstanceScript const* instance = creature->GetInstanceScript();
        return instance && instance->GetBossDungeonEncounter(creature);
    }

    // A Grimoire for the looter's class, from anything in a dungeon or raid that is not gray to the looter.
    void RollGrimoire(Loot& loot, Player const* lootOwner, Creature const* creature)
    {
        if (!creature->GetMap()->IsDungeon() || creature->IsCritter() || creature->GetLevel() <= Trinity::XP::GetGrayLevel(lootOwner->GetLevel()))
            return;

        bool const boss = IsGrimoireBoss(creature);
        if ((creature->IsSummon() && !boss) || !roll_chance(boss ? GrimoireBossChance : GrimoireTrashChance))
            return;

        std::vector<ClassPage const*> known;
        uint32 totalWeight = 0;
        for (ClassPage const& page : ClassPages)
        {
            if (page.Class != lootOwner->GetClass() || !page.Weight || !lootOwner->HasSpell(page.Spell))
                continue;

            known.push_back(&page);
            totalWeight += page.Weight;
        }

        if (known.empty())
            return;

        uint32 pick = urand(1, totalWeight);
        for (ClassPage const* page : known)
        {
            if (pick <= page->Weight)
            {
                loot.AddItem(LootStoreItem(page->Item, LootStoreItem::Type::Item, 100.0f, false, LOOT_MODE_DEFAULT, 0, 1, 1));
                TC_LOG_INFO("scripts", "[BookOfKnowledge] {} ({}) dropped a Grimoire of {} for {}.", creature->GetName(), creature->GetEntry(), page->Name, lootOwner->GetName());
                return;
            }

            pick -= page->Weight;
        }
    }

    // Puts the hidden aura of a Grimoire on a character or demon with the right amount, or takes it off (amount 0).
    void SyncAura(Unit* unit, uint32 auraId, float amount)
    {
        AuraEffect const* effect = unit->GetAuraEffect(auraId, EFFECT_0);
        if (effect && amount > 0.0f && std::fabs(float(effect->GetAmount()) - amount) < 0.01f)
            return;

        if (effect)
            unit->RemoveAurasDueToSpell(auraId);

        if (amount > 0.0f)
            unit->CastSpell(unit, auraId, CastSpellExtraArgs(TRIGGERED_FULL_MASK)
                .AddSpellMod(SPELLVALUE_BASE_POINT0, amount).AddSpellMod(SPELLVALUE_BASE_POINT1, amount));
    }

    // True when the bonus of this page belongs on the pet that is out.
    bool IsPetOfPage(Pet const* pet, ClassPage const& page)
    {
        if (page.Pets[0] == PET_ANY_BEAST)
            return pet->getPetType() == HUNTER_PET;

        return pet->GetEntry() == page.Pets[0] || pet->GetEntry() == page.Pets[1];
    }

    void SyncAuras(Player* player, BookData const& book)
    {
        // more empowered than slots can only happen when a GM lowers the level: the last ones wait
        uint32 slots = GetSlots(player);
        Pet* pet = player->GetPet();
        if (pet && (!pet->IsInWorld() || !pet->IsAlive()))
            pet = nullptr;

        for (ClassPage const& page : ClassPages)
        {
            if (page.Class != player->GetClass())
                continue;

            float amount = 0.0f;
            auto itr = book.Grimoires.find(page.Item);
            if (itr != book.Grimoires.end() && itr->second.Empowered && slots)
            {
                --slots;
                amount = itr->second.Points * page.Percent;
            }

            if (!page.Pets[0])
                SyncAura(player, page.Aura, amount);
            else if (pet)
                SyncAura(pet, page.Aura, IsPetOfPage(pet, page) ? amount : 0.0f);
        }
    }

    // Every reached set bonus of the book is on the character exactly once, whether from the book or from a worn set.
    void SyncSetBonuses(Player* player, BookData const& book)
    {
        std::set<uint32> spells;
        for (BookSet const& set : BookSets)
        {
            auto itr = book.Sets.find(set.Id);
            if (itr == book.Sets.end() || !(set.ClassMask & player->GetClassMask()))
                continue;

            uint32 const pieces = CountPieces(itr->second);
            for (SetBonus const& bonus : set.Bonuses)
                if (bonus.Pieces <= pieces)
                    spells.insert(bonus.Spell);
        }

        for (uint32 spellId : spells)
        {
            // auras of equipped items with the same spell (a robe with "+23 spell damage") have a cast item; they are not set bonuses
            std::vector<Aura*> auras;
            auto const range = player->GetOwnedAuras().equal_range(spellId);
            for (auto itr = range.first; itr != range.second; ++itr)
                if (!itr->second->IsRemoved() && itr->second->GetCastItemGUID().IsEmpty())
                    auras.push_back(itr->second);

            // some only work in certain zones: the cast fails elsewhere and is tried again
            if (auras.empty())
                player->CastSpell(player, spellId, CastSpellExtraArgs(TRIGGERED_FULL_MASK));

            for (std::size_t i = 1; i < auras.size(); ++i)
                player->RemoveOwnedAura(auras[i]);
        }
    }

    // A teaching item (Tablet of Flame Shock VI) for a spell the looter already knows becomes the empowered item for that spell.
    void ReplaceKnownSpellBooks(Loot& loot, Player const* lootOwner)
    {
        for (LootItem& lootItem : loot.items)
        {
            if (lootItem.type != LootItemType::Item)
                continue;

            ClassPage const* page = FindSpellBookPage(lootOwner, lootItem.itemid);
            if (!page)
                continue;

            TC_LOG_INFO("scripts", "[BookOfKnowledge] {} already knows the spell of item {}: it drops as the empowered item for {}.", lootOwner->GetName(), lootItem.itemid, page->Name);
            lootItem.itemid = page->Item;
            lootItem.randomBonusListId = 0;
            lootItem.BonusListIDs.clear();
        }
    }

    // Called by Loot.cpp while a loot is filled, before the looters get their access. Runs on several map threads at once.
    void OnLootFilled(Loot& loot, Player* lootOwner)
    {
        ReplaceKnownSpellBooks(loot, lootOwner);

        bool const skinning = loot.loot_type == LOOT_SKINNING;
        if ((!skinning && loot.loot_type != LOOT_CORPSE) || !loot.GetOwnerGUID().IsCreatureOrVehicle())
            return;

        Creature const* creature = ObjectAccessor::GetCreature(*lootOwner, loot.GetOwnerGUID());
        if (!creature)
            return;

        if (!skinning)
            RollGrimoire(loot, lootOwner, creature);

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
        LoadClassPages();
        LoadSets();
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

    // Once a second, between map updates (no map thread is running), so the auras can be changed safely.
    void OnUpdate(uint32 diff) override
    {
        _timer += diff;
        if (_timer < 1000)
            return;

        _timer = 0;

        std::vector<std::pair<ObjectGuid, BookData>> books;
        {
            std::lock_guard<std::mutex> lock(BookLock);
            for (auto const& [guid, book] : Books)
                if (!book.Grimoires.empty() || !book.Sets.empty())
                    books.emplace_back(guid, book);
        }

        for (auto const& [guid, book] : books)
            if (Player* player = ObjectAccessor::FindPlayer(guid))
                if (player->IsInWorld() && !player->IsBeingTeleported())
                {
                    SyncAuras(player, book);
                    SyncSetBonuses(player, book);
                }
    }

private:
    uint32 _timer = 0;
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

        if (QueryResult result = CharacterDatabase.PQuery("SELECT chapter, entry, points FROM character_book_of_knowledge WHERE guid = {} AND chapter IN ({}, {}, {}, {}, {})",
            player->GetGUID().GetCounter(), uint32(CHAPTER_CHOICES), uint32(CHAPTER_ELEMENTS), uint32(CHAPTER_CLASS), uint32(CHAPTER_EMPOWERED), uint32(CHAPTER_SETS)))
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
                else if (chapter == CHAPTER_CLASS && !entry)
                    book.GivenUp = points;
                else if (chapter == CHAPTER_CLASS)
                    book.Grimoires[entry].Points = points;
                else if (chapter == CHAPTER_SETS)
                    book.Sets[entry] = points;
                else if (chapter == CHAPTER_EMPOWERED)
                    book.Grimoires[entry].Empowered = points != 0;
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

    // new slots at level 40 and 60
    void OnLevelChanged(Player* player, uint8 /*oldLevel*/) override
    {
        SendState(player);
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

        bool const withSets = words.size() == 3 && words[1] == "sync" && words[2] == "sets";
        if (withSets || (words.size() == 2 && words[1] == "sync"))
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
                if (withSets)
                    SendSets(player);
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

        if (words.size() == 3 && (words[1] == "empower" || words[1] == "release" || words[1] == "give" || words[1] == "write" || words[1] == "piece"))
        {
            if (Optional<uint32> itemId = Trinity::StringTo<uint32>(words[2]))
            {
                if (words[1] == "empower")
                    RequestEmpower(player, *itemId);
                else if (words[1] == "release")
                    SetEmpowered(player, *itemId, false);
                else if (words[1] == "give")
                    GiveUpGrimoire(player, *itemId);
                else if (words[1] == "piece")
                    RequestPiece(player, *itemId);
                else
                    RequestWrite(player, *itemId);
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

// 1422020-1422043, 1422080-1422107: a Grimoire or Tablet used from the bags
class spell_metro_book_grimoire : public SpellScript
{
    // the Grimoire's item, set when the cast starts
    uint32 _item = 0;

    SpellCastResult CheckCast()
    {
        Player* player = GetCaster() ? GetCaster()->ToPlayer() : nullptr;
        Item* castItem = GetCastItem();
        if (!player || !castItem || !FindClassPage(player, castItem->GetEntry()) || !GetBook(player))
            return SPELL_FAILED_DONT_REPORT;

        _item = castItem->GetEntry();
        return SPELL_CAST_OK;
    }

    void HandleAfterHit()
    {
        Player* player = GetCaster() ? GetCaster()->ToPlayer() : nullptr;
        if (!player || !_item)
            return;

        uint32 const itemId = _item;
        _item = 0;
        AddGrimoires(player, { { itemId, 1 } });
    }

    void Register() override
    {
        OnCheckCast += SpellCheckCastFn(spell_metro_book_grimoire::CheckCast);
        AfterHit += SpellHitFn(spell_metro_book_grimoire::HandleAfterHit);
    }
};

// 31818: the mana gained from Life Tap (cast by the core's Life Tap script, which takes the health itself)
class spell_metro_book_life_tap : public SpellScript
{
    static constexpr uint32 SPELL_LIFE_TAP = 1454;

    void HandleEnergize(SpellEffIndex /*effIndex*/)
    {
        for (ClassPage const& page : ClassPages)
            if (page.Spell == SPELL_LIFE_TAP)
                if (AuraEffect const* effect = GetCaster()->GetAuraEffect(page.Aura, EFFECT_0))
                    SetEffectValue(GetEffectValue() * (1.0 + double(effect->GetAmount()) / 100.0));

        // Demonheart, 5 pieces: 20% (the base points of the spell)
        if (DemonheartLifeTap)
            if (AuraEffect const* effect = GetCaster()->GetAuraEffect(SPELL_DEMONHEART_LIFE_TAP, EFFECT_0))
                SetEffectValue(GetEffectValue() * (1.0 + double(effect->GetAmount()) / 100.0));
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_metro_book_life_tap::HandleEnergize, EFFECT_0, SPELL_EFFECT_ENERGIZE);
    }
};

// Drain Life, Siphon Life: the healing is made from the damage, which already has the bonus; the spell modifier would add it again.
// Health Funnel: the health it costs the warlock would go up too. Both are ticks on the caster, so the bonus is taken out there.
class spell_metro_book_leech : public AuraScript
{
    void CalcAmount(AuraEffect const* /*aurEff*/, Unit* victim, int32& /*amount*/, int32& /*flatMod*/, float& pctMod)
    {
        Unit* caster = GetCaster();
        if (!caster || victim != caster)
            return;

        for (ClassPage const& page : ClassPages)
            for (SpellEffIndex index : { EFFECT_0, EFFECT_1 })
                if (AuraEffect const* effect = caster->GetAuraEffect(page.Aura, index))
                    if (effect->GetAuraType() == SPELL_AURA_ADD_PCT_MODIFIER && effect->GetMiscValue() == int32(SpellModOp::PeriodicHealingAndDamage)
                        && effect->IsAffectingSpell(GetSpellInfo()))
                        pctMod /= 1.0f + float(effect->GetAmount()) / 100.0f;
    }

    void Register() override
    {
        DoEffectCalcDamageAndHealing += AuraEffectCalcDamageFn(spell_metro_book_leech::CalcAmount, EFFECT_ALL, SPELL_AURA_ANY);
    }
};

// Spells of metro_book_class_spell that deal damage or heal (Searing Totem's attacks)
class spell_metro_book_exact_damage : public SpellScript
{
    void CalcAmount(SpellEffectInfo const& /*spellEffectInfo*/, Unit* /*victim*/, int32& /*amount*/, int32& /*flatMod*/, float& pctMod)
    {
        pctMod *= GetExactFactor(GetCaster(), GetSpellInfo()->Id);
    }

    void Register() override
    {
        CalcDamage += SpellCalcDamageFn(spell_metro_book_exact_damage::CalcAmount);
        CalcHealing += SpellCalcHealingFn(spell_metro_book_exact_damage::CalcAmount);
    }
};

// Spells of metro_book_class_spell that give mana (Seal and Judgement of Wisdom)
class spell_metro_book_exact_energize : public SpellScript
{
    void HandleEnergize(SpellEffIndex /*effIndex*/)
    {
        SetEffectValue(std::round(GetEffectValue() * GetExactFactor(GetCaster(), GetSpellInfo()->Id)));
    }

    void Register() override
    {
        OnEffectHitTarget += SpellEffectFn(spell_metro_book_exact_energize::HandleEnergize, EFFECT_0, SPELL_EFFECT_ENERGIZE);
    }
};

// Auras of metro_book_class_spell (the mana of Mana Tide Totem, the Paladin's resistance auras): their amount
class spell_metro_book_exact_aura : public AuraScript
{
    void CalcAmount(AuraEffect const* /*aurEff*/, SpellEffectValue& amount, bool& /*canBeRecalculated*/)
    {
        amount *= GetExactFactor(GetCaster(), GetSpellInfo()->Id);
    }

    void Register() override
    {
        DoEffectCalcAmount += AuraEffectCalcAmountFn(spell_metro_book_exact_aura::CalcAmount, EFFECT_0, SPELL_AURA_ANY);
    }
};

// 1422009-1422013 attuning, 1422014 adding from the bags, 1422015 empowering, 1422016 writing, 1422017 a set piece: cast by the server for the book window, does the work when finished
class spell_metro_book_request : public SpellScript
{
    void HandleAfterHit()
    {
        Player* player = GetCaster() ? GetCaster()->ToPlayer() : nullptr;
        if (!player)
            return;

        uint32 const spellId = GetSpellInfo()->Id;
        if (spellId < SPELL_ADD_FROM_BAGS)
        {
            HandleAttune(player, spellId - SPELL_ATTUNE_FIRST + 1);
            return;
        }

        Optional<BookData> book = GetBook(player);
        if (!book)
            return;

        if (spellId == SPELL_EMPOWER)
            SetEmpowered(player, book->PendingItem, true);
        else if (spellId == SPELL_WRITE_GRIMOIRE)
            WriteGrimoire(player, book->PendingItem);
        else if (spellId == SPELL_WRITE_PIECE)
            WritePiece(player, book->PendingItem);
        else if (book->PendingItem)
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
    RegisterSpellScript(spell_metro_book_grimoire);
    RegisterSpellScript(spell_metro_book_life_tap);
    RegisterSpellScript(spell_metro_book_leech);
    RegisterSpellScript(spell_metro_book_exact_damage);
    RegisterSpellScript(spell_metro_book_exact_energize);
    RegisterSpellScript(spell_metro_book_exact_aura);

    TC_LOG_INFO("server.loading", "[BookOfKnowledge] Loaded: Attributes, Elements, Class and Sets chapters, spells 80899-80903 and 1422003-1422137.");
}
