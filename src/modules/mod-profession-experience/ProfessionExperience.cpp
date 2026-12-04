/*
 * mod-profession-experience for ForeverCore (TrinityCore).
 *
 * Port of the AzerothCore module mod-profession-experience: every craft, gather (herb, ore, skin, lock) and fish caught gives
 * a part of the XP needed for the next level. Same settings and same formula as the AzerothCore version:
 *
 *   xp = XP to next level x <Profession>.Experience
 *        x difficulty multiplier (gray / green / yellow / orange, from the recipe's or node's colour)
 *        x skill range multiplier (Apprentice ... Grand Master, from the recipe's or node's required skill)
 *        x MultCurve ^ (requiredSkill / 450)   (whole-number division, as on AzerothCore: 1 below skill 450)
 *
 * At level 60 the XP goes to mod-paragon (its OnGiveXP takes it), and "XP to next level" is then the paragon level's cost.
 *
 * Core hooks (Metro, mod-profession-experience): Player::UpdateCraftSkill, Player::UpdateGatherSkill and the fishing catch in
 * GameObject::Use. Differences from AzerothCore: skill ids are the Classic profession itself (child lines turned into
 * the parent), Jewelcrafting is also the client's prototype line 2933, and fishing gives XP only on a fish caught (on
 * ForeverCore a failed cast loses the fish and gives no skill either).
 */

#include "Config.h"
#include "DB2Structure.h"
#include "Log.h"
#include "Player.h"
#include "ScriptMgr.h"
#include "SharedDefines.h"
#include <algorithm>
#include <cmath>

namespace
{
    constexpr uint32 SKILL_FIRST_AID_CLASSIC = 129;          // Classic First Aid (not in the retail SkillType list)
    constexpr uint32 SKILL_JEWELCRAFTING_FOREVER = 2933;     // the client's prototype Jewelcrafting (mod-jewelcrafting)
    constexpr uint32 SPELL_DISENCHANT = 13262;

    struct ProfessionExperienceConfig
    {
        float Alchemy = 0.0f;
        float Blacksmith = 0.0f;
        float Cooking = 0.0f;
        float Disenchanting = 0.0f;
        float Enchanting = 0.0f;
        float Engineering = 0.0f;
        float Fishing = 0.01f;
        float FirstAid = 0.0f;
        float Herbalism = 0.01f;
        float Inscription = 0.0f;
        float Jewelcrafting = 0.0f;
        float Leatherworking = 0.0f;
        float Lockpick = 0.0f;
        float Mining = 0.01f;
        float Skinning = 0.0f;
        float Smelting = 0.0f;
        float Tailoring = 0.0f;

        float MultGray = 0.0f;
        float MultGreen = 0.75f;
        float MultYellow = 1.0f;
        float MultOrange = 1.25f;

        float MultApprentice = 1.0f;
        float MultJourneyman = 1.0f;
        float MultExpert = 1.0f;
        float MultArtisan = 1.0f;
        float MultMaster = 1.0f;
        float MultGrandMaster = 1.0f;
        float MultCurve = 5.0f;
    };

    ProfessionExperienceConfig config;

    float GetValue(char const* name, float defaultValue)
    {
        return std::max(0.0f, sConfigMgr->GetFloatDefault(name, defaultValue));
    }

    void LoadConfig()
    {
        config.Alchemy        = GetValue("ProfessionExperience.Alchemy.Experience", 0.00f);
        config.Blacksmith     = GetValue("ProfessionExperience.Blacksmith.Experience", 0.00f);
        config.Cooking        = GetValue("ProfessionExperience.Cooking.Experience", 0.00f);
        config.Disenchanting  = GetValue("ProfessionExperience.Disenchanting.Experience", 0.00f);
        config.Enchanting     = GetValue("ProfessionExperience.Enchanting.Experience", 0.00f);
        config.Engineering    = GetValue("ProfessionExperience.Engineering.Experience", 0.00f);
        config.Fishing        = GetValue("ProfessionExperience.Fishing.Experience", 0.01f);
        config.FirstAid       = GetValue("ProfessionExperience.FirstAid.Experience", 0.00f);
        config.Herbalism      = GetValue("ProfessionExperience.Herbalism.Experience", 0.01f);
        config.Inscription    = GetValue("ProfessionExperience.Inscription.Experience", 0.00f);
        config.Jewelcrafting  = GetValue("ProfessionExperience.Jewelcrafting.Experience", 0.00f);
        config.Leatherworking = GetValue("ProfessionExperience.Leatherworking.Experience", 0.00f);
        config.Lockpick       = GetValue("ProfessionExperience.Lockpick.Experience", 0.00f);
        config.Mining         = GetValue("ProfessionExperience.Mining.Experience", 0.01f);
        config.Skinning       = GetValue("ProfessionExperience.Skinning.Experience", 0.00f);
        config.Smelting       = GetValue("ProfessionExperience.Smelting.Experience", 0.00f);
        config.Tailoring      = GetValue("ProfessionExperience.Tailoring.Experience", 0.00f);

        config.MultGray   = GetValue("ProfessionExperience.MultGray", 0.0f);
        config.MultGreen  = GetValue("ProfessionExperience.MultGreen", 0.75f);
        config.MultYellow = GetValue("ProfessionExperience.MultYellow", 1.0f);
        config.MultOrange = GetValue("ProfessionExperience.MultOrange", 1.25f);

        config.MultApprentice  = GetValue("ProfessionExperience.MultApprentice", 1.0f);
        config.MultJourneyman  = GetValue("ProfessionExperience.MultJourneyman", 1.0f);
        config.MultExpert      = GetValue("ProfessionExperience.MultExpert", 1.0f);
        config.MultArtisan     = GetValue("ProfessionExperience.MultArtisan", 1.0f);
        config.MultMaster      = GetValue("ProfessionExperience.MultMaster", 1.0f);
        config.MultGrandMaster = GetValue("ProfessionExperience.MultGrandMaster", 1.0f);
        config.MultCurve       = GetValue("ProfessionExperience.MultCurve", 5.0f);
    }

