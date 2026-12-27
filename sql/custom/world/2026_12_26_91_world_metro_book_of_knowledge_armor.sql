-- Metro: Book of Knowledge, the armor scrolls, world side. FOR THE WORLD DATABASE (forever_world).
-- Spell 1422003 "Armor" (cast by Scroll of Protection I-IV, see the hotfix file of the same number) runs the script of
-- src/modules/mod-book-of-knowledge, which adds 1 point (8 Armor) to the book. Safe to run again.

DELETE FROM `spell_script_names` WHERE `spell_id` = 1422003 AND `ScriptName` = 'spell_metro_book_scroll';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1422003,'spell_metro_book_scroll');
