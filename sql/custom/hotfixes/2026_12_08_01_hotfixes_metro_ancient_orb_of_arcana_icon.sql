-- Metro: Ancient Orb of Arcana icon. FOR THE HOTFIXES DATABASE (forever_hotfixes).
--   Icon inv_misc_runedorb_01 = file 254118 (given by Metro), was Spell_Magic_ManaGain (237551).
--   On the item 990172, its use spell 1420304 and the Jewelcrafting recipe 1420305.
--   New hotfix_data rows (910011228-910011230) so a client that cached the old icon fetches the new one.
-- Table hashes: Item 1344507586, SpellMisc 3322146344. Safe to run again.

UPDATE `item` SET `IconFileDataID` = 254118 WHERE `ID` = 990172;
UPDATE `spell_misc` SET `SpellIconFileDataID` = 254118 WHERE `ID` IN (1420304, 1420305);

DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910011228 AND 910011230;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910011228,910011228,1344507586,990172,1,0),
(910011229,910011229,3322146344,1420304,1,0),
(910011230,910011230,3322146344,1420305,1,0);
