-- Metro: put the Magnificent Jeweler's Setting recipe (spell 1420208) on the client's own Jewelcrafting recipe row. FOR THE HOTFIXES DATABASE (forever_hotfixes).
-- Tested in game 2026-11-30: the new SkillLineAbility row 990002 (2026_11_30_04) works on the server (the trainer taught the recipe,
-- character_spell has 1420208) but the client never lists it in the Jewelcrafting window, while the client's own prototype row 53851
-- ("Smelt Copper (Test)", 1240345) does show. A hotfix that only CHANGES an existing client row is the way that works here.
--   SkillLineAbility 53851: Spell 1240345 -> 1420208. Every other column as the client's row (skill line 2933, skill-ups through 2934,
--   category 2400, UniqueBit 6), except the skill-up ranks: TrivialSkillLineRankLow 25, High 75 (orange 1-24, yellow 25-49,
--   green 50-74, grey from 75), as chosen for the recipe in 2026_11_30_04. Smelt Copper (Test) is no longer a Jewelcrafting recipe.
--   SkillLineAbility 990002 is removed: the row is deleted and hotfix_data sends it as removed (Status 2), so the server does not keep
--   two rows for the same recipe (that would give two skill-up rolls per craft).
-- Table hash: SkillLineAbility 4282664694. hotfix_data 910006071-910006072 (910006045, the old row's entry, is deleted). Safe to run again.

DELETE FROM `skill_line_ability` WHERE `ID` IN (53851, 990002);
INSERT INTO `skill_line_ability` (`AbilityVerb`,`AbilityAllVerb`,`ID`,`SkillLine`,`Spell`,`MinSkillLineRank`,`ClassMask`,`SupercedesSpell`,`AcquireMethod`,`TrivialSkillLineRankHigh`,`TrivialSkillLineRankLow`,`Flags`,`NumSkillUps`,`UniqueBit`,`TradeSkillCategoryID`,`SkillupSkillLineID`,`Field_5_5_4_67090_0141`,`Field_5_5_4_67090_0142`,`RaceMask1`,`RaceMask2`,`VerifiedBuild`) VALUES
('','',53851,2933,1420208,1,0,0,0,75,25,0,1,6,2400,2934,0,0,0,0,0);

DELETE FROM `hotfix_data` WHERE `Id` IN (910006045, 910006071, 910006072);
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910006071,910006071,4282664694,53851,1,0),
(910006072,910006072,4282664694,990002,2,0);
