-- Metro: Ancient Orb of Arcana, the random enchant reroller (Jewelcrafting). FOR THE HOTFIXES DATABASE (forever_hotfixes).
-- The ForeverCore version of the AzerothCore Armor/Weapon Vellums: one item for every weapon and piece of armor.
-- Use on an item: its random enchantments (mod-random-enchants, slots in RandomEnchants.Slots) are wiped and rolled again
-- exactly as on loot (same tables, same 70/65/60% chances, so a reroll can come up empty). Weapons and armor, white to legendary.
--   Spell 1420304 "Ancient Orb of Arcana": effect 156 used only for its item targeting (misc value 0; the module prevents the
--     effect), any item class (SpellEquippedItems class -1), item target (Targets 16). Every other value as the Stones of
--     Empowerment (1420202): cast time index 14, range 1, interrupt flags 15, visual 3326, Attributes16 8192.
--   Item 990172: class 0 / subclass 6 like the Magnificent Jeweler's Setting (990102), sound group 18, rare, stacks to 200,
--     used up on use. item_sparse layout copied from the setting's row.
--   Recipe 1420305 "Ancient Orb of Arcana": 5 Shard of Glass (990108) -> 1 Ancient Orb of Arcana, copied from the setting's
--     recipe 1420208 (Attributes1 65584, Attributes14 32, Attributes16 8192, cast time index 14, visual 390, effect 24).
--     SkillLineAbility 990064 on Jewelcrafting 2933, skill-ups through 2934, category 2400 (as the setting),
--     orange 1-24, yellow 25-49, green 50-74, grey from 75. Spell.db2 rows (hotfix_blob) for both spells: the client ignores
--     a hotfix-only spell without one.
--   Icon: Spell_Magic_ManaGain (file 237551) on the item, the use spell and the recipe.
-- IDs used: item 990172, spells 1420304-1420305, ItemEffect/ItemXItemEffect 990008, SkillLineAbility 990064,
-- hotfix_data 910011206-910011227.
-- Table hashes: Item 1344507586, ItemSparse 2442913102, ItemSearchName 428746933, ItemEffect 1073915313, ItemXItemEffect 13330255,
-- SpellName 1187407512, SpellMisc 3322146344, SpellEffect 4030871717, SpellEquippedItems 3830102996, SpellTargetRestrictions 3764692828,
-- SpellInterrupts 1720692227, SpellLevels 501138918, SpellXSpellVisual 666345498, Spell 3776013982, SpellReagents 2875640223,
-- SkillLineAbility 4282664694. Safe to run again.

-- Spell 1420304 Ancient Orb of Arcana (use spell: the reroll)
DELETE FROM `spell_name` WHERE `ID` = 1420304;
INSERT INTO `spell_name` (`ID`,`Name`,`VerifiedBuild`) VALUES
(1420304,'Ancient Orb of Arcana',0);

DELETE FROM `spell_misc` WHERE `ID` = 1420304;
INSERT INTO `spell_misc` (`ID`,`Attributes1`,`Attributes2`,`Attributes3`,`Attributes4`,`Attributes5`,`Attributes6`,`Attributes7`,`Attributes8`,`Attributes9`,`Attributes10`,`Attributes11`,`Attributes12`,`Attributes13`,`Attributes14`,`Attributes15`,`Attributes16`,`Attributes17`,`DifficultyID`,`CastingTimeIndex`,`DurationIndex`,`PvPDurationIndex`,`RangeIndex`,`SchoolMask`,`Speed`,`LaunchDelay`,`MinDuration`,`SpellIconFileDataID`,`ActiveIconFileDataID`,`ContentTuningID`,`ShowFutureSpellPlayerConditionID`,`SpellVisualScript`,`ActiveSpellVisualScript`,`SpellID`,`VerifiedBuild`) VALUES
(1420304,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,8192,0,0,14,0,0,1,1,0.0,0.0,0,237551,0,0,0,0,0,1420304,0);

