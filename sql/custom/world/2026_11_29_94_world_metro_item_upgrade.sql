-- Metro: item upgrade spell script links. FOR THE WORLD DATABASE (forever_world).
-- Spells 1420202-1420206 (the five Stones of Empowerment) -> spell_item_upgrade_empower (src/modules/mod-item-upgrade).
-- Needs the hotfix file 2026_11_29_94_hotfixes_metro_item_upgrade.sql. Safe to run again.

DELETE FROM `spell_script_names` WHERE `spell_id` BETWEEN 1420202 AND 1420206 AND `ScriptName` = 'spell_item_upgrade_empower';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1420202,'spell_item_upgrade_empower'),
(1420203,'spell_item_upgrade_empower'),
(1420204,'spell_item_upgrade_empower'),
(1420205,'spell_item_upgrade_empower'),
(1420206,'spell_item_upgrade_empower');
