-- Metro: weapon enchant formulas, the creature-type weapon procs. FOR THE WORLD DATABASE (forever_world).
-- Needs 2026_12_18_12_hotfixes_metro_weapon_enchants.sql. Same tables as the shield formulas (ShieldEnchants.cpp): scrapping a
-- source weapon gives the formula. The proc rate is the original weapon's (spell_enchant_proc_data; ppm 0 = the weapon speed rule).
-- Safe to run again.

DELETE FROM `metro_shield_enchant` WHERE `effect_id` BETWEEN 15 AND 40;
INSERT INTO `metro_shield_enchant` (`effect_id`,`name`,`formula_item`,`recipe_spell`,`enchant_id`) VALUES
(15,'Enchant Weapon - Stoneslayer',997915,1421801,9815),
(16,'Enchant Weapon - Light in the Dark',997916,1421802,9816),
(17,'Enchant Weapon - Drakefang',997917,1421803,9817),
(18,'Enchant Weapon - Quel''Serrar',997918,1421804,9818),
(19,'Enchant Weapon - Skyshatter',997919,1421805,9819),
(20,'Enchant Weapon - Holy Forgefire',997920,1421806,9820),
(21,'Enchant Weapon - Stoneshatter',997921,1421807,9821),
(22,'Enchant Weapon - Forging Strike',997922,1421808,9822),
(23,'Enchant Weapon - Farraki Enforcement',997923,1421809,9823),
(24,'Enchant Weapon - Rage of Sul''thraze',997924,1421810,9824),
(25,'Enchant Weapon - Slaughter',997925,1421811,9825),
(26,'Enchant Weapon - Argent Avenger',997926,1421812,9826),
(27,'Enchant Weapon - Rotcleaver',997927,1421813,9827),
(28,'Enchant Weapon - Smite',997928,1421814,9828);

DELETE FROM `metro_shield_enchant_source` WHERE `effect_id` BETWEEN 15 AND 40;
INSERT INTO `metro_shield_enchant_source` (`item_id`,`effect_id`) VALUES
(9418,15),
(280206,16),
(12463,17),
(18348,18),
(289302,18),
(278461,19),
(6953,20),
(18388,21),
(8708,22),
(9477,23),
(9372,24),
(11816,25),
(13246,26),
(278217,27),
(276419,28);

DELETE FROM `spell_enchant_proc_data` WHERE `EnchantID` BETWEEN 9815 AND 9840;
INSERT INTO `spell_enchant_proc_data` (`EnchantID`,`Chance`,`ProcsPerMinute`,`HitMask`,`AttributesMask`) VALUES
(9815,0,1.95,0,0),
(9816,0,1.5,0,0),
(9817,0,1.5,0,0),
(9818,0,1.75,0,0),
(9819,0,3.1,0,0),
(9820,0,2.2,0,0),
(9821,0,1.7,0,0),
(9823,0,1,0,0),
(9824,0,1.5,0,0),
(9826,0,1,0,0),
(9827,0,2,0,0),
(9828,0,3.6,0,0);

SELECT (SELECT COUNT(*) FROM `metro_shield_enchant` WHERE `effect_id` >= 15) AS weapon_enchants, (SELECT COUNT(*) FROM `spell_enchant_proc_data` WHERE `EnchantID` BETWEEN 9815 AND 9840) AS proc_rates;
