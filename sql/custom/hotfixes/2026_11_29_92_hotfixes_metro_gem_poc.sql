-- Metro: proof of concept for gems. FOR THE HOTFIXES DATABASE. Run after 2026_11_29_91_hotfixes_metro_bonus_list_poc.sql
-- (its bonus list 60002 gives the prismatic socket this gem goes into).
--   Item 990101 "Test Ruby of Stamina": class 3 (the client names it "Jewelry(OBSOLETE)", the old gem class), subclass 0,
--     green, stacks to 200, item level 20, GemProperties 60001. Icon and sound group from Star Ruby (7910): file 134129,
--     sound group 24. item_sparse layout copied from the Scroll of Ancient Portents (64005) row.
--   GemProperties 60001: red gem (Type 2), enchant 8901. ItemSparse.GemProperties is a 16-bit field, so the ID stays under 65536.
--   SpellItemEnchantment 8901 "+10 Stamina": Effect1 5 (stat), 10 points, stat 7 (stamina). Columns copied from the armor
--     enchant file 2026_11_27_96.
-- Client ranges: Item up to 291874, SpellItemEnchantment up to 8773 (8801-8821 are the area damage enchants), GemProperties empty.
-- Table hashes from the client files: Item 1344507586, ItemSparse 2442913102, ItemSearchName 428746933,
-- GemProperties 2617305709, SpellItemEnchantment 3764045193. hotfix_data 910002011-910002015. Safe to run again.

DELETE FROM `spell_item_enchantment` WHERE `ID` = 8901;
INSERT INTO `spell_item_enchantment` (`ID`,`Name`,`HordeName`,`Duration`,`Charges`,`Effect1`,`Effect2`,`Effect3`,`EffectPointsMin1`,`EffectPointsMin2`,`EffectPointsMin3`,`EffectArg1`,`EffectArg2`,`EffectArg3`,`Flags`,`EffectScalingPoints1`,`EffectScalingPoints2`,`EffectScalingPoints3`,`ScalingClass`,`ScalingClassRestricted`,`ConditionID`,`RequiredSkillID`,`RequiredSkillRank`,`MinLevel`,`MaxLevel`,`IconFileDataID`,`MinItemLevel`,`MaxItemLevel`,`TransmogUseConditionID`,`TransmogCost`,`Field_12_1_5_69594_021`,`ItemVisual`,`ItemLevel`,`VerifiedBuild`) VALUES
(8901,'+10 Stamina','',0,0,5,0,0,10,0,0,7,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0);

DELETE FROM `gem_properties` WHERE `ID` = 60001;
INSERT INTO `gem_properties` (`ID`,`EnchantId`,`Type`,`VerifiedBuild`) VALUES
(60001,8901,2,0);

DELETE FROM `item` WHERE `ID` = 990101;
INSERT INTO `item` (`ID`,`ClassID`,`SubclassID`,`Material`,`InventoryType`,`SheatheType`,`ItemPetFoodID`,`SoundOverrideSubclassID`,`IconFileDataID`,`ItemGroupSoundsID`,`ContentTuningID`,`ModifiedCraftingReagentItemID`,`Unknown1200`,`CraftingQualityID`,`ItemSquishEraID`,`RecraftReagentCountPercentage`,`OrderSource`,`VerifiedBuild`) VALUES
(990101,3,0,0,0,0,0,-1,134129,24,0,0,0,0,0,0.0,0,0);

DELETE FROM `item_sparse` WHERE `ID` = 990101;
INSERT INTO `item_sparse` (`ID`,`Description`,`Display3`,`Display2`,`Display1`,`Display`,`ExpansionID`,`DmgVariance`,`LimitCategory`,`DurationInInventory`,`QualityModifier`,`BagFamily`,`StartQuestID`,`LanguageID`,`ItemRange`,`StatPercentageOfSocket1`,`StatPercentageOfSocket2`,`StatPercentageOfSocket3`,`StatPercentageOfSocket4`,`StatPercentageOfSocket5`,`StatPercentageOfSocket6`,`StatPercentageOfSocket7`,`StatPercentageOfSocket8`,`StatPercentageOfSocket9`,`StatPercentageOfSocket10`,`StatPercentEditor1`,`StatPercentEditor2`,`StatPercentEditor3`,`StatPercentEditor4`,`StatPercentEditor5`,`StatPercentEditor6`,`StatPercentEditor7`,`StatPercentEditor8`,`StatPercentEditor9`,`StatPercentEditor10`,`StatModifierBonusStat1`,`StatModifierBonusStat2`,`StatModifierBonusStat3`,`StatModifierBonusStat4`,`StatModifierBonusStat5`,`StatModifierBonusStat6`,`StatModifierBonusStat7`,`StatModifierBonusStat8`,`StatModifierBonusStat9`,`StatModifierBonusStat10`,`Stackable`,`MaxCount`,`MinReputation`,`RequiredAbility`,`AllowableRace1`,`AllowableRace2`,`SellPrice`,`BuyPrice`,`VendorStackCount`,`PriceVariance`,`PriceRandomValue`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`FactionRelated`,`ModifiedCraftingReagentItemID`,`ContentTuningID`,`PlayerLevelToItemLevelCurveID`,`ItemLevelOffsetCurveID`,`ItemLevelOffsetItemLevel`,`ItemSquishEraID`,`ItemNameDescriptionID`,`RequiredTransmogHoliday`,`RequiredHoliday`,`GemProperties`,`SocketMatchEnchantmentId`,`TotemCategoryID`,`InstanceBound`,`ZoneBound1`,`ZoneBound2`,`ItemSet`,`LockID`,`PageID`,`ItemDelay`,`MinFactionID`,`RequiredSkillRank`,`RequiredSkill`,`ItemLevel`,`AllowableClass`,`ArtifactID`,`SpellWeight`,`SpellWeightCategory`,`SocketType1`,`SocketType2`,`SocketType3`,`SheatheType`,`Material`,`PageMaterialID`,`Bonding`,`DamageDamageType`,`ContainerSlots`,`RequiredPVPMedal`,`RequiredPVPRank`,`RequiredLevel`,`InventoryType`,`OverallQualityID`,`AmmunitionType`,`VerifiedBuild`) VALUES
(990101,'Test gem for the ForeverCore socket proof of concept.','','','','Test Ruby of Stamina',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,200,0,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60001,0,0,0,0,0,0,0,0,0,0,0,0,20,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0);

DELETE FROM `item_search_name` WHERE `ID` = 990101;
INSERT INTO `item_search_name` (`ID`,`Display`,`OverallQualityID`,`ExpansionID`,`MinFactionID`,`MinReputation`,`AllowableClass`,`RequiredLevel`,`RequiredSkill`,`RequiredSkillRank`,`RequiredAbility`,`ItemLevel`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`AllowableRace1`,`AllowableRace2`,`VerifiedBuild`) VALUES
(990101,'Test Ruby of Stamina',2,0,0,0,-1,0,0,0,0,20,0,0,0,0,0,-1,-1,0);

DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910002011 AND 910002015;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910002011,910002011,3764045193,8901,1,0),
(910002012,910002012,2617305709,60001,1,0),
(910002013,910002013,1344507586,990101,1,0),
(910002014,910002014,2442913102,990101,1,0),
(910002015,910002015,428746933,990101,1,0);
