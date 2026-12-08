-- Metro: the Ancient Orb of Arcana recipe (spell 1420305) now takes 9 Shard of Glass (990108), was 5. FOR THE HOTFIXES DATABASE (forever_hotfixes).
-- Table hash: SpellReagents 2875640223. hotfix_data 910011233. Safe to run again.

UPDATE `spell_reagents` SET `ReagentCount1` = 9 WHERE `ID` = 1420305;

DELETE FROM `hotfix_data` WHERE `Id` = 910011233;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910011233,910011233,2875640223,1420305,1,0);
