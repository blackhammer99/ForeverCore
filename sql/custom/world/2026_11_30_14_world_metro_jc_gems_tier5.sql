-- Metro: Jewelcrafting stat gems tier 5 at the trainer. FOR THE WORLD DATABASE (forever_world).
-- Needs 2026_11_30_14_hotfixes_metro_jc_gems_tier5.sql. Trainer 990001 (Kizzle Brightcut):
--   Large Opal cuts (4)                   50 silver, Jewelcrafting 275
--   Huge Emerald cuts (4)                 60 silver, Jewelcrafting 280
--   Blue Sapphire (3), Golden Pearl (2)   70 silver, Jewelcrafting 285
--   Azerothian Diamond cuts (2)           1 gold, Jewelcrafting 290
--   Arcane Lens, Soulbound Shard          1 gold, Jewelcrafting 295
-- Safe to run again.
DELETE FROM `trainer_spell` WHERE `TrainerId` = 990001 AND `SpellId` IN (1420287, 1420288, 1420289, 1420290, 1420291, 1420292, 1420293, 1420294, 1420295, 1420296, 1420297, 1420298, 1420299, 1420300, 1420301, 1420302, 1420303);
INSERT INTO `trainer_spell` (`TrainerId`,`SpellId`,`MoneyCost`,`ReqSkillLine`,`ReqSkillRank`,`ReqAbility1`,`ReqAbility2`,`ReqAbility3`,`ReqLevel`,`VerifiedBuild`) VALUES
(990001,1420287,5000,2933,275,0,0,0,0,0),
(990001,1420288,5000,2933,275,0,0,0,0,0),
(990001,1420289,5000,2933,275,0,0,0,0,0),
(990001,1420290,5000,2933,275,0,0,0,0,0),
(990001,1420291,6000,2933,280,0,0,0,0,0),
(990001,1420292,6000,2933,280,0,0,0,0,0),
(990001,1420293,6000,2933,280,0,0,0,0,0),
(990001,1420294,6000,2933,280,0,0,0,0,0),
(990001,1420295,7000,2933,285,0,0,0,0,0),
(990001,1420296,7000,2933,285,0,0,0,0,0),
(990001,1420297,7000,2933,285,0,0,0,0,0),
(990001,1420298,10000,2933,290,0,0,0,0,0),
(990001,1420299,10000,2933,290,0,0,0,0,0),
(990001,1420300,7000,2933,285,0,0,0,0,0),
(990001,1420301,7000,2933,285,0,0,0,0,0),
(990001,1420302,10000,2933,295,0,0,0,0,0),
(990001,1420303,10000,2933,295,0,0,0,0,0);