DELETE FROM `spell_effect` WHERE `ID` = 1420304;
INSERT INTO `spell_effect` (`ID`,`EffectAura`,`DifficultyID`,`EffectIndex`,`Effect`,`EffectAmplitude`,`EffectAttributes`,`EffectAuraPeriod`,`EffectBonusCoefficient`,`EffectChainAmplitude`,`EffectChainTargets`,`EffectItemType`,`EffectMechanic`,`EffectPointsPerResource`,`EffectPosFacing`,`EffectRealPointsPerLevel`,`EffectTriggerSpell`,`BonusCoefficientFromAP`,`PvpMultiplier`,`Coefficient`,`Variance`,`ResourceCoefficient`,`GroupSizeBasePointsCoefficient`,`EffectBasePoints`,`ScalingClass`,`TargetNodeGraph`,`EffectMiscValue1`,`EffectMiscValue2`,`EffectRadiusIndex1`,`EffectRadiusIndex2`,`EffectSpellClassMask1`,`EffectSpellClassMask2`,`EffectSpellClassMask3`,`EffectSpellClassMask4`,`ImplicitTarget1`,`ImplicitTarget2`,`SpellID`,`VerifiedBuild`) VALUES
(1420304,0,0,0,156,0.0,0,0,0.0,1.0,0,0,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,1420304,0);

DELETE FROM `spell_equipped_items` WHERE `ID` = 1420304;
INSERT INTO `spell_equipped_items` (`ID`,`SpellID`,`EquippedItemClass`,`EquippedItemInvTypes`,`EquippedItemSubclass`,`VerifiedBuild`) VALUES
(1420304,1420304,-1,0,0,0);

DELETE FROM `spell_target_restrictions` WHERE `ID` = 1420304;
INSERT INTO `spell_target_restrictions` (`ID`,`DifficultyID`,`ConeDegrees`,`MaxTargets`,`MaxTargetLevel`,`TargetCreatureType`,`Targets`,`Width`,`SpellID`,`VerifiedBuild`) VALUES
(1420304,0,0.0,0,0,0,16,0.0,1420304,0);

DELETE FROM `spell_interrupts` WHERE `ID` = 1420304;
INSERT INTO `spell_interrupts` (`ID`,`DifficultyID`,`InterruptFlags`,`AuraInterruptFlags1`,`AuraInterruptFlags2`,`ChannelInterruptFlags1`,`ChannelInterruptFlags2`,`SpellID`,`VerifiedBuild`) VALUES
(1420304,0,15,0,0,0,0,1420304,0);

DELETE FROM `spell_levels` WHERE `ID` = 1420304;
INSERT INTO `spell_levels` (`ID`,`DifficultyID`,`MaxLevel`,`MaxPassiveAuraLevel`,`BaseLevel`,`SpellLevel`,`SpellID`,`VerifiedBuild`) VALUES
(1420304,0,0,0,0,1,1420304,0);

DELETE FROM `spell_x_spell_visual` WHERE `ID` = 1420304;
INSERT INTO `spell_x_spell_visual` (`ID`,`DifficultyID`,`SpellVisualID`,`Probability`,`Flags`,`Priority`,`SpellIconFileID`,`ActiveIconFileID`,`ViewerUnitConditionID`,`ViewerPlayerConditionID`,`CasterUnitConditionID`,`CasterPlayerConditionID`,`SpellID`,`VerifiedBuild`) VALUES
(1420304,0,3326,1.0,0,1,0,0,0,0,0,0,1420304,0);

-- tooltip (Spell.db2, client only): blob = NameSubtext, NUL, Description, NUL, AuraDescription, NUL
DELETE FROM `hotfix_blob` WHERE `TableHash` = 3776013982 AND `RecordId` = 1420304 AND `locale` = 'enUS';
INSERT INTO `hotfix_blob` (`TableHash`,`RecordId`,`locale`,`Blob`,`VerifiedBuild`) VALUES
(3776013982,1420304,'enUS',CONCAT('',CHAR(0),'Removes the random enchantments from a weapon or piece of armor and rolls new ones. The new roll may give fewer enchantments, or none.',CHAR(0),'',CHAR(0)),0);

