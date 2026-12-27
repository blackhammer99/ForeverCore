-- Metro: Book of Knowledge, two missing Warlock Grimoires: Conflagrate and Incinerate. FOR THE HOTFIXES DATABASE (forever_hotfixes).
-- Both are Destruction talents (spells 1293817 and 412758). Made exactly like the 22 of 2026_12_26_96, with the enchanting visual 3182:
--   items 998052-998053, use spells 1422042-1422043 (5 sec), hidden passive auras 1422072-1422073 (no hotfix_data rows, the client never sees them)
-- Row IDs: items 998052-998053; spell tables 994242-994243 (use), 994272-994273 (auras), 994344-994347 (aura effects);
-- hotfix_data 910049750-910049799. Safe to run again.

DELETE FROM `item` WHERE `ID` BETWEEN 998052 AND 998053;
INSERT INTO `item` (`ID`,`ClassID`,`SubclassID`,`Material`,`InventoryType`,`SheatheType`,`ItemPetFoodID`,`SoundOverrideSubclassID`,`IconFileDataID`,`ItemGroupSoundsID`,`ContentTuningID`,`ModifiedCraftingReagentItemID`,`Unknown1200`,`CraftingQualityID`,`ItemSquishEraID`,`RecraftReagentCountPercentage`,`OrderSource`,`VerifiedBuild`) VALUES
(998052,15,0,0,0,0,0,-1,133738,24,0,0,0,0,0,0.0,0,0),
(998053,15,0,0,0,0,0,-1,133738,24,0,0,0,0,0,0.0,0,0);

DELETE FROM `item_sparse` WHERE `ID` BETWEEN 998052 AND 998053;
INSERT INTO `item_sparse` (`ID`,`Description`,`Display3`,`Display2`,`Display1`,`Display`,`ExpansionID`,`DmgVariance`,`LimitCategory`,`DurationInInventory`,`QualityModifier`,`BagFamily`,`StartQuestID`,`LanguageID`,`ItemRange`,`StatPercentageOfSocket1`,`StatPercentageOfSocket2`,`StatPercentageOfSocket3`,`StatPercentageOfSocket4`,`StatPercentageOfSocket5`,`StatPercentageOfSocket6`,`StatPercentageOfSocket7`,`StatPercentageOfSocket8`,`StatPercentageOfSocket9`,`StatPercentageOfSocket10`,`StatPercentEditor1`,`StatPercentEditor2`,`StatPercentEditor3`,`StatPercentEditor4`,`StatPercentEditor5`,`StatPercentEditor6`,`StatPercentEditor7`,`StatPercentEditor8`,`StatPercentEditor9`,`StatPercentEditor10`,`StatModifierBonusStat1`,`StatModifierBonusStat2`,`StatModifierBonusStat3`,`StatModifierBonusStat4`,`StatModifierBonusStat5`,`StatModifierBonusStat6`,`StatModifierBonusStat7`,`StatModifierBonusStat8`,`StatModifierBonusStat9`,`StatModifierBonusStat10`,`Stackable`,`MaxCount`,`MinReputation`,`RequiredAbility`,`AllowableRace1`,`AllowableRace2`,`SellPrice`,`BuyPrice`,`VendorStackCount`,`PriceVariance`,`PriceRandomValue`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`FactionRelated`,`ModifiedCraftingReagentItemID`,`ContentTuningID`,`PlayerLevelToItemLevelCurveID`,`ItemLevelOffsetCurveID`,`ItemLevelOffsetItemLevel`,`ItemSquishEraID`,`ItemNameDescriptionID`,`RequiredTransmogHoliday`,`RequiredHoliday`,`GemProperties`,`SocketMatchEnchantmentId`,`TotemCategoryID`,`InstanceBound`,`ZoneBound1`,`ZoneBound2`,`ItemSet`,`LockID`,`PageID`,`ItemDelay`,`MinFactionID`,`RequiredSkillRank`,`RequiredSkill`,`ItemLevel`,`AllowableClass`,`ArtifactID`,`SpellWeight`,`SpellWeightCategory`,`SocketType1`,`SocketType2`,`SocketType3`,`SheatheType`,`Material`,`PageMaterialID`,`Bonding`,`DamageDamageType`,`ContainerSlots`,`RequiredPVPMedal`,`RequiredPVPRank`,`RequiredLevel`,`InventoryType`,`OverallQualityID`,`AmmunitionType`,`VerifiedBuild`) VALUES
(998052,'','','','','Grimoire of Empowered Conflagrate',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,200,0,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,256,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3,0,0),
(998053,'','','','','Grimoire of Empowered Incinerate',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,200,0,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,256,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3,0,0);

