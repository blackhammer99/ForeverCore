-- Metro: Ancient Orbs 37-39, the proc and water orbs. FOR THE HOTFIXES DATABASE (forever_hotfixes).
-- Same layout as 2026_12_12_93_hotfixes_metro_ancient_orbs.sql (orbs 997537-997539, designs 997637-997639, enchantments 9737-9739,
-- GemProperties 60537-60539, recipes 1421037-1421039, effect copies 1421137-1421139, SkillLineAbility = orb id,
-- ItemEffect 997637-997639 and 997687-997689, hotfix_data 910042000-910042071). The biome and proc rules are in the world file.
-- Safe to run again.

--   Ancient Orb of Stillwater Striders: +1% Critical Strike (doubled while in or on water)
--   Ancient Orb of Uther's Light: 2% chance when struck in melee to gain a holy shield absorbing 216 damage for 15 sec (chance doubled in Wasteland and Haunted areas)
--   Ancient Orb of Yjn'raathma: Chance on melee hit to blast the target for 84 Frost damage, and 84 Fire damage in Snowy areas (2.05 times a minute)

DELETE FROM `spell_name` WHERE `ID` IN (1421037,1421038,1421039,1421137,1421138,1421139);
INSERT INTO `spell_name` (`ID`,`Name`,`VerifiedBuild`) VALUES
(1421137,'Ancient Orb of Stillwater Striders (always)',0),
(1421037,'Ancient Orb of Stillwater Striders',0),
(1421138,'Ancient Orb of Uther''s Light (always)',0),
(1421038,'Ancient Orb of Uther''s Light',0),
(1421139,'Ancient Orb of Yjn''raathma (always)',0),
(1421039,'Ancient Orb of Yjn''raathma',0);

DELETE FROM `spell_misc` WHERE `ID` IN (1421037,1421038,1421039,1421137,1421138,1421139);
INSERT INTO `spell_misc` (`ID`,`Attributes1`,`Attributes2`,`Attributes3`,`Attributes4`,`Attributes5`,`Attributes6`,`Attributes7`,`Attributes8`,`Attributes9`,`Attributes10`,`Attributes11`,`Attributes12`,`Attributes13`,`Attributes14`,`Attributes15`,`Attributes16`,`Attributes17`,`DifficultyID`,`CastingTimeIndex`,`DurationIndex`,`PvPDurationIndex`,`RangeIndex`,`SchoolMask`,`Speed`,`LaunchDelay`,`MinDuration`,`SpellIconFileDataID`,`ActiveIconFileDataID`,`ContentTuningID`,`ShowFutureSpellPlayerConditionID`,`SpellVisualScript`,`ActiveSpellVisualScript`,`SpellID`,`VerifiedBuild`) VALUES
(1421137,159383872,32,540673,1048576,0,393224,4096,0,32,2048,4194304,67108864,0,2,16,8192,0,0,1,21,0,1,1,0.0,0.0,0,4632783,0,0,0,0,0,1421137,0),
(1421037,65584,0,0,0,0,0,0,0,0,0,0,0,0,32,0,8192,0,0,14,0,0,1,1,0.0,0.0,0,4632783,0,0,0,0,0,1421037,0),
(1421138,159383872,32,540673,1048576,0,393224,4096,0,32,2048,4194304,67108864,0,2,16,8192,0,0,1,21,0,1,1,0.0,0.0,0,4632783,0,0,0,0,0,1421138,0),
(1421038,65584,0,0,0,0,0,0,0,0,0,0,0,0,32,0,8192,0,0,14,0,0,1,1,0.0,0.0,0,4632783,0,0,0,0,0,1421038,0),
(1421139,159383872,32,540673,1048576,0,393224,4096,0,32,2048,4194304,67108864,0,2,16,8192,0,0,1,21,0,1,1,0.0,0.0,0,4632783,0,0,0,0,0,1421139,0),
(1421039,65584,0,0,0,0,0,0,0,0,0,0,0,0,32,0,8192,0,0,14,0,0,1,1,0.0,0.0,0,4632783,0,0,0,0,0,1421039,0);

