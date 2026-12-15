/*
 * mod-jewelcrafting: Ancient Orbs, the area gems (Dec 2026).
 *
 * Every equip effect of the game that is stronger, or only works, in an area list (a biome such as Snowy, or single places like
 * Duskwood) has one gem, "Ancient Orb of <effect>" (hotfix file 2026_12_12_93_hotfixes_metro_ancient_orbs.sql). The world tables
 * of 2026_12_12_93_world_metro_ancient_orbs.sql say which orb belongs to which effect and which items carry it:
 *   metro_jc_ancient_orb         effect_id, name, gem_item, pattern_item, recipe_spell, always_spell, area_spell
 *   metro_jc_ancient_orb_source  item_id, effect_id (an item can carry several effects: Skullflame Shield gives two designs)
 *
 * Fully stackable: the orb's own gem enchantment does nothing. This file counts the orbs socketed in the equipped gear and puts
 * the orb's two passive spells on the player at count x their value:
 *   - always_spell (0 = none): everywhere.
 *   - area_spell: only inside its area list (SpellCastingRequirements.RequiredAreasID, checked with SpellInfo::CheckLocation).
 *     The core removes it on its own when the player leaves the area (Player::UpdateAreaDependentAuras); it is put back here.
 * The orb spells are copies, never the original item's spells, so an orb and the item it came from never share one aura.
 *
 * When: at login, after an item is equipped or unequipped, and once a second from "Ancient Orb Resonance" (1421099), a passive
 * periodic aura every player gets at login. The 1 second check notices socketing, area changes and anything else, and does
 * nothing when the gear and area have not changed.
 *
 * Scrap Gear (ScrapGear.cpp) asks GetAncientOrbDesignForScrap() whether a scrapped item gives an orb's design: always, unless
 * the player already knows the orb's recipe or has that design in the bags or bank.
 *
 * The same 1 second tick also runs the biome effects of AncientCharms.cpp (UpdateBiomeEffects): Wastewanderer Rations and
 * lasting auras whose biome bonus changes as the player moves.
 */

#include "DatabaseEnv.h"
#include "Item.h"
#include "Log.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "SpellAuraEffects.h"
#include "SpellAuras.h"
#include "SpellInfo.h"
#include "SpellMgr.h"
#include "SpellScript.h"
#include <mutex>
#include <string>
#include <unordered_map>
#include <vector>

void UpdateBiomeEffects(Player* player); // AncientCharms.cpp

namespace
{
    constexpr uint32 SPELL_ANCIENT_ORB_RESONANCE = 1421099;

    struct AncientOrb
    {
        uint32 EffectId = 0;
        std::string Name;
        uint32 GemItem = 0;
        uint32 PatternItem = 0;
        uint32 RecipeSpell = 0;
        uint32 AlwaysSpell = 0;
        uint32 AreaSpell = 0;
    };

    std::vector<AncientOrb> orbs;                               // loaded once at server start, read only afterwards
    std::unordered_map<uint32, size_t> orbIndexByGem;          // gem item -> index in orbs
    std::unordered_map<uint32, std::vector<size_t>> orbIndexBySourceItem;   // item that carries the effects -> indexes in orbs

    // What this file last applied: player -> spell -> orb count. Guarded: players on different maps update at the same time.
    std::mutex appliedLock;
    std::unordered_map<ObjectGuid, std::unordered_map<uint32, uint32>> appliedByPlayer;

