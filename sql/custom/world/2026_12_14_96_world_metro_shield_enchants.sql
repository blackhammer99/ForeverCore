-- Metro: shield enchants, nine more Ancient Orbs and the Stabilizer charm. FOR THE WORLD DATABASE (forever_world).
-- Needs 2026_12_14_96_hotfixes_metro_shield_enchants.sql and the tables of the 93, 94 and 95 world files. Safe to run again.

USE forever_world;

-- One item can now carry several orb effects (Skullflame Shield: Drain Life and Flamestrike).
ALTER TABLE `metro_jc_ancient_orb_source` DROP PRIMARY KEY, ADD PRIMARY KEY (`item_id`,`effect_id`);

DELETE FROM `metro_jc_ancient_orb` WHERE `effect_id` BETWEEN 40 AND 48;
INSERT INTO `metro_jc_ancient_orb` (`effect_id`,`name`,`gem_item`,`pattern_item`,`recipe_spell`,`always_spell`,`area_spell`) VALUES
(40,'Ancient Orb of Brambles',997540,997640,1421040,1421140,0),
(41,'Ancient Orb of Drain Life',997541,997641,1421041,1421141,0),
(42,'Ancient Orb of Flamestrike',997542,997642,1421042,1421142,0),
(43,'Ancient Orb of the Green Tower',997543,997643,1421043,1421143,0),
(44,'Ancient Orb of Thorns',997544,997644,1421044,1421144,0),
(45,'Ancient Orb of Silence',997545,997645,1421045,1421145,0),
(46,'Ancient Orb of the Shield Spike',997546,997646,1421046,1421146,0),
(47,'Ancient Orb of Spikes',997547,997647,1421047,1421147,0),
(48,'Ancient Orb of Talusguard',997548,997648,1421048,1421148,0);

DELETE FROM `metro_jc_ancient_orb_source` WHERE `effect_id` BETWEEN 40 AND 48;
INSERT INTO `metro_jc_ancient_orb_source` (`item_id`,`effect_id`) VALUES
(275649,40),
(1168,41),
(1168,42),
(1204,43),
(17066,44),
(22198,45),
(276742,46),
(273293,47),
(278920,48);

-- Orbs that roll a chance: the copy's amount is orb count x the item's chance (spell_metro_orb_proc_chance rolls it).
-- Block orbs: melee hits taken (0x8 swing, 0x20 ability) that are blocked (HitMask 0x40), once every 5 sec as on the items.
DELETE FROM `spell_proc` WHERE `SpellId` IN (1421141,1421142,1421145,1421146,1421147);
INSERT INTO `spell_proc` (`SpellId`,`SchoolMask`,`SpellFamilyName`,`SpellFamilyMask0`,`SpellFamilyMask1`,`SpellFamilyMask2`,`SpellFamilyMask3`,`ProcFlags`,`ProcFlags2`,`SpellTypeMask`,`SpellPhaseMask`,`HitMask`,`AttributesMask`,`DisableEffectsMask`,`ProcsPerMinute`,`Chance`,`Cooldown`,`Charges`) VALUES
(1421141,0,0,0,0,0,0,0x28,0,0,0,0,0,0,0,100,0,0),
(1421142,0,0,0,0,0,0,0x28,0,0,0,0,0,0,0,100,0,0),
(1421145,0,0,0,0,0,0,0x20000,0,0,0,0,0,0,0,100,20000,0),
(1421146,0,0,0,0,0,0,0x28,0,0,0,0x40,0,0,0,100,5000,0),
(1421147,0,0,0,0,0,0,0x28,0,0,0,0x40,0,0,0,100,5000,0);

-- Talusguard: doubled in Mountainous areas (the item and the orb). Stabilized: doubled in Strongholds and Cities.
DELETE FROM `metro_biome_spell_bonus` WHERE `spell_id` IN (1308769,1421148,1291105);
INSERT INTO `metro_biome_spell_bonus` (`spell_id`,`biome_id`,`effect_index`,`kind`,`value`,`out_of_combat`,`comment`) VALUES
(1308769,6,0,1,2,0,'Talusguard: block doubled in Mountainous areas'),
(1421148,6,0,1,2,0,'Ancient Orb of Talusguard: doubled in Mountainous areas'),
(1291105,10,0,1,2,0,'Stabilized: block doubled in Strongholds and Cities');

