-- Metro: Book of Knowledge, the Class chapter for Paladin, world side. FOR THE WORLD DATABASE (forever_world).
-- 25 Librams of Empowered spells, and the three Librams that teach a spell: once it is known, their drops become the empowered Libram.
-- Tables and columns: see 2026_12_26_96 and 2026_12_27_00. Needs the server built with the module of 2026-12-27 (Seal of Wisdom).
-- The two Metro talents are in: Divine Storm (407778) by its class mask, Avenger's Shield (470264, damage 470265) as an exact spell.
-- Loot tables are not changed. Safe to run again.

REPLACE INTO `metro_book_class` (`class`,`singular`,`plural`) VALUES
(2,'Libram','Librams');

DELETE FROM `metro_book_class_page` WHERE `item` BETWEEN 998090 AND 998114;
INSERT INTO `metro_book_class_page` (`item`,`class`,`sort`,`spell`,`aura`,`pet`,`pet2`,`percent`,`weight`,`name`,`text`) VALUES
(998090,2,1,679,1422170,0,0,2,1,'Holy Strike','Increases the damage of your Holy Strike.'),
(998091,2,2,879,1422171,0,0,2,1,'Exorcism','Increases the damage of your Exorcism.'),
(998092,2,3,26573,1422172,0,0,2,1,'Consecration','Increases the damage of your Consecration.'),
(998093,2,4,2812,1422173,0,0,2,1,'Holy Wrath','Increases the damage of your Holy Wrath.'),
(998094,2,5,24275,1422174,0,0,2,1,'Hammer of Wrath','Increases the damage of your Hammer of Wrath.'),
(998095,2,6,20925,1422175,0,0,2,1,'Holy Shield','Increases the damage of your Holy Shield.'),
(998096,2,7,470264,1422176,0,0,2,1,'Avenger''s Shield','Increases the damage of your Avenger''s Shield.'),
(998097,2,8,407778,1422177,0,0,2,1,'Divine Storm','Increases the damage of your Divine Storm.'),
(998098,2,9,20154,1422178,0,0,2,1,'Seal of Righteousness','Increases the damage of your Seal and Judgement of Righteousness.'),
(998099,2,10,20375,1422179,0,0,2,1,'Seal of Command','Increases the damage of your Seal and Judgement of Command.'),
(998100,2,11,1311649,1422180,0,0,2,1,'Seal of Fury','Increases the damage of your Seal and Judgement of Fury.'),
(998101,2,12,21082,1422181,0,0,2,1,'Seal of the Crusader','Increases the attack power of the Seal and the Holy damage of its Judgement.'),
(998102,2,13,20165,1422182,0,0,2,1,'Seal of Light','Increases the healing of your Seal and Judgement of Light.'),
(998103,2,14,20166,1422183,0,0,2,1,'Seal of Wisdom','Increases the mana from your Seal and Judgement of Wisdom.'),
(998104,2,15,635,1422184,0,0,2,1,'Holy Light','Increases the healing of your Holy Light.'),
(998105,2,16,19750,1422185,0,0,2,1,'Flash of Light','Increases the healing of your Flash of Light.'),
(998106,2,17,1311606,1422186,0,0,2,1,'Holy Shock','Increases the damage and healing of your Holy Shock.'),
(998107,2,18,1310911,1422187,0,0,2,1,'Light''s Vigil','Increases the damage and healing of your Light''s Vigil.'),
(998108,2,19,19740,1422188,0,0,2,1,'Blessing of Might','Increases the attack power from your Blessing of Might.'),
(998109,2,20,19742,1422189,0,0,2,1,'Blessing of Wisdom','Increases the mana from your Blessing of Wisdom.'),
(998110,2,21,20217,1422190,0,0,2,1,'Blessing of Kings','Increases the bonus to all stats from your Blessing of Kings.'),
(998111,2,22,465,1422191,0,0,2,1,'Devotion Aura','Increases the armor from your Devotion Aura.'),
(998112,2,23,7294,1422192,0,0,2,1,'Retribution Aura','Increases the damage of your Retribution Aura.'),
(998113,2,24,19876,1422193,0,0,2,1,'Resistance Auras','Increases the resistance from your Shadow, Frost and Fire Resistance Auras.'),
(998114,2,25,1311015,1422194,0,0,2,1,'Templar''s Bulwark','Increases the damage your Templar''s Bulwark absorbs.');

