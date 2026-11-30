-- Metro: Eternal Belt Buckle (item 990102) for any non-weapon gear, as on AzerothCore. FOR THE HOTFIXES DATABASE.
-- Use on an item: adds one prismatic socket. Works on head, neck, shoulders, chest/robe, waist, legs, feet, wrists, hands,
-- rings, cloaks, shields and held-in-off-hand items. Not weapons, trinkets, relics (librams, idols, totems), shirts or tabards.
-- The spell keeps effect 156 (SPELL_EFFECT_ENCHANT_ITEM_PRISMATIC) so the core refuses wrong items and items with 3 sockets,
-- but src/modules/mod-eternal-belt-buckle replaces the effect: the Forever client does not draw socket enchantments, so the
-- item gets bonus list 60010 instead (1 prismatic socket, as retail adds sockets). One buckle per item.
--   SpellItemEnchantment 8902 "Prismatic Socket": Effect1 8 (prismatic socket). Only read by the core's socket-count check.
--   Bonus list 60010: ItemBonus 9900004, type 6, values 1 (one socket) and 7 (prismatic). ItemBonus table hash 2199425034.
--   Spell 1420201 "Eternal Belt Buckle": effect 156, misc value 8902, item target (Targets 16). Copied from Forever's Light Armor
--     Kit spell 2831 (cast time index 14, range 1, interrupt flags 15, visual 3326, Attributes16 8192), with:
--     SpellEquippedItems class 4 (armor), subclass mask 95 (misc, cloth, leather, mail, plate, shield),
--     inventory type mask 9523182 (types 1,2,3,5,6,7,8,9,10,11,14,16,20,23). Icon INV_Belt_36 (file 132525).
--   Item 990102: class 0 / subclass 6 like Light Armor Kit (2304), sound group 18, rare, stacks to 200, used up on use.
--     item_sparse layout copied from the Scroll of Ancient Portents (64005) row.
-- Client ranges: SpellItemEnchantment up to 8773 (8801-8821 area damage, 8901 test gem), SpellName up to 1332188,
-- SpellEffect up to 1375509, ItemEffect up to 240620, ItemXItemEffect up to 172652, Item up to 291874.
-- Table hashes from the client files: SpellItemEnchantment 3764045193, SpellName 1187407512, SpellMisc 3322146344,
-- SpellEffect 4030871717, SpellEquippedItems 3830102996, SpellTargetRestrictions 3764692828, SpellInterrupts 1720692227,
-- SpellLevels 501138918, SpellXSpellVisual 666345498, Spell 3776013982, Item 1344507586, ItemSparse 2442913102,
-- ItemSearchName 428746933, ItemEffect 1073915313, ItemXItemEffect 13330255, ItemBonus 2199425034. hotfix_data 910002021-910002036. Safe to run again.

DELETE FROM `spell_item_enchantment` WHERE `ID` = 8902;
INSERT INTO `spell_item_enchantment` (`ID`,`Name`,`HordeName`,`Duration`,`Charges`,`Effect1`,`Effect2`,`Effect3`,`EffectPointsMin1`,`EffectPointsMin2`,`EffectPointsMin3`,`EffectArg1`,`EffectArg2`,`EffectArg3`,`Flags`,`EffectScalingPoints1`,`EffectScalingPoints2`,`EffectScalingPoints3`,`ScalingClass`,`ScalingClassRestricted`,`ConditionID`,`RequiredSkillID`,`RequiredSkillRank`,`MinLevel`,`MaxLevel`,`IconFileDataID`,`MinItemLevel`,`MaxItemLevel`,`TransmogUseConditionID`,`TransmogCost`,`Field_12_1_5_69594_021`,`ItemVisual`,`ItemLevel`,`VerifiedBuild`) VALUES
(8902,'Prismatic Socket','',0,0,8,0,0,0,0,0,0,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0);

