-- Metro: Ancient Charms and the biome bonuses. FOR THE WORLD DATABASE (forever_world).
-- Needs 2026_12_13_94_hotfixes_metro_ancient_charms.sql. Read by mod-jewelcrafting (AncientCharms.cpp) at server start.
--   metro_ancient_charm / metro_ancient_charm_source: which charm each original item gives when scrapped.
--   metro_biome: the biomes. Client area groups where the client has one (old raids included), the Wowhead biome guide for
--     Cavernous and Stronghold or City (metro_biome_area; an instance and an outdoor area of the same name are both listed),
--     Volcanic = client group 9203. Water = in or on water. New areas (Hyjal Summit, Barrow Deeps) go in as rows of
--     metro_biome_area when an official source lists them.
--   metro_biome_spell_bonus: the bonuses the client only names in tooltips. kind 1 = x value, 2 = amount of effect `value`,
--     3 = + amount of effect `value`, 4 = duration x value, 5 = also cast spell `value`. They work on the original items too.
-- Safe to run again.

USE forever_world;

CREATE TABLE IF NOT EXISTS `metro_ancient_charm` (
  `charm_item` int unsigned NOT NULL,
  `spell_id` int unsigned NOT NULL,
  `name` varchar(100) NOT NULL DEFAULT '',
  PRIMARY KEY (`charm_item`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `metro_ancient_charm_source` (
  `item_id` int unsigned NOT NULL,
  `charm_item` int unsigned NOT NULL,
  PRIMARY KEY (`item_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `metro_biome` (
  `biome_id` tinyint unsigned NOT NULL,
  `name` varchar(64) NOT NULL DEFAULT '',
  `area_group` int unsigned NOT NULL DEFAULT 0,
  `water` tinyint unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`biome_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `metro_biome_area` (
  `biome_id` tinyint unsigned NOT NULL,
  `area_id` int unsigned NOT NULL,
  PRIMARY KEY (`biome_id`,`area_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `metro_biome_spell_bonus` (
  `spell_id` int unsigned NOT NULL,
  `biome_id` tinyint unsigned NOT NULL,
  `effect_index` tinyint unsigned NOT NULL DEFAULT 0,
  `kind` tinyint unsigned NOT NULL,
  `value` float NOT NULL DEFAULT 0,
  `out_of_combat` tinyint unsigned NOT NULL DEFAULT 0,
  `comment` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`spell_id`,`biome_id`,`effect_index`,`kind`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

DELETE FROM `metro_ancient_charm`;
INSERT INTO `metro_ancient_charm` (`charm_item`,`spell_id`,`name`) VALUES
(997701,1249110,'Ancient Charm of Chthonic Power'),
(997702,1320579,'Ancient Charm of Desert Winds'),
(997703,1295271,'Ancient Charm of the Everlook Delivery Bot'),
(997704,23595,'Ancient Charm of the Luffa'),
(997705,1302833,'Ancient Charm of the Mirage Mirror'),
(997706,1249113,'Ancient Charm of Molten Fury'),
(997707,1287571,'Ancient Charm of Monkey Business'),
(997708,1302874,'Ancient Charm of the Mysticbloom Seed'),
(997709,24865,'Ancient Charm of the Sanctified Orb'),
(997710,15604,'Ancient Charm of Second Wind'),
(997711,1421501,'Ancient Charm of the Wastewanderer'),
(997712,1298497,'Ancient Charm of Restore Essence'),
(997713,6298,'Ancient Charm of the Moonstalker');

DELETE FROM `metro_ancient_charm_source`;
INSERT INTO `metro_ancient_charm_source` (`item_id`,`charm_item`) VALUES
(249469,997701),
(286556,997702),
(274760,997703),
(19141,997704),
(277844,997705),
(249470,997706),
(270226,997707),
(277910,997708),
(20512,997709),
(11819,997710),
(277950,997711),
(13544,997712),
(5387,997713);

DELETE FROM `metro_biome`;
INSERT INTO `metro_biome` (`biome_id`,`name`,`area_group`,`water`) VALUES
(1,'Snowy',9164,0),
(2,'Desert',9097,0),
(3,'Forest and Grassland',9161,0),
(4,'Marsh and Swamp',9162,0),
(5,'Wasteland',9163,0),
(6,'Mountainous',9165,0),
(7,'Haunted',9202,0),
(8,'Volcanic',9203,0),
(9,'Cavernous or Underground',0,0),
(10,'Stronghold or City',0,0),
(11,'Water',0,1);

DELETE FROM `metro_biome_area`;
INSERT INTO `metro_biome_area` (`biome_id`,`area_id`) VALUES
(9,133),
(9,717),
(9,718),
(9,721),
(9,1216),
(9,1337),
(9,1497),
(9,1517),
(9,1537),
(9,1581),
(9,1583),
(9,1584),
(9,2100),
(9,2159),
(9,2437),
(9,2677),
(9,2717),
(9,16554),
(9,16620),
(9,16919),
(9,17803),
(9,17804),
(10,19),
(10,25),
(10,35),
(10,133),
(10,153),
(10,209),
(10,236),
(10,254),
(10,279),
(10,491),
(10,717),
(10,719),
(10,721),
(10,722),
(10,796),
(10,976),
(10,978),
(10,1176),
(10,1216),
(10,1316),
(10,1337),
(10,1445),
(10,1477),
(10,1497),
(10,1517),
(10,1519),
(10,1537),
(10,1581),
(10,1583),
(10,1584),
(10,1637),
(10,1638),
(10,1657),
(10,1717),
(10,1977),
(10,2017),
(10,2057),
(10,2255),
(10,2279),
(10,2557),
(10,2577),
(10,2677),
(10,2797),
(10,3277),
(10,3428),
(10,3429),
(10,3454),
(10,3456),
(10,3478),
(10,16076),
(10,16129),
(10,16394),
(10,16509),
(10,16513),
(10,16544),
(10,16550),
(10,16554),
(10,16558),
(10,16560),
(10,16603),
(10,16611),
(10,16620),
(10,16638),
(10,16842),
(10,16919),
(10,17780),
(10,17803),
(10,17804);

DELETE FROM `metro_biome_spell_bonus`;
INSERT INTO `metro_biome_spell_bonus` (`spell_id`,`biome_id`,`effect_index`,`kind`,`value`,`out_of_combat`,`comment`) VALUES
(1249110,1,0,1,2,0,'Chthonic Power: doubled in Snowy areas'),
(1320579,2,0,2,1,0,'Desert Winds: slow becomes effect 1 (80%) in Desert areas'),
(1302833,2,0,3,1,1,'Mirage Mirror: + effect 1 speed (25%) out of combat in Desert areas'),
(1249113,8,0,1,2,0,'Molten Fury: attack power doubled in Volcanic areas'),
(1249113,8,1,1,2,0,'Molten Fury: ranged attack power doubled in Volcanic areas'),
(1287571,3,0,1,2,0,'Monkey Business: effect doubled in Forest and Grassland'),
(1287571,3,0,4,2,0,'Monkey Business: duration doubled in Forest and Grassland'),
(24865,5,0,1,2,0,'Sanctified Orb: mana doubled in Wasteland'),
(24865,7,0,1,2,0,'Sanctified Orb: mana doubled in Haunted areas'),
(15604,6,0,1,2,0,'Second Wind: mana doubled in Mountainous areas'),
(1324685,4,0,1,2,0,'Unearthed Barrier: block damage doubled in swamps'),
(1306933,1,0,5,1306934,0,'Yjn''raathma: also deals its Fire damage (1306934) in Snowy areas');

DELETE FROM `spell_script_names` WHERE `ScriptName` IN ('spell_metro_biome_bonus','spell_metro_luffa','spell_metro_everlook_delivery_bot','spell_metro_restore_essence');
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(15604,'spell_metro_biome_bonus'),
(24865,'spell_metro_biome_bonus'),
(1249110,'spell_metro_biome_bonus'),
(1249113,'spell_metro_biome_bonus'),
(1287571,'spell_metro_biome_bonus'),
(1302833,'spell_metro_biome_bonus'),
(1306933,'spell_metro_biome_bonus'),
(1320579,'spell_metro_biome_bonus'),
(1324685,'spell_metro_biome_bonus'),
(23595,'spell_metro_luffa'),
(1295271,'spell_metro_everlook_delivery_bot'),
(1298497,'spell_metro_restore_essence');

-- Check: 13 charms, 13 source items, 11 biomes, 90 hand-listed areas, 12 bonus rows, 12 script rows
SELECT (SELECT COUNT(*) FROM `metro_ancient_charm`) AS charms, (SELECT COUNT(*) FROM `metro_ancient_charm_source`) AS sources,
       (SELECT COUNT(*) FROM `metro_biome`) AS biomes, (SELECT COUNT(*) FROM `metro_biome_area`) AS hand_areas,
       (SELECT COUNT(*) FROM `metro_biome_spell_bonus`) AS bonuses,
       (SELECT COUNT(*) FROM `spell_script_names` WHERE `ScriptName` LIKE 'spell_metro_%') AS scripts;
