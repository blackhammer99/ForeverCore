-- Metro: rename the Eternal Belt Buckle to its AzerothCore name, "Magnificent Jeweler's Setting". FOR THE HOTFIXES DATABASE (forever_hotfixes).
--   Item 990102 (item_sparse + item_search_name), its use spell 1420201 and the Jewelcrafting recipe 1420208.
--   The icon stays: AzerothCore's item display 53111 uses icon INV_Belt_36 (ItemDisplayInfo.dbc in D:\Build), and that is
--   this client's file 132525, which the item, the use spell and the recipe already have.
--   Nothing else changes (stack, quality, the prismatic socket enchantment 8902 "Prismatic Socket", the module mod-eternal-belt-buckle).
--   New hotfix_data rows (910006051-910006054) so a client that cached the old name fetches the new one.
-- Table hashes: ItemSparse 2442913102, ItemSearchName 428746933, SpellName 1187407512. Safe to run again.

UPDATE `item_sparse` SET `Display` = 'Magnificent Jeweler''s Setting' WHERE `ID` = 990102;
UPDATE `item_search_name` SET `Display` = 'Magnificent Jeweler''s Setting' WHERE `ID` = 990102;
UPDATE `spell_name` SET `Name` = 'Magnificent Jeweler''s Setting' WHERE `ID` IN (1420201, 1420208);

DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910006051 AND 910006054;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910006051,910006051,2442913102,990102,1,0),
(910006052,910006052,428746933,990102,1,0),
(910006053,910006053,1187407512,1420201,1,0),
(910006054,910006054,1187407512,1420208,1,0);
