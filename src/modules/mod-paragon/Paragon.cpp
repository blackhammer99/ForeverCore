/*
 * mod-paragon for ForeverCore (TrinityCore).
 *
 * Paragon leveling: at the level cap (Paragon.Level, 60) you keep earning experience. The normal XP bar keeps filling, and
 * every time it fills you "ding" (the real level-up message and sound) and gain 1 permanent talent point, but you stay at
 * the level cap. Each paragon level costs a bit more XP than the one before it.
 *
 * Talent points: the same system as mod-permanent-talent-scroll. Talent points are trait currency 3820, which the server
 * and the client both add up from TraitCurrencySource rows. Rows 993001-993500 each give 1 point for hidden quest
 * 993001-993500, so paragon level n marks hidden quest 993000 + n rewarded. That is saved per character, survives talent
 * resets, and the client sees it at once through the quest's completed bit (QuestV2). The scroll keeps its own 255 quests
 * (991001-991255), so scrolls and paragon levels never use up each other's points.
 *
 * XP bar: the client only shows the XP bar below the character's max level, so a paragon character is given max level
 * Paragon.Level + 1 (only its own MaxLevel field, not the server setting) with the paragon XP in the bar. All XP at the cap
 * goes through this module (the core's GiveXP stops when a script took all of the XP), so the character can never really
 * reach Paragon.Level + 1. Side effect: at the cap, quest XP feeds paragon instead of being turned into gold.
 *
 * Progress inside the current paragon level is saved in characters.character_paragon.
 */

#include "CharacterPackets.h"
#include "Chat.h"
#include "Config.h"
#include "DatabaseEnv.h"
#include "Log.h"
#include "MiscPackets.h"
#include "ObjectMgr.h"
#include "Player.h"
#include "RestMgr.h"
#include "ScriptMgr.h"
#include "World.h"
#include "WorldSession.h"
#include <algorithm>
#include <mutex>
#include <unordered_map>

namespace
{
    // Hidden quests 993001-993500: quest 993000 + n is paragon level n (1 talent point each).
    constexpr uint32 PARAGON_QUEST_FIRST = 993001;
    constexpr uint32 MAX_PARAGON_LEVELS = 500;
    constexpr uint32 PARAGON_QUEST_LAST = PARAGON_QUEST_FIRST + MAX_PARAGON_LEVELS - 1;

    struct ParagonConfig
    {
        bool Enabled = true;
        uint8 Level = 60;
        uint32 BaseXP = 0;           // 0 = the XP from level Level - 1 to Level
        uint32 GrowthPercent = 5;    // each paragon level costs this % of BaseXP more than the one before
        bool LevelUpEffect = true;   // real level-up message and sound on each paragon level
    };

    ParagonConfig config;

    // Progress inside the current paragon level, per online character. Hooks can run on several map threads at once.
    std::mutex progressLock;
    std::unordered_map<ObjectGuid, uint32> progressByPlayer;

    uint32 GetProgress(Player const* player)
    {
        std::lock_guard<std::mutex> lock(progressLock);
        auto itr = progressByPlayer.find(player->GetGUID());
        return itr != progressByPlayer.end() ? itr->second : 0;
    }

    void SetProgress(Player const* player, uint32 xp)
    {
        std::lock_guard<std::mutex> lock(progressLock);
        progressByPlayer[player->GetGUID()] = xp;
    }

    uint32 GetParagonLevel(Player const* player)
    {
        uint32 count = 0;
        for (uint32 questId = PARAGON_QUEST_FIRST; questId <= PARAGON_QUEST_LAST; ++questId)
        {
            if (!player->IsQuestRewarded(questId))
                break;

            ++count;
        }

        return count;
    }

    uint32 GetBaseXP()
    {
        if (config.BaseXP)
            return config.BaseXP;

        uint32 base = sObjectMgr->GetXPForLevel(uint8(config.Level - 1));
        return base ? base : 200000;
    }

