-- Metro: Mystic Tome, the bank-anywhere book (Enchanting). FOR THE HOTFIXES DATABASE (forever_hotfixes).
-- The ForeverCore version of Metro's AzerothCore Mystic Tome (item 43515, Inscription recipe 58565, bank spell 81007 + BankAnywhere.lua).
-- Parallels (AzerothCore -> ForeverCore):
--   Inscription 773 -> Enchanting 333. Trainer recipe, Inscription 110 -> Enchanting 110, 4 silver 75 copper (world file).
--   Yellow 125, grey 150 (SkillLineAbility low/high), the same as recipe 58565.
--   10 Light Parchment (39354)  -> 10 Blank Parchment (10648, a Classic trade good)
--    5 Hunter's Ink (43115)     ->  5 Greater Magic Essence (10939)
--    2 Moonglow Ink (39774)     ->  2 Strange Dust (10940)
--   Virtuoso Inking Set (tool, totem category 121) -> Runed Copper Rod (totem category 373), the rod the client's own
--     Enchanting recipes of this skill use (Greater Magic Wand 14807, Enchant Bracer - Minor Stamina 7457 and others).
--   Recipe cast 25 sec, as 58565 (new SpellCastTimes row 60991, 25000 ms). Shows under Enchanting "Curios" (category 2510,
--     where the client puts Smoking Heart of the Mountain). Create-item visual 3182, as the client's Enchanting crafts.
--   Item 997930 "Mystic Tome": class 15 / subclass 0, rare, stacks to 1, never used up, no cooldown, sells for 14 silver,
--     buys for 56 silver, text "The enchanted ledger of a long forgotten bank teller." - all as 43515.
--     Icon INV_Misc_Book_11 (file 133743), the AzerothCore tome's icon, on the item, the use spell and the recipe.
--     Sounds of the client's "Magical Ledger" (20949): sound group 19.
--   Use spell 1422002 "Mystic Tome": 3 sec cast, no cooldown, as 81007, with 81007's text. Dummy effect on yourself;
--     mod-mystic-tome opens your bank. (.bank does nothing on this client, so the script opens it on an invisible,
--     unclickable banker, creature 990002 in the world file, that follows you.)
-- IDs used: item 997930, spells 1422001 (recipe) and 1422002 (use), SpellTotems 1422001, SpellCastTimes 60991,
--   ItemEffect/ItemXItemEffect 997981, SkillLineAbility 997829, hotfix_data 910046000-910046024 (910046002, 910046006, 910046007 and 910046013 retired: text and icon changed).
-- Safe to run again.

-- Recipe cast time: 25 sec (SpellMisc.CastingTimeIndex is 16-bit, so a low ID)
DELETE FROM `spell_cast_times` WHERE `ID` = 60991;
INSERT INTO `spell_cast_times` (`ID`,`Base`,`Minimum`,`VerifiedBuild`) VALUES
(60991,25000,25000,0);

-- Spell 1422002 Mystic Tome (use spell: opens the bank)
DELETE FROM `spell_name` WHERE `ID` = 1422002;
INSERT INTO `spell_name` (`ID`,`Name`,`VerifiedBuild`) VALUES
(1422002,'Mystic Tome',0);

DELETE FROM `spell_misc` WHERE `ID` = 1422002;
INSERT INTO `spell_misc` (`ID`,`Attributes1`,`Attributes2`,`Attributes3`,`Attributes4`,`Attributes5`,`Attributes6`,`Attributes7`,`Attributes8`,`Attributes9`,`Attributes10`,`Attributes11`,`Attributes12`,`Attributes13`,`Attributes14`,`Attributes15`,`Attributes16`,`Attributes17`,`DifficultyID`,`CastingTimeIndex`,`DurationIndex`,`PvPDurationIndex`,`RangeIndex`,`SchoolMask`,`Speed`,`LaunchDelay`,`MinDuration`,`SpellIconFileDataID`,`ActiveIconFileDataID`,`ContentTuningID`,`ShowFutureSpellPlayerConditionID`,`SpellVisualScript`,`ActiveSpellVisualScript`,`SpellID`,`VerifiedBuild`) VALUES
(1422002,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,8192,0,0,14,0,0,1,1,0.0,0.0,0,133743,0,0,0,0,0,1422002,0);