DELETE FROM `spell_effect` WHERE `ID` IN (1421037,1421038,1421039,1421137,1421138,1421139);
INSERT INTO `spell_effect` (`ID`,`EffectAura`,`DifficultyID`,`EffectIndex`,`Effect`,`EffectAmplitude`,`EffectAttributes`,`EffectAuraPeriod`,`EffectBonusCoefficient`,`EffectChainAmplitude`,`EffectChainTargets`,`EffectItemType`,`EffectMechanic`,`EffectPointsPerResource`,`EffectPosFacing`,`EffectRealPointsPerLevel`,`EffectTriggerSpell`,`BonusCoefficientFromAP`,`PvpMultiplier`,`Coefficient`,`Variance`,`ResourceCoefficient`,`GroupSizeBasePointsCoefficient`,`EffectBasePoints`,`ScalingClass`,`TargetNodeGraph`,`EffectMiscValue1`,`EffectMiscValue2`,`EffectRadiusIndex1`,`EffectRadiusIndex2`,`EffectSpellClassMask1`,`EffectSpellClassMask2`,`EffectSpellClassMask3`,`EffectSpellClassMask4`,`ImplicitTarget1`,`ImplicitTarget2`,`SpellID`,`VerifiedBuild`) VALUES
(1421137,189,0,0,6,0.0,0,0,0.0,1.0,0,0,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,14.0,0,0,1792,0,0,0,0,0,0,0,1,0,1421137,0),
(1421037,0,0,0,24,0.0,0,0,0.0,1.0,0,997537,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,1.0,0,0,0,0,0,0,0,0,0,0,1,0,1421037,0),
(1421138,42,0,0,6,0.0,0,0,0.0,1.0,0,0,0,0.0,0.0,0.0,10368,0.0,1.0,0.0,0.0,0.0,1.0,2.0,0,0,0,0,0,0,0,0,0,0,1,0,1421138,0),
(1421038,0,0,0,24,0.0,0,0,0.0,1.0,0,997538,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,1.0,0,0,0,0,0,0,0,0,0,0,1,0,1421038,0),
(1421139,42,0,0,6,0.0,0,0,0.0,1.0,0,0,0,0.0,0.0,0.0,1306933,0.0,1.0,0.0,0.0,0.0,1.0,1.0,0,0,0,0,0,0,0,0,0,0,1,0,1421139,0),
(1421039,0,0,0,24,0.0,0,0,0.0,1.0,0,997539,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,1.0,0,0,0,0,0,0,0,0,0,0,1,0,1421039,0);

