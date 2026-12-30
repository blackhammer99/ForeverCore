-- Metro: Book of Knowledge, the Class chapter for Druid, world side. FOR THE WORLD DATABASE (forever_world).
-- 31 Books of Empowered spells, and the books that teach a spell: once it is known, their drops become the empowered Book.
-- Tables and columns: see 2026_12_26_96 and 2026_12_27_00. No C++ change is needed.
-- Not in on purpose: Barkskin (would reach immunity without a cap), Swiftmend (grows with Rejuvenation and Regrowth), Bloom, Tiger's Fury
-- (no trainer teaches it), forms and auras.
-- Gift of the Wild (17682, 17683) drops from the creatures of the level 50 to 60 dungeons: 0.02 at most now, as for the Priest's group
-- Codices (2026_12_27_09). Lord Kazzak (12397) is not touched. Ferocious Bite V (24101, only The Beast in Blackrock Spire) goes from 13 to
-- 2.5, which is 5 % with our rate for blue items (Rate.Drop.Item.Rare = 2). Safe to run again.

REPLACE INTO `metro_book_class` (`class`,`singular`,`plural`) VALUES
(11,'Book','Books');

DELETE FROM `metro_book_class_page` WHERE `item` BETWEEN 998210 AND 998240;
INSERT INTO `metro_book_class_page` (`item`,`class`,`sort`,`spell`,`aura`,`pet`,`pet2`,`percent`,`weight`,`name`,`text`) VALUES
(998210,11,1,5176,1422420,0,0,2,1,'Wrath','Increases the damage of your Wrath.'),
(998211,11,2,2912,1422421,0,0,2,1,'Starfire','Increases the damage of your Starfire.'),
(998212,11,3,8921,1422422,0,0,2,1,'Moonfire','Increases all damage of your Moonfire.'),
(998213,11,4,5570,1422423,0,0,2,1,'Insect Swarm','Increases the damage of your Insect Swarm.'),
(998214,11,5,16914,1422424,0,0,2,1,'Hurricane','Increases the damage of your Hurricane.'),
(998215,11,6,467,1422425,0,0,2,1,'Thorns','Increases the damage of your Thorns.'),
(998216,11,7,339,1422426,0,0,2,1,'Entangling Roots','Increases the duration and damage of your Entangling Roots.'),
(998217,11,8,770,1422427,0,0,2,1,'Faerie Fire','Increases the armor your Faerie Fire takes from the target.'),
(998218,11,9,1082,1422428,0,0,2,1,'Claw','Increases the damage of your Claw.'),
(998219,11,10,1822,1422429,0,0,2,1,'Rake','Increases all damage of your Rake.'),
(998220,11,11,5221,1422430,0,0,2,1,'Shred','Increases the damage of your Shred.'),
(998221,11,12,1079,1422431,0,0,2,1,'Rip','Increases the damage of your Rip.'),
(998222,11,13,22568,1422432,0,0,2,1,'Ferocious Bite','Increases the damage of your Ferocious Bite.'),
(998223,11,14,6785,1422433,0,0,2,1,'Ravage','Increases the damage of your Ravage.'),
(998224,11,15,9005,1422434,0,0,2,1,'Pounce','Increases the damage of the bleeding from your Pounce.'),
(998225,11,16,1322605,1422435,0,0,2,1,'Shifting Power','Increases the energy you gain from Shifting Power.'),
(998226,11,17,6807,1422436,0,0,2,1,'Maul','Increases the damage of your Maul.'),
(998227,11,18,779,1422437,0,0,2,1,'Swipe','Increases the damage of your Swipe.'),
(998228,11,19,1328617,1422438,0,0,2,1,'Lacerate','Increases all damage of your Lacerate.'),
(998229,11,20,407995,1422439,0,0,2,1,'Primal Bite','Increases the damage of your Primal Bite.'),
(998230,11,21,22842,1422440,0,0,2,1,'Frenzied Regeneration','Increases the healing of your Frenzied Regeneration.'),
(998231,11,22,5229,1422441,0,0,2,1,'Enrage','Increases the rage you gain from Enrage.'),
(998232,11,23,99,1422442,0,0,2,1,'Demoralizing Roar','Increases the attack power your Demoralizing Roar takes from enemies.'),
(998233,11,24,5185,1422443,0,0,2,1,'Healing Touch','Increases the healing of your Healing Touch.'),
(998234,11,25,774,1422444,0,0,2,1,'Rejuvenation','Increases the healing of your Rejuvenation.'),
(998235,11,26,8936,1422445,0,0,2,1,'Regrowth','Increases all healing of your Regrowth.'),
(998236,11,27,740,1422446,0,0,2,1,'Tranquility','Increases the healing of your Tranquility.'),
(998237,11,28,408120,1422447,0,0,2,1,'Wild Growth','Increases the healing of your Wild Growth.'),
(998238,11,29,1126,1422448,0,0,2,1,'Mark of the Wild','Increases the armor, attributes and resistances from your Mark and Gift of the Wild.'),
(998239,11,30,29166,1422449,0,0,2,1,'Innervate','Increases the mana regeneration from your Innervate.'),
(998240,11,31,2637,1422450,0,0,2,1,'Hibernate','Increases the duration of your Hibernate.');