DELETE FROM `spell_effect` WHERE `ID` = 1422002;
INSERT INTO `spell_effect` (`ID`,`EffectAura`,`DifficultyID`,`EffectIndex`,`Effect`,`EffectAmplitude`,`EffectAttributes`,`EffectAuraPeriod`,`EffectBonusCoefficient`,`EffectChainAmplitude`,`EffectChainTargets`,`EffectItemType`,`EffectMechanic`,`EffectPointsPerResource`,`EffectPosFacing`,`EffectRealPointsPerLevel`,`EffectTriggerSpell`,`BonusCoefficientFromAP`,`PvpMultiplier`,`Coefficient`,`Variance`,`ResourceCoefficient`,`GroupSizeBasePointsCoefficient`,`EffectBasePoints`,`ScalingClass`,`TargetNodeGraph`,`EffectMiscValue1`,`EffectMiscValue2`,`EffectRadiusIndex1`,`EffectRadiusIndex2`,`EffectSpellClassMask1`,`EffectSpellClassMask2`,`EffectSpellClassMask3`,`EffectSpellClassMask4`,`ImplicitTarget1`,`ImplicitTarget2`,`SpellID`,`VerifiedBuild`) VALUES
(1422002,0,0,0,3,0.0,0,0,0.0,1.0,0,0,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,0.0,0,0,0,0,0,0,0,0,0,0,1,0,1422002,0);

DELETE FROM `spell_interrupts` WHERE `ID` = 1422002;
INSERT INTO `spell_interrupts` (`ID`,`DifficultyID`,`InterruptFlags`,`AuraInterruptFlags1`,`AuraInterruptFlags2`,`ChannelInterruptFlags1`,`ChannelInterruptFlags2`,`SpellID`,`VerifiedBuild`) VALUES
(1422002,0,15,0,0,0,0,1422002,0);

DELETE FROM `spell_x_spell_visual` WHERE `ID` = 1422002;
INSERT INTO `spell_x_spell_visual` (`ID`,`DifficultyID`,`SpellVisualID`,`Probability`,`Flags`,`Priority`,`SpellIconFileID`,`ActiveIconFileID`,`ViewerUnitConditionID`,`ViewerPlayerConditionID`,`CasterUnitConditionID`,`CasterPlayerConditionID`,`SpellID`,`VerifiedBuild`) VALUES
(1422002,0,3326,1.0,0,1,0,0,0,0,0,0,1422002,0);

-- tooltip (Spell.db2, client only): blob = NameSubtext, NUL, Description, NUL, AuraDescription, NUL
DELETE FROM `hotfix_blob` WHERE `TableHash` = 3776013982 AND `RecordId` = 1422002 AND `locale` = 'enUS';
INSERT INTO `hotfix_blob` (`TableHash`,`RecordId`,`locale`,`Blob`,`VerifiedBuild`) VALUES
(3776013982,1422002,'enUS',CONCAT('',CHAR(0),'Tap into the leylines to directly access your personal bank.',CHAR(0),'',CHAR(0)),0);

-- Item 997930 Mystic Tome
DELETE FROM `item` WHERE `ID` = 997930;
INSERT INTO `item` (`ID`,`ClassID`,`SubclassID`,`Material`,`InventoryType`,`SheatheType`,`ItemPetFoodID`,`SoundOverrideSubclassID`,`IconFileDataID`,`ItemGroupSoundsID`,`ContentTuningID`,`ModifiedCraftingReagentItemID`,`Unknown1200`,`CraftingQualityID`,`ItemSquishEraID`,`RecraftReagentCountPercentage`,`OrderSource`,`VerifiedBuild`) VALUES
(997930,15,0,0,0,0,0,-1,133743,19,0,0,0,0,0,0.0,0,0);