DELETE FROM `item_search_name` WHERE `ID` BETWEEN 998052 AND 998053;
INSERT INTO `item_search_name` (`ID`,`Display`,`OverallQualityID`,`ExpansionID`,`MinFactionID`,`MinReputation`,`AllowableClass`,`RequiredLevel`,`RequiredSkill`,`RequiredSkillRank`,`RequiredAbility`,`ItemLevel`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`AllowableRace1`,`AllowableRace2`,`VerifiedBuild`) VALUES
(998052,'Grimoire of Empowered Conflagrate',3,0,0,0,256,0,0,0,0,1,0,0,0,0,0,-1,-1,0),
(998053,'Grimoire of Empowered Incinerate',3,0,0,0,256,0,0,0,0,1,0,0,0,0,0,-1,-1,0);

DELETE FROM `item_effect` WHERE `ID` BETWEEN 998052 AND 998053;
INSERT INTO `item_effect` (`ID`,`LegacySlotIndex`,`TriggerType`,`Charges`,`CoolDownMSec`,`CategoryCoolDownMSec`,`SpellCategoryID`,`SpellID`,`ChrSpecializationID`,`PlayerConditionID`,`VerifiedBuild`) VALUES
(998052,0,0,-1,1000,-1,0,1422042,0,0,0),
(998053,0,0,-1,1000,-1,0,1422043,0,0,0);

DELETE FROM `item_x_item_effect` WHERE `ID` BETWEEN 998052 AND 998053;
INSERT INTO `item_x_item_effect` (`ID`,`ItemEffectID`,`ItemID`,`VerifiedBuild`) VALUES
(998052,998052,998052,0),
(998053,998053,998053,0);

DELETE FROM `spell_name` WHERE `ID` BETWEEN 1422042 AND 1422043 OR `ID` BETWEEN 1422072 AND 1422073;
INSERT INTO `spell_name` (`ID`,`Name`,`VerifiedBuild`) VALUES
(1422042,'Grimoire of Empowered Conflagrate',0),
(1422043,'Grimoire of Empowered Incinerate',0),
(1422072,'Empowered Conflagrate',0),
(1422073,'Empowered Incinerate',0);

DELETE FROM `spell_misc` WHERE `ID` BETWEEN 994242 AND 994243 OR `ID` BETWEEN 994272 AND 994273;
INSERT INTO `spell_misc` (`ID`,`Attributes1`,`Attributes2`,`Attributes3`,`Attributes4`,`Attributes5`,`Attributes6`,`Attributes7`,`Attributes8`,`Attributes9`,`Attributes10`,`Attributes11`,`Attributes12`,`Attributes13`,`Attributes14`,`Attributes15`,`Attributes16`,`Attributes17`,`DifficultyID`,`CastingTimeIndex`,`DurationIndex`,`PvPDurationIndex`,`RangeIndex`,`SchoolMask`,`Speed`,`LaunchDelay`,`MinDuration`,`SpellIconFileDataID`,`ActiveIconFileDataID`,`ContentTuningID`,`ShowFutureSpellPlayerConditionID`,`SpellVisualScript`,`ActiveSpellVisualScript`,`SpellID`,`VerifiedBuild`) VALUES
(994242,0,0,256,256,0,0,0,0,0,0,0,0,0,0,0,8192,0,0,6,0,0,1,1,0.0,0.0,0,133738,0,0,0,0,0,1422042,0),
(994243,0,0,256,256,0,0,0,0,0,0,0,0,0,0,0,8192,0,0,6,0,0,1,1,0.0,0.0,0,133738,0,0,0,0,0,1422043,0),
(994272,192,0,0,1048576,0,0,0,0,0,0,0,0,0,0,0,8192,0,0,1,21,0,1,1,0.0,0.0,0,133738,0,0,0,0,0,1422072,0),
(994273,192,0,0,1048576,0,0,0,0,0,0,0,0,0,0,0,8192,0,0,1,21,0,1,1,0.0,0.0,0,133738,0,0,0,0,0,1422073,0);