    void LoadAncientOrbs()
    {
        orbs.clear();
        orbIndexByGem.clear();
        orbIndexBySourceItem.clear();

        std::unordered_map<uint32, size_t> indexByEffect;
        if (QueryResult result = WorldDatabase.Query("SELECT `effect_id`, `name`, `gem_item`, `pattern_item`, `recipe_spell`, `always_spell`, `area_spell` FROM `metro_jc_ancient_orb`"))
        {
            do
            {
                Field* fields = result->Fetch();
                AncientOrb orb;
                orb.EffectId = fields[0].GetUInt32();
                orb.Name = fields[1].GetString();
                orb.GemItem = fields[2].GetUInt32();
                orb.PatternItem = fields[3].GetUInt32();
                orb.RecipeSpell = fields[4].GetUInt32();
                orb.AlwaysSpell = fields[5].GetUInt32();
                orb.AreaSpell = fields[6].GetUInt32();

                for (uint32 spellId : { orb.AlwaysSpell, orb.AreaSpell })
                    if (spellId && !sSpellMgr->GetSpellInfo(spellId, DIFFICULTY_NONE))
                        TC_LOG_ERROR("sql.sql", "[Jewelcrafting] Ancient Orb {} ({}): spell {} does not exist (hotfix file not applied?).", orb.EffectId, orb.Name, spellId);

                indexByEffect[orb.EffectId] = orbs.size();
                orbIndexByGem[orb.GemItem] = orbs.size();
                orbs.push_back(std::move(orb));
            } while (result->NextRow());
        }

        if (QueryResult result = WorldDatabase.Query("SELECT `item_id`, `effect_id` FROM `metro_jc_ancient_orb_source`"))
        {
            do
            {
                Field* fields = result->Fetch();
                auto itr = indexByEffect.find(fields[1].GetUInt32());
                if (itr != indexByEffect.end())
                    orbIndexBySourceItem[fields[0].GetUInt32()].push_back(itr->second);
            } while (result->NextRow());
        }

        TC_LOG_INFO("server.loading", "[Jewelcrafting] Loaded {} Ancient Orbs from {} source items.", orbs.size(), orbIndexBySourceItem.size());
    }

    // Puts `spellId` on the player at `count` x its values, or takes it off at 0. Does nothing when that is already the case.
    void SetOrbSpell(Player* player, std::unordered_map<uint32, uint32>& applied, uint32 spellId, uint32 count)
    {
        if (!spellId)
            return;

        uint32& have = applied[spellId];
        if (!player->HasAura(spellId, player->GetGUID()))
            have = 0;   // gone: left the area, or never put on

        if (have == count)
            return;

        player->RemoveAurasDueToSpell(spellId, player->GetGUID());
        have = 0;
        if (!count)
            return;

        SpellInfo const* spellInfo = sSpellMgr->GetSpellInfo(spellId, DIFFICULTY_NONE);
        if (!spellInfo)
            return;

        CastSpellExtraArgs args(TRIGGERED_FULL_MASK);
        for (SpellEffectInfo const& effect : spellInfo->GetEffects())
            if (effect.IsAura())
                args.AddSpellMod(SpellValueModFloat(SPELLVALUE_BASE_POINT0 + effect.EffectIndex), SpellEffectValue(effect.BasePoints) * count);

        player->CastSpell(player, spellId, args);
        if (player->HasAura(spellId, player->GetGUID()))
            have = count;
    }

    // Brings the orb spells in line with the orbs in the equipped gear and the player's current area.
    void SyncAncientOrbs(Player* player)
    {
        if (orbs.empty() || !player || !player->IsInWorld() || !player->IsAlive())
            return;

        std::vector<uint32> counts(orbs.size(), 0);
        for (uint8 slot = EQUIPMENT_SLOT_START; slot < EQUIPMENT_SLOT_END; ++slot)
        {
            Item* item = player->GetItemByPos(INVENTORY_SLOT_BAG_0, slot);
            if (!item || item->IsBroken())
                continue;

            for (uint16 gemSlot = 0; gemSlot < MAX_GEM_SOCKETS; ++gemSlot)
            {
                UF::SocketedGem const* gem = item->GetGem(gemSlot);
                if (!gem || !gem->ItemID)
                    continue;

                int32 const gemItemId = gem->ItemID;
                auto itr = orbIndexByGem.find(uint32(gemItemId));
                if (itr != orbIndexByGem.end())
                    ++counts[itr->second];
            }
        }

        std::lock_guard<std::mutex> lock(appliedLock);
        std::unordered_map<uint32, uint32>& applied = appliedByPlayer[player->GetGUID()];
        for (size_t i = 0; i < orbs.size(); ++i)
        {
            AncientOrb const& orb = orbs[i];
            uint32 const count = counts[i];

            SetOrbSpell(player, applied, orb.AlwaysSpell, count);

            uint32 areaCount = 0;
            if (count && orb.AreaSpell)
                if (SpellInfo const* areaInfo = sSpellMgr->GetSpellInfo(orb.AreaSpell, DIFFICULTY_NONE))
                    if (areaInfo->CheckLocation(player->GetMapId(), player->GetZoneId(), player->GetAreaId(), player) == SPELL_CAST_OK)
                        areaCount = count;

            SetOrbSpell(player, applied, orb.AreaSpell, areaCount);
        }
    }
}

