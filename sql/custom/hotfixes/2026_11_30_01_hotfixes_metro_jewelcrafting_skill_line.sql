-- Metro: Jewelcrafting step 1, rename the client's prototype profession. FOR THE HOTFIXES DATABASE (forever_hotfixes).
-- The Forever client ships Blizzard's unfinished Jewelcrafting as "Test Profession [DNT]":
--   SkillLine 2933 (parent, category 11 profession) and 2934 (child, parent 2933, tier 4), like Blacksmithing 164 / 2938.
--   TradeSkillCategory 2399 "Jewelcrafting (PROTOTYPE)" with Reagents, Necks, Rings, Crowns, Cuffs, Trinkets and
--   Red/Orange/Yellow/Green/Blue/Purple/Meta Gems (2536-2548). Confirmed in game 2026-11-30: .learn 1240337 opens the window.
-- This file only renames it and gives the skill line the gem icon the profession spell already uses (134071, INV_Misc_Gem_01,
-- seen in game on spell 1240337). Every other column is copied from the client's SkillLine.db2 row.
--   SkillLine 2933 and 2934: name "Jewelcrafting", icon 134400 (question mark) -> 134071.
--   SpellName 1240337, 1240365, 1240366, 1240367, 1240368: "Test Profession" -> "Jewelcrafting" (spellbook names).
-- Not changed here: the "Jewelcrafting (PROTOTYPE)" category header (TradeSkillCategory is not loaded by the core, so it
-- can't go through these tables), and the "Smelt Copper (Test)" recipe 1240345 (simply never teach it).
-- Table hashes from the client files: SkillLine 3040725462, SpellName 1187407512. hotfix_data 910006001-910006007. Safe to run again.

DELETE FROM `skill_line` WHERE `ID` IN (2933, 2934);
INSERT INTO `skill_line` (`DisplayName`,`AlternateVerb`,`Description`,`HordeDisplayName`,`OverrideSourceInfoDisplayName`,`ID`,`CategoryID`,`SpellIconFileID`,`CanLink`,`ParentSkillLineID`,`ParentTierIndex`,`Flags`,`SpellBookSpellID`,`ExpansionNameSharedStringID`,`HordeExpansionNameSharedStringID`,`VerifiedBuild`) VALUES
('Jewelcrafting','','Higher jewelcrafting skill allows you to learn higher level jewelcrafting designs.  Jewelcrafting designs can be found on trainers around the world as well as from quests and monsters.','','',2933,11,134071,1,0,0,4224,0,0,0,0),
('Jewelcrafting','','Higher jewelcrafting skill allows you to learn higher level jewelcrafting designs. Jewelcrafting designs can be found on trainers around the world as well as from quests and monsters.','','',2934,11,134071,0,2933,4,0,0,1159,0,0);

DELETE FROM `spell_name` WHERE `ID` IN (1240337, 1240365, 1240366, 1240367, 1240368);
INSERT INTO `spell_name` (`ID`,`Name`,`VerifiedBuild`) VALUES
(1240337,'Jewelcrafting',0),
(1240365,'Jewelcrafting',0),
(1240366,'Jewelcrafting',0),
(1240367,'Jewelcrafting',0),
(1240368,'Jewelcrafting',0);

DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910006001 AND 910006007;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910006001,910006001,3040725462,2933,1,0),
(910006002,910006002,3040725462,2934,1,0),
(910006003,910006003,1187407512,1240337,1,0),
(910006004,910006004,1187407512,1240365,1,0),
(910006005,910006005,1187407512,1240366,1,0),
(910006006,910006006,1187407512,1240367,1,0),
(910006007,910006007,1187407512,1240368,1,0);
