-- Metro: Jewelcrafting reagents, Shard of Glass (990108) and Brilliant Glass (990109). FOR THE HOTFIXES DATABASE (forever_hotfixes).
-- Brilliant Glass comes from scrapping gear (module still to come) and opens into 1-3 Shards of Glass plus exactly one
-- Stone of Empowerment (loot in the world file 2026_11_30_02_world_metro_brilliant_glass.sql).
--   990108 Shard of Glass: white, stacks to 200, icon inv_misc_gem_diamond_02 (134095). Every other column is copied from the
--     client's Malachite (774): class 7 / subclass 11, sound group 24, bag family 1024 (fits gem bags), sells for 15 copper.
--   990109 Brilliant Glass: blue, does not stack, icon inv_stone_01 (135227), "Right Click to Open" (Flags1 4 = has loot).
--     Every other column is copied from the client's Big-mouth Clam (7973), a stock openable item: class 7 / subclass 11,
--     sound group 16, Flags2 24580, sells for 46 copper.
-- Table hashes from the client files: Item 1344507586, ItemSparse 2442913102, ItemSearchName 428746933.
-- hotfix_data 910006011-910006016. Safe to run again.

DELETE FROM `item` WHERE `ID` IN (990108, 990109);
INSERT INTO `item` (`ID`,`ClassID`,`SubclassID`,`Material`,`InventoryType`,`SheatheType`,`ItemPetFoodID`,`SoundOverrideSubclassID`,`IconFileDataID`,`ItemGroupSoundsID`,`ContentTuningID`,`ModifiedCraftingReagentItemID`,`Unknown1200`,`CraftingQualityID`,`ItemSquishEraID`,`RecraftReagentCountPercentage`,`OrderSource`,`VerifiedBuild`) VALUES
(990108,7,11,0,0,0,0,-1,134095,24,0,0,0,0,0,0.0,0,0),
(990109,7,11,0,0,0,0,-1,135227,16,0,0,0,0,0,0.0,0,0);

DELETE FROM `item_sparse` WHERE `ID` IN (990108, 990109);
INSERT INTO `item_sparse` (`ID`,`Description`,`Display3`,`Display2`,`Display1`,`Display`,`ExpansionID`,`DmgVariance`,`LimitCategory`,`DurationInInventory`,`QualityModifier`,`BagFamily`,`StartQuestID`,`LanguageID`,`ItemRange`,`StatPercentageOfSocket1`,`StatPercentageOfSocket2`,`StatPercentageOfSocket3`,`StatPercentageOfSocket4`,`StatPercentageOfSocket5`,`StatPercentageOfSocket6`,`StatPercentageOfSocket7`,`StatPercentageOfSocket8`,`StatPercentageOfSocket9`,`StatPercentageOfSocket10`,`StatPercentEditor1`,`StatPercentEditor2`,`StatPercentEditor3`,`StatPercentEditor4`,`StatPercentEditor5`,`StatPercentEditor6`,`StatPercentEditor7`,`StatPercentEditor8`,`StatPercentEditor9`,`StatPercentEditor10`,`StatModifierBonusStat1`,`StatModifierBonusStat2`,`StatModifierBonusStat3`,`StatModifierBonusStat4`,`StatModifierBonusStat5`,`StatModifierBonusStat6`,`StatModifierBonusStat7`,`StatModifierBonusStat8`,`StatModifierBonusStat9`,`StatModifierBonusStat10`,`Stackable`,`MaxCount`,`MinReputation`,`RequiredAbility`,`AllowableRace1`,`AllowableRace2`,`SellPrice`,`BuyPrice`,`VendorStackCount`,`PriceVariance`,`PriceRandomValue`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`FactionRelated`,`ModifiedCraftingReagentItemID`,`ContentTuningID`,`PlayerLevelToItemLevelCurveID`,`ItemLevelOffsetCurveID`,`ItemLevelOffsetItemLevel`,`ItemSquishEraID`,`ItemNameDescriptionID`,`RequiredTransmogHoliday`,`RequiredHoliday`,`GemProperties`,`SocketMatchEnchantmentId`,`TotemCategoryID`,`InstanceBound`,`ZoneBound1`,`ZoneBound2`,`ItemSet`,`LockID`,`PageID`,`ItemDelay`,`MinFactionID`,`RequiredSkillRank`,`RequiredSkill`,`ItemLevel`,`AllowableClass`,`ArtifactID`,`SpellWeight`,`SpellWeightCategory`,`SocketType1`,`SocketType2`,`SocketType3`,`SheatheType`,`Material`,`PageMaterialID`,`Bonding`,`DamageDamageType`,`ContainerSlots`,`RequiredPVPMedal`,`RequiredPVPRank`,`RequiredLevel`,`InventoryType`,`OverallQualityID`,`AmmunitionType`,`VerifiedBuild`) VALUES
(990108,'','','','','Shard of Glass',0,0.0,0,0,0.0,1024,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,200,0,0,0,-1,-1,15,60,1,1.0,1.0,0,-2147459072,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0,0),
(990109,'Recovered from scrapped gear.','','','','Brilliant Glass',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,46,185,1,1.0,1.0,4,24580,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,3,0,0);

DELETE FROM `item_search_name` WHERE `ID` IN (990108, 990109);
INSERT INTO `item_search_name` (`ID`,`Display`,`OverallQualityID`,`ExpansionID`,`MinFactionID`,`MinReputation`,`AllowableClass`,`RequiredLevel`,`RequiredSkill`,`RequiredSkillRank`,`RequiredAbility`,`ItemLevel`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`AllowableRace1`,`AllowableRace2`,`VerifiedBuild`) VALUES
(990108,'Shard of Glass',1,0,0,0,-1,0,0,0,0,1,0,-2147459072,0,0,0,-1,-1,0),
(990109,'Brilliant Glass',3,0,0,0,-1,0,0,0,0,1,4,24580,0,0,0,-1,-1,0);

DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910006011 AND 910006016;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910006011,910006011,1344507586,990108,1,0),
(910006012,910006012,2442913102,990108,1,0),
(910006013,910006013,428746933,990108,1,0),
(910006014,910006014,1344507586,990109,1,0),
(910006015,910006015,2442913102,990109,1,0),
(910006016,910006016,428746933,990109,1,0);
