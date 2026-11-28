-- Metro: Divine Storm 407778 tooltip without the SoD party heal (the heal has no script, so only the damage happens).
-- Old text: "An instant weapon attack that causes $s1% of weapon damage to up to ${$i-1} enemies within $a3 yards.  The Divine Storm
-- heals up to 3 party or raid members totaling $s2% of the damage caused."
-- New text reads the damage from effect 3 ($s3, the real 110% weapon damage effect) and its 8 yard radius ($a3), and has no target cap
-- (the spell has none). Spell.db2 has no server store, so the text goes to the client through hotfix_blob, the same way as
-- 2026_10_27_05_hotfixes_forever_racials_oct26.sql: blob = NameSubtext, NUL, Description, NUL, AuraDescription, NUL (enUS only).
-- Spell.db2 table hash 3776013982. hotfix_data row 910001007. The talent window shows the same spell text. Safe to run again.

DELETE FROM `hotfix_blob` WHERE `TableHash` = 3776013982 AND `RecordId` = 407778 AND `locale` = 'enUS';
INSERT INTO `hotfix_blob` (`TableHash`,`RecordId`,`locale`,`Blob`,`VerifiedBuild`) VALUES
(3776013982,407778,'enUS',CONCAT('',CHAR(0),'An instant weapon attack that causes $s3% of weapon damage to all enemies within $a3 yards.',CHAR(0),'',CHAR(0)),0);

DELETE FROM `hotfix_data` WHERE `Id` = 910001007;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910001007,910001007,3776013982,407778,1,0);