DELETE FROM `spell_effect` WHERE `ID` BETWEEN 994242 AND 994243 OR `ID` BETWEEN 994344 AND 994347;
INSERT INTO `spell_effect` (`ID`,`EffectAura`,`DifficultyID`,`EffectIndex`,`Effect`,`EffectAmplitude`,`EffectAttributes`,`EffectAuraPeriod`,`EffectBonusCoefficient`,`EffectChainAmplitude`,`EffectChainTargets`,`EffectItemType`,`EffectMechanic`,`EffectPointsPerResource`,`EffectPosFacing`,`EffectRealPointsPerLevel`,`EffectTriggerSpell`,`BonusCoefficientFromAP`,`PvpMultiplier`,`Coefficient`,`Variance`,`ResourceCoefficient`,`GroupSizeBasePointsCoefficient`,`EffectBasePoints`,`ScalingClass`,`TargetNodeGraph`,`EffectMiscValue1`,`EffectMiscValue2`,`EffectRadiusIndex1`,`EffectRadiusIndex2`,`EffectSpellClassMask1`,`EffectSpellClassMask2`,`EffectSpellClassMask3`,`EffectSpellClassMask4`,`ImplicitTarget1`,`ImplicitTarget2`,`SpellID`,`VerifiedBuild`) VALUES
(994242,0,0,0,3,0.0,0,0,0.0,1.0,0,0,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,0.0,0,0,0,0,0,0,0,0,0,0,1,0,1422042,0),
(994243,0,0,0,3,0.0,0,0,0.0,1.0,0,0,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,0.0,0,0,0,0,0,0,0,0,0,0,1,0,1422043,0),
(994344,108,0,0,6,0.0,0,0,0.0,1.0,0,0,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,2.0,0,0,0,0,0,0,512,8388608,0,0,1,0,1422072,0),
(994346,108,0,0,6,0.0,0,0,0.0,1.0,0,0,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,2.0,0,0,0,0,0,0,0,64,0,0,1,0,1422073,0);

DELETE FROM `spell_cooldowns` WHERE `ID` BETWEEN 994242 AND 994243 OR `ID` BETWEEN 994272 AND 994273;
INSERT INTO `spell_cooldowns` (`ID`,`DifficultyID`,`CategoryRecoveryTime`,`RecoveryTime`,`StartRecoveryTime`,`AuraSpellID`,`SpellID`,`VerifiedBuild`) VALUES
(994242,0,0,0,1500,0,1422042,0),
(994243,0,0,0,1500,0,1422043,0);

DELETE FROM `spell_interrupts` WHERE `ID` BETWEEN 994242 AND 994243 OR `ID` BETWEEN 994272 AND 994273;
INSERT INTO `spell_interrupts` (`ID`,`DifficultyID`,`InterruptFlags`,`AuraInterruptFlags1`,`AuraInterruptFlags2`,`ChannelInterruptFlags1`,`ChannelInterruptFlags2`,`SpellID`,`VerifiedBuild`) VALUES
(994242,0,15,0,0,0,0,1422042,0),
(994243,0,15,0,0,0,0,1422043,0);

