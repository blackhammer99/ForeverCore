-- Metro: tooltip typos in the creature-type effects. FOR THE HOTFIXES DATABASE (forever_hotfixes).
-- Spell.db2 has no server store, so the text goes to the client through hotfix_blob, as in 2026_11_27_93_hotfixes_metro_divine_storm_tooltip.sql:
-- blob = NameSubtext, NUL, Description, NUL, AuraDescription, NUL (enUS only). Spell.db2 table hash 3776013982. Only the Description changes:
--   1294339 Farraki Enforcement (The Chief's Enforcer): "stun for$1294340d" gets its space.
--   21951   Fist of Stone (weapon): "Restore $s2 times ... Earth Elementals, Golems, or Titan-forged enermy". The spell has no second
--           effect, so $s2 showed 0; it now reads the factor from the equip version ($1294794s1 = 3), with the wording fixed.
--   1300240 Cloud of Chained Essence: "Inflicts$s1" and "Deaks".
--   1307288 Soulrip: a line break in the middle of the sentence.
--   1294794 Fist of Stone (equip), 1307315 Soulrip (staff): a stray line break at the end.
-- hotfix_data 910043500-910043505. Safe to run again.

DELETE FROM `hotfix_blob` WHERE `TableHash` = 3776013982 AND `RecordId` IN (21951,1294339,1294794,1300240,1307288,1307315) AND `locale` = 'enUS';
INSERT INTO `hotfix_blob` (`TableHash`,`RecordId`,`locale`,`Blob`,`VerifiedBuild`) VALUES
(3776013982,21951,'enUS',CONCAT('',CHAR(0),'Restores $s1 mana. Restores $1294794s1 times as much if attacking an Earth Elemental, Golem, or Titan-forged enemy.',CHAR(0),'',CHAR(0)),0),
(3776013982,1294339,'enUS',CONCAT('',CHAR(0),'Deal $s1 Physical damage and stun for $1294340d. Trolls take $s2 times as much damage and stun duration.',CHAR(0),'',CHAR(0)),0),
(3776013982,1294794,'enUS',CONCAT('',CHAR(0),'Chance on hit to restore $21951s1 mana. Restores $s1 times as much if attacking an Earth Elemental, Golem, or Titan-forged enemy.',CHAR(0),'',CHAR(0)),0),
(3776013982,1300240,'enUS',CONCAT('',CHAR(0),'Inflicts $s1 Nature damage per $t1 sec. Deals $s2 times as much damage to Trolls.',CHAR(0),'Taking $w1 Nature damage per $t1 sec.',CHAR(0)),0),
(3776013982,1307288,'enUS',CONCAT('',CHAR(0),'Deal $s1 Shadow damage to the target and drain $s3 Mana. Deals $s2 times as much damage to Undead.',CHAR(0),'',CHAR(0)),0),
(3776013982,1307315,'enUS',CONCAT('',CHAR(0),'Chance on harmful spell cast to deal $1307288s1 Shadow damage to the target and drain $1307288s3 Mana. Deals $1307288s2 times as much damage to Undead.',CHAR(0),'',CHAR(0)),0);

DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910043500 AND 910043505;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910043500,910043500,3776013982,21951,1,0),
(910043501,910043501,3776013982,1294339,1,0),
(910043502,910043502,3776013982,1294794,1,0),
(910043503,910043503,3776013982,1300240,1,0),
(910043504,910043504,3776013982,1307288,1,0),
(910043505,910043505,3776013982,1307315,1,0);
