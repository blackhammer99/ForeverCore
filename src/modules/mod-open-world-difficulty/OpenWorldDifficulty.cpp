/*
 * mod-open-world-difficulty for ForeverCore (TrinityCore).
 * Port of the AzerothCore mod-open-world-difficulty module: per-rank multipliers for creature health, melee damage,
 * spell damage, periodic damage, healing, mana, armor and attack time, on open world maps only.
 *
 * Differences forced by the core:
 * - Health, mana, armor and attack time are applied every time the creature's level dependant stats are set
 *   (spawn, respawn, entry change) through the OnCreatureUpdateLevelDependantStats hook, recalculated from the base
 *   values each time so they never stack up over respawns.
 * - Ranged auto attacks use the melee multiplier here (this core handles them as melee hits).
 */

#include "Config.h"
#include "Creature.h"
#include "CreatureData.h"
#include "Log.h"
#include "Map.h"
#include "ObjectMgr.h"
#include "ScriptMgr.h"
#include "SpellInfo.h"
#include <algorithm>
#include <array>
#include <string>

namespace
{
    enum class OWDRank : uint8
    {
        Normal = 0,
        Elite,
        Rare,
        RareElite,
        WorldBoss,
        Count
    };

    struct OWDMultipliers
    {
        float Health = 1.0f;
        float MeleeDamage = 1.0f;
        float SpellDamage = 1.0f;
        float PeriodicDamage = 1.0f;
        float Healing = 1.0f;
        float Mana = 1.0f;
        float Armor = 1.0f;
        float AttackTime = 1.0f;
    };

    constexpr float OWD_MIN_MULTIPLIER = 0.01f;

    bool owdEnabled = true;
    std::array<OWDMultipliers, size_t(OWDRank::Count)> owdMultipliers;

    char const* RankConfigName(OWDRank rank)
    {
        switch (rank)
        {
            case OWDRank::Elite:     return "Elite";
            case OWDRank::Rare:      return "Rare";
            case OWDRank::RareElite: return "RareElite";
            case OWDRank::WorldBoss: return "WorldBoss";
            default:                 return "Normal";
        }
    }

    OWDRank RankFromClassification(CreatureClassifications classification)
    {
        switch (classification)
        {
            case CreatureClassifications::Elite:     return OWDRank::Elite;
            case CreatureClassifications::Rare:      return OWDRank::Rare;
            case CreatureClassifications::RareElite: return OWDRank::RareElite;
            case CreatureClassifications::Obsolete:  return OWDRank::WorldBoss; // rank 3, world boss
            default:                                 return OWDRank::Normal;
        }
    }

    float ReadMultiplier(std::string const& key)
    {
        return std::max(sConfigMgr->GetFloatDefault(key, 1.0f), OWD_MIN_MULTIPLIER);
    }

    void LoadConfig()
    {
        owdEnabled = sConfigMgr->GetBoolDefault("OpenWorldDifficulty.Enable", true);

        for (uint8 i = 0; i < uint8(OWDRank::Count); ++i)
        {
            std::string const prefix = std::string("OpenWorldDifficulty.") + RankConfigName(OWDRank(i)) + ".";
            OWDMultipliers& m = owdMultipliers[i];
            m.Health         = ReadMultiplier(prefix + "HealthMultiplier");
            m.MeleeDamage    = ReadMultiplier(prefix + "MeleeDamageMultiplier");
            m.SpellDamage    = ReadMultiplier(prefix + "SpellDamageMultiplier");
            m.PeriodicDamage = ReadMultiplier(prefix + "PeriodicDamageMultiplier");
            m.Healing        = ReadMultiplier(prefix + "HealingMultiplier");
            m.Mana           = ReadMultiplier(prefix + "ManaMultiplier");
            m.Armor          = ReadMultiplier(prefix + "ArmorMultiplier");
            m.AttackTime     = ReadMultiplier(prefix + "AttackTimeMultiplier");
        }

        OWDMultipliers const& n = owdMultipliers[size_t(OWDRank::Normal)];
        TC_LOG_INFO("server.loading", "mod-open-world-difficulty: {} (Normal: health x{}, melee x{}, spell x{}, healing x{})",
            owdEnabled ? "enabled" : "disabled", n.Health, n.MeleeDamage, n.SpellDamage, n.Healing);
    }

    bool ShouldAffectCreature(Creature const* creature)
    {
        if (!creature || creature->IsPet() || creature->IsCritter())
            return false;

        // guardians and pets of players are left alone, NPC guardians are scaled
        if (creature->GetCharmerOrOwnerGUID().IsPlayer())
            return false;

        Map const* map = creature->FindMap();
        return map && map->IsWorldMap();
    }

