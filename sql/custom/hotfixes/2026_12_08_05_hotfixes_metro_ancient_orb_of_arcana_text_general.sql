-- Metro: Ancient Orb of Arcana use text, general wording (armor or weapon). FOR THE HOTFIXES DATABASE (forever_hotfixes).
--   Replaces the text from 2026_12_08_04 on spell 1420304 (Spell.db2 row, client only).
--   Blob = NameSubtext, NUL, Description, NUL, AuraDescription, NUL.
-- Table hash: Spell 3776013982. hotfix_data 910011235 (new id so a client that cached the old text fetches the new one). Safe to run again.

DELETE FROM `hotfix_blob` WHERE `TableHash` = 3776013982 AND `RecordId` = 1420304 AND `locale` = 'enUS';
INSERT INTO `hotfix_blob` (`TableHash`,`RecordId`,`locale`,`Blob`,`VerifiedBuild`) VALUES
(3776013982,1420304,'enUS',CONCAT('',CHAR(0),'Magically reforge an armor or weapon, destroying it and creating it anew, allowing it to refresh its magical properties.',CHAR(0),'',CHAR(0)),0);

DELETE FROM `hotfix_data` WHERE `Id` = 910011235;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910011235,910011235,3776013982,1420304,1,0);
