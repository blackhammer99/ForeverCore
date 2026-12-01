-- Metro: first Jewelcrafting stat gems (test pair). FOR THE HOTFIXES DATABASE (forever_hotfixes).
-- Each cut takes 1 raw gem + 1 Shard of Glass (990108) and makes 1 cut gem that fits any socket (the setting's socket is prismatic).
--   990110 Sturdy Malachite   green (GemProperties Type 12)  enchant 8903 "+3 Stamina" (Effect 5 stat, stat 7 stamina, 3 points)
--   990111 Keen Tigerseye     yellow (Type 4)                enchant 8904 "+0.25% Critical Strike Chance" (Effect 3 equip spell 1420211)
-- Spell 1420211 Keen Tigerseye: passive equip aura 290 (SPELL_AURA_MOD_CRIT_PCT: melee, ranged and spell crit) for 0.25.
--   The core keeps aura amounts as doubles (SpellEffectValue) and sums crit auras as floats (Player::UpdateWeaponDependentCritAuras,
--   UpdateSpellCritChance), so 0.25 is not rounded. spell_misc copied from the area damage auras (1420001, 2026_11_29_90): passive,
--   equip aura, infinite duration, self; without their area requirement.
-- Gem items copied from the gem proof of concept 990101 (2026_11_29_92, socketed in game): class 3 subclass 0, green, stacks to 200,
--   sound group 24. Icons are the raw gems' own (Malachite 134106, Tigerseye 134118, from Item.db2).
-- Recipes 1420209 (Malachite) and 1420210 (Tigerseye): copied from the working Magnificent Jeweler's Setting recipe 1420208, WITH a
--   Spell.db2 row (hotfix_blob) - without it the client ignores a hotfix-only spell (lesson of 2026_11_30_08).
--   Two in-game tests in one file:
--   * Both use NEW SkillLineAbility rows (990003, 990004). If they show in the Jewelcrafting window, new rows work after all.
--   * Sturdy Malachite is under "Jewelcrafting (PROTOTYPE)" (category 2400, seen in game), Keen Tigerseye under the client's
--     Yellow Gems heading (2544, a child of 2399 on skill line 2933 like 2400). If only the Malachite shows, the colour headings need work.
--   Skill-up ranks (yellow / green / grey): Malachite learned at 1, 30 / 45 / 60; Tigerseye learned at 30, 55 / 70 / 85.
-- IDs checked free: items 990110-990111, spells 1420209-1420211, enchantments 8903-8904 (client's highest 8773; 8801-8821, 8901, 8902
--   ours), GemProperties 60002-60003 (client table empty; 60001 ours), SkillLineAbility 990003-990004.
-- Table hashes: SpellItemEnchantment 3764045193, GemProperties 2617305709, Item 1344507586, ItemSparse 2442913102,
--   ItemSearchName 428746933, SpellName 1187407512, SpellMisc 3322146344, SpellEffect 4030871717, SpellReagents 2875640223,
--   SpellInterrupts 1720692227, SpellXSpellVisual 666345498, Spell 3776013982, SkillLineAbility 4282664694.
-- hotfix_data 910006091-910006119. Safe to run again.

-- Keen Tigerseye's crit aura
DELETE FROM `spell_name` WHERE `ID` = 1420211;
INSERT INTO `spell_name` (`ID`,`Name`,`VerifiedBuild`) VALUES
(1420211,'Keen Tigerseye',0);

DELETE FROM `spell_misc` WHERE `ID` = 1420211;
INSERT INTO `spell_misc` (`ID`,`Attributes1`,`Attributes2`,`Attributes3`,`Attributes4`,`Attributes5`,`Attributes6`,`Attributes7`,`Attributes8`,`Attributes9`,`Attributes10`,`Attributes11`,`Attributes12`,`Attributes13`,`Attributes14`,`Attributes15`,`Attributes16`,`Attributes17`,`DifficultyID`,`CastingTimeIndex`,`DurationIndex`,`PvPDurationIndex`,`RangeIndex`,`SchoolMask`,`Speed`,`LaunchDelay`,`MinDuration`,`SpellIconFileDataID`,`ActiveIconFileDataID`,`ContentTuningID`,`ShowFutureSpellPlayerConditionID`,`SpellVisualScript`,`ActiveSpellVisualScript`,`SpellID`,`VerifiedBuild`) VALUES
(1420211,159383872,32,540673,1048576,0,393224,4096,0,32,2048,4194304,67108864,0,2,16,8192,0,0,1,21,0,1,1,0.0,0.0,0,134118,0,0,0,0,0,1420211,0);

DELETE FROM `spell_effect` WHERE `ID` = 1420211;
INSERT INTO `spell_effect` (`ID`,`EffectAura`,`DifficultyID`,`EffectIndex`,`Effect`,`EffectAmplitude`,`EffectAttributes`,`EffectAuraPeriod`,`EffectBonusCoefficient`,`EffectChainAmplitude`,`EffectChainTargets`,`EffectItemType`,`EffectMechanic`,`EffectPointsPerResource`,`EffectPosFacing`,`EffectRealPointsPerLevel`,`EffectTriggerSpell`,`BonusCoefficientFromAP`,`PvpMultiplier`,`Coefficient`,`Variance`,`ResourceCoefficient`,`GroupSizeBasePointsCoefficient`,`EffectBasePoints`,`ScalingClass`,`TargetNodeGraph`,`EffectMiscValue1`,`EffectMiscValue2`,`EffectRadiusIndex1`,`EffectRadiusIndex2`,`EffectSpellClassMask1`,`EffectSpellClassMask2`,`EffectSpellClassMask3`,`EffectSpellClassMask4`,`ImplicitTarget1`,`ImplicitTarget2`,`SpellID`,`VerifiedBuild`) VALUES
(1420211,290,0,0,6,0.0,0,0,0.0,1.0,0,0,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,0.25,0,0,0,0,0,0,0,0,0,0,1,0,1420211,0);

-- gem enchantments and gem properties
DELETE FROM `spell_item_enchantment` WHERE `ID` IN (8903, 8904);
INSERT INTO `spell_item_enchantment` (`ID`,`Name`,`HordeName`,`Duration`,`Charges`,`Effect1`,`Effect2`,`Effect3`,`EffectPointsMin1`,`EffectPointsMin2`,`EffectPointsMin3`,`EffectArg1`,`EffectArg2`,`EffectArg3`,`Flags`,`EffectScalingPoints1`,`EffectScalingPoints2`,`EffectScalingPoints3`,`ScalingClass`,`ScalingClassRestricted`,`ConditionID`,`RequiredSkillID`,`RequiredSkillRank`,`MinLevel`,`MaxLevel`,`IconFileDataID`,`MinItemLevel`,`MaxItemLevel`,`TransmogUseConditionID`,`TransmogCost`,`Field_12_1_5_69594_021`,`ItemVisual`,`ItemLevel`,`VerifiedBuild`) VALUES
(8903,'+3 Stamina','',0,0,5,0,0,3,0,0,7,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(8904,'+0.25% Critical Strike Chance','',0,0,3,0,0,0,0,0,1420211,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0);

DELETE FROM `gem_properties` WHERE `ID` IN (60002, 60003);
INSERT INTO `gem_properties` (`ID`,`EnchantId`,`Type`,`VerifiedBuild`) VALUES
(60002,8903,12,0),
(60003,8904,4,0);

-- gem items
DELETE FROM `item` WHERE `ID` IN (990110, 990111);
INSERT INTO `item` (`ID`,`ClassID`,`SubclassID`,`Material`,`InventoryType`,`SheatheType`,`ItemPetFoodID`,`SoundOverrideSubclassID`,`IconFileDataID`,`ItemGroupSoundsID`,`ContentTuningID`,`ModifiedCraftingReagentItemID`,`Unknown1200`,`CraftingQualityID`,`ItemSquishEraID`,`RecraftReagentCountPercentage`,`OrderSource`,`VerifiedBuild`) VALUES
(990110,3,0,0,0,0,0,-1,134106,24,0,0,0,0,0,0.0,0,0),
(990111,3,0,0,0,0,0,-1,134118,24,0,0,0,0,0,0.0,0,0);

DELETE FROM `item_sparse` WHERE `ID` IN (990110, 990111);
INSERT INTO `item_sparse` (`ID`,`Description`,`Display3`,`Display2`,`Display1`,`Display`,`ExpansionID`,`DmgVariance`,`LimitCategory`,`DurationInInventory`,`QualityModifier`,`BagFamily`,`StartQuestID`,`LanguageID`,`ItemRange`,`StatPercentageOfSocket1`,`StatPercentageOfSocket2`,`StatPercentageOfSocket3`,`StatPercentageOfSocket4`,`StatPercentageOfSocket5`,`StatPercentageOfSocket6`,`StatPercentageOfSocket7`,`StatPercentageOfSocket8`,`StatPercentageOfSocket9`,`StatPercentageOfSocket10`,`StatPercentEditor1`,`StatPercentEditor2`,`StatPercentEditor3`,`StatPercentEditor4`,`StatPercentEditor5`,`StatPercentEditor6`,`StatPercentEditor7`,`StatPercentEditor8`,`StatPercentEditor9`,`StatPercentEditor10`,`StatModifierBonusStat1`,`StatModifierBonusStat2`,`StatModifierBonusStat3`,`StatModifierBonusStat4`,`StatModifierBonusStat5`,`StatModifierBonusStat6`,`StatModifierBonusStat7`,`StatModifierBonusStat8`,`StatModifierBonusStat9`,`StatModifierBonusStat10`,`Stackable`,`MaxCount`,`MinReputation`,`RequiredAbility`,`AllowableRace1`,`AllowableRace2`,`SellPrice`,`BuyPrice`,`VendorStackCount`,`PriceVariance`,`PriceRandomValue`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`FactionRelated`,`ModifiedCraftingReagentItemID`,`ContentTuningID`,`PlayerLevelToItemLevelCurveID`,`ItemLevelOffsetCurveID`,`ItemLevelOffsetItemLevel`,`ItemSquishEraID`,`ItemNameDescriptionID`,`RequiredTransmogHoliday`,`RequiredHoliday`,`GemProperties`,`SocketMatchEnchantmentId`,`TotemCategoryID`,`InstanceBound`,`ZoneBound1`,`ZoneBound2`,`ItemSet`,`LockID`,`PageID`,`ItemDelay`,`MinFactionID`,`RequiredSkillRank`,`RequiredSkill`,`ItemLevel`,`AllowableClass`,`ArtifactID`,`SpellWeight`,`SpellWeightCategory`,`SocketType1`,`SocketType2`,`SocketType3`,`SheatheType`,`Material`,`PageMaterialID`,`Bonding`,`DamageDamageType`,`ContainerSlots`,`RequiredPVPMedal`,`RequiredPVPRank`,`RequiredLevel`,`InventoryType`,`OverallQualityID`,`AmmunitionType`,`VerifiedBuild`) VALUES
(990110,'','','','','Sturdy Malachite',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,200,0,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60002,0,0,0,0,0,0,0,0,0,0,0,0,15,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0),
(990111,'','','','','Keen Tigerseye',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,200,0,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60003,0,0,0,0,0,0,0,0,0,0,0,0,20,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0);

DELETE FROM `item_search_name` WHERE `ID` IN (990110, 990111);
INSERT INTO `item_search_name` (`ID`,`Display`,`OverallQualityID`,`ExpansionID`,`MinFactionID`,`MinReputation`,`AllowableClass`,`RequiredLevel`,`RequiredSkill`,`RequiredSkillRank`,`RequiredAbility`,`ItemLevel`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`AllowableRace1`,`AllowableRace2`,`VerifiedBuild`) VALUES
(990110,'Sturdy Malachite',2,0,0,0,-1,0,0,0,0,15,0,0,0,0,0,-1,-1,0),
(990111,'Keen Tigerseye',2,0,0,0,-1,0,0,0,0,20,0,0,0,0,0,-1,-1,0);

-- recipes
DELETE FROM `spell_name` WHERE `ID` IN (1420209, 1420210);
INSERT INTO `spell_name` (`ID`,`Name`,`VerifiedBuild`) VALUES
(1420209,'Sturdy Malachite',0),
(1420210,'Keen Tigerseye',0);

DELETE FROM `spell_misc` WHERE `ID` IN (1420209, 1420210);
INSERT INTO `spell_misc` (`ID`,`Attributes1`,`Attributes2`,`Attributes3`,`Attributes4`,`Attributes5`,`Attributes6`,`Attributes7`,`Attributes8`,`Attributes9`,`Attributes10`,`Attributes11`,`Attributes12`,`Attributes13`,`Attributes14`,`Attributes15`,`Attributes16`,`Attributes17`,`DifficultyID`,`CastingTimeIndex`,`DurationIndex`,`PvPDurationIndex`,`RangeIndex`,`SchoolMask`,`Speed`,`LaunchDelay`,`MinDuration`,`SpellIconFileDataID`,`ActiveIconFileDataID`,`ContentTuningID`,`ShowFutureSpellPlayerConditionID`,`SpellVisualScript`,`ActiveSpellVisualScript`,`SpellID`,`VerifiedBuild`) VALUES
(1420209,65584,0,0,0,0,0,0,0,0,0,0,0,0,32,0,8192,0,0,14,0,0,1,1,0.0,0.0,0,134106,0,0,0,0,0,1420209,0),
(1420210,65584,0,0,0,0,0,0,0,0,0,0,0,0,32,0,8192,0,0,14,0,0,1,1,0.0,0.0,0,134118,0,0,0,0,0,1420210,0);

DELETE FROM `spell_effect` WHERE `ID` IN (1420209, 1420210);
INSERT INTO `spell_effect` (`ID`,`EffectAura`,`DifficultyID`,`EffectIndex`,`Effect`,`EffectAmplitude`,`EffectAttributes`,`EffectAuraPeriod`,`EffectBonusCoefficient`,`EffectChainAmplitude`,`EffectChainTargets`,`EffectItemType`,`EffectMechanic`,`EffectPointsPerResource`,`EffectPosFacing`,`EffectRealPointsPerLevel`,`EffectTriggerSpell`,`BonusCoefficientFromAP`,`PvpMultiplier`,`Coefficient`,`Variance`,`ResourceCoefficient`,`GroupSizeBasePointsCoefficient`,`EffectBasePoints`,`ScalingClass`,`TargetNodeGraph`,`EffectMiscValue1`,`EffectMiscValue2`,`EffectRadiusIndex1`,`EffectRadiusIndex2`,`EffectSpellClassMask1`,`EffectSpellClassMask2`,`EffectSpellClassMask3`,`EffectSpellClassMask4`,`ImplicitTarget1`,`ImplicitTarget2`,`SpellID`,`VerifiedBuild`) VALUES
(1420209,0,0,0,24,0.0,0,0,0.0,1.0,0,990110,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,1.0,0,0,0,0,0,0,0,0,0,0,1,0,1420209,0),
(1420210,0,0,0,24,0.0,0,0,0.0,1.0,0,990111,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,1.0,0,0,0,0,0,0,0,0,0,0,1,0,1420210,0);

DELETE FROM `spell_reagents` WHERE `ID` IN (1420209, 1420210);
INSERT INTO `spell_reagents` (`ID`,`SpellID`,`Reagent1`,`Reagent2`,`Reagent3`,`Reagent4`,`Reagent5`,`Reagent6`,`Reagent7`,`Reagent8`,`ReagentCount1`,`ReagentCount2`,`ReagentCount3`,`ReagentCount4`,`ReagentCount5`,`ReagentCount6`,`ReagentCount7`,`ReagentCount8`,`ReagentRecraftCount1`,`ReagentRecraftCount2`,`ReagentRecraftCount3`,`ReagentRecraftCount4`,`ReagentRecraftCount5`,`ReagentRecraftCount6`,`ReagentRecraftCount7`,`ReagentRecraftCount8`,`ReagentSource1`,`ReagentSource2`,`ReagentSource3`,`ReagentSource4`,`ReagentSource5`,`ReagentSource6`,`ReagentSource7`,`ReagentSource8`,`VerifiedBuild`) VALUES
(1420209,1420209,774,990108,0,0,0,0,0,0,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(1420210,1420210,818,990108,0,0,0,0,0,0,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0);

DELETE FROM `spell_interrupts` WHERE `ID` IN (1420209, 1420210);
INSERT INTO `spell_interrupts` (`ID`,`DifficultyID`,`InterruptFlags`,`AuraInterruptFlags1`,`AuraInterruptFlags2`,`ChannelInterruptFlags1`,`ChannelInterruptFlags2`,`SpellID`,`VerifiedBuild`) VALUES
(1420209,0,15,0,0,0,0,1420209,0),
(1420210,0,15,0,0,0,0,1420210,0);

DELETE FROM `spell_x_spell_visual` WHERE `ID` IN (1420209, 1420210);
INSERT INTO `spell_x_spell_visual` (`ID`,`DifficultyID`,`SpellVisualID`,`Probability`,`Flags`,`Priority`,`SpellIconFileID`,`ActiveIconFileID`,`ViewerUnitConditionID`,`ViewerPlayerConditionID`,`CasterUnitConditionID`,`CasterPlayerConditionID`,`SpellID`,`VerifiedBuild`) VALUES
(1420209,0,390,1.0,0,1,0,0,0,0,0,0,1420209,0),
(1420210,0,390,1.0,0,1,0,0,0,0,0,0,1420210,0);

-- Spell.db2 rows (client only): blob = NameSubtext, NUL, Description, NUL, AuraDescription, NUL
DELETE FROM `hotfix_blob` WHERE `TableHash` = 3776013982 AND `RecordId` IN (1420209, 1420210) AND `locale` = 'enUS';
INSERT INTO `hotfix_blob` (`TableHash`,`RecordId`,`locale`,`Blob`,`VerifiedBuild`) VALUES
(3776013982,1420209,'enUS',CONCAT('',CHAR(0),'',CHAR(0),'',CHAR(0)),0),
(3776013982,1420210,'enUS',CONCAT('',CHAR(0),'',CHAR(0),'',CHAR(0)),0);

-- recipes on Jewelcrafting, learned from the trainer (new rows: the test)
DELETE FROM `skill_line_ability` WHERE `ID` IN (990003, 990004);
INSERT INTO `skill_line_ability` (`AbilityVerb`,`AbilityAllVerb`,`ID`,`SkillLine`,`Spell`,`MinSkillLineRank`,`ClassMask`,`SupercedesSpell`,`AcquireMethod`,`TrivialSkillLineRankHigh`,`TrivialSkillLineRankLow`,`Flags`,`NumSkillUps`,`UniqueBit`,`TradeSkillCategoryID`,`SkillupSkillLineID`,`Field_5_5_4_67090_0141`,`Field_5_5_4_67090_0142`,`RaceMask1`,`RaceMask2`,`VerifiedBuild`) VALUES
('','',990003,2933,1420209,1,0,0,0,60,30,0,1,0,2400,2934,0,0,0,0,0),
('','',990004,2933,1420210,30,0,0,0,85,55,0,1,0,2544,2934,0,0,0,0,0);

DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910006091 AND 910006119;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910006091,910006091,3764045193,8903,1,0),
(910006092,910006092,3764045193,8904,1,0),
(910006093,910006093,2617305709,60002,1,0),
(910006094,910006094,2617305709,60003,1,0),
(910006095,910006095,1344507586,990110,1,0),
(910006096,910006096,1344507586,990111,1,0),
(910006097,910006097,2442913102,990110,1,0),
(910006098,910006098,2442913102,990111,1,0),
(910006099,910006099,428746933,990110,1,0),
(910006100,910006100,428746933,990111,1,0),
(910006101,910006101,1187407512,1420211,1,0),
(910006102,910006102,3322146344,1420211,1,0),
(910006103,910006103,4030871717,1420211,1,0),
(910006104,910006104,1187407512,1420209,1,0),
(910006105,910006105,3322146344,1420209,1,0),
(910006106,910006106,4030871717,1420209,1,0),
(910006107,910006107,2875640223,1420209,1,0),
(910006108,910006108,1720692227,1420209,1,0),
(910006109,910006109,666345498,1420209,1,0),
(910006110,910006110,3776013982,1420209,1,0),
(910006111,910006111,1187407512,1420210,1,0),
(910006112,910006112,3322146344,1420210,1,0),
(910006113,910006113,4030871717,1420210,1,0),
(910006114,910006114,2875640223,1420210,1,0),
(910006115,910006115,1720692227,1420210,1,0),
(910006116,910006116,666345498,1420210,1,0),
(910006117,910006117,3776013982,1420210,1,0),
(910006118,910006118,4282664694,990003,1,0),
(910006119,910006119,4282664694,990004,1,0);
