-- Metro: nine more Ancient Charms, the creature-type ones. FOR THE WORLD DATABASE (forever_world).
-- Needs 2026_12_18_10_hotfixes_metro_creature_charms.sql. Scrapping an original item gives its charm (AncientCharms.cpp).
-- Scripts (CharmEffects.cpp) work on the original items too: Devilsaur Glare, Flamebreak Talisman (elemental within 30 yards),
-- Sayaad Charm (Humanoids only), Tidal Charm (Naga: cooldown refund). The creature bonuses are rows of the 97 file. Safe to run again.

DELETE FROM `metro_ancient_charm` WHERE `charm_item` BETWEEN 997715 AND 997723;
INSERT INTO `metro_ancient_charm` (`charm_item`,`spell_id`,`name`) VALUES
(997715,24352,'Ancient Charm of Devilsaur Glare'),
(997716,13183,'Ancient Charm of the Goblin Dragon Gun'),
(997717,1295039,'Ancient Charm of Serpentbane'),
(997718,443265,'Ancient Charm of the Infernal Lasso'),
(997719,1315878,'Ancient Charm of Flamebreak'),
(997720,1315557,'Ancient Charm of the Sayaad'),
(997721,835,'Ancient Charm of the Tides'),
(997722,1294617,'Ancient Charm of Theka''s Last Breath'),
(997723,12766,'Ancient Charm of Chained Essence');

DELETE FROM `metro_ancient_charm_source` WHERE `charm_item` BETWEEN 997715 AND 997723;
INSERT INTO `metro_ancient_charm_source` (`item_id`,`charm_item`) VALUES
(19991,997715),
(10727,997716),
(274609,997717),
(219345,997718),
(280071,997719),
(284231,997720),
(1404,997721),
(1472,997721),
(274641,997722),
(10455,997723),
(221474,997723);

DELETE FROM `spell_script_names` WHERE `ScriptName` IN ('spell_metro_devilsaur_glare','spell_metro_flamebreak_talisman','spell_metro_sayaad_charm','spell_metro_tidal_charm_naga');
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(24352,'spell_metro_devilsaur_glare'),
(1315878,'spell_metro_flamebreak_talisman'),
(1315557,'spell_metro_sayaad_charm'),
(1317288,'spell_metro_tidal_charm_naga');

-- Devilsaur Glare: the next melee or ranged attack (swing or ability) that hits uses the buff's one charge
DELETE FROM `spell_proc` WHERE `SpellId` = 24352;
INSERT INTO `spell_proc` (`SpellId`,`SchoolMask`,`SpellFamilyName`,`SpellFamilyMask0`,`SpellFamilyMask1`,`SpellFamilyMask2`,`SpellFamilyMask3`,`ProcFlags`,`ProcFlags2`,`SpellTypeMask`,`SpellPhaseMask`,`HitMask`,`AttributesMask`,`DisableEffectsMask`,`ProcsPerMinute`,`Chance`,`Cooldown`,`Charges`) VALUES
(24352,0,0,0,0,0,0,0x154,0,1,2,0,0,0,0,100,0,1);

SELECT (SELECT COUNT(*) FROM `metro_ancient_charm` WHERE `charm_item` BETWEEN 997715 AND 997723) AS charms,
       (SELECT COUNT(*) FROM `metro_ancient_charm_source` WHERE `charm_item` BETWEEN 997715 AND 997723) AS sources,
       (SELECT COUNT(*) FROM `spell_script_names` WHERE `spell_id` IN (24352,1315878,1315557,1317288)) AS scripts;