DELETE FROM `spell_script_names` WHERE `spell_id` IN (1308769,1421148,1291105,1421141,1421142,1421145) AND `ScriptName` IN ('spell_metro_biome_bonus','spell_metro_orb_proc_chance');
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1308769,'spell_metro_biome_bonus'),
(1421148,'spell_metro_biome_bonus'),
(1291105,'spell_metro_biome_bonus'),
(1421141,'spell_metro_orb_proc_chance'),
(1421142,'spell_metro_orb_proc_chance'),
(1421145,'spell_metro_orb_proc_chance');

-- The Stabilizer charm
DELETE FROM `metro_ancient_charm` WHERE `charm_item` = 997714;
INSERT INTO `metro_ancient_charm` (`charm_item`,`spell_id`,`name`) VALUES (997714,1291105,'Ancient Charm of the Stabilizer');
DELETE FROM `metro_ancient_charm_source` WHERE `charm_item` = 997714;
INSERT INTO `metro_ancient_charm_source` (`item_id`,`charm_item`) VALUES (272440,997714);

-- Shield enchant formulas from Scrap Gear (ShieldEnchants.cpp)
CREATE TABLE IF NOT EXISTS `metro_shield_enchant` (
  `effect_id` int unsigned NOT NULL,
  `name` varchar(100) NOT NULL DEFAULT '',
  `formula_item` int unsigned NOT NULL,
  `recipe_spell` int unsigned NOT NULL,
  `enchant_id` int unsigned NOT NULL,
  PRIMARY KEY (`effect_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `metro_shield_enchant_source` (
  `item_id` int unsigned NOT NULL,
  `effect_id` int unsigned NOT NULL,
  PRIMARY KEY (`item_id`,`effect_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

DELETE FROM `metro_shield_enchant`;
INSERT INTO `metro_shield_enchant` (`effect_id`,`name`,`formula_item`,`recipe_spell`,`enchant_id`) VALUES
(1,'Enchant Shield - Argent Dawn',997901,1421601,9801),
(2,'Enchant Shield - Crest of Retribution',997902,1421602,9802),
(3,'Enchant Shield - Scarlet Retribution',997903,1421603,9803),
(4,'Enchant Shield - Unearthed Barrier',997904,1421604,9804),
(5,'Enchant Shield - Bone Armor',997905,1421605,9805),
(6,'Enchant Shield - Lesser Electrostatic Charge',997906,1421606,9806),
(7,'Enchant Shield - Electrostatic Charge',997907,1421607,9807),
(8,'Enchant Shield - Gold-plated',997908,1421608,9808),
(9,'Enchant Shield - Maw of Min''loth',997909,1421609,9809),
(10,'Enchant Shield - Painwalker',997910,1421610,9810),
(11,'Enchant Shield - Shadow Bolt',997911,1421611,9811),
(12,'Enchant Shield - Stygian Grasp',997912,1421612,9812),
(13,'Enchant Shield - The Green Tower',997913,1421613,9813),
(14,'Enchant Shield - Uther''s Light',997914,1421614,9814);

DELETE FROM `metro_shield_enchant_source`;
INSERT INTO `metro_shield_enchant_source` (`item_id`,`effect_id`) VALUES
(13243,1),
(13375,2),
(7726,3),
(281332,3),
(286982,4),
(1979,5),
(9458,6),
(18825,7),
(18826,7),
(272591,7),
(272838,7),
(5443,8),
(274608,9),
(274290,10),
(7747,11),
(23238,12),
(1204,13),
(11302,14);

-- Check: 48 orbs, 14 shield enchants, 14 charms
SELECT (SELECT COUNT(*) FROM `metro_jc_ancient_orb`) AS orbs, (SELECT COUNT(*) FROM `metro_jc_ancient_orb_source`) AS orb_sources,
       (SELECT COUNT(*) FROM `metro_shield_enchant`) AS shield_enchants, (SELECT COUNT(*) FROM `metro_shield_enchant_source`) AS shield_sources,
       (SELECT COUNT(*) FROM `metro_ancient_charm`) AS charms;
