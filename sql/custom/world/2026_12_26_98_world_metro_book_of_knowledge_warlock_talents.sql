-- Metro: Book of Knowledge, two missing Warlock Grimoires: Conflagrate and Incinerate. FOR THE WORLD DATABASE (forever_world).
-- They come after Shadowburn in the list, so the ones below move down 2 places. Safe to run again.

UPDATE `metro_book_class_page` SET `sort` = `item` - 998029 WHERE `item` BETWEEN 998030 AND 998033;
UPDATE `metro_book_class_page` SET `sort` = `item` - 998027 WHERE `item` BETWEEN 998034 AND 998051;

DELETE FROM `metro_book_class_page` WHERE `item` BETWEEN 998052 AND 998053;
INSERT INTO `metro_book_class_page` (`item`,`class`,`sort`,`spell`,`aura`,`pet`,`pet2`,`percent`,`weight`,`name`,`text`) VALUES
(998052,9,5,1293817,1422072,0,0,2,1,'Conflagrate','Increases the damage of your Conflagrate.'),
(998053,9,6,412758,1422073,0,0,2,1,'Incinerate','Increases the damage of your Incinerate.');

DELETE FROM `spell_script_names` WHERE `spell_id` BETWEEN 1422042 AND 1422043 AND `ScriptName` = 'spell_metro_book_grimoire';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1422042,'spell_metro_book_grimoire'),
(1422043,'spell_metro_book_grimoire');