DELETE FROM `metro_book_class_spell` WHERE `item` BETWEEN 998090 AND 998114;
INSERT INTO `metro_book_class_spell` (`spell`,`item`) VALUES
(470265,998096),
(20167,998102),
(20333,998102),
(20334,998102),
(20340,998102),
(20267,998102),
(20341,998102),
(20342,998102),
(20343,998102),
(20168,998103),
(20350,998103),
(20351,998103),
(20268,998103),
(20352,998103),
(20353,998103),
(19876,998113),
(19895,998113),
(19896,998113),
(19888,998113),
(19897,998113),
(19898,998113),
(19891,998113),
(19899,998113),
(19900,998113);

REPLACE INTO `metro_book_spellbook` (`item`,`spell`,`page`,`comment`) VALUES
(21290,25292,998104,'Libram: Holy Light IX'),
(21289,25291,998108,'Libram: Blessing of Might VII'),
(21288,25290,998109,'Libram: Blessing of Wisdom VI');

-- 1422140-1422164: Librams used from the bags; the rest: the exact spells above
DELETE FROM `spell_script_names` WHERE (`spell_id` BETWEEN 1422140 AND 1422164 AND `ScriptName` = 'spell_metro_book_grimoire')
  OR (`spell_id` IN (470265,20167,20333,20334,20340,20267,20341,20342,20343,20168,20350,20351,20268,20352,20353,19876,19895,19896,19888,19897,19898,19891,19899,19900) AND `ScriptName` LIKE 'spell_metro_book_exact_%');
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1422140,'spell_metro_book_grimoire'),
(1422141,'spell_metro_book_grimoire'),
(1422142,'spell_metro_book_grimoire'),
(1422143,'spell_metro_book_grimoire'),
(1422144,'spell_metro_book_grimoire'),
(1422145,'spell_metro_book_grimoire'),
(1422146,'spell_metro_book_grimoire'),
(1422147,'spell_metro_book_grimoire'),
(1422148,'spell_metro_book_grimoire'),
(1422149,'spell_metro_book_grimoire'),
(1422150,'spell_metro_book_grimoire'),
(1422151,'spell_metro_book_grimoire'),
(1422152,'spell_metro_book_grimoire'),
(1422153,'spell_metro_book_grimoire'),
(1422154,'spell_metro_book_grimoire'),
(1422155,'spell_metro_book_grimoire'),
(1422156,'spell_metro_book_grimoire'),
(1422157,'spell_metro_book_grimoire'),
(1422158,'spell_metro_book_grimoire'),
(1422159,'spell_metro_book_grimoire'),
(1422160,'spell_metro_book_grimoire'),
(1422161,'spell_metro_book_grimoire'),
(1422162,'spell_metro_book_grimoire'),
(1422163,'spell_metro_book_grimoire'),
(1422164,'spell_metro_book_grimoire'),
(470265,'spell_metro_book_exact_damage'),
(20167,'spell_metro_book_exact_damage'),
(20333,'spell_metro_book_exact_damage'),
(20334,'spell_metro_book_exact_damage'),
(20340,'spell_metro_book_exact_damage'),
(20267,'spell_metro_book_exact_damage'),
(20341,'spell_metro_book_exact_damage'),
(20342,'spell_metro_book_exact_damage'),
(20343,'spell_metro_book_exact_damage'),
(20168,'spell_metro_book_exact_energize'),
(20350,'spell_metro_book_exact_energize'),
(20351,'spell_metro_book_exact_energize'),
(20268,'spell_metro_book_exact_energize'),
(20352,'spell_metro_book_exact_energize'),
(20353,'spell_metro_book_exact_energize'),
(19876,'spell_metro_book_exact_aura'),
(19895,'spell_metro_book_exact_aura'),
(19896,'spell_metro_book_exact_aura'),
(19888,'spell_metro_book_exact_aura'),
(19897,'spell_metro_book_exact_aura'),
(19898,'spell_metro_book_exact_aura'),
(19891,'spell_metro_book_exact_aura'),
(19899,'spell_metro_book_exact_aura'),
(19900,'spell_metro_book_exact_aura');
