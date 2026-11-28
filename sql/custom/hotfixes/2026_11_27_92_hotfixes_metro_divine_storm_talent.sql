-- Metro: Divine Storm (SoD spell 407778) as a 1-rank Retribution talent, directly below Turn Evil.
-- Paladin talents are trait tree 1100. Turn Evil is node 113629 at PosX 9080 / PosY 4530; the new node goes one row down at
-- PosX 9080 / PosY 5130, the same row as Champion of the Light (node 110882), and copies that node's groups:
--   11554 = the row group (TraitCond 43434: 25 points spent in group 12755 before the row unlocks)
--   11559 = the Retribution group (counts toward the points-spent checks for the rows below)
-- No arrow from Turn Evil (no trait_edge row), so only the 25-point row requirement applies.
-- Only the weapon-damage effect of 407778 is used; its two dummy effects (the SoD party heal) have no script and do nothing.
-- New rows use ID 990001 (990001-990002 for the group links); hotfix_data rows 910001001-910001006 send them to the client.
-- Safe to run again.

DELETE FROM `trait_definition` WHERE `ID` = 990001;
INSERT INTO `trait_definition` (`ID`,`OverrideName`,`OverrideSubtext`,`OverrideDescription`,`SpellID`,`OverrideIcon`,`OverridesSpellID`,`VisibleSpellID`,`VerifiedBuild`) VALUES
(990001,'','','',407778,0,0,0,0);

DELETE FROM `trait_node_entry` WHERE `ID` = 990001;
INSERT INTO `trait_node_entry` (`ID`,`TraitDefinitionID`,`MaxRanks`,`NodeEntryType`,`TraitSubTreeID`,`VerifiedBuild`) VALUES
(990001,990001,1,1,0,0);

DELETE FROM `trait_node` WHERE `ID` = 990001;
INSERT INTO `trait_node` (`ID`,`TraitTreeID`,`PosX`,`PosY`,`Type`,`Flags`,`TraitSubTreeID`,`VerifiedBuild`) VALUES
(990001,1100,9080,5130,0,0,0,0);

DELETE FROM `trait_node_x_trait_node_entry` WHERE `ID` = 990001;
INSERT INTO `trait_node_x_trait_node_entry` (`ID`,`TraitNodeID`,`TraitNodeEntryID`,`Index`,`VerifiedBuild`) VALUES
(990001,990001,990001,100,0);

DELETE FROM `trait_node_group_x_trait_node` WHERE `ID` IN (990001,990002);
INSERT INTO `trait_node_group_x_trait_node` (`ID`,`TraitNodeGroupID`,`TraitNodeID`,`Index`,`VerifiedBuild`) VALUES
(990001,11554,990001,3,0),
(990002,11559,990001,20,0);

-- hotfix_data: table hashes from the client files
-- TraitDefinition.db2 = 2995956864, TraitNodeEntry.db2 = 2196297174, TraitNode.db2 = 3779276131,
-- TraitNodeXTraitNodeEntry.db2 = 2755108430, TraitNodeGroupXTraitNode.db2 = 447132635
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910001001 AND 910001006;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910001001,910001001,2995956864,990001,1,0),
(910001002,910001002,2196297174,990001,1,0),
(910001003,910001003,3779276131,990001,1,0),
(910001004,910001004,2755108430,990001,1,0),
(910001005,910001005,447132635,990001,1,0),
(910001006,910001006,447132635,990002,1,0);