-- Item 990172 Ancient Orb of Arcana
DELETE FROM `item` WHERE `ID` = 990172;
INSERT INTO `item` (`ID`,`ClassID`,`SubclassID`,`Material`,`InventoryType`,`SheatheType`,`ItemPetFoodID`,`SoundOverrideSubclassID`,`IconFileDataID`,`ItemGroupSoundsID`,`ContentTuningID`,`ModifiedCraftingReagentItemID`,`Unknown1200`,`CraftingQualityID`,`ItemSquishEraID`,`RecraftReagentCountPercentage`,`OrderSource`,`VerifiedBuild`) VALUES
(990172,0,6,8,0,0,0,-1,237551,18,0,0,0,0,0,0.0,0,0);

DELETE FROM `item_sparse` WHERE `ID` = 990172;
INSERT INTO `item_sparse` (`ID`,`Description`,`Display3`,`Display2`,`Display1`,`Display`,`ExpansionID`,`DmgVariance`,`LimitCategory`,`DurationInInventory`,`QualityModifier`,`BagFamily`,`StartQuestID`,`LanguageID`,`ItemRange`,`StatPercentageOfSocket1`,`StatPercentageOfSocket2`,`StatPercentageOfSocket3`,`StatPercentageOfSocket4`,`StatPercentageOfSocket5`,`StatPercentageOfSocket6`,`StatPercentageOfSocket7`,`StatPercentageOfSocket8`,`StatPercentageOfSocket9`,`StatPercentageOfSocket10`,`StatPercentEditor1`,`StatPercentEditor2`,`StatPercentEditor3`,`StatPercentEditor4`,`StatPercentEditor5`,`StatPercentEditor6`,`StatPercentEditor7`,`StatPercentEditor8`,`StatPercentEditor9`,`StatPercentEditor10`,`StatModifierBonusStat1`,`StatModifierBonusStat2`,`StatModifierBonusStat3`,`StatModifierBonusStat4`,`StatModifierBonusStat5`,`StatModifierBonusStat6`,`StatModifierBonusStat7`,`StatModifierBonusStat8`,`StatModifierBonusStat9`,`StatModifierBonusStat10`,`Stackable`,`MaxCount`,`MinReputation`,`RequiredAbility`,`AllowableRace1`,`AllowableRace2`,`SellPrice`,`BuyPrice`,`VendorStackCount`,`PriceVariance`,`PriceRandomValue`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`FactionRelated`,`ModifiedCraftingReagentItemID`,`ContentTuningID`,`PlayerLevelToItemLevelCurveID`,`ItemLevelOffsetCurveID`,`ItemLevelOffsetItemLevel`,`ItemSquishEraID`,`ItemNameDescriptionID`,`RequiredTransmogHoliday`,`RequiredHoliday`,`GemProperties`,`SocketMatchEnchantmentId`,`TotemCategoryID`,`InstanceBound`,`ZoneBound1`,`ZoneBound2`,`ItemSet`,`LockID`,`PageID`,`ItemDelay`,`MinFactionID`,`RequiredSkillRank`,`RequiredSkill`,`ItemLevel`,`AllowableClass`,`ArtifactID`,`SpellWeight`,`SpellWeightCategory`,`SocketType1`,`SocketType2`,`SocketType3`,`SheatheType`,`Material`,`PageMaterialID`,`Bonding`,`DamageDamageType`,`ContainerSlots`,`RequiredPVPMedal`,`RequiredPVPRank`,`RequiredLevel`,`InventoryType`,`OverallQualityID`,`AmmunitionType`,`VerifiedBuild`) VALUES
(990172,'','','','','Ancient Orb of Arcana',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,200,0,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,-1,0,0,0,0,0,0,0,8,0,0,0,0,0,0,0,0,3,0,0);

DELETE FROM `item_search_name` WHERE `ID` = 990172;
INSERT INTO `item_search_name` (`ID`,`Display`,`OverallQualityID`,`ExpansionID`,`MinFactionID`,`MinReputation`,`AllowableClass`,`RequiredLevel`,`RequiredSkill`,`RequiredSkillRank`,`RequiredAbility`,`ItemLevel`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`AllowableRace1`,`AllowableRace2`,`VerifiedBuild`) VALUES
(990172,'Ancient Orb of Arcana',3,0,0,0,-1,0,0,0,0,1,0,0,0,0,0,-1,-1,0);