DELETE FROM `item_sparse` WHERE `ID` = 997930;
INSERT INTO `item_sparse` (`ID`,`Description`,`Display3`,`Display2`,`Display1`,`Display`,`ExpansionID`,`DmgVariance`,`LimitCategory`,`DurationInInventory`,`QualityModifier`,`BagFamily`,`StartQuestID`,`LanguageID`,`ItemRange`,`StatPercentageOfSocket1`,`StatPercentageOfSocket2`,`StatPercentageOfSocket3`,`StatPercentageOfSocket4`,`StatPercentageOfSocket5`,`StatPercentageOfSocket6`,`StatPercentageOfSocket7`,`StatPercentageOfSocket8`,`StatPercentageOfSocket9`,`StatPercentageOfSocket10`,`StatPercentEditor1`,`StatPercentEditor2`,`StatPercentEditor3`,`StatPercentEditor4`,`StatPercentEditor5`,`StatPercentEditor6`,`StatPercentEditor7`,`StatPercentEditor8`,`StatPercentEditor9`,`StatPercentEditor10`,`StatModifierBonusStat1`,`StatModifierBonusStat2`,`StatModifierBonusStat3`,`StatModifierBonusStat4`,`StatModifierBonusStat5`,`StatModifierBonusStat6`,`StatModifierBonusStat7`,`StatModifierBonusStat8`,`StatModifierBonusStat9`,`StatModifierBonusStat10`,`Stackable`,`MaxCount`,`MinReputation`,`RequiredAbility`,`AllowableRace1`,`AllowableRace2`,`SellPrice`,`BuyPrice`,`VendorStackCount`,`PriceVariance`,`PriceRandomValue`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`FactionRelated`,`ModifiedCraftingReagentItemID`,`ContentTuningID`,`PlayerLevelToItemLevelCurveID`,`ItemLevelOffsetCurveID`,`ItemLevelOffsetItemLevel`,`ItemSquishEraID`,`ItemNameDescriptionID`,`RequiredTransmogHoliday`,`RequiredHoliday`,`GemProperties`,`SocketMatchEnchantmentId`,`TotemCategoryID`,`InstanceBound`,`ZoneBound1`,`ZoneBound2`,`ItemSet`,`LockID`,`PageID`,`ItemDelay`,`MinFactionID`,`RequiredSkillRank`,`RequiredSkill`,`ItemLevel`,`AllowableClass`,`ArtifactID`,`SpellWeight`,`SpellWeightCategory`,`SocketType1`,`SocketType2`,`SocketType3`,`SheatheType`,`Material`,`PageMaterialID`,`Bonding`,`DamageDamageType`,`ContainerSlots`,`RequiredPVPMedal`,`RequiredPVPRank`,`RequiredLevel`,`InventoryType`,`OverallQualityID`,`AmmunitionType`,`VerifiedBuild`) VALUES
(997930,'The enchanted ledger of a long forgotten bank teller.','','','','Mystic Tome',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,1400,5600,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3,0,0);

DELETE FROM `item_search_name` WHERE `ID` = 997930;
INSERT INTO `item_search_name` (`ID`,`Display`,`OverallQualityID`,`ExpansionID`,`MinFactionID`,`MinReputation`,`AllowableClass`,`RequiredLevel`,`RequiredSkill`,`RequiredSkillRank`,`RequiredAbility`,`ItemLevel`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`AllowableRace1`,`AllowableRace2`,`VerifiedBuild`) VALUES
(997930,'Mystic Tome',3,0,0,0,-1,0,0,0,0,1,0,0,0,0,0,-1,-1,0);

-- use: Mystic Tome (1422002), TriggerType 0 = on use, Charges 0 = never used up, no cooldown (as 43515)
DELETE FROM `item_effect` WHERE `ID` = 997981;
INSERT INTO `item_effect` (`ID`,`LegacySlotIndex`,`TriggerType`,`Charges`,`CoolDownMSec`,`CategoryCoolDownMSec`,`SpellCategoryID`,`SpellID`,`ChrSpecializationID`,`PlayerConditionID`,`VerifiedBuild`) VALUES
(997981,0,0,0,-1,-1,0,1422002,0,0,0);

DELETE FROM `item_x_item_effect` WHERE `ID` = 997981;
INSERT INTO `item_x_item_effect` (`ID`,`ItemEffectID`,`ItemID`,`VerifiedBuild`) VALUES
(997981,997981,997930,0);

