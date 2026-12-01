-- Metro: Jewelcrafting "Scrap Gear" spell script link. FOR THE WORLD DATABASE (forever_world).
-- Spell 1420207 -> spell_jewelcrafting_scrap_gear (src/modules/mod-jewelcrafting). Needs the hotfix file
-- 2026_11_30_03_hotfixes_metro_jewelcrafting_scrap_gear.sql. Safe to run again.

DELETE FROM `spell_script_names` WHERE `spell_id` = 1420207 AND `ScriptName` = 'spell_jewelcrafting_scrap_gear';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1420207,'spell_jewelcrafting_scrap_gear');
