-- Metro: Book of Knowledge, cast times, world side. FOR THE WORLD DATABASE (forever_world).
-- Spells 1422009-1422013 (attuning, 10 sec) and 1422014 (adding from the book window, 5 sec) run the script of
-- src/modules/mod-book-of-knowledge when the cast is finished. Safe to run again.

DELETE FROM `spell_script_names` WHERE `spell_id` BETWEEN 1422009 AND 1422014;
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1422009,'spell_metro_book_request'),
(1422010,'spell_metro_book_request'),
(1422011,'spell_metro_book_request'),
(1422012,'spell_metro_book_request'),
(1422013,'spell_metro_book_request'),
(1422014,'spell_metro_book_request');
