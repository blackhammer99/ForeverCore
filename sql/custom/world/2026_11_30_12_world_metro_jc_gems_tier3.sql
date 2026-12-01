-- Metro: Jewelcrafting stat gems tier 3 at the trainer. FOR THE WORLD DATABASE (forever_world).
-- Needs 2026_11_30_12_hotfixes_metro_jc_gems_tier3.sql. Trainer 990001 (Kizzle Brightcut):
--   Citrine cuts (4)                  10 silver, Jewelcrafting 150
--   Jade cuts (4)                     12 silver, Jewelcrafting 165
--   Polished Iridescent Bead          15 silver, Jewelcrafting 180
-- Safe to run again.
DELETE FROM `trainer_spell` WHERE `TrainerId` = 990001 AND `SpellId` IN (1420250, 1420251, 1420252, 1420253, 1420254, 1420255, 1420256, 1420257, 1420258);
INSERT INTO `trainer_spell` (`TrainerId`,`SpellId`,`MoneyCost`,`ReqSkillLine`,`ReqSkillRank`,`ReqAbility1`,`ReqAbility2`,`ReqAbility3`,`ReqLevel`,`VerifiedBuild`) VALUES
(990001,1420250,1000,2933,150,0,0,0,0,0),
(990001,1420251,1000,2933,150,0,0,0,0,0),
(990001,1420252,1000,2933,150,0,0,0,0,0),
(990001,1420253,1000,2933,150,0,0,0,0,0),
(990001,1420254,1200,2933,165,0,0,0,0,0),
(990001,1420255,1200,2933,165,0,0,0,0,0),
(990001,1420256,1200,2933,165,0,0,0,0,0),
(990001,1420257,1200,2933,165,0,0,0,0,0),
(990001,1420258,1500,2933,180,0,0,0,0,0);
