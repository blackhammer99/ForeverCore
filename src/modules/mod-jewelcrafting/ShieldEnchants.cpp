/*
 * mod-jewelcrafting: shield enchant formulas from Scrap Gear (Dec 2026).
 *
 * Shield and block effects of items became Enchanting formulas ("Formula: Enchant Shield - Argent Dawn"), hotfix file
 * 2026_12_14_96_hotfixes_metro_shield_enchants.sql. The enchantment puts the original item's own equip spell on the player
 * (enchantment effect 3), so the item's fixes and scripts work the same. Shields only (the recipe spell's equipped item rule).
 *
 * Scrapping an item that carries the effect gives the formula (ScrapGear.cpp asks GetShieldEnchantFormulasForScrap()), unless
 * the player already knows the enchant or has the formula in the bags or bank. World tables
 * (2026_12_14_96_world_metro_shield_enchants.sql):
 *   metro_shield_enchant         effect_id, name, formula_item, recipe_spell, enchant_id
 *   metro_shield_enchant_source  item_id, effect_id
 */

#include "DatabaseEnv.h"
#include "Log.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "SpellMgr.h"
#include <string>
#include <unordered_map>
#include <utility>
#include <vector>

namespace
{
    struct ShieldEnchant
    {
        uint32 EffectId = 0;
        std::string Name;
        uint32 FormulaItem = 0;
        uint32 RecipeSpell = 0;
    };

    // loaded once at server start, read only afterwards
    std::vector<ShieldEnchant> shieldEnchants;
    std::unordered_map<uint32, std::vector<size_t>> enchantIndexBySourceItem;

    void LoadShieldEnchants()
    {
        shieldEnchants.clear();
        enchantIndexBySourceItem.clear();

        std::unordered_map<uint32, size_t> indexByEffect;
        if (QueryResult result = WorldDatabase.Query("SELECT `effect_id`, `name`, `formula_item`, `recipe_spell` FROM `metro_shield_enchant`"))
        {
            do
            {
                Field* fields = result->Fetch();
                ShieldEnchant enchant;
                enchant.EffectId = fields[0].GetUInt32();
                enchant.Name = fields[1].GetString();
                enchant.FormulaItem = fields[2].GetUInt32();
                enchant.RecipeSpell = fields[3].GetUInt32();

                if (!sObjectMgr->GetItemTemplate(enchant.FormulaItem))
                    TC_LOG_ERROR("sql.sql", "[Jewelcrafting] Shield enchant {} ({}): formula item {} does not exist (hotfix file not applied?).", enchant.EffectId, enchant.Name, enchant.FormulaItem);
                if (!sSpellMgr->GetSpellInfo(enchant.RecipeSpell, DIFFICULTY_NONE))
                    TC_LOG_ERROR("sql.sql", "[Jewelcrafting] Shield enchant {} ({}): recipe spell {} does not exist.", enchant.EffectId, enchant.Name, enchant.RecipeSpell);

                indexByEffect[enchant.EffectId] = shieldEnchants.size();
                shieldEnchants.push_back(std::move(enchant));
            } while (result->NextRow());
        }

        uint32 sources = 0;
        if (QueryResult result = WorldDatabase.Query("SELECT `item_id`, `effect_id` FROM `metro_shield_enchant_source`"))
        {
            do
            {
                Field* fields = result->Fetch();
                auto itr = indexByEffect.find(fields[1].GetUInt32());
                if (itr == indexByEffect.end())
                {
                    TC_LOG_ERROR("sql.sql", "[Jewelcrafting] metro_shield_enchant_source: item {} names effect {}, which is not in metro_shield_enchant.", fields[0].GetUInt32(), fields[1].GetUInt32());
                    continue;
                }
                enchantIndexBySourceItem[fields[0].GetUInt32()].push_back(itr->second);
                ++sources;
            } while (result->NextRow());
        }

        TC_LOG_INFO("server.loading", "[Jewelcrafting] Loaded {} shield enchant formulas from {} source item rows.", shieldEnchants.size(), sources);
    }
}

// For Scrap Gear: adds the formulas a scrapped item gives (item id, "Formula: <enchant>") to `formulas`.
void GetShieldEnchantFormulasForScrap(Player const* player, uint32 itemEntry, std::vector<std::pair<uint32, std::string>>& formulas)
{
    auto itr = enchantIndexBySourceItem.find(itemEntry);
    if (itr == enchantIndexBySourceItem.end())
        return;

    for (size_t index : itr->second)
    {
        ShieldEnchant const& enchant = shieldEnchants[index];
        if (player->HasSpell(enchant.RecipeSpell) || player->HasItemCount(enchant.FormulaItem, 1, true))
            continue;

        formulas.emplace_back(enchant.FormulaItem, "Formula: " + enchant.Name);
    }
}

class mod_jewelcrafting_shield_enchants_world : public WorldScript
{
public:
    mod_jewelcrafting_shield_enchants_world() : WorldScript("mod_jewelcrafting_shield_enchants_world") { }

    void OnStartup() override
    {
        LoadShieldEnchants();
    }
};

void AddSC_mod_jewelcrafting_shield_enchants()
{
    new mod_jewelcrafting_shield_enchants_world();
}