DELETE FROM `metro_book_class_spell` WHERE `item` BETWEEN 998210 AND 998240;
INSERT INTO `metro_book_class_spell` (`spell`,`item`) VALUES
(1082,998218),
(3029,998218),
(5201,998218),
(9849,998218),
(9850,998218);

REPLACE INTO `metro_book_spellbook` (`item`,`spell`,`page`,`comment`) VALUES
(21294,25297,998233,'Book of Healing Touch XI'),
(21295,25298,998211,'Book of Starfire VII'),
(21296,25299,998234,'Book of Rejuvenation XI'),
(24101,31018,998222,'Book of Ferocious Bite V'),
(17682,21849,998238,'Book: Gift of the Wild'),
(17683,21850,998238,'Book: Gift of the Wild II');

UPDATE `creature_loot_template` SET `Chance` = 0.02 WHERE `ItemType` = 0 AND `Item` IN (17682,17683) AND `Chance` > 0.02 AND `Entry` <> 12397;
UPDATE `creature_loot_template` SET `Chance` = 2.5 WHERE `ItemType` = 0 AND `Item` = 24101 AND `Chance` > 2.5;

-- 1422380-1422410: used from the bags; the rest: the exact spells above
DELETE FROM `spell_script_names` WHERE (`spell_id` BETWEEN 1422380 AND 1422410 AND `ScriptName` = 'spell_metro_book_grimoire')
  OR (`spell_id` IN (1082,3029,5201,9849,9850) AND `ScriptName` LIKE 'spell_metro_book_exact_%');
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1422380,'spell_metro_book_grimoire'),
(1422381,'spell_metro_book_grimoire'),
(1422382,'spell_metro_book_grimoire'),
(1422383,'spell_metro_book_grimoire'),
(1422384,'spell_metro_book_grimoire'),
(1422385,'spell_metro_book_grimoire'),
(1422386,'spell_metro_book_grimoire'),
(1422387,'spell_metro_book_grimoire'),
(1422388,'spell_metro_book_grimoire'),
(1422389,'spell_metro_book_grimoire'),
(1422390,'spell_metro_book_grimoire'),
(1422391,'spell_metro_book_grimoire'),
(1422392,'spell_metro_book_grimoire'),
(1422393,'spell_metro_book_grimoire'),
(1422394,'spell_metro_book_grimoire'),
(1422395,'spell_metro_book_grimoire'),
(1422396,'spell_metro_book_grimoire'),
(1422397,'spell_metro_book_grimoire'),
(1422398,'spell_metro_book_grimoire'),
(1422399,'spell_metro_book_grimoire'),
(1422400,'spell_metro_book_grimoire'),
(1422401,'spell_metro_book_grimoire'),
(1422402,'spell_metro_book_grimoire'),
(1422403,'spell_metro_book_grimoire'),
(1422404,'spell_metro_book_grimoire'),
(1422405,'spell_metro_book_grimoire'),
(1422406,'spell_metro_book_grimoire'),
(1422407,'spell_metro_book_grimoire'),
(1422408,'spell_metro_book_grimoire'),
(1422409,'spell_metro_book_grimoire'),
(1422410,'spell_metro_book_grimoire'),
(1082,'spell_metro_book_exact_damage'),
(3029,'spell_metro_book_exact_damage'),
(5201,'spell_metro_book_exact_damage'),
(9849,'spell_metro_book_exact_damage'),
(9850,'spell_metro_book_exact_damage');
