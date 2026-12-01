-- Metro: Jewelcrafting stat gems tier 1 at the trainer. FOR THE WORLD DATABASE (forever_world).
-- Needs 2026_11_30_10_hotfixes_metro_jc_gems_tier1.sql. Trainer 990001 (Kizzle Brightcut):
--   Bold / Delicate / Brilliant Tigerseye   2 silver, Jewelcrafting 30
--   Veiled / Mystic Shadowgem               3 silver, Jewelcrafting 40
--   Lustrous / Glinting Bead                4 silver, Jewelcrafting 50
-- Safe to run again.
DELETE FROM `trainer_spell` WHERE `TrainerId` = 990001 AND `SpellId` IN (1420216, 1420217, 1420218, 1420219, 1420220, 1420221, 1420222);
INSERT INTO `trainer_spell` (`TrainerId`,`SpellId`,`MoneyCost`,`ReqSkillLine`,`ReqSkillRank`,`ReqAbility1`,`ReqAbility2`,`ReqAbility3`,`ReqLevel`,`VerifiedBuild`) VALUES
(990001,1420216,200,2933,30,0,0,0,0,0),
(990001,1420217,200,2933,30,0,0,0,0,0),
(990001,1420218,200,2933,30,0,0,0,0,0),
(990001,1420219,300,2933,40,0,0,0,0,0),
(990001,1420220,300,2933,40,0,0,0,0,0),
(990001,1420221,400,2933,50,0,0,0,0,0),
(990001,1420222,400,2933,50,0,0,0,0,0);