    // The same formula as the AzerothCore module's RewardXP.
    void RewardXP(Player* player, uint32 currentLevel, uint32 gray, uint32 green, uint32 yellow, uint32 minSkill, float xpFraction)
    {
        uint32 xp = player->GetXPForNextLevel() * xpFraction;
        if (currentLevel >= gray)
            xp = xp * config.MultGray;
        else if (currentLevel >= green)
            xp = xp * config.MultGreen;
        else if (currentLevel >= yellow)
            xp = xp * config.MultYellow;
        else
            xp = xp * config.MultOrange;

        if (minSkill > 375)
            xp = xp * config.MultGrandMaster;
        else if (minSkill > 300)
            xp = xp * config.MultMaster;
        else if (minSkill > 225)
            xp = xp * config.MultArtisan;
        else if (minSkill > 150)
            xp = xp * config.MultExpert;
        else if (minSkill > 75)
            xp = xp * config.MultJourneyman;
        else
            xp = xp * config.MultApprentice;

        if (config.MultCurve)
            xp = xp * std::pow(config.MultCurve, (minSkill / 450));

        if (!xp)
            return;

        // GiveXP runs the OnGiveXP hooks itself (mod-paragon takes the XP at level 60), so they are not called here first.
        player->GiveXP(xp, nullptr);
    }
}

class mod_profession_experience_world : public WorldScript
{
public:
    mod_profession_experience_world() : WorldScript("mod_profession_experience_world") { }

    // .reload config
    void OnConfigLoad(bool /*reload*/) override
    {
        LoadConfig();
    }

    void OnStartup() override
    {
        LoadConfig();
        TC_LOG_INFO("server.loading", "[ProfessionExperience] Loaded.");
    }
};

class mod_profession_experience_player : public PlayerScript
{
public:
    mod_profession_experience_player() : PlayerScript("mod_profession_experience_player") { }

    bool OnUpdateFishingSkill(Player* player, int32 skill, int32 zoneSkill, int32 /*chance*/, int32 /*roll*/) override
    {
        if (zoneSkill < 1)
            zoneSkill = 1;

        if (float xpFactor = config.Fishing)
            RewardXP(player, uint32(std::max(skill, 0)), zoneSkill + 100, zoneSkill + 50, zoneSkill + 25, zoneSkill, xpFactor);

        return true;
    }

    void OnUpdateGatheringSkill(Player* player, uint32 skillId, uint32 currentLevel, uint32 gray, uint32 green, uint32 yellow, uint32& /*gain*/) override
    {
        float xpFactor = 0.0f;
        switch (skillId)
        {
            case SKILL_HERBALISM:
                xpFactor = config.Herbalism;
                break;
            case SKILL_MINING:
                xpFactor = config.Mining;
                break;
            case SKILL_SKINNING:
                xpFactor = config.Skinning;
                break;
            case SKILL_LOCKPICKING:
                xpFactor = config.Lockpick;
                break;
            default:
                return;
        }

        // The required skill is 25 below yellow (a chest with its own trivial range can have yellow below 25)
        uint32 const minSkill = yellow > 25 ? yellow - 25 : 0;

        if (xpFactor)
            RewardXP(player, currentLevel, gray, green, yellow, minSkill, xpFactor);
    }

    void OnUpdateCraftingSkill(Player* player, SkillLineAbilityEntry const* skill, uint32 skillId, uint32 currentLevel, uint32& /*gain*/) override
    {
        float xpFactor = 0.0f;
        switch (skillId)
        {
            case SKILL_ALCHEMY:
                xpFactor = config.Alchemy;
                break;
            case SKILL_BLACKSMITHING:
                xpFactor = config.Blacksmith;
                break;
            case SKILL_COOKING:
                xpFactor = config.Cooking;
                break;
            case SKILL_ENCHANTING:
                xpFactor = uint32(skill->Spell) == SPELL_DISENCHANT ? config.Disenchanting : config.Enchanting;
                break;
            case SKILL_ENGINEERING:
                xpFactor = config.Engineering;
                break;
            case SKILL_FIRST_AID_CLASSIC:
                xpFactor = config.FirstAid;
                break;
            case SKILL_INSCRIPTION:
                xpFactor = config.Inscription;
                break;
            case SKILL_JEWELCRAFTING:
            case SKILL_JEWELCRAFTING_FOREVER:
                xpFactor = config.Jewelcrafting;
                break;
            case SKILL_LEATHERWORKING:
                xpFactor = config.Leatherworking;
                break;
            case SKILL_MINING:
                xpFactor = config.Smelting;
                break;
            case SKILL_TAILORING:
                xpFactor = config.Tailoring;
                break;
            default:
                return;
        }

        if (!xpFactor)
            return;

        uint32 const gray = uint32(std::max<int32>(skill->TrivialSkillLineRankHigh, 0));
        uint32 const yellow = uint32(std::max<int32>(skill->TrivialSkillLineRankLow, 0));
        uint32 const green = (gray + yellow) / 2;
        uint32 const min = uint32(std::max<int32>(skill->MinSkillLineRank, 0));
        RewardXP(player, currentLevel, gray, green, yellow, min, xpFactor);
    }
};

void AddSC_mod_profession_experience()
{
    new mod_profession_experience_world();
    new mod_profession_experience_player();
}
