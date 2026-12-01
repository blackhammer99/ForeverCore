-- Metro: Jewelcrafting stat gems tier 2 at the trainer. FOR THE WORLD DATABASE (forever_world).
-- Needs 2026_11_30_11_hotfixes_metro_jc_gems_tier2.sql. Trainer 990001 (Kizzle Brightcut):
--   Lesser Moonstone cuts (4)   5 silver, Jewelcrafting 75
--   Moss Agate cuts (4)         6 silver, Jewelcrafting 90
--   Iridescent Pearl cuts (7)   8 silver, Jewelcrafting 120
-- Safe to run again.
DELETE FROM `trainer_spell` WHERE `TrainerId` = 990001 AND `SpellId` IN (1420232, 1420233, 1420234, 1420235, 1420236, 1420237, 1420238, 1420239, 1420240, 1420241, 1420242, 1420243, 1420244, 1420245, 1420246);
INSERT INTO `trainer_spell` (`TrainerId`,`SpellId`,`MoneyCost`,`ReqSkillLine`,`ReqSkillRank`,`ReqAbility1`,`ReqAbility2`,`ReqAbility3`,`ReqLevel`,`VerifiedBuild`) VALUES
(990001,1420232,500,2933,75,0,0,0,0,0),
(990001,1420233,500,2933,75,0,0,0,0,0),
(990001,1420234,500,2933,75,0,0,0,0,0),
(990001,1420235,500,2933,75,0,0,0,0,0),
(990001,1420236,600,2933,90,0,0,0,0,0),
(990001,1420237,600,2933,90,0,0,0,0,0),
(990001,1420238,600,2933,90,0,0,0,0,0),
(990001,1420239,600,2933,90,0,0,0,0,0),
(990001,1420240,800,2933,120,0,0,0,0,0),
(990001,1420241,800,2933,120,0,0,0,0,0),
(990001,1420242,800,2933,120,0,0,0,0,0),
(990001,1420243,800,2933,120,0,0,0,0,0),
(990001,1420244,800,2933,120,0,0,0,0,0),
(990001,1420245,800,2933,120,0,0,0,0,0),
(990001,1420246,800,2933,120,0,0,0,0,0);
