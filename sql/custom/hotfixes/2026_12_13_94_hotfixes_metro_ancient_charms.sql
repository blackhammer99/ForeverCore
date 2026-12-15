-- Metro: Ancient Charms (Jewelcrafting scrap rewards). FOR THE HOTFIXES DATABASE (forever_hotfixes).
-- One bag item per on-use effect, casting the same spell as the original item. Every charm is in spell category 4700
-- ("Item - Ancient Charm"): using one locks every charm for that charm's own cooldown. Trinkets are not in it.
-- Scrapping the original item gives the charm (mod-jewelcrafting, AncientCharms.cpp). Unique, soulbound, epic, icon 1529347.
-- IDs: charms 997701-997713 (item, ItemEffect and ItemXItemEffect share the id), category 4700,
-- Wastewanderer buff spell 1421501 (effects 1421501-1421502), hotfix_data 910041000-910041070. Safe to run again.
--   Charm                                          Spell     Cooldown / lock

--   997701 Ancient Charm of Chthonic Power              1249110   300 sec
--   997702 Ancient Charm of Desert Winds                1320579   300 sec
--   997703 Ancient Charm of the Everlook Delivery Bot   1295271   300 sec
--   997704 Ancient Charm of the Luffa                   23595     300 sec
--   997705 Ancient Charm of the Mirage Mirror           1302833   600 sec
--   997706 Ancient Charm of Molten Fury                 1249113   300 sec
--   997707 Ancient Charm of Monkey Business             1287571   300 sec
--   997708 Ancient Charm of the Mysticbloom Seed        1302874   600 sec
--   997709 Ancient Charm of the Sanctified Orb          24865     300 sec
--   997710 Ancient Charm of Second Wind                 15604     900 sec
--   997711 Ancient Charm of the Wastewanderer           1421501   1 sec (no lock)
--   997712 Ancient Charm of Restore Essence             1298497   300 sec
--   997713 Ancient Charm of the Moonstalker             6298      1 sec

DELETE FROM `spell_category` WHERE `ID` IN (4700);
INSERT INTO `spell_category` (`ID`,`Name`,`Flags`,`UsesPerWeek`,`MaxCharges`,`ChargeRecoveryTime`,`TypeMask`,`VerifiedBuild`) VALUES
(4700,'Item - Ancient Charm',0,0,0,0,0,0);

DELETE FROM `item` WHERE `ID` IN (997701,997702,997703,997704,997705,997706,997707,997708,997709,997710,997711,997712,997713);
INSERT INTO `item` (`ID`,`ClassID`,`SubclassID`,`Material`,`InventoryType`,`SheatheType`,`ItemPetFoodID`,`SoundOverrideSubclassID`,`IconFileDataID`,`ItemGroupSoundsID`,`ContentTuningID`,`ModifiedCraftingReagentItemID`,`Unknown1200`,`CraftingQualityID`,`ItemSquishEraID`,`RecraftReagentCountPercentage`,`OrderSource`,`VerifiedBuild`) VALUES
(997701,15,0,0,0,0,0,-1,1529347,24,0,0,0,0,0,0.0,0,0),
(997702,15,0,0,0,0,0,-1,1529347,24,0,0,0,0,0,0.0,0,0),
(997703,15,0,0,0,0,0,-1,1529347,24,0,0,0,0,0,0.0,0,0),
(997704,15,0,0,0,0,0,-1,1529347,24,0,0,0,0,0,0.0,0,0),
(997705,15,0,0,0,0,0,-1,1529347,24,0,0,0,0,0,0.0,0,0),
(997706,15,0,0,0,0,0,-1,1529347,24,0,0,0,0,0,0.0,0,0),
(997707,15,0,0,0,0,0,-1,1529347,24,0,0,0,0,0,0.0,0,0),
(997708,15,0,0,0,0,0,-1,1529347,24,0,0,0,0,0,0.0,0,0),
(997709,15,0,0,0,0,0,-1,1529347,24,0,0,0,0,0,0.0,0,0),
(997710,15,0,0,0,0,0,-1,1529347,24,0,0,0,0,0,0.0,0,0),
(997711,15,0,0,0,0,0,-1,1529347,24,0,0,0,0,0,0.0,0,0),
(997712,15,0,0,0,0,0,-1,1529347,24,0,0,0,0,0,0.0,0,0),
(997713,15,0,0,0,0,0,-1,1529347,24,0,0,0,0,0,0.0,0,0);

