-- Metro: Ancient Orb of Arcana takes 10 seconds to use. FOR THE HOTFIXES DATABASE (forever_hotfixes).
--   New SpellCastTimes row 60990: 10000 ms (Base and Minimum). Not 990001: SpellMisc.CastingTimeIndex is an unsigned 16-bit
--   field (DB2LoadInfo.h), so the index must be 65535 or lower. The client's own rows are far below this (hotfixed row 662 is
--   one of them), so 60990 is clear of them.
--   The use spell 1420304 points at it (was cast time index 14, as the Magnificent Jeweler's Setting). The recipe 1420305 keeps
--   its own cast. Moving or taking damage still interrupts the cast (interrupt flags 15).
-- Table hashes: SpellCastTimes 4256848486 (read from this database's hotfix_data), SpellMisc 3322146344.
-- hotfix_data 910011231-910011232. Safe to run again.

DELETE FROM `spell_cast_times` WHERE `ID` = 60990;
INSERT INTO `spell_cast_times` (`ID`,`Base`,`Minimum`,`VerifiedBuild`) VALUES
(60990,10000,10000,0);

UPDATE `spell_misc` SET `CastingTimeIndex` = 60990 WHERE `ID` = 1420304;

DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910011231 AND 910011232;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910011231,910011231,4256848486,60990,1,0),
(910011232,910011232,3322146344,1420304,1,0);
