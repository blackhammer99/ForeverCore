-- Metro: Hyjal Summit / Barrow Deeps boss health at live values. FOR THE WORLD DATABASE (forever_world).
-- Replaces the health part of 2026_12_12_91 (which kept Karrz1's totals). Calibration from a live kill screenshot (12 Dec 2026):
-- live Chillhowl has 623K health with live health multiplier 164 (Metro's live creature cache), so on live one multiplier point
-- = 623000 / 164 = 3799 health at the raid bosses' level. Our raids use the vanilla level 63 base: 3331 (unit_class 1) or 2665
-- (unit_class 2), times health_multiplier (our Chillhowl 286 x 3331 = 952K). New value = live multiplier x 3799 / our base.
-- Council of Thorns: four live members of 525 each, our three share that total (700 each before conversion).
-- Bosses with no live number are not touched. Safe to run again.

USE forever_world;

UPDATE `creature_classic_stats` SET `health_multiplier` = 450 WHERE `entry` = 249790; -- Bandalar, Summit Guardian: 252 -> 450 = 1,499K health (live x395)
UPDATE `creature_classic_stats` SET `health_multiplier` = 481 WHERE `entry` = 249787; -- Anara Chillwind: 216 -> 481 = 1,282K health (live x337.36)
UPDATE `creature_classic_stats` SET `health_multiplier` = 475 WHERE `entry` = 253861; -- Elder Minderel: 213 -> 475 = 1,266K health (live x333)
UPDATE `creature_classic_stats` SET `health_multiplier` = 552 WHERE `entry` = 250074; -- Tracker Stillwind: 309 -> 552 = 1,839K health (live x484)
UPDATE `creature_classic_stats` SET `health_multiplier` = 473 WHERE `entry` = 250076; -- Ancient of Decay: 265 -> 473 = 1,576K health (live x414.988)
UPDATE `creature_classic_stats` SET `health_multiplier` = 180 WHERE `entry` = 250075; -- Gharalis the Abyssal: 81 -> 180 = 480K health (live x126)
UPDATE `creature_classic_stats` SET `health_multiplier` = 798 WHERE `entry` = 8387011; -- Elder Sendariel: 447 -> 798 = 2,658K health (live x700)
UPDATE `creature_classic_stats` SET `health_multiplier` = 998 WHERE `entry` = 8387012; -- Lady Starsong: 447 -> 998 = 2,660K health (live x700)
UPDATE `creature_classic_stats` SET `health_multiplier` = 798 WHERE `entry` = 8387013; -- Baelin Ashleaf: 447 -> 798 = 2,658K health (live x700)
UPDATE `creature_classic_stats` SET `health_multiplier` = 997 WHERE `entry` = 250078; -- Nythus the Dreambound: 447 -> 997 = 2,657K health (live x699.6)
UPDATE `creature_classic_stats` SET `health_multiplier` = 187 WHERE `entry` = 259867; -- Chillhowl: 286 -> 187 = 623K health (live x164)
UPDATE `creature_classic_stats` SET `health_multiplier` = 252 WHERE `entry` = 259866; -- Well of Sorrow: 308 -> 252 = 672K health (live x176.8)
UPDATE `creature_classic_stats` SET `health_multiplier` = 205 WHERE `entry` = 259907; -- Amethrax: 314 -> 205 = 683K health (live x180)
UPDATE `creature_classic_stats` SET `health_multiplier` = 82 WHERE `entry` = 259902; -- Khalith the Dreadspinner: 125 -> 82 = 273K health (live x72)
UPDATE `creature_classic_stats` SET `health_multiplier` = 171 WHERE `entry` = 259904; -- Elder Tangleclaw: 209 -> 171 = 456K health (live x120)

-- Check: health on a fresh spawn = health_multiplier x 3331 (unit_class 1) or x 2665 (unit_class 2)
SELECT cs.`entry`, ct.`name`, ct.`unit_class`, cs.`health_multiplier`,
       cs.`health_multiplier` * IF(ct.`unit_class` = 2, 2665, 3331) AS `ExpectedHealth`
FROM `creature_classic_stats` cs JOIN `creature_template` ct ON ct.`entry` = cs.`entry`
WHERE cs.`entry` IN (249790,249787,253861,250074,250076,250075,8387011,8387012,8387013,250078,259867,259866,259907,259902,259904)
ORDER BY cs.`entry`;
