-- Metro: Scrap Gear glass tiers, Murky Glass (990173) and Radiant Glass (990174). FOR THE HOTFIXES DATABASE (forever_hotfixes).
-- Scrap Gear now gives glass by the scrapped item's quality (src/modules/mod-jewelcrafting/ScrapGear.cpp):
--   green -> Murky Glass (by item-level chance, otherwise 1-3 Shards of Glass), blue -> Brilliant Glass (990109), epic+ -> Radiant Glass.
-- Both new items are exact copies of Brilliant Glass (2026_11_30_02_hotfixes_metro_brilliant_glass.sql): same icon INV_Stone_01 (135227),
-- "Recovered from scrapped gear.", does not stack, "Right Click to Open" (Flags1 4 = has loot), sells for 46 copper.
-- Only the name and quality differ: Murky Glass is uncommon (2), Radiant Glass is epic (4). Brilliant Glass itself is not touched.
-- Loot is in the world file 2026_12_08_10_world_metro_scrap_glass_tiers.sql.
-- Table hashes: Item 1344507586, ItemSparse 2442913102, ItemSearchName 428746933. hotfix_data 910011236-910011241. Safe to run again.

DELETE FROM `item` WHERE `ID` IN (990173, 990174);
INSERT INTO `item` (`ID`,`ClassID`,`SubclassID`,`Material`,`InventoryType`,`SheatheType`,`ItemPetFoodID`,`SoundOverrideSubclassID`,`IconFileDataID`,`ItemGroupSoundsID`,`ContentTuningID`,`ModifiedCraftingReagentItemID`,`Unknown1200`,`CraftingQualityID`,`ItemSquishEraID`,`RecraftReagentCountPercentage`,`OrderSource`,`VerifiedBuild`) VALUES
(990173,7,11,0,0,0,0,-1,135227,16,0,0,0,0,0,0.0,0,0),
(990174,7,11,0,0,0,0,-1,135227,16,0,0,0,0,0,0.0,0,0);

DELETE FROM `item_sparse` WHERE `ID` IN (990173, 990174);
INSERT INTO `item_sparse` (`ID`,`Description`,`Display3`,`Display2`,`Display1`,`Display`,`ExpansionID`,`DmgVariance`,`LimitCategory`,`DurationInInventory`,`QualityModifier`,`BagFamily`,`StartQuestID`,`LanguageID`,`ItemRange`,`StatPercentageOfSocket1`,`StatPercentageOfSocket2`,`StatPercentageOfSocket3`,`StatPercentageOfSocket4`,`StatPercentageOfSocket5`,`StatPercentageOfSocket6`,`StatPercentageOfSocket7`,`StatPercentageOfSocket8`,`StatPercentageOfSocket9`,`StatPercentageOfSocket10`,`StatPercentEditor1`,`StatPercentEditor2`,`StatPercentEditor3`,`StatPercentEditor4`,`StatPercentEditor5`,`StatPercentEditor6`,`StatPercentEditor7`,`StatPercentEditor8`,`StatPercentEditor9`,`StatPercentEditor10`,`StatModifierBonusStat1`,`StatModifierBonusStat2`,`StatModifierBonusStat3`,`StatModifierBonusStat4`,`StatModifierBonusStat5`,`StatModifierBonusStat6`,`StatModifierBonusStat7`,`StatModifierBonusStat8`,`StatModifierBonusStat9`,`StatModifierBonusStat10`,`Stackable`,`MaxCount`,`MinReputation`,`RequiredAbility`,`AllowableRace1`,`AllowableRace2`,`SellPrice`,`BuyPrice`,`VendorStackCount`,`PriceVariance`,`PriceRandomValue`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`FactionRelated`,`ModifiedCraftingReagentItemID`,`ContentTuningID`,`PlayerLevelToItemLevelCurveID`,`ItemLevelOffsetCurveID`,`ItemLevelOffsetItemLevel`,`ItemSquishEraID`,`ItemNameDescriptionID`,`RequiredTransmogHoliday`,`RequiredHoliday`,`GemProperties`,`SocketMatchEnchantmentId`,`TotemCategoryID`,`InstanceBound`,`ZoneBound1`,`ZoneBound2`,`ItemSet`,`LockID`,`PageID`,`ItemDelay`,`MinFactionID`,`RequiredSkillRank`,`RequiredSkill`,`ItemLevel`,`AllowableClass`,`ArtifactID`,`SpellWeight`,`SpellWeightCategory`,`SocketType1`,`SocketType2`,`SocketType3`,`SheatheType`,`Material`,`PageMaterialID`,`Bonding`,`DamageDamageType`,`ContainerSlots`,`RequiredPVPMedal`,`RequiredPVPRank`,`RequiredLevel`,`InventoryType`,`OverallQualityID`,`AmmunitionType`,`VerifiedBuild`) VALUES
(990173,'Recovered from scrapped gear.','','','','Murky Glass',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,46,185,1,1.0,1.0,4,24580,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0),
(990174,'Recovered from scrapped gear.','','','','Radiant Glass',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,46,185,1,1.0,1.0,4,24580,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,4,0,0);

DELETE FROM `item_search_name` WHERE `ID` IN (990173, 990174);
INSERT INTO `item_search_name` (`ID`,`Display`,`OverallQualityID`,`ExpansionID`,`MinFactionID`,`MinReputation`,`AllowableClass`,`RequiredLevel`,`RequiredSkill`,`RequiredSkillRank`,`RequiredAbility`,`ItemLevel`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`AllowableRace1`,`AllowableRace2`,`VerifiedBuild`) VALUES
(990173,'Murky Glass',2,0,0,0,-1,0,0,0,0,1,4,24580,0,0,0,-1,-1,0),
(990174,'Radiant Glass',4,0,0,0,-1,0,0,0,0,1,4,24580,0,0,0,-1,-1,0);

DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910011236 AND 910011241;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910011236,910011236,1344507586,990173,1,0),
(910011237,910011237,2442913102,990173,1,0),
(910011238,910011238,428746933,990173,1,0),
(910011239,910011239,1344507586,990174,1,0),
(910011240,910011240,2442913102,990174,1,0),
(910011241,910011241,428746933,990174,1,0);
