-- Metro: Magnificent Jeweler's Setting icon. FOR THE HOTFIXES DATABASE (forever_hotfixes).
--   Icon INV_Jewelcrafting_90_ElethiumSetting = file 3743168 (checked in this client's ManifestInterfaceData.db2),
--   was INV_Belt_36 (132525). On the item 990102, its use spell 1420201 and the Jewelcrafting recipe 1420208.
--   New hotfix_data rows (910006061-910006063) so a client that cached the old icon fetches the new one.
-- Table hashes: Item 1344507586, SpellMisc 3322146344. Safe to run again.

UPDATE `item` SET `IconFileDataID` = 3743168 WHERE `ID` = 990102;
UPDATE `spell_misc` SET `SpellIconFileDataID` = 3743168 WHERE `ID` IN (1420201, 1420208);

DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910006061 AND 910006063;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910006061,910006061,1344507586,990102,1,0),
(910006062,910006062,3322146344,1420201,1,0),
(910006063,910006063,3322146344,1420208,1,0);