-- bonus list 60010: the buckle's prismatic socket
DELETE FROM `item_bonus` WHERE `ID` = 9900004;
INSERT INTO `item_bonus` (`ID`,`Value1`,`Value2`,`Value3`,`Value4`,`ParentItemBonusListID`,`Type`,`OrderIndex`,`VerifiedBuild`) VALUES
(9900004,1,7,0,0,60010,6,0,0);

-- Spell 1420201 Eternal Belt Buckle
DELETE FROM `spell_name` WHERE `ID` = 1420201;
INSERT INTO `spell_name` (`ID`,`Name`,`VerifiedBuild`) VALUES
(1420201,'Eternal Belt Buckle',0);

DELETE FROM `spell_misc` WHERE `ID` = 1420201;
INSERT INTO `spell_misc` (`ID`,`Attributes1`,`Attributes2`,`Attributes3`,`Attributes4`,`Attributes5`,`Attributes6`,`Attributes7`,`Attributes8`,`Attributes9`,`Attributes10`,`Attributes11`,`Attributes12`,`Attributes13`,`Attributes14`,`Attributes15`,`Attributes16`,`Attributes17`,`DifficultyID`,`CastingTimeIndex`,`DurationIndex`,`PvPDurationIndex`,`RangeIndex`,`SchoolMask`,`Speed`,`LaunchDelay`,`MinDuration`,`SpellIconFileDataID`,`ActiveIconFileDataID`,`ContentTuningID`,`ShowFutureSpellPlayerConditionID`,`SpellVisualScript`,`ActiveSpellVisualScript`,`SpellID`,`VerifiedBuild`) VALUES
(1420201,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,8192,0,0,14,0,0,1,1,0.0,0.0,0,132525,0,0,0,0,0,1420201,0);

DELETE FROM `spell_effect` WHERE `ID` = 1420201;
INSERT INTO `spell_effect` (`ID`,`EffectAura`,`DifficultyID`,`EffectIndex`,`Effect`,`EffectAmplitude`,`EffectAttributes`,`EffectAuraPeriod`,`EffectBonusCoefficient`,`EffectChainAmplitude`,`EffectChainTargets`,`EffectItemType`,`EffectMechanic`,`EffectPointsPerResource`,`EffectPosFacing`,`EffectRealPointsPerLevel`,`EffectTriggerSpell`,`BonusCoefficientFromAP`,`PvpMultiplier`,`Coefficient`,`Variance`,`ResourceCoefficient`,`GroupSizeBasePointsCoefficient`,`EffectBasePoints`,`ScalingClass`,`TargetNodeGraph`,`EffectMiscValue1`,`EffectMiscValue2`,`EffectRadiusIndex1`,`EffectRadiusIndex2`,`EffectSpellClassMask1`,`EffectSpellClassMask2`,`EffectSpellClassMask3`,`EffectSpellClassMask4`,`ImplicitTarget1`,`ImplicitTarget2`,`SpellID`,`VerifiedBuild`) VALUES
(1420201,0,0,0,156,0.0,0,0,0.0,1.0,0,0,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,0.0,0,0,8902,0,0,0,0,0,0,0,0,0,1420201,0);

DELETE FROM `spell_equipped_items` WHERE `ID` = 1420201;
INSERT INTO `spell_equipped_items` (`ID`,`SpellID`,`EquippedItemClass`,`EquippedItemInvTypes`,`EquippedItemSubclass`,`VerifiedBuild`) VALUES
(1420201,1420201,4,9523182,95,0);

DELETE FROM `spell_target_restrictions` WHERE `ID` = 1420201;
INSERT INTO `spell_target_restrictions` (`ID`,`DifficultyID`,`ConeDegrees`,`MaxTargets`,`MaxTargetLevel`,`TargetCreatureType`,`Targets`,`Width`,`SpellID`,`VerifiedBuild`) VALUES
(1420201,0,0.0,0,0,0,16,0.0,1420201,0);

DELETE FROM `spell_interrupts` WHERE `ID` = 1420201;
INSERT INTO `spell_interrupts` (`ID`,`DifficultyID`,`InterruptFlags`,`AuraInterruptFlags1`,`AuraInterruptFlags2`,`ChannelInterruptFlags1`,`ChannelInterruptFlags2`,`SpellID`,`VerifiedBuild`) VALUES
(1420201,0,15,0,0,0,0,1420201,0);

