-- Metro: Book of Knowledge, no animation when a resistance item is used. FOR THE HOTFIXES DATABASE (forever_hotfixes).
-- Spells 1422004-1422008 (Fire, Frost, Nature, Shadow, Arcane Resistance) had visual 196, copied from the Scroll of Protection.
-- Visual 0 = none, as 1003 spells of the client have. The Scroll of Protection itself (1422003) keeps its animation.
-- New hotfix_data rows (910049200-910049204) so a client that cached the old visual fetches the new one.
-- Table hash: SpellXSpellVisual 666345498. Safe to run again.

UPDATE `spell_x_spell_visual` SET `SpellVisualID` = 0 WHERE `ID` BETWEEN 994200 AND 994204;

DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910049200 AND 910049204;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910049200,910049200,666345498,994200,1,0),
(910049201,910049201,666345498,994201,1,0),
(910049202,910049202,666345498,994202,1,0),
(910049203,910049203,666345498,994203,1,0),
(910049204,910049204,666345498,994204,1,0);