-- Spell 1422001 Mystic Tome (Enchanting recipe): 10 Blank Parchment, 5 Greater Magic Essence, 2 Strange Dust, Runed Copper Rod
DELETE FROM `spell_name` WHERE `ID` = 1422001;
INSERT INTO `spell_name` (`ID`,`Name`,`VerifiedBuild`) VALUES
(1422001,'Mystic Tome',0);

DELETE FROM `spell_misc` WHERE `ID` = 1422001;
INSERT INTO `spell_misc` (`ID`,`Attributes1`,`Attributes2`,`Attributes3`,`Attributes4`,`Attributes5`,`Attributes6`,`Attributes7`,`Attributes8`,`Attributes9`,`Attributes10`,`Attributes11`,`Attributes12`,`Attributes13`,`Attributes14`,`Attributes15`,`Attributes16`,`Attributes17`,`DifficultyID`,`CastingTimeIndex`,`DurationIndex`,`PvPDurationIndex`,`RangeIndex`,`SchoolMask`,`Speed`,`LaunchDelay`,`MinDuration`,`SpellIconFileDataID`,`ActiveIconFileDataID`,`ContentTuningID`,`ShowFutureSpellPlayerConditionID`,`SpellVisualScript`,`ActiveSpellVisualScript`,`SpellID`,`VerifiedBuild`) VALUES
(1422001,65568,0,0,0,0,0,0,0,0,0,0,0,0,32,0,8192,0,0,60991,0,0,1,1,0.0,0.0,0,133743,0,0,0,0,0,1422001,0);

DELETE FROM `spell_effect` WHERE `ID` = 1422001;
INSERT INTO `spell_effect` (`ID`,`EffectAura`,`DifficultyID`,`EffectIndex`,`Effect`,`EffectAmplitude`,`EffectAttributes`,`EffectAuraPeriod`,`EffectBonusCoefficient`,`EffectChainAmplitude`,`EffectChainTargets`,`EffectItemType`,`EffectMechanic`,`EffectPointsPerResource`,`EffectPosFacing`,`EffectRealPointsPerLevel`,`EffectTriggerSpell`,`BonusCoefficientFromAP`,`PvpMultiplier`,`Coefficient`,`Variance`,`ResourceCoefficient`,`GroupSizeBasePointsCoefficient`,`EffectBasePoints`,`ScalingClass`,`TargetNodeGraph`,`EffectMiscValue1`,`EffectMiscValue2`,`EffectRadiusIndex1`,`EffectRadiusIndex2`,`EffectSpellClassMask1`,`EffectSpellClassMask2`,`EffectSpellClassMask3`,`EffectSpellClassMask4`,`ImplicitTarget1`,`ImplicitTarget2`,`SpellID`,`VerifiedBuild`) VALUES
(1422001,0,0,0,24,0.0,0,0,0.0,1.0,0,997930,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,1.0,0,0,0,0,0,0,0,0,0,0,1,0,1422001,0);

DELETE FROM `spell_reagents` WHERE `ID` = 1422001;
INSERT INTO `spell_reagents` (`ID`,`SpellID`,`Reagent1`,`Reagent2`,`Reagent3`,`Reagent4`,`Reagent5`,`Reagent6`,`Reagent7`,`Reagent8`,`ReagentCount1`,`ReagentCount2`,`ReagentCount3`,`ReagentCount4`,`ReagentCount5`,`ReagentCount6`,`ReagentCount7`,`ReagentCount8`,`ReagentRecraftCount1`,`ReagentRecraftCount2`,`ReagentRecraftCount3`,`ReagentRecraftCount4`,`ReagentRecraftCount5`,`ReagentRecraftCount6`,`ReagentRecraftCount7`,`ReagentRecraftCount8`,`ReagentSource1`,`ReagentSource2`,`ReagentSource3`,`ReagentSource4`,`ReagentSource5`,`ReagentSource6`,`ReagentSource7`,`ReagentSource8`,`VerifiedBuild`) VALUES
(1422001,1422001,10648,10939,10940,0,0,0,0,0,10,5,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0);