    // XP needed to go from paragon level `paragonLevel` to the next one.
    uint32 GetXPForNextParagonLevel(uint32 paragonLevel)
    {
        uint64 xp = uint64(GetBaseXP()) * (100 + uint64(config.GrowthPercent) * paragonLevel) / 100;
        return uint32(std::min<uint64>(xp, 0x7FFFFFFF));
    }

    // A character takes part in paragon while it is exactly at the level cap and has paragon levels left to earn.
    bool IsParagonActive(Player const* player)
    {
        return config.Enabled && player->GetLevel() == config.Level && GetParagonLevel(player) < MAX_PARAGON_LEVELS;
    }

    // Shows the paragon XP in the normal XP bar.
    void UpdateXPBar(Player* player)
    {
        if (!config.Enabled || player->GetLevel() != config.Level)
            return;

        uint32 const paragonLevel = GetParagonLevel(player);
        if (paragonLevel >= MAX_PARAGON_LEVELS)
        {
            // Every paragon level earned: back to a normal max-level character (no XP bar).
            player->SetMaxLevelField(config.Level);
            return;
        }

        player->SetMaxLevelField(uint8(config.Level + 1));
        player->SetNextLevelXPField(GetXPForNextParagonLevel(paragonLevel));
        player->SetXPField(GetProgress(player));
    }

    void SaveProgress(Player const* player)
    {
        CharacterDatabase.PExecute("REPLACE INTO character_paragon (guid, xp) VALUES ({}, {})",
            player->GetGUID().GetCounter(), GetProgress(player));
    }

    void GrantParagonLevel(Player* player, uint32 newParagonLevel)
    {
        player->SetRewardedQuest(PARAGON_QUEST_FIRST + newParagonLevel - 1);

        if (config.LevelUpEffect)
        {
            // The client's own level-up message and sound, with 1 new talent point.
            WorldPackets::Misc::LevelUpInfo packet;
            packet.Level = player->GetLevel();
            packet.NumNewTalents = 1;
            player->SendDirectMessage(packet.Write());
        }

        ChatHandler(player->GetSession()).PSendSysMessage("|cffffd100Paragon Level %u!|r You have gained 1 permanent talent point.", newParagonLevel);

        TC_LOG_INFO("scripts", "[Paragon] {} reached paragon level {}.", player->GetName(), newParagonLevel);
    }
}

static void LoadParagonConfig()
{
    config.Enabled = sConfigMgr->GetBoolDefault("Paragon.Enable", true);
    config.Level = uint8(std::clamp<int32>(sConfigMgr->GetIntDefault("Paragon.Level", 60), 2, 254));
    config.BaseXP = uint32(std::max<int32>(sConfigMgr->GetIntDefault("Paragon.BaseXP", 0), 0));
    config.GrowthPercent = uint32(std::max<int32>(sConfigMgr->GetIntDefault("Paragon.GrowthPercent", 5), 0));
    config.LevelUpEffect = sConfigMgr->GetBoolDefault("Paragon.LevelUpEffect", true);

    uint32 const maxPlayerLevel = sWorld->getIntConfig(CONFIG_MAX_PLAYER_LEVEL);
    if (config.Enabled && maxPlayerLevel != config.Level)
    {
        TC_LOG_ERROR("server.loading", "[Paragon] Disabled: Paragon.Level ({}) must be the same as MaxPlayerLevel ({}) in worldserver.conf.",
            config.Level, maxPlayerLevel);
        config.Enabled = false;
    }
}

class mod_paragon_world : public WorldScript
{
public:
    mod_paragon_world() : WorldScript("mod_paragon_world") { }

    // .reload config
    void OnConfigLoad(bool /*reload*/) override
    {
        LoadParagonConfig();
    }

