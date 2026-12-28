-- Metro: Book of Knowledge, the Class chapter for Warrior, world side. FOR THE WORLD DATABASE (forever_world).
-- 22 Manuals of Empowered spells, and the three Manuals that teach a spell: once it is known, their drops become the empowered Manual.
-- Tables and columns: see 2026_12_26_96 and 2026_12_27_00. No C++ change is needed.
-- Not in on purpose: Shield Wall (60% less damage taken, would reach immunity without a cap).
-- Loot tables are not changed. Safe to run again.

REPLACE INTO `metro_book_class` (`class`,`singular`,`plural`) VALUES
(1,'Manual','Manuals');

DELETE FROM `metro_book_class_page` WHERE `item` BETWEEN 998120 AND 998141;
INSERT INTO `metro_book_class_page` (`item`,`class`,`sort`,`spell`,`aura`,`pet`,`pet2`,`percent`,`weight`,`name`,`text`) VALUES
(998120,1,1,78,1422230,0,0,2,1,'Heroic Strike','Increases the damage of your Heroic Strike.'),
(998121,1,2,772,1422231,0,0,2,1,'Rend','Increases the damage of your Rend.'),
(998122,1,3,7384,1422232,0,0,2,1,'Overpower','Increases the damage of your Overpower.'),
(998123,1,4,1240193,1422233,0,0,2,1,'Slam','Increases the damage of your Slam.'),
(998124,1,5,12294,1422234,0,0,2,1,'Mortal Strike','Increases the damage of your Mortal Strike.'),
(998125,1,6,1310222,1422235,0,0,2,1,'Spearing Strike','Increases the damage of your Spearing Strike.'),
(998126,1,7,12834,1422236,0,0,2,1,'Deep Wounds','Increases the damage of your Deep Wounds.'),
(998127,1,8,20230,1422237,0,0,2,1,'Retaliation','Increases the damage of your counterattacks during Retaliation.'),
(998128,1,9,845,1422238,0,0,2,1,'Cleave','Increases the damage of your Cleave.'),
(998129,1,10,5308,1422239,0,0,2,1,'Execute','Increases the damage of your Execute.'),
(998130,1,11,1680,1422240,0,0,2,1,'Whirlwind','Increases the damage of your Whirlwind.'),
(998131,1,12,23881,1422241,0,0,2,1,'Bloodthirst','Increases the damage of your Bloodthirst.'),
(998132,1,13,402927,1422242,0,0,2,1,'Victory Rush','Increases the damage and healing of your Victory Rush.'),
(998133,1,14,12328,1422243,0,0,2,1,'Death Wish','Increases the Physical damage bonus of your Death Wish.'),
(998134,1,15,6572,1422244,0,0,2,1,'Revenge','Increases the damage of your Revenge.'),
(998135,1,16,23922,1422245,0,0,2,1,'Shield Slam','Increases the damage of your Shield Slam.'),
(998136,1,17,6343,1422246,0,0,2,1,'Thunder Clap','Increases the damage of your Thunder Clap.'),
(998137,1,18,7386,1422247,0,0,2,1,'Sunder Armor','Increases the armor your Sunder Armor takes from the target.'),
(998138,1,19,12975,1422248,0,0,2,1,'Last Stand','Increases the health you gain from Last Stand.'),
(998139,1,20,6673,1422249,0,0,2,1,'Battle Shout','Increases the attack power from your Battle Shout.'),
(998140,1,21,1160,1422250,0,0,2,1,'Demoralizing Shout','Increases the attack power your Demoralizing Shout takes from enemies.'),
(998141,1,22,2687,1422251,0,0,2,1,'Bloodrage','Increases the rage you gain from Bloodrage.');

DELETE FROM `metro_book_class_spell` WHERE `item` BETWEEN 998120 AND 998141;
INSERT INTO `metro_book_class_spell` (`spell`,`item`) VALUES
(12294,998124),
(21551,998124),
(21552,998124),
(21553,998124),
(412613,998126),
(20240,998127),
(12976,998138);

REPLACE INTO `metro_book_spellbook` (`item`,`spell`,`page`,`comment`) VALUES
(21297,25286,998120,'Manual of Heroic Strike IX'),
(21298,25289,998139,'Manual of Battle Shout VII'),
(21299,25288,998134,'Manual of Revenge VI');

-- 1422200-1422221: Manuals used from the bags; the rest: the exact spells above
DELETE FROM `spell_script_names` WHERE (`spell_id` BETWEEN 1422200 AND 1422221 AND `ScriptName` = 'spell_metro_book_grimoire')
  OR (`spell_id` IN (12294,21551,21552,21553,412613,20240,12976) AND `ScriptName` LIKE 'spell_metro_book_exact_%');
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1422200,'spell_metro_book_grimoire'),
(1422201,'spell_metro_book_grimoire'),
(1422202,'spell_metro_book_grimoire'),
(1422203,'spell_metro_book_grimoire'),
(1422204,'spell_metro_book_grimoire'),
(1422205,'spell_metro_book_grimoire'),
(1422206,'spell_metro_book_grimoire'),
(1422207,'spell_metro_book_grimoire'),
(1422208,'spell_metro_book_grimoire'),
(1422209,'spell_metro_book_grimoire'),
(1422210,'spell_metro_book_grimoire'),
(1422211,'spell_metro_book_grimoire'),
(1422212,'spell_metro_book_grimoire'),
(1422213,'spell_metro_book_grimoire'),
(1422214,'spell_metro_book_grimoire'),
(1422215,'spell_metro_book_grimoire'),
(1422216,'spell_metro_book_grimoire'),
(1422217,'spell_metro_book_grimoire'),
(1422218,'spell_metro_book_grimoire'),
(1422219,'spell_metro_book_grimoire'),
(1422220,'spell_metro_book_grimoire'),
(1422221,'spell_metro_book_grimoire'),
(12294,'spell_metro_book_exact_damage'),
(21551,'spell_metro_book_exact_damage'),
(21552,'spell_metro_book_exact_damage'),
(21553,'spell_metro_book_exact_damage'),
(412613,'spell_metro_book_exact_damage'),
(20240,'spell_metro_book_exact_damage'),
(12976,'spell_metro_book_exact_aura');