DELETE FROM `item_sparse` WHERE `ID` IN (997701,997702,997703,997704,997705,997706,997707,997708,997709,997710,997711,997712,997713);
INSERT INTO `item_sparse` (`ID`,`Description`,`Display3`,`Display2`,`Display1`,`Display`,`ExpansionID`,`DmgVariance`,`LimitCategory`,`DurationInInventory`,`QualityModifier`,`BagFamily`,`StartQuestID`,`LanguageID`,`ItemRange`,`StatPercentageOfSocket1`,`StatPercentageOfSocket2`,`StatPercentageOfSocket3`,`StatPercentageOfSocket4`,`StatPercentageOfSocket5`,`StatPercentageOfSocket6`,`StatPercentageOfSocket7`,`StatPercentageOfSocket8`,`StatPercentageOfSocket9`,`StatPercentageOfSocket10`,`StatPercentEditor1`,`StatPercentEditor2`,`StatPercentEditor3`,`StatPercentEditor4`,`StatPercentEditor5`,`StatPercentEditor6`,`StatPercentEditor7`,`StatPercentEditor8`,`StatPercentEditor9`,`StatPercentEditor10`,`StatModifierBonusStat1`,`StatModifierBonusStat2`,`StatModifierBonusStat3`,`StatModifierBonusStat4`,`StatModifierBonusStat5`,`StatModifierBonusStat6`,`StatModifierBonusStat7`,`StatModifierBonusStat8`,`StatModifierBonusStat9`,`StatModifierBonusStat10`,`Stackable`,`MaxCount`,`MinReputation`,`RequiredAbility`,`AllowableRace1`,`AllowableRace2`,`SellPrice`,`BuyPrice`,`VendorStackCount`,`PriceVariance`,`PriceRandomValue`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`FactionRelated`,`ModifiedCraftingReagentItemID`,`ContentTuningID`,`PlayerLevelToItemLevelCurveID`,`ItemLevelOffsetCurveID`,`ItemLevelOffsetItemLevel`,`ItemSquishEraID`,`ItemNameDescriptionID`,`RequiredTransmogHoliday`,`RequiredHoliday`,`GemProperties`,`SocketMatchEnchantmentId`,`TotemCategoryID`,`InstanceBound`,`ZoneBound1`,`ZoneBound2`,`ItemSet`,`LockID`,`PageID`,`ItemDelay`,`MinFactionID`,`RequiredSkillRank`,`RequiredSkill`,`ItemLevel`,`AllowableClass`,`ArtifactID`,`SpellWeight`,`SpellWeightCategory`,`SocketType1`,`SocketType2`,`SocketType3`,`SheatheType`,`Material`,`PageMaterialID`,`Bonding`,`DamageDamageType`,`ContainerSlots`,`RequiredPVPMedal`,`RequiredPVPRank`,`RequiredLevel`,`InventoryType`,`OverallQualityID`,`AmmunitionType`,`VerifiedBuild`) VALUES
(997701,'Shares a cooldown with every Ancient Charm.','','','','Ancient Charm of Chthonic Power',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60,-1,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,4,0,0),
(997702,'Shares a cooldown with every Ancient Charm.','','','','Ancient Charm of Desert Winds',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60,-1,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,4,0,0),
(997703,'Shares a cooldown with every Ancient Charm.','','','','Ancient Charm of the Everlook Delivery Bot',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60,-1,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,4,0,0),
(997704,'Shares a cooldown with every Ancient Charm.','','','','Ancient Charm of the Luffa',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60,-1,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,4,0,0),
(997705,'Shares a cooldown with every Ancient Charm.','','','','Ancient Charm of the Mirage Mirror',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60,-1,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,4,0,0),
(997706,'Shares a cooldown with every Ancient Charm.','','','','Ancient Charm of Molten Fury',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60,-1,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,4,0,0),
(997707,'Shares a cooldown with every Ancient Charm.','','','','Ancient Charm of Monkey Business',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60,-1,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,4,0,0),
(997708,'Shares a cooldown with every Ancient Charm.','','','','Ancient Charm of the Mysticbloom Seed',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60,-1,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,4,0,0),
(997709,'Shares a cooldown with every Ancient Charm.','','','','Ancient Charm of the Sanctified Orb',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60,-1,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,4,0,0),
(997710,'Shares a cooldown with every Ancient Charm.','','','','Ancient Charm of Second Wind',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60,-1,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,4,0,0),
(997711,'Lasts until you die.','','','','Ancient Charm of the Wastewanderer',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60,-1,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,4,0,0),
(997712,'Shares a cooldown with every Ancient Charm.','','','','Ancient Charm of Restore Essence',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60,-1,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,4,0,0),
(997713,'Shares a cooldown with every Ancient Charm.','','','','Ancient Charm of the Moonstalker',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60,-1,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,4,0,0);