DELETE FROM `spell_levels` WHERE `ID` = 1420201;
INSERT INTO `spell_levels` (`ID`,`DifficultyID`,`MaxLevel`,`MaxPassiveAuraLevel`,`BaseLevel`,`SpellLevel`,`SpellID`,`VerifiedBuild`) VALUES
(1420201,0,0,0,0,1,1420201,0);

DELETE FROM `spell_x_spell_visual` WHERE `ID` = 1420201;
INSERT INTO `spell_x_spell_visual` (`ID`,`DifficultyID`,`SpellVisualID`,`Probability`,`Flags`,`Priority`,`SpellIconFileID`,`ActiveIconFileID`,`ViewerUnitConditionID`,`ViewerPlayerConditionID`,`CasterUnitConditionID`,`CasterPlayerConditionID`,`SpellID`,`VerifiedBuild`) VALUES
(1420201,0,3326,1.0,0,1,0,0,0,0,0,0,1420201,0);

-- tooltip (Spell.db2, client only): blob = NameSubtext, NUL, Description, NUL, AuraDescription, NUL
DELETE FROM `hotfix_blob` WHERE `TableHash` = 3776013982 AND `RecordId` = 1420201 AND `locale` = 'enUS';
INSERT INTO `hotfix_blob` (`TableHash`,`RecordId`,`locale`,`Blob`,`VerifiedBuild`) VALUES
(3776013982,1420201,'enUS',CONCAT('',CHAR(0),'Adds a prismatic socket to an item. Cannot be used on weapons, trinkets, relics, shirts or tabards, or on items that already have 3 sockets.',CHAR(0),'',CHAR(0)),0);

-- Item 990102 Eternal Belt Buckle
DELETE FROM `item` WHERE `ID` = 990102;
INSERT INTO `item` (`ID`,`ClassID`,`SubclassID`,`Material`,`InventoryType`,`SheatheType`,`ItemPetFoodID`,`SoundOverrideSubclassID`,`IconFileDataID`,`ItemGroupSoundsID`,`ContentTuningID`,`ModifiedCraftingReagentItemID`,`Unknown1200`,`CraftingQualityID`,`ItemSquishEraID`,`RecraftReagentCountPercentage`,`OrderSource`,`VerifiedBuild`) VALUES
(990102,0,6,8,0,0,0,-1,132525,18,0,0,0,0,0,0.0,0,0);