DELETE FROM `spell_categories` WHERE `ID` BETWEEN 994242 AND 994243 OR `ID` BETWEEN 994272 AND 994273;
INSERT INTO `spell_categories` (`ID`,`DifficultyID`,`Category`,`DefenseType`,`DiminishType`,`DispelType`,`Mechanic`,`PreventionType`,`StartRecoveryCategory`,`ChargeCategory`,`SpellID`,`VerifiedBuild`) VALUES
(994242,0,0,1,0,0,0,1,133,0,1422042,0),
(994243,0,0,1,0,0,0,1,133,0,1422043,0);

DELETE FROM `spell_x_spell_visual` WHERE `ID` BETWEEN 994242 AND 994243 OR `ID` BETWEEN 994272 AND 994273;
INSERT INTO `spell_x_spell_visual` (`ID`,`DifficultyID`,`SpellVisualID`,`Probability`,`Flags`,`Priority`,`SpellIconFileID`,`ActiveIconFileID`,`ViewerUnitConditionID`,`ViewerPlayerConditionID`,`CasterUnitConditionID`,`CasterPlayerConditionID`,`SpellID`,`VerifiedBuild`) VALUES
(994242,0,3182,1.0,0,1,0,0,0,0,0,0,1422042,0),
(994243,0,3182,1.0,0,1,0,0,0,0,0,0,1422043,0);

-- the auras belong to the Warlock spell family (5), or their class masks would match nothing
DELETE FROM `spell_class_options` WHERE `ID` BETWEEN 994272 AND 994273;
INSERT INTO `spell_class_options` (`ID`,`SpellID`,`ModalNextSpell`,`SpellClassSet`,`SpellClassMask1`,`SpellClassMask2`,`SpellClassMask3`,`SpellClassMask4`,`VerifiedBuild`) VALUES
(994272,1422072,0,5,0,0,0,0,0),
(994273,1422073,0,5,0,0,0,0,0);

DELETE FROM `hotfix_blob` WHERE `TableHash` = 3776013982 AND `RecordId` BETWEEN 1422042 AND 1422043 AND `locale` = 'enUS';
INSERT INTO `hotfix_blob` (`TableHash`,`RecordId`,`locale`,`Blob`,`VerifiedBuild`) VALUES
(3776013982,1422042,'enUS',CONCAT('',CHAR(0),'Adds 2% Conflagrate damage to your Book of Knowledge.',CHAR(0),'',CHAR(0)),0),
(3776013982,1422043,'enUS',CONCAT('',CHAR(0),'Adds 2% Incinerate damage to your Book of Knowledge.',CHAR(0),'',CHAR(0)),0);

DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910049750 AND 910049799;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910049750,910049750,1344507586,998052,1,0),
(910049751,910049751,2442913102,998052,1,0),
(910049752,910049752,428746933,998052,1,0),
(910049753,910049753,1073915313,998052,1,0),
(910049754,910049754,13330255,998052,1,0),
(910049755,910049755,1344507586,998053,1,0),
(910049756,910049756,2442913102,998053,1,0),
(910049757,910049757,428746933,998053,1,0),
(910049758,910049758,1073915313,998053,1,0),
(910049759,910049759,13330255,998053,1,0),
(910049760,910049760,1187407512,1422042,1,0),
(910049761,910049761,3776013982,1422042,1,0),
(910049762,910049762,3322146344,994242,1,0),
(910049763,910049763,4030871717,994242,1,0),
(910049764,910049764,4193483863,994242,1,0),
(910049765,910049765,1720692227,994242,1,0),
(910049766,910049766,666345498,994242,1,0),
(910049767,910049767,3689412649,994242,1,0),
(910049768,910049768,1187407512,1422043,1,0),
(910049769,910049769,3776013982,1422043,1,0),
(910049770,910049770,3322146344,994243,1,0),
(910049771,910049771,4030871717,994243,1,0),
(910049772,910049772,4193483863,994243,1,0),
(910049773,910049773,1720692227,994243,1,0),
(910049774,910049774,666345498,994243,1,0),
(910049775,910049775,3689412649,994243,1,0);