DELETE FROM `item_search_name` WHERE `ID` IN (997701,997702,997703,997704,997705,997706,997707,997708,997709,997710,997711,997712,997713);
INSERT INTO `item_search_name` (`ID`,`Display`,`OverallQualityID`,`ExpansionID`,`MinFactionID`,`MinReputation`,`AllowableClass`,`RequiredLevel`,`RequiredSkill`,`RequiredSkillRank`,`RequiredAbility`,`ItemLevel`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`AllowableRace1`,`AllowableRace2`,`VerifiedBuild`) VALUES
(997701,'Ancient Charm of Chthonic Power',4,0,0,0,-1,0,0,0,0,60,0,0,0,0,0,-1,-1,0),
(997702,'Ancient Charm of Desert Winds',4,0,0,0,-1,0,0,0,0,60,0,0,0,0,0,-1,-1,0),
(997703,'Ancient Charm of the Everlook Delivery Bot',4,0,0,0,-1,0,0,0,0,60,0,0,0,0,0,-1,-1,0),
(997704,'Ancient Charm of the Luffa',4,0,0,0,-1,0,0,0,0,60,0,0,0,0,0,-1,-1,0),
(997705,'Ancient Charm of the Mirage Mirror',4,0,0,0,-1,0,0,0,0,60,0,0,0,0,0,-1,-1,0),
(997706,'Ancient Charm of Molten Fury',4,0,0,0,-1,0,0,0,0,60,0,0,0,0,0,-1,-1,0),
(997707,'Ancient Charm of Monkey Business',4,0,0,0,-1,0,0,0,0,60,0,0,0,0,0,-1,-1,0),
(997708,'Ancient Charm of the Mysticbloom Seed',4,0,0,0,-1,0,0,0,0,60,0,0,0,0,0,-1,-1,0),
(997709,'Ancient Charm of the Sanctified Orb',4,0,0,0,-1,0,0,0,0,60,0,0,0,0,0,-1,-1,0),
(997710,'Ancient Charm of Second Wind',4,0,0,0,-1,0,0,0,0,60,0,0,0,0,0,-1,-1,0),
(997711,'Ancient Charm of the Wastewanderer',4,0,0,0,-1,0,0,0,0,60,0,0,0,0,0,-1,-1,0),
(997712,'Ancient Charm of Restore Essence',4,0,0,0,-1,0,0,0,0,60,0,0,0,0,0,-1,-1,0),
(997713,'Ancient Charm of the Moonstalker',4,0,0,0,-1,0,0,0,0,60,0,0,0,0,0,-1,-1,0);

DELETE FROM `item_effect` WHERE `ID` IN (997701,997702,997703,997704,997705,997706,997707,997708,997709,997710,997711,997712,997713);
INSERT INTO `item_effect` (`ID`,`LegacySlotIndex`,`TriggerType`,`Charges`,`CoolDownMSec`,`CategoryCoolDownMSec`,`SpellCategoryID`,`SpellID`,`ChrSpecializationID`,`PlayerConditionID`,`VerifiedBuild`) VALUES
(997701,0,0,0,300000,300000,4700,1249110,0,0,0),
(997702,0,0,0,300000,300000,4700,1320579,0,0,0),
(997703,0,0,0,300000,300000,4700,1295271,0,0,0),
(997704,0,0,0,300000,300000,4700,23595,0,0,0),
(997705,0,0,0,600000,600000,4700,1302833,0,0,0),
(997706,0,0,0,300000,300000,4700,1249113,0,0,0),
(997707,0,0,0,300000,300000,4700,1287571,0,0,0),
(997708,0,0,0,600000,600000,4700,1302874,0,0,0),
(997709,0,0,0,300000,300000,4700,24865,0,0,0),
(997710,0,0,0,900000,900000,4700,15604,0,0,0),
(997711,0,0,0,1000,0,4700,1421501,0,0,0),
(997712,0,0,0,300000,300000,4700,1298497,0,0,0),
(997713,0,0,0,1000,1000,4700,6298,0,0,0);

