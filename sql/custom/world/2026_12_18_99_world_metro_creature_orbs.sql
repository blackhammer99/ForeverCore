-- Metro: Ancient Orbs 49-64, the creature-type orbs. FOR THE WORLD DATABASE (forever_world).
-- Hotfix side: 2026_12_18_99_hotfixes_metro_creature_orbs.sql. Orbs 49-52 copy a stat aura (Attack Power or spell damage against a
-- creature type: the client's own auras do the bonus). Orbs 53-64 copy an item's proc: a proc-trigger aura that casts the item's own
-- spell, so the creature bonus that spell already has (upstream's classic_spell_item_versus_bonus, or metro_creature_bonus in the 97
-- file) works the same. spell_metro_orb_proc (AncientOrbProcs.cpp) rolls the rate in metro_jc_ancient_orb_proc x the orb count;
-- spell_proc Chance stays 100. Bark and Shard of the Scale: the heal / mana is x the orb count instead (they have a 10 sec cooldown).
-- Their Dragonkin-with-experience rule is in the 97 file (1421163, 1421164). Safe to run again.

CREATE TABLE IF NOT EXISTS `metro_jc_ancient_orb_proc` (
  `spell_id` int unsigned NOT NULL,
  `ppm` float NOT NULL DEFAULT 0,
  `chance` float NOT NULL DEFAULT 0,
  `scale_trigger` tinyint unsigned NOT NULL DEFAULT 0,
  `comment` varchar(255) NOT NULL DEFAULT '',
  PRIMARY KEY (`spell_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

DELETE FROM `metro_jc_ancient_orb` WHERE `effect_id` BETWEEN 49 AND 64;
INSERT INTO `metro_jc_ancient_orb` (`effect_id`,`name`,`gem_item`,`pattern_item`,`recipe_spell`,`always_spell`,`area_spell`) VALUES
(49,'Ancient Orb of the Royal Seal: Demons',997549,997649,1421049,1421149,0),
(50,'Ancient Orb of the Counterattack Lodestone',997550,997650,1421050,1421150,0),
(51,'Ancient Orb of the Graverobber',997551,997651,1421051,1421151,0),
(52,'Ancient Orb of the Silver Hand',997552,997652,1421052,1421152,0),
(53,'Ancient Orb of the Fist of Stone',997553,997653,1421053,1421153,0),
(54,'Ancient Orb of Lightning Bolt',997554,997654,1421054,1421154,0),
(55,'Ancient Orb of Pierce Heart',997555,997655,1421055,1421155,0),
(56,'Ancient Orb of the Corpse Eater',997556,997656,1421056,1421156,0),
(57,'Ancient Orb of the Wraith Scythe',997557,997657,1421057,1421157,0),
(58,'Ancient Orb of the Holy Cleaver',997558,997658,1421058,1421158,0),
(59,'Ancient Orb of the Draconic Emblem',997559,997659,1421059,1421159,0),
(60,'Ancient Orb of Ancient Power',997560,997660,1421060,1421160,0),
(61,'Ancient Orb of Holy Might',997561,997661,1421061,1421161,0),
(62,'Ancient Orb of Soulrip',997562,997662,1421062,1421162,0),
(63,'Ancient Orb of Bark of the Scale',997563,997663,1421063,1421163,0),
(64,'Ancient Orb of the Shard of the Scale',997564,997664,1421064,1421164,0);

DELETE FROM `metro_jc_ancient_orb_source` WHERE `effect_id` BETWEEN 49 AND 64;
INSERT INTO `metro_jc_ancient_orb_source` (`item_id`,`effect_id`) VALUES
(18471,49),
(18467,49),
(18537,50),
(273817,51),
(249397,52),
(17733,53),
(17943,53),
(223524,53),
(9446,54),
(3078,55),
(10805,56),
(11920,57),
(227941,57),
(10758,58),
(22268,59),
(260205,60),
(867,61),
(278229,62),
(278476,63),
(17064,64);

DELETE FROM `metro_jc_ancient_orb_proc` WHERE `spell_id` BETWEEN 1421149 AND 1421164;
INSERT INTO `metro_jc_ancient_orb_proc` (`spell_id`,`ppm`,`chance`,`scale_trigger`,`comment`) VALUES
(1421153,3.2,0,0,'Ancient Orb of the Fist of Stone: Fist of Stone 1294794 -> 21951 (spell_proc 3.2 a minute)'),
(1421154,4.25,0,0,'Ancient Orb of Lightning Bolt: Electrocutioner Leg 9446 -> 1292851 (item 4.25 a minute)'),
(1421155,2.2,0,0,'Ancient Orb of Pierce Heart: Naga Heartpiercer 3078 -> 1292647 (item 2.2 a minute)'),
(1421156,1.08,0,0,'Ancient Orb of the Corpse Eater: Eater of the Dead 10805 -> 1299869 (no item rate: the weapon speed rule, 1.08 a minute)'),
(1421157,1.08,0,0,'Ancient Orb of the Wraith Scythe: Wraith Scythe 11920/227941 -> Drain Life 16414 (no item rate: the weapon speed rule, 1.08 a minute)'),
(1421158,1.08,0,0,'Ancient Orb of the Holy Cleaver: X''caliboar 10758 -> 1293787 (no item rate: the weapon speed rule, 1.08 a minute)'),
(1421159,0,8,0,'Ancient Orb of the Draconic Emblem: Draconic Infused Emblem 1318931 -> 1318930 (spell_proc Chance 8)'),
(1421160,2.6,7,0,'Ancient Orb of Ancient Power: Highborne Research Tablet 1318159 -> 1265634 (spell_proc 2.6 a minute, 7% flat on spells)'),
(1421161,0,15,0,'Ancient Orb of Holy Might: Gloves of Holy Might 1330855 -> 1325229 (client chance 15, cooldown 20 sec)'),
(1421162,2.1,0,0,'Ancient Orb of Soulrip: Soulrip Staff 1307315 -> 1307288 (spell_proc 2.1 a minute, cooldown 1 sec)'),
(1421163,0,0,1,'Ancient Orb of Bark of the Scale: Bark of the Scale 1307792 -> 1307791 (on kill, cooldown 10 sec; heal x orb count)'),
(1421164,0,0,1,'Ancient Orb of the Shard of the Scale: Shard of the Scale 1305424 -> 1305426 (on kill, cooldown 10 sec; mana x orb count)');

DELETE FROM `spell_script_names` WHERE `spell_id` BETWEEN 1421149 AND 1421164 AND `ScriptName` = 'spell_metro_orb_proc';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1421153,'spell_metro_orb_proc'),
(1421154,'spell_metro_orb_proc'),
(1421155,'spell_metro_orb_proc'),
(1421156,'spell_metro_orb_proc'),
(1421157,'spell_metro_orb_proc'),
(1421158,'spell_metro_orb_proc'),
(1421159,'spell_metro_orb_proc'),
(1421160,'spell_metro_orb_proc'),
(1421161,'spell_metro_orb_proc'),
(1421162,'spell_metro_orb_proc'),
(1421163,'spell_metro_orb_proc'),
(1421164,'spell_metro_orb_proc');

DELETE FROM `spell_proc` WHERE `SpellId` BETWEEN 1421149 AND 1421164;
INSERT INTO `spell_proc` (`SpellId`,`SchoolMask`,`SpellFamilyName`,`SpellFamilyMask0`,`SpellFamilyMask1`,`SpellFamilyMask2`,`SpellFamilyMask3`,`ProcFlags`,`ProcFlags2`,`SpellTypeMask`,`SpellPhaseMask`,`HitMask`,`AttributesMask`,`DisableEffectsMask`,`ProcsPerMinute`,`Chance`,`Cooldown`,`Charges`) VALUES
(1421153,0,0,0,0,0,0,0x14,0,1,2,0,0,0,0,100,0,0),
(1421154,0,0,0,0,0,0,0x14,0,1,2,0,0,0,0,100,0,0),
(1421155,0,0,0,0,0,0,0x14,0,1,2,0,0,0,0,100,0,0),
(1421156,0,0,0,0,0,0,0x14,0,1,2,0,0,0,0,100,0,0),
(1421157,0,0,0,0,0,0,0x14,0,1,2,0,0,0,0,100,0,0),
(1421158,0,0,0,0,0,0,0x14,0,1,2,0,0,0,0,100,0,0),
(1421159,0,0,0,0,0,0,0x10000,0,5,2,0,0,0,0,100,0,0),
(1421160,0,0,0,0,0,0,0x10154,0,1,2,0,0,0,0,100,0,0),
(1421161,0,0,0,0,0,0,0x11154,0,1,2,0,0,0,0,100,20000,0),
(1421162,0,0,0,0,0,0,0x10000,0,5,2,0,0,0,0,100,1000,0),
(1421163,0,0,0,0,0,0,0x2,0,0,0,0,0,0,0,100,10000,0),
(1421164,0,0,0,0,0,0,0x2,0,0,0,0,0,0,0,100,10000,0);

SELECT (SELECT COUNT(*) FROM `metro_jc_ancient_orb` WHERE `effect_id` BETWEEN 49 AND 64) AS orbs,
       (SELECT COUNT(*) FROM `metro_jc_ancient_orb_source` WHERE `effect_id` BETWEEN 49 AND 64) AS sources,
       (SELECT COUNT(*) FROM `metro_jc_ancient_orb_proc`) AS proc_rates,
       (SELECT COUNT(*) FROM `spell_proc` WHERE `SpellId` BETWEEN 1421149 AND 1421164) AS procs;
