-- Metro: Ancient Orbs 37-39 (Stillwater Striders, Uther's Light, Yjn'raathma). FOR THE WORLD DATABASE (forever_world).
-- Needs 2026_12_13_95_hotfixes_metro_ancient_orbs_procs.sql and the tables of 2026_12_13_94_world_metro_ancient_charms.sql.
-- More orbs = more procs: the orb copy's amount is orb count x its value, and AncientCharms.cpp rolls with it:
--   Uther's Light (8397 on the trinket, 1421138 on the orb): chance = amount % (2% per orb), doubled in Wasteland or Haunted.
--     The client's own 4% becomes 2% normally, as the tooltip says. spell_proc Chance 100: the script does the roll.
--   Yjn'raathma (1421139): 2.05 procs a minute per orb (the sword's rate, item_template_addon 278224), melee hits;
--     the Fire damage in Snowy areas comes from the 1306933 biome row of the 94 file.
--   Stillwater Striders (1308816 on the item, 1421137 on the orb): crit doubled while in or on water.
-- Biome changes are picked up every second by Ancient Orb Resonance. Safe to run again.

USE forever_world;

DELETE FROM `metro_jc_ancient_orb` WHERE `effect_id` IN (37,38,39);
INSERT INTO `metro_jc_ancient_orb` (`effect_id`,`name`,`gem_item`,`pattern_item`,`recipe_spell`,`always_spell`,`area_spell`) VALUES
(37,'Ancient Orb of Stillwater Striders',997537,997637,1421037,1421137,0),
(38,'Ancient Orb of Uther''s Light',997538,997638,1421038,1421138,0),
(39,'Ancient Orb of Yjn''raathma',997539,997639,1421039,1421139,0);

DELETE FROM `metro_jc_ancient_orb_source` WHERE `effect_id` IN (37,38,39);
INSERT INTO `metro_jc_ancient_orb_source` (`item_id`,`effect_id`) VALUES
(278930,37),
(11302,38),
(278224,39);

DELETE FROM `metro_biome_spell_bonus` WHERE `spell_id` IN (1308816,1421137,8397,1421138);
INSERT INTO `metro_biome_spell_bonus` (`spell_id`,`biome_id`,`effect_index`,`kind`,`value`,`out_of_combat`,`comment`) VALUES
(1308816,11,0,1,2,0,'Stillwater Striders: crit doubled in or on water'),
(1421137,11,0,1,2,0,'Ancient Orb of Stillwater Striders: doubled in or on water'),
(8397,5,0,1,2,0,'Uther''s Light: chance doubled in Wasteland'),
(8397,7,0,1,2,0,'Uther''s Light: chance doubled in Haunted areas'),
(1421138,5,0,1,2,0,'Ancient Orb of Uther''s Light: chance doubled in Wasteland'),
(1421138,7,0,1,2,0,'Ancient Orb of Uther''s Light: chance doubled in Haunted areas');

DELETE FROM `spell_script_names` WHERE `spell_id` IN (1308816,1421137,8397,1421138,1421139) AND `ScriptName` IN ('spell_metro_biome_bonus','spell_metro_orb_proc_chance','spell_metro_orb_proc_ppm');
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1308816,'spell_metro_biome_bonus'),
(1421137,'spell_metro_biome_bonus'),
(8397,'spell_metro_biome_bonus'),
(1421138,'spell_metro_biome_bonus'),
(8397,'spell_metro_orb_proc_chance'),
(1421138,'spell_metro_orb_proc_chance'),
(1421139,'spell_metro_orb_proc_ppm');

-- Struck in melee (0x8 swing, 0x20 ability) for Uther's Light; melee hits dealt (0x4 swing, 0x10 ability) for Yjn'raathma.
DELETE FROM `spell_proc` WHERE `SpellId` IN (8397,1421138,1421139);
INSERT INTO `spell_proc` (`SpellId`,`SchoolMask`,`SpellFamilyName`,`SpellFamilyMask0`,`SpellFamilyMask1`,`SpellFamilyMask2`,`SpellFamilyMask3`,`ProcFlags`,`ProcFlags2`,`SpellTypeMask`,`SpellPhaseMask`,`HitMask`,`AttributesMask`,`DisableEffectsMask`,`ProcsPerMinute`,`Chance`,`Cooldown`,`Charges`) VALUES
(8397,0,0,0,0,0,0,0x28,0,0,0,0,0,0,0,100,0,0),
(1421138,0,0,0,0,0,0,0x28,0,0,0,0,0,0,0,100,0,0),
(1421139,0,0,0,0,0,0,0x14,0,0,0,0,0,0,0,100,0,0);

-- Check: 3 orbs, 3 sources, 6 bonus rows, 7 script rows, 3 proc rows
SELECT (SELECT COUNT(*) FROM `metro_jc_ancient_orb` WHERE `effect_id` IN (37,38,39)) AS orbs,
       (SELECT COUNT(*) FROM `metro_jc_ancient_orb_source` WHERE `effect_id` IN (37,38,39)) AS sources,
       (SELECT COUNT(*) FROM `metro_biome_spell_bonus` WHERE `spell_id` IN (1308816,1421137,8397,1421138)) AS bonuses,
       (SELECT COUNT(*) FROM `spell_script_names` WHERE `spell_id` IN (1308816,1421137,8397,1421138,1421139)) AS scripts,
       (SELECT COUNT(*) FROM `spell_proc` WHERE `SpellId` IN (8397,1421138,1421139)) AS procs;
