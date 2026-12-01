-- Metro: Versatility is reworked as "Damage Reduction" (Player.cpp: 10 points = 1% less damage taken, no damage or healing bonus, no cap).
-- FOR THE HOTFIXES DATABASE (forever_hotfixes). Renames the stat on item tooltips: "+50 Versatility" -> "+50 Damage Reduction".
-- The tooltip label is the client's GlobalStrings.db2 row 24774 (BaseTag ITEM_MOD_VERSATILITY, TagText "Versatility", Flags 2; read from
-- dbc\enUS). The server doesn't load GlobalStrings, so the row goes to the client as a raw hotfix_blob (table hash 3205218938), the way
-- 2026_11_30_08 sends Spell.db2 rows. Blob = BaseTag, NUL, TagText, NUL, Flags (one byte).
-- UNTESTED: the client may read GlobalStrings only at startup, so log out to the character screen (or restart the client) before checking.
-- hotfix_data 910007034. Safe to run again.

DELETE FROM `hotfix_blob` WHERE `TableHash` = 3205218938 AND `RecordId` = 24774 AND `locale` = 'enUS';
INSERT INTO `hotfix_blob` (`TableHash`,`RecordId`,`locale`,`Blob`,`VerifiedBuild`) VALUES
(3205218938,24774,'enUS',CONCAT('ITEM_MOD_VERSATILITY',CHAR(0),'Damage Reduction',CHAR(0),CHAR(2)),0);

DELETE FROM `hotfix_data` WHERE `Id` = 910007034;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910007034,910007034,3205218938,24774,1,0);
