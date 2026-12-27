-- Metro: Book of Knowledge, world side. FOR THE WORLD DATABASE (forever_world).
-- The stat scroll spells 80899-80903 (Agility, Strength, Intellect, Spirit, Stamina) now run the script of
-- src/modules/mod-book-of-knowledge, which adds 1 permanent point to the book instead of giving the stacking buff.
-- Going back to the stacking buffs: put 'spell_metro_stacking_scroll' back in place of 'spell_metro_book_scroll'.
-- Safe to run again.

DELETE FROM `spell_script_names` WHERE `spell_id` IN (80899,80900,80901,80902,80903) AND `ScriptName` IN ('spell_metro_stacking_scroll','spell_metro_book_scroll');
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(80899,'spell_metro_book_scroll'),
(80900,'spell_metro_book_scroll'),
(80901,'spell_metro_book_scroll'),
(80902,'spell_metro_book_scroll'),
(80903,'spell_metro_book_scroll');