DELETE FROM `item_sparse` WHERE `ID` = 990102;
INSERT INTO `item_sparse` (`ID`,`Description`,`Display3`,`Display2`,`Display1`,`Display`,`ExpansionID`,`DmgVariance`,`LimitCategory`,`DurationInInventory`,`QualityModifier`,`BagFamily`,`StartQuestID`,`LanguageID`,`ItemRange`,`StatPercentageOfSocket1`,`StatPercentageOfSocket2`,`StatPercentageOfSocket3`,`StatPercentageOfSocket4`,`StatPercentageOfSocket5`,`StatPercentageOfSocket6`,`StatPercentageOfSocket7`,`StatPercentageOfSocket8`,`StatPercentageOfSocket9`,`StatPercentageOfSocket10`,`StatPercentEditor1`,`StatPercentEditor2`,`StatPercentEditor3`,`StatPercentEditor4`,`StatPercentEditor5`,`StatPercentEditor6`,`StatPercentEditor7`,`StatPercentEditor8`,`StatPercentEditor9`,`StatPercentEditor10`,`StatModifierBonusStat1`,`StatModifierBonusStat2`,`StatModifierBonusStat3`,`StatModifierBonusStat4`,`StatModifierBonusStat5`,`StatModifierBonusStat6`,`StatModifierBonusStat7`,`StatModifierBonusStat8`,`StatModifierBonusStat9`,`StatModifierBonusStat10`,`Stackable`,`MaxCount`,`MinReputation`,`RequiredAbility`,`AllowableRace1`,`AllowableRace2`,`SellPrice`,`BuyPrice`,`VendorStackCount`,`PriceVariance`,`PriceRandomValue`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`FactionRelated`,`ModifiedCraftingReagentItemID`,`ContentTuningID`,`PlayerLevelToItemLevelCurveID`,`ItemLevelOffsetCurveID`,`ItemLevelOffsetItemLevel`,`ItemSquishEraID`,`ItemNameDescriptionID`,`RequiredTransmogHoliday`,`RequiredHoliday`,`GemProperties`,`SocketMatchEnchantmentId`,`TotemCategoryID`,`InstanceBound`,`ZoneBound1`,`ZoneBound2`,`ItemSet`,`LockID`,`PageID`,`ItemDelay`,`MinFactionID`,`RequiredSkillRank`,`RequiredSkill`,`ItemLevel`,`AllowableClass`,`ArtifactID`,`SpellWeight`,`SpellWeightCategory`,`SocketType1`,`SocketType2`,`SocketType3`,`SheatheType`,`Material`,`PageMaterialID`,`Bonding`,`DamageDamageType`,`ContainerSlots`,`RequiredPVPMedal`,`RequiredPVPRank`,`RequiredLevel`,`InventoryType`,`OverallQualityID`,`AmmunitionType`,`VerifiedBuild`) VALUES
(990102,'','','','','Eternal Belt Buckle',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,200,0,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,-1,0,0,0,0,0,0,0,8,0,0,0,0,0,0,0,0,3,0,0);

DELETE FROM `item_search_name` WHERE `ID` = 990102;
INSERT INTO `item_search_name` (`ID`,`Display`,`OverallQualityID`,`ExpansionID`,`MinFactionID`,`MinReputation`,`AllowableClass`,`RequiredLevel`,`RequiredSkill`,`RequiredSkillRank`,`RequiredAbility`,`ItemLevel`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`AllowableRace1`,`AllowableRace2`,`VerifiedBuild`) VALUES
(990102,'Eternal Belt Buckle',3,0,0,0,-1,0,0,0,0,1,0,0,0,0,0,-1,-1,0);

-- use: Eternal Belt Buckle (1420201), TriggerType 0 = on use, Charges -1 = the buckle is used up
DELETE FROM `item_effect` WHERE `ID` = 990002;
INSERT INTO `item_effect` (`ID`,`LegacySlotIndex`,`TriggerType`,`Charges`,`CoolDownMSec`,`CategoryCoolDownMSec`,`SpellCategoryID`,`SpellID`,`ChrSpecializationID`,`PlayerConditionID`,`VerifiedBuild`) VALUES
(990002,0,0,-1,-1,-1,0,1420201,0,0,0);

DELETE FROM `item_x_item_effect` WHERE `ID` = 990002;
INSERT INTO `item_x_item_effect` (`ID`,`ItemEffectID`,`ItemID`,`VerifiedBuild`) VALUES
(990002,990002,990102,0);

DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910002021 AND 910002036;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910002021,910002021,3764045193,8902,1,0),
(910002022,910002022,1187407512,1420201,1,0),
(910002023,910002023,3322146344,1420201,1,0),
(910002024,910002024,4030871717,1420201,1,0),
(910002025,910002025,3830102996,1420201,1,0),
(910002026,910002026,3764692828,1420201,1,0),
(910002027,910002027,1720692227,1420201,1,0),
(910002028,910002028,501138918,1420201,1,0),
(910002029,910002029,666345498,1420201,1,0),
(910002030,910002030,3776013982,1420201,1,0),
(910002031,910002031,1344507586,990102,1,0),
(910002032,910002032,2442913102,990102,1,0),
(910002033,910002033,428746933,990102,1,0),
(910002034,910002034,1073915313,990002,1,0),
(910002035,910002035,13330255,990002,1,0),
(910002036,910002036,2199425034,9900004,1,0);