-- use: Ancient Orb of Arcana (1420304), TriggerType 0 = on use, Charges -1 = the orb is used up
DELETE FROM `item_effect` WHERE `ID` = 990008;
INSERT INTO `item_effect` (`ID`,`LegacySlotIndex`,`TriggerType`,`Charges`,`CoolDownMSec`,`CategoryCoolDownMSec`,`SpellCategoryID`,`SpellID`,`ChrSpecializationID`,`PlayerConditionID`,`VerifiedBuild`) VALUES
(990008,0,0,-1,-1,-1,0,1420304,0,0,0);

DELETE FROM `item_x_item_effect` WHERE `ID` = 990008;
INSERT INTO `item_x_item_effect` (`ID`,`ItemEffectID`,`ItemID`,`VerifiedBuild`) VALUES
(990008,990008,990172,0);

-- Spell 1420305 Ancient Orb of Arcana (recipe): 5 Shard of Glass -> 1 Ancient Orb of Arcana
DELETE FROM `spell_name` WHERE `ID` = 1420305;
INSERT INTO `spell_name` (`ID`,`Name`,`VerifiedBuild`) VALUES
(1420305,'Ancient Orb of Arcana',0);

DELETE FROM `spell_misc` WHERE `ID` = 1420305;
INSERT INTO `spell_misc` (`ID`,`Attributes1`,`Attributes2`,`Attributes3`,`Attributes4`,`Attributes5`,`Attributes6`,`Attributes7`,`Attributes8`,`Attributes9`,`Attributes10`,`Attributes11`,`Attributes12`,`Attributes13`,`Attributes14`,`Attributes15`,`Attributes16`,`Attributes17`,`DifficultyID`,`CastingTimeIndex`,`DurationIndex`,`PvPDurationIndex`,`RangeIndex`,`SchoolMask`,`Speed`,`LaunchDelay`,`MinDuration`,`SpellIconFileDataID`,`ActiveIconFileDataID`,`ContentTuningID`,`ShowFutureSpellPlayerConditionID`,`SpellVisualScript`,`ActiveSpellVisualScript`,`SpellID`,`VerifiedBuild`) VALUES
(1420305,65584,0,0,0,0,0,0,0,0,0,0,0,0,32,0,8192,0,0,14,0,0,1,1,0.0,0.0,0,237551,0,0,0,0,0,1420305,0);

DELETE FROM `spell_effect` WHERE `ID` = 1420305;
INSERT INTO `spell_effect` (`ID`,`EffectAura`,`DifficultyID`,`EffectIndex`,`Effect`,`EffectAmplitude`,`EffectAttributes`,`EffectAuraPeriod`,`EffectBonusCoefficient`,`EffectChainAmplitude`,`EffectChainTargets`,`EffectItemType`,`EffectMechanic`,`EffectPointsPerResource`,`EffectPosFacing`,`EffectRealPointsPerLevel`,`EffectTriggerSpell`,`BonusCoefficientFromAP`,`PvpMultiplier`,`Coefficient`,`Variance`,`ResourceCoefficient`,`GroupSizeBasePointsCoefficient`,`EffectBasePoints`,`ScalingClass`,`TargetNodeGraph`,`EffectMiscValue1`,`EffectMiscValue2`,`EffectRadiusIndex1`,`EffectRadiusIndex2`,`EffectSpellClassMask1`,`EffectSpellClassMask2`,`EffectSpellClassMask3`,`EffectSpellClassMask4`,`ImplicitTarget1`,`ImplicitTarget2`,`SpellID`,`VerifiedBuild`) VALUES
(1420305,0,0,0,24,0.0,0,0,0.0,1.0,0,990172,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,1.0,0,0,0,0,0,0,0,0,0,0,1,0,1420305,0);

DELETE FROM `spell_reagents` WHERE `ID` = 1420305;
INSERT INTO `spell_reagents` (`ID`,`SpellID`,`Reagent1`,`Reagent2`,`Reagent3`,`Reagent4`,`Reagent5`,`Reagent6`,`Reagent7`,`Reagent8`,`ReagentCount1`,`ReagentCount2`,`ReagentCount3`,`ReagentCount4`,`ReagentCount5`,`ReagentCount6`,`ReagentCount7`,`ReagentCount8`,`ReagentRecraftCount1`,`ReagentRecraftCount2`,`ReagentRecraftCount3`,`ReagentRecraftCount4`,`ReagentRecraftCount5`,`ReagentRecraftCount6`,`ReagentRecraftCount7`,`ReagentRecraftCount8`,`ReagentSource1`,`ReagentSource2`,`ReagentSource3`,`ReagentSource4`,`ReagentSource5`,`ReagentSource6`,`ReagentSource7`,`ReagentSource8`,`VerifiedBuild`) VALUES
(1420305,1420305,990108,0,0,0,0,0,0,0,5,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0);

