-- Metro: stacking stat scrolls, world side. FOR THE WORLD DATABASE (forever_world).
-- The spells and the scroll item effects are in sql/custom/hotfixes/2026_12_03_10_hotfixes_metro_stacking_scrolls.sql; the C++ is
-- src/modules/mod-stacking-scrolls. Spells 80899-80903 (Agility, Strength, Intellect, Spirit, Stamina) -> spell_metro_stacking_scroll,
-- which keeps adding +1 per scroll once the buff is at its 255-stack limit. Safe to run again.
DELETE FROM `spell_script_names` WHERE `spell_id` IN (80899,80900,80901,80902,80903) AND `ScriptName` = 'spell_metro_stacking_scroll';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(80899,'spell_metro_stacking_scroll'),
(80900,'spell_metro_stacking_scroll'),
(80901,'spell_metro_stacking_scroll'),
(80902,'spell_metro_stacking_scroll'),
(80903,'spell_metro_stacking_scroll');
