-- Metro: Ancient Orbs, the area gems (Jewelcrafting). FOR THE WORLD DATABASE (forever_world).
-- Needs 2026_12_12_93_hotfixes_metro_ancient_orbs.sql. Read by mod-jewelcrafting (AncientOrbs.cpp) at server start.
--   metro_jc_ancient_orb         one row per orb: the orb (gem item), its design (pattern item), the recipe it teaches and the two
--                                spells the orbs apply (always / only in the area list; 0 = none). Strength = orb count x the spell's value.
--   metro_jc_ancient_orb_source  every item that carries the effect: scrapping it gives the orb's design once (not while known or
--                                while a design is in the bags).
--   1421099 Ancient Orb Resonance: passive 1 sec check on every player that keeps the orb effects in step with gear and area.
-- Safe to run again.

USE forever_world;

CREATE TABLE IF NOT EXISTS `metro_jc_ancient_orb` (
  `effect_id` int unsigned NOT NULL,
  `name` varchar(100) NOT NULL DEFAULT '',
  `gem_item` int unsigned NOT NULL,
  `pattern_item` int unsigned NOT NULL,
  `recipe_spell` int unsigned NOT NULL,
  `always_spell` int unsigned NOT NULL DEFAULT 0,
  `area_spell` int unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`effect_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `metro_jc_ancient_orb_source` (
  `item_id` int unsigned NOT NULL,
  `effect_id` int unsigned NOT NULL,
  PRIMARY KEY (`item_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

DELETE FROM `metro_jc_ancient_orb`;
INSERT INTO `metro_jc_ancient_orb` (`effect_id`,`name`,`gem_item`,`pattern_item`,`recipe_spell`,`always_spell`,`area_spell`) VALUES
(1,'Ancient Orb of Authority',997501,997601,1421001,1421101,1421201),
(2,'Ancient Orb of Battle Hardened',997502,997602,1421002,0,1421202),
(3,'Ancient Orb of Arena Grand Master',997503,997603,1421003,0,1421203),
(4,'Ancient Orb of Stolen Power',997504,997604,1421004,1421104,1421204),
(5,'Ancient Orb of Staff of Westfall',997505,997605,1421005,0,1421205),
(6,'Ancient Orb of Lord of Shadowfang Keep',997506,997606,1421006,0,1421206),
(7,'Ancient Orb of Nightskulker',997507,997607,1421007,0,1421207),
(8,'Ancient Orb of Agamaggan''s Clutch',997508,997608,1421008,0,1421208),
(9,'Ancient Orb of the Desert Rose',997509,997609,1421009,0,1421209),
(10,'Ancient Orb of Briarwood Reed',997510,997610,1421010,1421110,1421210),
(11,'Ancient Orb of Grovewalker',997511,997611,1421011,0,1421211),
(12,'Ancient Orb of Fallen Grove Walker',997512,997612,1421012,0,1421212),
(13,'Ancient Orb of Sporebloom',997513,997613,1421013,0,1421213),
(14,'Ancient Orb of Living Granite',997514,997614,1421014,0,1421214),
(15,'Ancient Orb of Fang of the Forlorn',997515,997615,1421015,0,1421215),
(16,'Ancient Orb of Froststrider',997516,997616,1421016,0,1421216),
(17,'Ancient Orb of Loop of Lingering Echoes',997517,997617,1421017,1421117,1421217),
(18,'Ancient Orb of Phantomspeaker Mask',997518,997618,1421018,0,1421218),
(19,'Ancient Orb of Foreststalker',997519,997619,1421019,0,1421219),
(20,'Ancient Orb of Snowrunners',997520,997620,1421020,1421120,1421220),
(21,'Ancient Orb of Bitter Cold',997521,997621,1421021,1421121,1421221),
(22,'Ancient Orb of Wisdom of Ursol',997522,997622,1421022,0,1421222),
(23,'Ancient Orb of Pauldrons of Shattered Summits',997523,997623,1421023,0,1421223),
(24,'Ancient Orb of Talusguard',997524,997624,1421024,1421124,1421224),
(25,'Ancient Orb of Forsaken Weapons',997525,997625,1421025,0,1421225),
(26,'Ancient Orb of Krol''dok Speed',997526,997626,1421026,0,1421226),
(27,'Ancient Orb of Hyjal Speed',997527,997627,1421027,0,1421227),
(28,'Ancient Orb of Mount Speed',997528,997628,1421028,0,1421228),
(29,'Ancient Orb of Rune of Perfection',997529,997629,1421029,1421129,1421229),
(30,'Ancient Orb of Rune of Duty',997530,997630,1421030,1421130,1421230),
(31,'Ancient Orb of Enriched Seal',997531,997631,1421031,1421131,1421231),
(32,'Ancient Orb of Swamp Speed',997532,997632,1421032,0,1421232),
(33,'Ancient Orb of the Royal Seal: Haunted',997533,997633,1421033,0,1421233),
(34,'Ancient Orb of the Royal Seal: Forest',997534,997634,1421034,0,1421234),
(35,'Ancient Orb of the Royal Seal: Underground',997535,997635,1421035,0,1421235),
(36,'Ancient Orb of Black Horn Necklace',997536,997636,1421036,1421136,1421236);

DELETE FROM `metro_jc_ancient_orb_source`;
INSERT INTO `metro_jc_ancient_orb_source` (`item_id`,`effect_id`) VALUES
(19120,1),
(270275,1),
(211500,2),
(211856,2),
(211857,2),
(19024,3),
(18706,3),
(270225,4),
(270276,4),
(2042,5),
(6321,6),
(273820,7),
(6693,8),
(274648,9),
(12930,10),
(278211,11),
(279891,11),
(287043,11),
(278253,12),
(278250,13),
(278268,14),
(278223,15),
(278316,16),
(278433,17),
(278450,18),
(278480,19),
(278656,20),
(278611,21),
(279892,22),
(278915,23),
(278920,24),
(251534,25),
(251533,25),
(279851,26),
(279929,26),
(279861,26),
(279862,26),
(281598,27),
(284266,28),
(21566,29),
(21565,29),
(21568,30),
(272062,30),
(271904,30),
(21567,30),
(271906,30),
(272060,30),
(271905,31),
(272059,31),
(272061,31),
(271903,31),
(285089,32),
(18472,33),
(18470,34),
(18469,35),
(279863,36);

DELETE FROM `spell_script_names` WHERE `spell_id` = 1421099;
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1421099,'spell_jewelcrafting_ancient_orb_resonance');