DELETE FROM `item_x_item_effect` WHERE `ID` IN (997701,997702,997703,997704,997705,997706,997707,997708,997709,997710,997711,997712,997713);
INSERT INTO `item_x_item_effect` (`ID`,`ItemEffectID`,`ItemID`,`VerifiedBuild`) VALUES
(997701,997701,997701,0),
(997702,997702,997702,0),
(997703,997703,997703,0),
(997704,997704,997704,0),
(997705,997705,997705,0),
(997706,997706,997706,0),
(997707,997707,997707,0),
(997708,997708,997708,0),
(997709,997709,997709,0),
(997710,997710,997710,0),
(997711,997711,997711,0),
(997712,997712,997712,0),
(997713,997713,997713,0);

DELETE FROM `spell_name` WHERE `ID` IN (1421501);
INSERT INTO `spell_name` (`ID`,`Name`,`VerifiedBuild`) VALUES
(1421501,'Wastewanderer Rations',0);

DELETE FROM `spell_misc` WHERE `ID` IN (1421501);
INSERT INTO `spell_misc` (`ID`,`Attributes1`,`Attributes2`,`Attributes3`,`Attributes4`,`Attributes5`,`Attributes6`,`Attributes7`,`Attributes8`,`Attributes9`,`Attributes10`,`Attributes11`,`Attributes12`,`Attributes13`,`Attributes14`,`Attributes15`,`Attributes16`,`Attributes17`,`DifficultyID`,`CastingTimeIndex`,`DurationIndex`,`PvPDurationIndex`,`RangeIndex`,`SchoolMask`,`Speed`,`LaunchDelay`,`MinDuration`,`SpellIconFileDataID`,`ActiveIconFileDataID`,`ContentTuningID`,`ShowFutureSpellPlayerConditionID`,`SpellVisualScript`,`ActiveSpellVisualScript`,`SpellID`,`VerifiedBuild`) VALUES
(1421501,0,0,0,0,0,0,0,0,4096,0,0,0,0,0,0,8192,0,0,1,21,0,1,64,0.0,0.0,0.0,1529268,0,0,0,0,0,1421501,0);

DELETE FROM `spell_effect` WHERE `ID` IN (1421501,1421502);
INSERT INTO `spell_effect` (`ID`,`EffectAura`,`DifficultyID`,`EffectIndex`,`Effect`,`EffectAmplitude`,`EffectAttributes`,`EffectAuraPeriod`,`EffectBonusCoefficient`,`EffectChainAmplitude`,`EffectChainTargets`,`EffectItemType`,`EffectMechanic`,`EffectPointsPerResource`,`EffectPosFacing`,`EffectRealPointsPerLevel`,`EffectTriggerSpell`,`BonusCoefficientFromAP`,`PvpMultiplier`,`Coefficient`,`Variance`,`ResourceCoefficient`,`GroupSizeBasePointsCoefficient`,`EffectBasePoints`,`ScalingClass`,`TargetNodeGraph`,`EffectMiscValue1`,`EffectMiscValue2`,`EffectRadiusIndex1`,`EffectRadiusIndex2`,`EffectSpellClassMask1`,`EffectSpellClassMask2`,`EffectSpellClassMask3`,`EffectSpellClassMask4`,`ImplicitTarget1`,`ImplicitTarget2`,`SpellID`,`VerifiedBuild`) VALUES
(1421501,4,0,0,6,0.0,0,0,0.0,1.0,0,0,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,-50.0,0,0,0,0,0,0,0,0,0,0,1,0,1421501,0),
(1421502,4,0,1,6,0.0,0,0,0.0,1.0,0,0,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,-50.0,0,0,0,0,0,0,0,0,0,0,1,0,1421501,0);