DELETE FROM `spell_totems` WHERE `ID` = 1422001;
INSERT INTO `spell_totems` (`ID`,`SpellID`,`RequiredTotemCategoryID1`,`RequiredTotemCategoryID2`,`Totem1`,`Totem2`,`VerifiedBuild`) VALUES
(1422001,1422001,373,0,0,0,0);

DELETE FROM `spell_interrupts` WHERE `ID` = 1422001;
INSERT INTO `spell_interrupts` (`ID`,`DifficultyID`,`InterruptFlags`,`AuraInterruptFlags1`,`AuraInterruptFlags2`,`ChannelInterruptFlags1`,`ChannelInterruptFlags2`,`SpellID`,`VerifiedBuild`) VALUES
(1422001,0,15,0,0,0,0,1422001,0);

DELETE FROM `spell_x_spell_visual` WHERE `ID` = 1422001;
INSERT INTO `spell_x_spell_visual` (`ID`,`DifficultyID`,`SpellVisualID`,`Probability`,`Flags`,`Priority`,`SpellIconFileID`,`ActiveIconFileID`,`ViewerUnitConditionID`,`ViewerPlayerConditionID`,`CasterUnitConditionID`,`CasterPlayerConditionID`,`SpellID`,`VerifiedBuild`) VALUES
(1422001,0,3182,1.0,0,1,0,0,0,0,0,0,1422001,0);

-- Spell.db2 row for the recipe (a recipe's tooltip shows the item it makes)
DELETE FROM `hotfix_blob` WHERE `TableHash` = 3776013982 AND `RecordId` = 1422001 AND `locale` = 'enUS';
INSERT INTO `hotfix_blob` (`TableHash`,`RecordId`,`locale`,`Blob`,`VerifiedBuild`) VALUES
(3776013982,1422001,'enUS',CONCAT('',CHAR(0),'',CHAR(0),'',CHAR(0)),0);

-- the recipe on Enchanting 333, learned from the trainer, Curios (2510), yellow 125, grey 150
DELETE FROM `skill_line_ability` WHERE `ID` = 997829;
INSERT INTO `skill_line_ability` (`AbilityVerb`,`AbilityAllVerb`,`ID`,`SkillLine`,`Spell`,`MinSkillLineRank`,`ClassMask`,`SupercedesSpell`,`AcquireMethod`,`TrivialSkillLineRankHigh`,`TrivialSkillLineRankLow`,`Flags`,`NumSkillUps`,`UniqueBit`,`TradeSkillCategoryID`,`SkillupSkillLineID`,`Field_5_5_4_67090_0141`,`Field_5_5_4_67090_0142`,`RaceMask1`,`RaceMask2`,`VerifiedBuild`) VALUES
('','',997829,333,1422001,1,0,0,0,150,125,0,1,0,2510,2940,0,0,0,0,0);

DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910046000 AND 910046024;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910046000,910046000,4256848486,60991,1,0),
(910046001,910046001,1187407512,1422002,1,0),
(910046022,910046022,3322146344,1422002,1,0),
(910046003,910046003,4030871717,1422002,1,0),
(910046004,910046004,1720692227,1422002,1,0),
(910046005,910046005,666345498,1422002,1,0),
(910046021,910046021,3776013982,1422002,1,0),
(910046023,910046023,1344507586,997930,1,0),
(910046008,910046008,2442913102,997930,1,0),
(910046009,910046009,428746933,997930,1,0),
(910046010,910046010,1073915313,997981,1,0),
(910046011,910046011,13330255,997981,1,0),
(910046012,910046012,1187407512,1422001,1,0),
(910046024,910046024,3322146344,1422001,1,0),
(910046014,910046014,4030871717,1422001,1,0),
(910046015,910046015,2875640223,1422001,1,0),
(910046016,910046016,2769259057,1422001,1,0),
(910046017,910046017,1720692227,1422001,1,0),
(910046018,910046018,666345498,1422001,1,0),
(910046019,910046019,3776013982,1422001,1,0),
(910046020,910046020,4282664694,997829,1,0);