DELETE FROM `spell_interrupts` WHERE `ID` = 1420305;
INSERT INTO `spell_interrupts` (`ID`,`DifficultyID`,`InterruptFlags`,`AuraInterruptFlags1`,`AuraInterruptFlags2`,`ChannelInterruptFlags1`,`ChannelInterruptFlags2`,`SpellID`,`VerifiedBuild`) VALUES
(1420305,0,15,0,0,0,0,1420305,0);

DELETE FROM `spell_x_spell_visual` WHERE `ID` = 1420305;
INSERT INTO `spell_x_spell_visual` (`ID`,`DifficultyID`,`SpellVisualID`,`Probability`,`Flags`,`Priority`,`SpellIconFileID`,`ActiveIconFileID`,`ViewerUnitConditionID`,`ViewerPlayerConditionID`,`CasterUnitConditionID`,`CasterPlayerConditionID`,`SpellID`,`VerifiedBuild`) VALUES
(1420305,0,390,1.0,0,1,0,0,0,0,0,0,1420305,0);

-- Spell.db2 row for the recipe (a recipe's tooltip shows the item it makes)
DELETE FROM `hotfix_blob` WHERE `TableHash` = 3776013982 AND `RecordId` = 1420305 AND `locale` = 'enUS';
INSERT INTO `hotfix_blob` (`TableHash`,`RecordId`,`locale`,`Blob`,`VerifiedBuild`) VALUES
(3776013982,1420305,'enUS',CONCAT('',CHAR(0),'',CHAR(0),'',CHAR(0)),0);

-- the recipe on Jewelcrafting 2933, learned from the trainer, skill-ups through 2934
DELETE FROM `skill_line_ability` WHERE `ID` = 990064;
INSERT INTO `skill_line_ability` (`AbilityVerb`,`AbilityAllVerb`,`ID`,`SkillLine`,`Spell`,`MinSkillLineRank`,`ClassMask`,`SupercedesSpell`,`AcquireMethod`,`TrivialSkillLineRankHigh`,`TrivialSkillLineRankLow`,`Flags`,`NumSkillUps`,`UniqueBit`,`TradeSkillCategoryID`,`SkillupSkillLineID`,`Field_5_5_4_67090_0141`,`Field_5_5_4_67090_0142`,`RaceMask1`,`RaceMask2`,`VerifiedBuild`) VALUES
('','',990064,2933,1420305,1,0,0,0,75,25,0,1,0,2400,2934,0,0,0,0,0);

DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910011206 AND 910011227;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910011206,910011206,1187407512,1420304,1,0),
(910011207,910011207,3322146344,1420304,1,0),
(910011208,910011208,4030871717,1420304,1,0),
(910011209,910011209,3830102996,1420304,1,0),
(910011210,910011210,3764692828,1420304,1,0),
(910011211,910011211,1720692227,1420304,1,0),
(910011212,910011212,501138918,1420304,1,0),
(910011213,910011213,666345498,1420304,1,0),
(910011214,910011214,3776013982,1420304,1,0),
(910011215,910011215,1344507586,990172,1,0),
(910011216,910011216,2442913102,990172,1,0),
(910011217,910011217,428746933,990172,1,0),
(910011218,910011218,1073915313,990008,1,0),
(910011219,910011219,13330255,990008,1,0),
(910011220,910011220,1187407512,1420305,1,0),
(910011221,910011221,3322146344,1420305,1,0),
(910011222,910011222,4030871717,1420305,1,0),
(910011223,910011223,2875640223,1420305,1,0),
(910011224,910011224,1720692227,1420305,1,0),
(910011225,910011225,666345498,1420305,1,0),
(910011226,910011226,3776013982,1420305,1,0),
(910011227,910011227,4282664694,990064,1,0);