// For Scrap Gear: adds the designs a scrapped item gives (item id, "Design: <orb>") to `designs`. A design is left out when the
// player already knows its recipe or has the design in the bags or bank.
void GetAncientOrbDesignsForScrap(Player const* player, uint32 itemEntry, std::vector<std::pair<uint32, std::string>>& designs)
{
    auto itr = orbIndexBySourceItem.find(itemEntry);
    if (itr == orbIndexBySourceItem.end())
        return;

    for (size_t index : itr->second)
    {
        AncientOrb const& orb = orbs[index];
        if (player->HasSpell(orb.RecipeSpell) || player->HasItemCount(orb.PatternItem, 1, true))
            continue;

        designs.emplace_back(orb.PatternItem, "Design: " + orb.Name);
    }
}

// 1421099 - Ancient Orb Resonance (passive, every second)
class spell_jewelcrafting_ancient_orb_resonance : public AuraScript
{
    void HandlePeriodic(AuraEffect const* /*aurEff*/)
    {
        if (Player* player = GetTarget()->ToPlayer())
        {
            SyncAncientOrbs(player);
            UpdateBiomeEffects(player);
        }
    }

    void Register() override
    {
        OnEffectPeriodic += AuraEffectPeriodicFn(spell_jewelcrafting_ancient_orb_resonance::HandlePeriodic, EFFECT_0, SPELL_AURA_PERIODIC_DUMMY);
    }
};

class mod_jewelcrafting_ancient_orbs_world : public WorldScript
{
public:
    mod_jewelcrafting_ancient_orbs_world() : WorldScript("mod_jewelcrafting_ancient_orbs_world") { }

    void OnStartup() override
    {
        LoadAncientOrbs();
    }
};

class mod_jewelcrafting_ancient_orbs_player : public PlayerScript
{
public:
    mod_jewelcrafting_ancient_orbs_player() : PlayerScript("mod_jewelcrafting_ancient_orbs_player") { }

    void OnLogin(Player* player, bool /*firstLogin*/) override
    {
        if (!player->HasAura(SPELL_ANCIENT_ORB_RESONANCE))
            player->AddAura(SPELL_ANCIENT_ORB_RESONANCE, player);

        SyncAncientOrbs(player);
    }

    void OnLogout(Player* player) override
    {
        std::lock_guard<std::mutex> lock(appliedLock);
        appliedByPlayer.erase(player->GetGUID());
    }

    void OnItemEquip(Player* player, Item* /*item*/, uint8 /*bag*/, uint8 /*slot*/) override
    {
        SyncAncientOrbs(player);
    }

    void OnItemUnequip(Player* player, Item* /*item*/, uint8 /*bag*/, uint8 /*slot*/) override
    {
        SyncAncientOrbs(player);
    }
};

void AddSC_mod_jewelcrafting_ancient_orbs()
{
    RegisterSpellScript(spell_jewelcrafting_ancient_orb_resonance);
    new mod_jewelcrafting_ancient_orbs_world();
    new mod_jewelcrafting_ancient_orbs_player();
}