    // Server start (the world settings are all loaded by then)
    void OnStartup() override
    {
        LoadParagonConfig();

        if (config.Enabled)
            TC_LOG_INFO("server.loading", "[Paragon] Loaded: paragon levels at level {}, first one {} XP, +{}% of that per paragon level, up to {} levels.",
                config.Level, GetXPForNextParagonLevel(0), config.GrowthPercent, MAX_PARAGON_LEVELS);
    }
};

class mod_paragon_player : public PlayerScript
{
public:
    mod_paragon_player() : PlayerScript("mod_paragon_player") { }

    void OnLogin(Player* player, bool /*firstLogin*/) override
    {
        uint32 xp = 0;
        if (QueryResult result = CharacterDatabase.PQuery("SELECT xp FROM character_paragon WHERE guid = {}", player->GetGUID().GetCounter()))
            xp = (*result)[0].GetUInt32();

        SetProgress(player, xp);

        if (!IsParagonActive(player))
            return;

        UpdateXPBar(player);

        uint32 const paragonLevel = GetParagonLevel(player);
        ChatHandler(player->GetSession()).PSendSysMessage("|cffffd100Paragon Level %u|r - %u / %u XP to the next talent point.",
            paragonLevel, GetProgress(player), GetXPForNextParagonLevel(paragonLevel));
    }

    void OnLogout(Player* player) override
    {
        SaveProgress(player);

        std::lock_guard<std::mutex> lock(progressLock);
        progressByPlayer.erase(player->GetGUID());
    }

    void OnSave(Player* player) override
    {
        SaveProgress(player);
    }

    void OnDelete(ObjectGuid guid, uint32 /*accountId*/) override
    {
        CharacterDatabase.PExecute("DELETE FROM character_paragon WHERE guid = {}", guid.GetCounter());
    }

    void OnLevelChanged(Player* player, uint8 /*oldLevel*/) override
    {
        // Reaching the cap starts paragon from 0. The bar is switched over at the next XP gain, after the core has finished
        // its own level-up (setting it here would let the core's level-up loop treat the paragon bar as a normal level).
        if (config.Enabled && player->GetLevel() == config.Level)
            SetProgress(player, 0);
    }

    void OnGiveXP(Player* player, uint32& amount, Unit* victim) override
    {
        if (!amount || !IsParagonActive(player))
            return;

        // Rested XP works as below the cap: kills get the rested bonus and use it up.
        uint32 const restBonus = victim ? player->GetRestMgr().GetRestBonusFor(REST_TYPE_XP, amount) : 0;

        // The "You gain X experience" combat log line the core would have sent.
        WorldPackets::Character::LogXPGain packet;
        packet.Victim = victim ? victim->GetGUID() : ObjectGuid::Empty;
        packet.Original = int32(amount + restBonus);
        packet.Reason = victim ? LOG_XP_REASON_KILL : LOG_XP_REASON_NO_KILL;
        packet.Amount = int32(amount);
        packet.GroupBonus = 1.0f;
        player->SendDirectMessage(packet.Write());

        uint64 progress = uint64(GetProgress(player)) + amount + restBonus;
        uint32 paragonLevel = GetParagonLevel(player);
        bool gained = false;

        while (paragonLevel < MAX_PARAGON_LEVELS && progress >= GetXPForNextParagonLevel(paragonLevel))
        {
            progress -= GetXPForNextParagonLevel(paragonLevel);
            ++paragonLevel;
            GrantParagonLevel(player, paragonLevel);
            gained = true;
        }

        if (paragonLevel >= MAX_PARAGON_LEVELS)
            progress = 0;

        SetProgress(player, uint32(progress));
        UpdateXPBar(player);

        // The core does nothing more with this XP.
        amount = 0;

        // Saves the new paragon level (hidden quest) and the progress together.
        if (gained)
            player->SaveToDB();
    }
};

void AddSC_mod_paragon()
{
    new mod_paragon_world();
    new mod_paragon_player();
}
