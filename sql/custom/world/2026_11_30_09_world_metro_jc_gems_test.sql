-- Metro: first Jewelcrafting stat gem recipes at the Jewelcrafting trainer. FOR THE WORLD DATABASE (forever_world).
-- Needs 2026_11_30_09_hotfixes_metro_jc_gems_test.sql. Trainer 990001 (Kizzle Brightcut):
--   1420209 Sturdy Malachite   1 silver, Jewelcrafting 1
--   1420210 Keen Tigerseye     2 silver, Jewelcrafting 30
-- Safe to run again.

DELETE FROM `trainer_spell` WHERE `TrainerId` = 990001 AND `SpellId` IN (1420209, 1420210);
INSERT INTO `trainer_spell` (`TrainerId`,`SpellId`,`MoneyCost`,`ReqSkillLine`,`ReqSkillRank`,`ReqAbility1`,`ReqAbility2`,`ReqAbility3`,`ReqLevel`,`VerifiedBuild`) VALUES
(990001,1420209,100,2933,1,0,0,0,0,0),
(990001,1420210,200,2933,30,0,0,0,0,0);
