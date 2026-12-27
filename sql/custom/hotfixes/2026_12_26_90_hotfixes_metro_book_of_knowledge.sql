-- Metro: Book of Knowledge, scroll tooltips. FOR THE HOTFIXES DATABASE (forever_hotfixes).
-- The stat scrolls I-IV cast 80899-80903 (2026_12_03_10_hotfixes_metro_stacking_scrolls.sql). Only their text changes here:
-- "Use: Adds 1 Agility to your Book of Knowledge." The buff text stays, for a buff that is not converted yet.
-- Spell.db2 row (table hash 3776013982): blob = NameSubtext, NUL, Description, NUL, AuraDescription, NUL.
-- The old text's hotfix_data rows (910010002, 04, 06, 08, 10) are replaced by new ones, so the client loads the new text.
-- hotfix_data 910048001-910048005. Safe to run again.

DELETE FROM `hotfix_blob` WHERE `TableHash` = 3776013982 AND `RecordId` IN (80899,80900,80901,80902,80903) AND `locale` = 'enUS';
INSERT INTO `hotfix_blob` (`TableHash`,`RecordId`,`locale`,`Blob`,`VerifiedBuild`) VALUES
(3776013982,80899,'enUS',CONCAT('',CHAR(0),'Adds 1 Agility to your Book of Knowledge.',CHAR(0),'Agility increased by $s1.',CHAR(0)),0),
(3776013982,80900,'enUS',CONCAT('',CHAR(0),'Adds 1 Strength to your Book of Knowledge.',CHAR(0),'Strength increased by $s1.',CHAR(0)),0),
(3776013982,80901,'enUS',CONCAT('',CHAR(0),'Adds 1 Intellect to your Book of Knowledge.',CHAR(0),'Intellect increased by $s1.',CHAR(0)),0),
(3776013982,80902,'enUS',CONCAT('',CHAR(0),'Adds 1 Spirit to your Book of Knowledge.',CHAR(0),'Spirit increased by $s1.',CHAR(0)),0),
(3776013982,80903,'enUS',CONCAT('',CHAR(0),'Adds 1 Stamina to your Book of Knowledge.',CHAR(0),'Stamina increased by $s1.',CHAR(0)),0);

DELETE FROM `hotfix_data` WHERE `Id` IN (910010002,910010004,910010006,910010008,910010010) AND `TableHash` = 3776013982;
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910048001 AND 910048005;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910048001,910048001,3776013982,80899,1,0),
(910048002,910048002,3776013982,80900,1,0),
(910048003,910048003,3776013982,80901,1,0),
(910048004,910048004,3776013982,80902,1,0),
(910048005,910048005,3776013982,80903,1,0);