DELETE FROM `spell_item_enchantment` WHERE `ID` IN (9737,9738,9739);
INSERT INTO `spell_item_enchantment` (`ID`,`Name`,`HordeName`,`Duration`,`Charges`,`Effect1`,`Effect2`,`Effect3`,`EffectPointsMin1`,`EffectPointsMin2`,`EffectPointsMin3`,`EffectArg1`,`EffectArg2`,`EffectArg3`,`Flags`,`EffectScalingPoints1`,`EffectScalingPoints2`,`EffectScalingPoints3`,`ScalingClass`,`ScalingClassRestricted`,`ConditionID`,`RequiredSkillID`,`RequiredSkillRank`,`MinLevel`,`MaxLevel`,`IconFileDataID`,`MinItemLevel`,`MaxItemLevel`,`TransmogUseConditionID`,`TransmogCost`,`Field_12_1_5_69594_021`,`ItemVisual`,`ItemLevel`,`VerifiedBuild`) VALUES
(9737,'+1% Critical Strike (doubled while in or on water)','',0,0,0,0,0,0,0,0,0,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(9738,'2% chance when struck in melee to gain a holy shield absorbing 216 damage for 15 sec (chance doubled in Wasteland and Haunted areas)','',0,0,0,0,0,0,0,0,0,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(9739,'Chance on melee hit to blast the target for 84 Frost damage, and 84 Fire damage in Snowy areas (2.05 times a minute)','',0,0,0,0,0,0,0,0,0,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0);

DELETE FROM `gem_properties` WHERE `ID` IN (60537,60538,60539);
INSERT INTO `gem_properties` (`ID`,`EnchantId`,`Type`,`VerifiedBuild`) VALUES
(60537,9737,14,0),
(60538,9738,14,0),
(60539,9739,14,0);

DELETE FROM `item` WHERE `ID` IN (997537,997538,997539,997637,997638,997639);
INSERT INTO `item` (`ID`,`ClassID`,`SubclassID`,`Material`,`InventoryType`,`SheatheType`,`ItemPetFoodID`,`SoundOverrideSubclassID`,`IconFileDataID`,`ItemGroupSoundsID`,`ContentTuningID`,`ModifiedCraftingReagentItemID`,`Unknown1200`,`CraftingQualityID`,`ItemSquishEraID`,`RecraftReagentCountPercentage`,`OrderSource`,`VerifiedBuild`) VALUES
(997537,3,0,0,0,0,0,-1,4632783,24,0,0,0,0,0,0.0,0,0),
(997637,9,10,0,0,0,0,-1,134939,20,0,0,0,0,0,0.0,0,0),
(997538,3,0,0,0,0,0,-1,4632783,24,0,0,0,0,0,0.0,0,0),
(997638,9,10,0,0,0,0,-1,134939,20,0,0,0,0,0,0.0,0,0),
(997539,3,0,0,0,0,0,-1,4632783,24,0,0,0,0,0,0.0,0,0),
(997639,9,10,0,0,0,0,-1,134939,20,0,0,0,0,0,0.0,0,0);

DELETE FROM `item_sparse` WHERE `ID` IN (997537,997538,997539,997637,997638,997639);
INSERT INTO `item_sparse` (`ID`,`Description`,`Display3`,`Display2`,`Display1`,`Display`,`ExpansionID`,`DmgVariance`,`LimitCategory`,`DurationInInventory`,`QualityModifier`,`BagFamily`,`StartQuestID`,`LanguageID`,`ItemRange`,`StatPercentageOfSocket1`,`StatPercentageOfSocket2`,`StatPercentageOfSocket3`,`StatPercentageOfSocket4`,`StatPercentageOfSocket5`,`StatPercentageOfSocket6`,`StatPercentageOfSocket7`,`StatPercentageOfSocket8`,`StatPercentageOfSocket9`,`StatPercentageOfSocket10`,`StatPercentEditor1`,`StatPercentEditor2`,`StatPercentEditor3`,`StatPercentEditor4`,`StatPercentEditor5`,`StatPercentEditor6`,`StatPercentEditor7`,`StatPercentEditor8`,`StatPercentEditor9`,`StatPercentEditor10`,`StatModifierBonusStat1`,`StatModifierBonusStat2`,`StatModifierBonusStat3`,`StatModifierBonusStat4`,`StatModifierBonusStat5`,`StatModifierBonusStat6`,`StatModifierBonusStat7`,`StatModifierBonusStat8`,`StatModifierBonusStat9`,`StatModifierBonusStat10`,`Stackable`,`MaxCount`,`MinReputation`,`RequiredAbility`,`AllowableRace1`,`AllowableRace2`,`SellPrice`,`BuyPrice`,`VendorStackCount`,`PriceVariance`,`PriceRandomValue`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`FactionRelated`,`ModifiedCraftingReagentItemID`,`ContentTuningID`,`PlayerLevelToItemLevelCurveID`,`ItemLevelOffsetCurveID`,`ItemLevelOffsetItemLevel`,`ItemSquishEraID`,`ItemNameDescriptionID`,`RequiredTransmogHoliday`,`RequiredHoliday`,`GemProperties`,`SocketMatchEnchantmentId`,`TotemCategoryID`,`InstanceBound`,`ZoneBound1`,`ZoneBound2`,`ItemSet`,`LockID`,`PageID`,`ItemDelay`,`MinFactionID`,`RequiredSkillRank`,`RequiredSkill`,`ItemLevel`,`AllowableClass`,`ArtifactID`,`SpellWeight`,`SpellWeightCategory`,`SocketType1`,`SocketType2`,`SocketType3`,`SheatheType`,`Material`,`PageMaterialID`,`Bonding`,`DamageDamageType`,`ContainerSlots`,`RequiredPVPMedal`,`RequiredPVPRank`,`RequiredLevel`,`InventoryType`,`OverallQualityID`,`AmmunitionType`,`VerifiedBuild`) VALUES
(997537,'','','','','Ancient Orb of Stillwater Striders',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,200,0,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60537,0,0,0,0,0,0,0,0,0,0,0,0,60,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,4,0,0),
(997637,'','','','','Design: Ancient Orb of Stillwater Striders',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,200,0,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,2933,60,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,4,0,0),
(997538,'','','','','Ancient Orb of Uther''s Light',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,200,0,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60538,0,0,0,0,0,0,0,0,0,0,0,0,60,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,4,0,0),
(997638,'','','','','Design: Ancient Orb of Uther''s Light',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,200,0,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,2933,60,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,4,0,0),
(997539,'','','','','Ancient Orb of Yjn''raathma',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,200,0,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60539,0,0,0,0,0,0,0,0,0,0,0,0,60,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,4,0,0),
(997639,'','','','','Design: Ancient Orb of Yjn''raathma',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,200,0,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,2933,60,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,4,0,0);

DELETE FROM `item_search_name` WHERE `ID` IN (997537,997538,997539,997637,997638,997639);
INSERT INTO `item_search_name` (`ID`,`Display`,`OverallQualityID`,`ExpansionID`,`MinFactionID`,`MinReputation`,`AllowableClass`,`RequiredLevel`,`RequiredSkill`,`RequiredSkillRank`,`RequiredAbility`,`ItemLevel`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`AllowableRace1`,`AllowableRace2`,`VerifiedBuild`) VALUES
(997537,'Ancient Orb of Stillwater Striders',4,0,0,0,-1,0,0,0,0,60,0,0,0,0,0,-1,-1,0),
(997637,'Design: Ancient Orb of Stillwater Striders',4,0,0,0,-1,0,2933,1,0,60,0,0,0,0,0,-1,-1,0),
(997538,'Ancient Orb of Uther''s Light',4,0,0,0,-1,0,0,0,0,60,0,0,0,0,0,-1,-1,0),
(997638,'Design: Ancient Orb of Uther''s Light',4,0,0,0,-1,0,2933,1,0,60,0,0,0,0,0,-1,-1,0),
(997539,'Ancient Orb of Yjn''raathma',4,0,0,0,-1,0,0,0,0,60,0,0,0,0,0,-1,-1,0),
(997639,'Design: Ancient Orb of Yjn''raathma',4,0,0,0,-1,0,2933,1,0,60,0,0,0,0,0,-1,-1,0);

DELETE FROM `spell_reagents` WHERE `ID` IN (1421037,1421038,1421039);
INSERT INTO `spell_reagents` (`ID`,`SpellID`,`Reagent1`,`Reagent2`,`Reagent3`,`Reagent4`,`Reagent5`,`Reagent6`,`Reagent7`,`Reagent8`,`ReagentCount1`,`ReagentCount2`,`ReagentCount3`,`ReagentCount4`,`ReagentCount5`,`ReagentCount6`,`ReagentCount7`,`ReagentCount8`,`ReagentRecraftCount1`,`ReagentRecraftCount2`,`ReagentRecraftCount3`,`ReagentRecraftCount4`,`ReagentRecraftCount5`,`ReagentRecraftCount6`,`ReagentRecraftCount7`,`ReagentRecraftCount8`,`ReagentSource1`,`ReagentSource2`,`ReagentSource3`,`ReagentSource4`,`ReagentSource5`,`ReagentSource6`,`ReagentSource7`,`ReagentSource8`,`VerifiedBuild`) VALUES
(1421037,1421037,990174,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(1421038,1421038,990174,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(1421039,1421039,990174,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0);

DELETE FROM `spell_interrupts` WHERE `ID` IN (1421037,1421038,1421039);
INSERT INTO `spell_interrupts` (`ID`,`DifficultyID`,`InterruptFlags`,`AuraInterruptFlags1`,`AuraInterruptFlags2`,`ChannelInterruptFlags1`,`ChannelInterruptFlags2`,`SpellID`,`VerifiedBuild`) VALUES
(1421037,0,15,0,0,0,0,1421037,0),
(1421038,0,15,0,0,0,0,1421038,0),
(1421039,0,15,0,0,0,0,1421039,0);

DELETE FROM `spell_x_spell_visual` WHERE `ID` IN (1421037,1421038,1421039);
INSERT INTO `spell_x_spell_visual` (`ID`,`DifficultyID`,`SpellVisualID`,`Probability`,`Flags`,`Priority`,`SpellIconFileID`,`ActiveIconFileID`,`ViewerUnitConditionID`,`ViewerPlayerConditionID`,`CasterUnitConditionID`,`CasterPlayerConditionID`,`SpellID`,`VerifiedBuild`) VALUES
(1421037,0,390,1.0,0,1,0,0,0,0,0,0,1421037,0),
(1421038,0,390,1.0,0,1,0,0,0,0,0,0,1421038,0),
(1421039,0,390,1.0,0,1,0,0,0,0,0,0,1421039,0);

DELETE FROM `skill_line_ability` WHERE `ID` IN (997537,997538,997539);
INSERT INTO `skill_line_ability` (`AbilityVerb`,`AbilityAllVerb`,`ID`,`SkillLine`,`Spell`,`MinSkillLineRank`,`ClassMask`,`SupercedesSpell`,`AcquireMethod`,`TrivialSkillLineRankHigh`,`TrivialSkillLineRankLow`,`Flags`,`NumSkillUps`,`UniqueBit`,`TradeSkillCategoryID`,`SkillupSkillLineID`,`Field_5_5_4_67090_0141`,`Field_5_5_4_67090_0142`,`RaceMask1`,`RaceMask2`,`VerifiedBuild`) VALUES
('','',997537,2933,1421037,1,0,0,0,320,300,0,1,0,2400,2934,0,0,0,0,0),
('','',997538,2933,1421038,1,0,0,0,320,300,0,1,0,2400,2934,0,0,0,0,0),
('','',997539,2933,1421039,1,0,0,0,320,300,0,1,0,2400,2934,0,0,0,0,0);

DELETE FROM `item_effect` WHERE `ID` IN (997637,997638,997639,997687,997688,997689);
INSERT INTO `item_effect` (`ID`,`LegacySlotIndex`,`TriggerType`,`Charges`,`CoolDownMSec`,`CategoryCoolDownMSec`,`SpellCategoryID`,`SpellID`,`ChrSpecializationID`,`PlayerConditionID`,`VerifiedBuild`) VALUES
(997637,0,0,-1,-1,-1,0,402265,0,0,0),
(997687,1,6,0,-1,-1,0,1421037,0,0,0),
(997638,0,0,-1,-1,-1,0,402265,0,0,0),
(997688,1,6,0,-1,-1,0,1421038,0,0,0),
(997639,0,0,-1,-1,-1,0,402265,0,0,0),
(997689,1,6,0,-1,-1,0,1421039,0,0,0);

DELETE FROM `item_x_item_effect` WHERE `ID` IN (997637,997638,997639,997687,997688,997689);
INSERT INTO `item_x_item_effect` (`ID`,`ItemEffectID`,`ItemID`,`VerifiedBuild`) VALUES
(997637,997637,997637,0),
(997687,997687,997637,0),
(997638,997638,997638,0),
(997688,997688,997638,0),
(997639,997639,997639,0),
(997689,997689,997639,0);

-- Spell.db2 rows (the client ignores a hotfix-only spell without one)
DELETE FROM `hotfix_blob` WHERE `TableHash` = 3776013982 AND `RecordId` IN (1421037,1421038,1421039,1421137,1421138,1421139) AND `locale` = 'enUS';
INSERT INTO `hotfix_blob` (`TableHash`,`RecordId`,`locale`,`Blob`,`VerifiedBuild`) VALUES
(3776013982,1421037,'enUS',CONCAT('',CHAR(0),'',CHAR(0),'',CHAR(0)),0),
(3776013982,1421038,'enUS',CONCAT('',CHAR(0),'',CHAR(0),'',CHAR(0)),0),
(3776013982,1421039,'enUS',CONCAT('',CHAR(0),'',CHAR(0),'',CHAR(0)),0),
(3776013982,1421137,'enUS',CONCAT('',CHAR(0),'',CHAR(0),'',CHAR(0)),0),
(3776013982,1421138,'enUS',CONCAT('',CHAR(0),'',CHAR(0),'',CHAR(0)),0),
(3776013982,1421139,'enUS',CONCAT('',CHAR(0),'',CHAR(0),'',CHAR(0)),0);

DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910042000 AND 910042071;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910042000,910042000,1187407512,1421137,1,0),
(910042001,910042001,3322146344,1421137,1,0),
(910042002,910042002,4030871717,1421137,1,0),
(910042003,910042003,3764045193,9737,1,0),
(910042004,910042004,2617305709,60537,1,0),
(910042005,910042005,1344507586,997537,1,0),
(910042006,910042006,2442913102,997537,1,0),
(910042007,910042007,428746933,997537,1,0),
(910042008,910042008,1187407512,1421037,1,0),
(910042009,910042009,3322146344,1421037,1,0),
(910042010,910042010,4030871717,1421037,1,0),
(910042011,910042011,2875640223,1421037,1,0),
(910042012,910042012,1720692227,1421037,1,0),
(910042013,910042013,666345498,1421037,1,0),
(910042014,910042014,4282664694,997537,1,0),
(910042015,910042015,1344507586,997637,1,0),
(910042016,910042016,2442913102,997637,1,0),
(910042017,910042017,428746933,997637,1,0),
(910042018,910042018,1073915313,997637,1,0),
(910042019,910042019,13330255,997637,1,0),
(910042020,910042020,1073915313,997687,1,0),
(910042021,910042021,13330255,997687,1,0),
(910042022,910042022,1187407512,1421138,1,0),
(910042023,910042023,3322146344,1421138,1,0),
(910042024,910042024,4030871717,1421138,1,0),
(910042025,910042025,3764045193,9738,1,0),
(910042026,910042026,2617305709,60538,1,0),
(910042027,910042027,1344507586,997538,1,0),
(910042028,910042028,2442913102,997538,1,0),
(910042029,910042029,428746933,997538,1,0),
(910042030,910042030,1187407512,1421038,1,0),
(910042031,910042031,3322146344,1421038,1,0),
(910042032,910042032,4030871717,1421038,1,0),
(910042033,910042033,2875640223,1421038,1,0),
(910042034,910042034,1720692227,1421038,1,0),
(910042035,910042035,666345498,1421038,1,0),
(910042036,910042036,4282664694,997538,1,0),
(910042037,910042037,1344507586,997638,1,0),
(910042038,910042038,2442913102,997638,1,0),
(910042039,910042039,428746933,997638,1,0),
(910042040,910042040,1073915313,997638,1,0),
(910042041,910042041,13330255,997638,1,0),
(910042042,910042042,1073915313,997688,1,0),
(910042043,910042043,13330255,997688,1,0),
(910042044,910042044,1187407512,1421139,1,0),
(910042045,910042045,3322146344,1421139,1,0),
(910042046,910042046,4030871717,1421139,1,0),
(910042047,910042047,3764045193,9739,1,0),
(910042048,910042048,2617305709,60539,1,0),
(910042049,910042049,1344507586,997539,1,0),
(910042050,910042050,2442913102,997539,1,0),
(910042051,910042051,428746933,997539,1,0),
(910042052,910042052,1187407512,1421039,1,0),
(910042053,910042053,3322146344,1421039,1,0),
(910042054,910042054,4030871717,1421039,1,0),
(910042055,910042055,2875640223,1421039,1,0),
(910042056,910042056,1720692227,1421039,1,0),
(910042057,910042057,666345498,1421039,1,0),
(910042058,910042058,4282664694,997539,1,0),
(910042059,910042059,1344507586,997639,1,0),
(910042060,910042060,2442913102,997639,1,0),
(910042061,910042061,428746933,997639,1,0),
(910042062,910042062,1073915313,997639,1,0),
(910042063,910042063,13330255,997639,1,0),
(910042064,910042064,1073915313,997689,1,0),
(910042065,910042065,13330255,997689,1,0),
(910042066,910042066,3776013982,1421137,1,0),
(910042067,910042067,3776013982,1421037,1,0),
(910042068,910042068,3776013982,1421138,1,0),
(910042069,910042069,3776013982,1421038,1,0),
(910042070,910042070,3776013982,1421139,1,0),
(910042071,910042071,3776013982,1421039,1,0);