    OWDMultipliers const* GetMultipliers(Unit const* unit)
    {
        if (!owdEnabled || !unit)
            return nullptr;

        Creature const* creature = unit->ToCreature();
        if (!creature || !ShouldAffectCreature(creature))
            return nullptr;

        return &owdMultipliers[size_t(RankFromClassification(creature->GetCreatureTemplate()->Classification))];
    }
}

class mod_open_world_difficulty_world : public WorldScript
{
public:
    mod_open_world_difficulty_world() : WorldScript("mod_open_world_difficulty_world") { }

    void OnConfigLoad(bool /*reload*/) override
    {
        LoadConfig();
    }
};

class mod_open_world_difficulty_unit : public UnitScript
{
public:
    mod_open_world_difficulty_unit() : UnitScript("mod_open_world_difficulty_unit") { }

    void OnCreatureUpdateLevelDependantStats(Creature* creature) override
    {
        OWDMultipliers const* m = GetMultipliers(creature);
        if (!m)
            return;

        // health: the core has just set the base value, so multiplying here never stacks
        if (m->Health != 1.0f)
        {
            uint32 health = std::max(1u, uint32(float(creature->GetMaxHealth()) * m->Health));
            creature->SetCreateHealth(health);
            creature->SetMaxHealth(health);
            creature->SetHealth(health);
            creature->SetStatFlatModifier(UNIT_MOD_HEALTH, BASE_VALUE, float(health));
        }

        if (m->Mana != 1.0f && creature->GetCreateMana() > 0)
        {
            creature->SetCreateMana(uint32(float(creature->GetCreateMana()) * m->Mana));
            creature->UpdateMaxPower(POWER_MANA);
            creature->SetPower(POWER_MANA, creature->GetMaxPower(POWER_MANA));
        }

        if (m->Armor != 1.0f)
            creature->SetStatFlatModifier(UNIT_MOD_ARMOR, BASE_VALUE, creature->GetFlatModifierValue(UNIT_MOD_ARMOR, BASE_VALUE) * m->Armor);

        // attack time: worked out again from the same source the core uses (template, or the Classic swing times),
        // because a respawn sets the level stats again without resetting the attack times
        if (m->AttackTime != 1.0f)
        {
            CreatureTemplate const* cInfo = creature->GetCreatureTemplate();
            uint32 meleeTime = cInfo->BaseAttackTime;
            uint32 rangedTime = cInfo->RangeAttackTime;
            if (!creature->IsGuardian())
            {
                if (ObjectMgr::CreatureClassicMelee const* classicMelee = sObjectMgr->GetCreatureClassicMelee(creature->GetEntry()))
                {
                    if (classicMelee->AttackMs)
                        meleeTime = classicMelee->AttackMs;
                    if (classicMelee->RangedAttackMs)
                        rangedTime = classicMelee->RangedAttackMs;
                }
            }

            creature->SetBaseAttackTime(BASE_ATTACK, uint32(float(meleeTime) * m->AttackTime));
            creature->SetBaseAttackTime(OFF_ATTACK, uint32(float(meleeTime) * m->AttackTime));
            creature->SetBaseAttackTime(RANGED_ATTACK, uint32(float(rangedTime) * m->AttackTime));
        }
    }

    void ModifyMeleeDamage(Unit* /*target*/, Unit* attacker, uint32& damage) override
    {
        if (OWDMultipliers const* m = GetMultipliers(attacker); m && m->MeleeDamage != 1.0f)
            damage = uint32(float(damage) * m->MeleeDamage);
    }

    void ModifySpellDamageTaken(Unit* /*target*/, Unit* attacker, int32& damage, SpellInfo const* /*spellInfo*/) override
    {
        if (OWDMultipliers const* m = GetMultipliers(attacker); m && m->SpellDamage != 1.0f)
            damage = int32(float(damage) * m->SpellDamage);
    }

    void ModifyPeriodicDamageAurasTick(Unit* /*target*/, Unit* attacker, uint32& damage) override
    {
        if (OWDMultipliers const* m = GetMultipliers(attacker); m && m->PeriodicDamage != 1.0f)
            damage = uint32(float(damage) * m->PeriodicDamage);
    }

    void OnHeal(Unit* healer, Unit* /*receiver*/, uint32& gain) override
    {
        if (OWDMultipliers const* m = GetMultipliers(healer); m && m->Healing != 1.0f)
            gain = uint32(float(gain) * m->Healing);
    }
};

void AddSC_mod_open_world_difficulty()
{
    new mod_open_world_difficulty_world();
    new mod_open_world_difficulty_unit();
}
