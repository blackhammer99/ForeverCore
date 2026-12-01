-- Metro: Jewelcrafting stat gems tier 4 at the trainer. FOR THE WORLD DATABASE (forever_world).
-- Needs 2026_11_30_13_hotfixes_metro_jc_gems_tier4.sql. Trainer 990001 (Kizzle Brightcut):
--   Star Ruby cuts (4)      20 silver, Jewelcrafting 225
--   Aquamarine cuts (3)     25 silver, Jewelcrafting 235
--   Black Pearl cuts (3)    30 silver, Jewelcrafting 245
--   Molten Heart            40 silver, Jewelcrafting 260
-- Safe to run again.
DELETE FROM `trainer_spell` WHERE `TrainerId` = 990001 AND `SpellId` IN (1420265, 1420266, 1420267, 1420268, 1420269, 1420270, 1420271, 1420272, 1420273, 1420274, 1420275);
INSERT INTO `trainer_spell` (`TrainerId`,`SpellId`,`MoneyCost`,`ReqSkillLine`,`ReqSkillRank`,`ReqAbility1`,`ReqAbility2`,`ReqAbility3`,`ReqLevel`,`VerifiedBuild`) VALUES
(990001,1420265,2000,2933,225,0,0,0,0,0),
(990001,1420266,2000,2933,225,0,0,0,0,0),
(990001,1420267,2000,2933,225,0,0,0,0,0),
(990001,1420268,2000,2933,225,0,0,0,0,0),
(990001,1420269,2500,2933,235,0,0,0,0,0),
(990001,1420270,2500,2933,235,0,0,0,0,0),
(990001,1420271,2500,2933,235,0,0,0,0,0),
(990001,1420272,3000,2933,245,0,0,0,0,0),
(990001,1420273,3000,2933,245,0,0,0,0,0),
(990001,1420274,3000,2933,245,0,0,0,0,0),
(990001,1420275,4000,2933,260,0,0,0,0,0);