-- Spell.db2 row: NameSubtext, NUL, Description, NUL, AuraDescription, NUL
DELETE FROM `hotfix_blob` WHERE `TableHash` = 3776013982 AND `RecordId` = 1421501 AND `locale` = 'enUS';
INSERT INTO `hotfix_blob` (`TableHash`,`RecordId`,`locale`,`Blob`,`VerifiedBuild`) VALUES
(3776013982,1421501,'enUS',CONCAT('',CHAR(0),'Your Well Fed buffs metabolize $s2% slower. This effect is increased by an additional $s1% in Wasteland areas. Lasts until you die.',CHAR(0),'Well Fed buffs metabolize $w2% slower.',CHAR(0)),0);

DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910041000 AND 910041070;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910041000,910041000,3502494094,4700,1,0),
(910041001,910041001,1344507586,997701,1,0),
(910041002,910041002,2442913102,997701,1,0),
(910041003,910041003,428746933,997701,1,0),
(910041004,910041004,1073915313,997701,1,0),
(910041005,910041005,13330255,997701,1,0),
(910041006,910041006,1344507586,997702,1,0),
(910041007,910041007,2442913102,997702,1,0),
(910041008,910041008,428746933,997702,1,0),
(910041009,910041009,1073915313,997702,1,0),
(910041010,910041010,13330255,997702,1,0),
(910041011,910041011,1344507586,997703,1,0),
(910041012,910041012,2442913102,997703,1,0),
(910041013,910041013,428746933,997703,1,0),
(910041014,910041014,1073915313,997703,1,0),
(910041015,910041015,13330255,997703,1,0),
(910041016,910041016,1344507586,997704,1,0),
(910041017,910041017,2442913102,997704,1,0),
(910041018,910041018,428746933,997704,1,0),
(910041019,910041019,1073915313,997704,1,0),
(910041020,910041020,13330255,997704,1,0),
(910041021,910041021,1344507586,997705,1,0),
(910041022,910041022,2442913102,997705,1,0),
(910041023,910041023,428746933,997705,1,0),
(910041024,910041024,1073915313,997705,1,0),
(910041025,910041025,13330255,997705,1,0),
(910041026,910041026,1344507586,997706,1,0),
(910041027,910041027,2442913102,997706,1,0),
(910041028,910041028,428746933,997706,1,0),
(910041029,910041029,1073915313,997706,1,0),
(910041030,910041030,13330255,997706,1,0),
(910041031,910041031,1344507586,997707,1,0),
(910041032,910041032,2442913102,997707,1,0),
(910041033,910041033,428746933,997707,1,0),
(910041034,910041034,1073915313,997707,1,0),
(910041035,910041035,13330255,997707,1,0),
(910041036,910041036,1344507586,997708,1,0),
(910041037,910041037,2442913102,997708,1,0),
(910041038,910041038,428746933,997708,1,0),
(910041039,910041039,1073915313,997708,1,0),
(910041040,910041040,13330255,997708,1,0),
(910041041,910041041,1344507586,997709,1,0),
(910041042,910041042,2442913102,997709,1,0),
(910041043,910041043,428746933,997709,1,0),
(910041044,910041044,1073915313,997709,1,0),
(910041045,910041045,13330255,997709,1,0),
(910041046,910041046,1344507586,997710,1,0),
(910041047,910041047,2442913102,997710,1,0),
(910041048,910041048,428746933,997710,1,0),
(910041049,910041049,1073915313,997710,1,0),
(910041050,910041050,13330255,997710,1,0),
(910041051,910041051,1344507586,997711,1,0),
(910041052,910041052,2442913102,997711,1,0),
(910041053,910041053,428746933,997711,1,0),
(910041054,910041054,1073915313,997711,1,0),
(910041055,910041055,13330255,997711,1,0),
(910041056,910041056,1344507586,997712,1,0),
(910041057,910041057,2442913102,997712,1,0),
(910041058,910041058,428746933,997712,1,0),
(910041059,910041059,1073915313,997712,1,0),
(910041060,910041060,13330255,997712,1,0),
(910041061,910041061,1344507586,997713,1,0),
(910041062,910041062,2442913102,997713,1,0),
(910041063,910041063,428746933,997713,1,0),
(910041064,910041064,1073915313,997713,1,0),
(910041065,910041065,13330255,997713,1,0),
(910041066,910041066,1187407512,1421501,1,0),
(910041067,910041067,3322146344,1421501,1,0),
(910041068,910041068,4030871717,1421501,1,0),
(910041069,910041069,4030871717,1421502,1,0),
(910041070,910041070,3776013982,1421501,1,0);
