-- Metro: Eternal Belt Buckle spell script link. FOR THE WORLD DATABASE (forever_world).
-- Spell 1420201 -> spell_eternal_belt_buckle (src/modules/mod-eternal-belt-buckle). Needs the hotfix file
-- 2026_11_29_93_hotfixes_metro_eternal_belt_buckle.sql. Safe to run again.

DELETE FROM `spell_script_names` WHERE `spell_id` = 1420201 AND `ScriptName` = 'spell_eternal_belt_buckle';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1420201,'spell_eternal_belt_buckle');
