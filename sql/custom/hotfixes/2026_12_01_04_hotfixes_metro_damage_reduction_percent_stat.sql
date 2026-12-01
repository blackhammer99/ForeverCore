-- Metro: "Damage Reduction" as a percent stat, the way WoW Forever shows hit and crit. FOR THE HOTFIXES DATABASE (forever_hotfixes).
-- The Forever client prints a few item stats as a percent line instead of "+N Name": hit (31), crit (32), haste (36), expertise (37),
-- dodge (13), parry (14) and block (15). It turns the stat into a percent with gt CombatRatings (Haste: 10 = 1%) and fills a
-- GlobalStrings template. Haste (36) is on no real item (only the client's Test Haste Chest 13716), so it becomes Damage Reduction:
--   - Player.cpp sends stat 36 to the Versatility damage taken rating (also 10 = 1%), so the server and the tooltip agree;
--   - GlobalStrings 59282 TOOLTIP_ITEM_STAT_HASTE_PCT_INCREASE and 59283 ..._DECREASE get damage reduction wording (raw hotfix_blob,
--     table hash 3205218938, as 2026_12_01_03; Blob = BaseTag, NUL, TagText, NUL, Flags byte; Flags 1 as in the client);
--   - the test ring 990171 (2026_12_01_02) gets stat 36 instead of Versatility (40) and a new name.
-- Expected: "Equip: Reduces all damage taken by 5.0%." at item level 60, 6.6% at Empowered +25 (item level 85).
-- hotfix_data 910007035-910007038. Safe to run again.

DELETE FROM `hotfix_blob` WHERE `TableHash` = 3205218938 AND `RecordId` IN (59282, 59283) AND `locale` = 'enUS';
INSERT INTO `hotfix_blob` (`TableHash`,`RecordId`,`locale`,`Blob`,`VerifiedBuild`) VALUES
(3205218938,59282,'enUS',CONCAT('TOOLTIP_ITEM_STAT_HASTE_PCT_INCREASE',CHAR(0),'Equip: Reduces all damage taken by %1$.1f%%.',CHAR(0),CHAR(1)),0),
(3205218938,59283,'enUS',CONCAT('TOOLTIP_ITEM_STAT_HASTE_PCT_DECREASE',CHAR(0),'Equip: Increases all damage taken by %1$.1f%%.',CHAR(0),CHAR(1)),0);

DELETE FROM `item_sparse` WHERE `ID` = 990171;
INSERT INTO `item_sparse` (`ID`,`Description`,`Display3`,`Display2`,`Display1`,`Display`,`ExpansionID`,`DmgVariance`,`LimitCategory`,`DurationInInventory`,`QualityModifier`,`BagFamily`,`StartQuestID`,`LanguageID`,`ItemRange`,`StatPercentageOfSocket1`,`StatPercentageOfSocket2`,`StatPercentageOfSocket3`,`StatPercentageOfSocket4`,`StatPercentageOfSocket5`,`StatPercentageOfSocket6`,`StatPercentageOfSocket7`,`StatPercentageOfSocket8`,`StatPercentageOfSocket9`,`StatPercentageOfSocket10`,`StatPercentEditor1`,`StatPercentEditor2`,`StatPercentEditor3`,`StatPercentEditor4`,`StatPercentEditor5`,`StatPercentEditor6`,`StatPercentEditor7`,`StatPercentEditor8`,`StatPercentEditor9`,`StatPercentEditor10`,`StatModifierBonusStat1`,`StatModifierBonusStat2`,`StatModifierBonusStat3`,`StatModifierBonusStat4`,`StatModifierBonusStat5`,`StatModifierBonusStat6`,`StatModifierBonusStat7`,`StatModifierBonusStat8`,`StatModifierBonusStat9`,`StatModifierBonusStat10`,`Stackable`,`MaxCount`,`MinReputation`,`RequiredAbility`,`AllowableRace1`,`AllowableRace2`,`SellPrice`,`BuyPrice`,`VendorStackCount`,`PriceVariance`,`PriceRandomValue`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`FactionRelated`,`ModifiedCraftingReagentItemID`,`ContentTuningID`,`PlayerLevelToItemLevelCurveID`,`ItemLevelOffsetCurveID`,`ItemLevelOffsetItemLevel`,`ItemSquishEraID`,`ItemNameDescriptionID`,`RequiredTransmogHoliday`,`RequiredHoliday`,`GemProperties`,`SocketMatchEnchantmentId`,`TotemCategoryID`,`InstanceBound`,`ZoneBound1`,`ZoneBound2`,`ItemSet`,`LockID`,`PageID`,`ItemDelay`,`MinFactionID`,`RequiredSkillRank`,`RequiredSkill`,`ItemLevel`,`AllowableClass`,`ArtifactID`,`SpellWeight`,`SpellWeightCategory`,`SocketType1`,`SocketType2`,`SocketType3`,`SheatheType`,`Material`,`PageMaterialID`,`Bonding`,`DamageDamageType`,`ContainerSlots`,`RequiredPVPMedal`,`RequiredPVPRank`,`RequiredLevel`,`InventoryType`,`OverallQualityID`,`AmmunitionType`,`VerifiedBuild`) VALUES
(990171,'','','','','Test Damage Reduction Ring',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,26316,0,0,0,0,0,0,0,0,0,36,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,0,0,0,-1,-1,7888,31555,1,1.0,1.0,0,24580,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60,-1,0,0,0,0,0,0,0,5,0,1,0,0,0,0,0,11,3,0,0);

DELETE FROM `item_search_name` WHERE `ID` = 990171;
INSERT INTO `item_search_name` (`ID`,`Display`,`OverallQualityID`,`ExpansionID`,`MinFactionID`,`MinReputation`,`AllowableClass`,`RequiredLevel`,`RequiredSkill`,`RequiredSkillRank`,`RequiredAbility`,`ItemLevel`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`AllowableRace1`,`AllowableRace2`,`VerifiedBuild`) VALUES
(990171,'Test Damage Reduction Ring',3,0,0,0,-1,0,0,0,0,60,0,24580,0,0,0,-1,-1,0);

DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910007035 AND 910007038;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910007035,910007035,3205218938,59282,1,0),
(910007036,910007036,3205218938,59283,1,0),
(910007037,910007037,2442913102,990171,1,0),
(910007038,910007038,428746933,990171,1,0);
