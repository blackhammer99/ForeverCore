-- Metro: Hyjal Summit / Barrow Deeps bosses from live WoW Forever client caches. FOR THE WORLD DATABASE (forever_world).
--
-- Source: two live creature caches (Cache\WDB\enUS\creaturecache.wdb, build 71346): a friend's of 11 Dec 2026 and Metro's own of
-- 12 Dec 2026, read with Karrz1's tools/forever_cache/wdb.py. Where they differ (Chillhowl 131 / 164) the newer one is used.
-- Display ids checked against the 71346 CreatureDisplayInfo.db2 extracted on 12 Dec: every one exists.
--
-- What changes:
--  1) Live models (and live display scale) for 12 bosses, the 3 Council of Thorns stand-ins and the Fungi of the Ancient of Decay.
--     Each new display gets a creature_model_info row: copied from another display of the same client model when our database
--     has one, otherwise from the stand-in model the creature used before (hit box size then scales with the live display scale).
--  2) Live names, titles and creature types (type matters for Exorcism, Holy Wrath, Turn Evil and similar).
--     Council of Thorns is four druids on live; our raid script needs its three stand-ins (8387011-8387013), so those three become
--     Elder Sendariel, Lady Starsong and Baelin Ashleaf. The fourth, Mave Whisperwind, is not added.
--  3) Health: each raid keeps the total health Karrz1 set (2026_12_10_92) over the bosses live has numbers for, but shares it
--     between them as live does (live HpMulti x factor: Hyjal Summit 0.6391, The Barrow Deeps 1.7424). The three Council
--     members share the live total of four (4 x 525). Bosses with no live number keep theirs (Old Gloomlurker, Time-Lost Battalion,
--     Sylvestris and Stormwraith, Kathris, The Wild King, Ravus, Darlissa, Del'lynar, Sonya).
--
-- Safe to run again. A later upstream file for the same bosses wins over this one.

USE forever_world;

-- 1) creature_model_info for the new displays: same client model first, then the stand-in's own row
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`)
SELECT 136071, cmi.`BoundingRadius`, cmi.`CombatReach`, 0, 71346 FROM `creature_template_model` ctm JOIN `creature_model_info` cmi ON cmi.`DisplayID` = ctm.`CreatureDisplayID` WHERE ctm.`CreatureID` = 249790 ORDER BY ctm.`Idx` LIMIT 1;  -- Bandalar, Summit Guardian
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`)
SELECT 136065, `BoundingRadius`, `CombatReach`, 0, 71346 FROM `creature_model_info` WHERE `DisplayID` IN (1543,1681,1682,1700,1702,1705,1707,1708,1710,1714,1716,1717,1719,1721,1723,1726,1727,1728,1730,1733,1750,1914,1915,1916,1932,1937,1957,1980,1982,2034) ORDER BY `DisplayID` LIMIT 1;
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`)
SELECT 136065, cmi.`BoundingRadius`, cmi.`CombatReach`, 0, 71346 FROM `creature_template_model` ctm JOIN `creature_model_info` cmi ON cmi.`DisplayID` = ctm.`CreatureDisplayID` WHERE ctm.`CreatureID` = 249787 ORDER BY ctm.`Idx` LIMIT 1;  -- Anara Chillwind
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`)
SELECT 138023, `BoundingRadius`, `CombatReach`, 0, 71346 FROM `creature_model_info` WHERE `DisplayID` IN (1285,1527,1528,1542,1701,1703,1704,1706,1709,1711,1712,1718,1722,1725,1729,1732,1757,1770,1771,1854,1895,1896,1898,1899,1931,1945,1956,1983,2059,2060) ORDER BY `DisplayID` LIMIT 1;
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`)
SELECT 138023, cmi.`BoundingRadius`, cmi.`CombatReach`, 0, 71346 FROM `creature_template_model` ctm JOIN `creature_model_info` cmi ON cmi.`DisplayID` = ctm.`CreatureDisplayID` WHERE ctm.`CreatureID` = 253861 ORDER BY ctm.`Idx` LIMIT 1;  -- Elder Minderel
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`)
SELECT 136167, `BoundingRadius`, `CombatReach`, 0, 71346 FROM `creature_model_info` WHERE `DisplayID` IN (1285,1527,1528,1542,1701,1703,1704,1706,1709,1711,1712,1718,1722,1725,1729,1732,1757,1770,1771,1854,1895,1896,1898,1899,1931,1945,1956,1983,2059,2060) ORDER BY `DisplayID` LIMIT 1;
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`)
SELECT 136167, cmi.`BoundingRadius`, cmi.`CombatReach`, 0, 71346 FROM `creature_template_model` ctm JOIN `creature_model_info` cmi ON cmi.`DisplayID` = ctm.`CreatureDisplayID` WHERE ctm.`CreatureID` = 250074 ORDER BY ctm.`Idx` LIMIT 1;  -- Tracker Stillwind
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`)
SELECT 137771, `BoundingRadius`, `CombatReach`, 0, 71346 FROM `creature_model_info` WHERE `DisplayID` IN (1461,11362,13170,14383,14884,114843,116568,124507,131637,131975,143127) ORDER BY `DisplayID` LIMIT 1;
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`)
SELECT 137771, cmi.`BoundingRadius`, cmi.`CombatReach`, 0, 71346 FROM `creature_template_model` ctm JOIN `creature_model_info` cmi ON cmi.`DisplayID` = ctm.`CreatureDisplayID` WHERE ctm.`CreatureID` = 250076 ORDER BY ctm.`Idx` LIMIT 1;  -- Ancient of Decay
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`)
SELECT 138177, cmi.`BoundingRadius`, cmi.`CombatReach`, 0, 71346 FROM `creature_template_model` ctm JOIN `creature_model_info` cmi ON cmi.`DisplayID` = ctm.`CreatureDisplayID` WHERE ctm.`CreatureID` = 250075 ORDER BY ctm.`Idx` LIMIT 1;  -- Gharalis the Abyssal
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`)
SELECT 136168, `BoundingRadius`, `CombatReach`, 0, 71346 FROM `creature_model_info` WHERE `DisplayID` IN (1285,1527,1528,1542,1701,1703,1704,1706,1709,1711,1712,1718,1722,1725,1729,1732,1757,1770,1771,1854,1895,1896,1898,1899,1931,1945,1956,1983,2059,2060) ORDER BY `DisplayID` LIMIT 1;
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`)
SELECT 136168, cmi.`BoundingRadius`, cmi.`CombatReach`, 0, 71346 FROM `creature_template_model` ctm JOIN `creature_model_info` cmi ON cmi.`DisplayID` = ctm.`CreatureDisplayID` WHERE ctm.`CreatureID` = 8387011 ORDER BY ctm.`Idx` LIMIT 1;  -- Elder Sendariel
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`)
SELECT 136169, `BoundingRadius`, `CombatReach`, 0, 71346 FROM `creature_model_info` WHERE `DisplayID` IN (1543,1681,1682,1700,1702,1705,1707,1708,1710,1714,1716,1717,1719,1721,1723,1726,1727,1728,1730,1733,1750,1914,1915,1916,1932,1937,1957,1980,1982,2034) ORDER BY `DisplayID` LIMIT 1;
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`)
SELECT 136169, cmi.`BoundingRadius`, cmi.`CombatReach`, 0, 71346 FROM `creature_template_model` ctm JOIN `creature_model_info` cmi ON cmi.`DisplayID` = ctm.`CreatureDisplayID` WHERE ctm.`CreatureID` = 8387012 ORDER BY ctm.`Idx` LIMIT 1;  -- Lady Starsong
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`)
SELECT 136171, `BoundingRadius`, `CombatReach`, 0, 71346 FROM `creature_model_info` WHERE `DisplayID` IN (1285,1527,1528,1542,1701,1703,1704,1706,1709,1711,1712,1718,1722,1725,1729,1732,1757,1770,1771,1854,1895,1896,1898,1899,1931,1945,1956,1983,2059,2060) ORDER BY `DisplayID` LIMIT 1;
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`)
SELECT 136171, cmi.`BoundingRadius`, cmi.`CombatReach`, 0, 71346 FROM `creature_template_model` ctm JOIN `creature_model_info` cmi ON cmi.`DisplayID` = ctm.`CreatureDisplayID` WHERE ctm.`CreatureID` = 8387013 ORDER BY ctm.`Idx` LIMIT 1;  -- Baelin Ashleaf
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`)
SELECT 137726, `BoundingRadius`, `CombatReach`, 0, 71346 FROM `creature_model_info` WHERE `DisplayID` IN (146433) ORDER BY `DisplayID` LIMIT 1;
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`)
SELECT 137726, cmi.`BoundingRadius`, cmi.`CombatReach`, 0, 71346 FROM `creature_template_model` ctm JOIN `creature_model_info` cmi ON cmi.`DisplayID` = ctm.`CreatureDisplayID` WHERE ctm.`CreatureID` = 250078 ORDER BY ctm.`Idx` LIMIT 1;  -- Nythus the Dreambound
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`)
SELECT 141938, cmi.`BoundingRadius`, cmi.`CombatReach`, 0, 71346 FROM `creature_template_model` ctm JOIN `creature_model_info` cmi ON cmi.`DisplayID` = ctm.`CreatureDisplayID` WHERE ctm.`CreatureID` = 259867 ORDER BY ctm.`Idx` LIMIT 1;  -- Chillhowl
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`)
SELECT 144287, cmi.`BoundingRadius`, cmi.`CombatReach`, 0, 71346 FROM `creature_template_model` ctm JOIN `creature_model_info` cmi ON cmi.`DisplayID` = ctm.`CreatureDisplayID` WHERE ctm.`CreatureID` = 259866 ORDER BY ctm.`Idx` LIMIT 1;  -- Well of Sorrow
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`)
SELECT 144670, `BoundingRadius`, `CombatReach`, 0, 71346 FROM `creature_model_info` WHERE `DisplayID` IN (142346) ORDER BY `DisplayID` LIMIT 1;
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`)
SELECT 144670, cmi.`BoundingRadius`, cmi.`CombatReach`, 0, 71346 FROM `creature_template_model` ctm JOIN `creature_model_info` cmi ON cmi.`DisplayID` = ctm.`CreatureDisplayID` WHERE ctm.`CreatureID` = 259907 ORDER BY ctm.`Idx` LIMIT 1;  -- Amethrax
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`)
SELECT 144154, `BoundingRadius`, `CombatReach`, 0, 71346 FROM `creature_model_info` WHERE `DisplayID` IN (15928,142058,146609) ORDER BY `DisplayID` LIMIT 1;
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`)
SELECT 144154, cmi.`BoundingRadius`, cmi.`CombatReach`, 0, 71346 FROM `creature_template_model` ctm JOIN `creature_model_info` cmi ON cmi.`DisplayID` = ctm.`CreatureDisplayID` WHERE ctm.`CreatureID` = 259902 ORDER BY ctm.`Idx` LIMIT 1;  -- Khalith the Dreadspinner
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`)
SELECT 145087, cmi.`BoundingRadius`, cmi.`CombatReach`, 0, 71346 FROM `creature_template_model` ctm JOIN `creature_model_info` cmi ON cmi.`DisplayID` = ctm.`CreatureDisplayID` WHERE ctm.`CreatureID` = 259904 ORDER BY ctm.`Idx` LIMIT 1;  -- Elder Tangleclaw
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`)
SELECT 147737, `BoundingRadius`, `CombatReach`, 0, 71346 FROM `creature_model_info` WHERE `DisplayID` IN (121735,126311,144567) ORDER BY `DisplayID` LIMIT 1;
INSERT IGNORE INTO `creature_model_info` (`DisplayID`,`BoundingRadius`,`CombatReach`,`DisplayID_Other_Gender`,`VerifiedBuild`)
SELECT 147737, cmi.`BoundingRadius`, cmi.`CombatReach`, 0, 71346 FROM `creature_template_model` ctm JOIN `creature_model_info` cmi ON cmi.`DisplayID` = ctm.`CreatureDisplayID` WHERE ctm.`CreatureID` = 274411 ORDER BY ctm.`Idx` LIMIT 1;  -- Fungus

-- 2) live models
DELETE FROM `creature_template_model` WHERE `CreatureID` IN (249790,249787,253861,250074,250076,250075,8387011,8387012,8387013,250078,259867,259866,259907,259902,259904,274411);
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(249790,0,136071,2.5,1.0,71346),
(249787,0,136065,1.75,1.0,71346),
(253861,0,138023,1.7,1.0,71346),
(250074,0,136167,1.8,1.0,71346),
(250076,0,137771,2.0,1.0,71346),
(250075,0,138177,5.0,1.0,71346),
(8387011,0,136168,1.7,1.0,71346),
(8387012,0,136169,1.7,1.0,71346),
(8387013,0,136171,1.75,1.0,71346),
(250078,0,137726,1.0,1.0,71346),
(259867,0,141938,3.0,1.0,71346),
(259866,0,144287,4.0,1.0,71346),
(259907,0,144670,2.0,1.0,71346),
(259902,0,144154,1.0,1.0,71346),
(259904,0,145087,1.0,1.0,71346),
(274411,0,147737,1.0,1.0,71346);

-- 3) live names, titles and creature types (1 Beast, 2 Dragonkin, 4 Elemental, 5 Giant, 6 Undead, 7 Humanoid)
UPDATE `creature_template` SET `name` = 'Bandalar, Summit Guardian', `subname` = NULL, `type` = 7 WHERE `entry` = 249790;
UPDATE `creature_template` SET `name` = 'Anara Chillwind', `subname` = 'Priestess of the Eclipse', `type` = 7 WHERE `entry` = 249787;
UPDATE `creature_template` SET `name` = 'Elder Minderel', `subname` = NULL, `type` = 7 WHERE `entry` = 253861;
UPDATE `creature_template` SET `name` = 'Tracker Stillwind', `subname` = NULL, `type` = 7 WHERE `entry` = 250074;
UPDATE `creature_template` SET `name` = 'Ancient of Decay', `subname` = NULL, `type` = 4 WHERE `entry` = 250076;
UPDATE `creature_template` SET `name` = 'Gharalis the Abyssal', `subname` = NULL, `type` = 6 WHERE `entry` = 250075;
UPDATE `creature_template` SET `name` = 'Elder Sendariel', `subname` = 'Druid of Thorns', `type` = 7 WHERE `entry` = 8387011;
UPDATE `creature_template` SET `name` = 'Lady Starsong', `subname` = 'Augur of Thorns', `type` = 7 WHERE `entry` = 8387012;
UPDATE `creature_template` SET `name` = 'Baelin Ashleaf', `subname` = 'Naturalist of Thorns', `type` = 7 WHERE `entry` = 8387013;
UPDATE `creature_template` SET `name` = 'Nythus the Dreambound', `subname` = NULL, `type` = 2 WHERE `entry` = 250078;
UPDATE `creature_template` SET `name` = 'Chillhowl', `subname` = NULL, `type` = 1 WHERE `entry` = 259867;
UPDATE `creature_template` SET `name` = 'Well of Sorrow', `subname` = NULL, `type` = 4 WHERE `entry` = 259866;
UPDATE `creature_template` SET `name` = 'Amethrax', `subname` = NULL, `type` = 5 WHERE `entry` = 259907;
UPDATE `creature_template` SET `name` = 'Khalith the Dreadspinner', `subname` = NULL, `type` = 1 WHERE `entry` = 259902;
UPDATE `creature_template` SET `name` = 'Elder Tangleclaw', `subname` = NULL, `type` = 7 WHERE `entry` = 259904;
UPDATE `creature_template` SET `name` = 'Fungus', `subname` = NULL WHERE `entry` = 274411;

-- 4) health multipliers (old value -> new)
UPDATE `creature_classic_stats` SET `health_multiplier` = 252 WHERE `entry` = 249790; -- Bandalar, Summit Guardian: 325 -> 252
UPDATE `creature_classic_stats` SET `health_multiplier` = 216 WHERE `entry` = 249787; -- Anara Chillwind: 350 -> 216
UPDATE `creature_classic_stats` SET `health_multiplier` = 213 WHERE `entry` = 253861; -- Elder Minderel: 350 -> 213
UPDATE `creature_classic_stats` SET `health_multiplier` = 309 WHERE `entry` = 250074; -- Tracker Stillwind: 350 -> 309
UPDATE `creature_classic_stats` SET `health_multiplier` = 265 WHERE `entry` = 250076; -- Ancient of Decay: 375 -> 265
UPDATE `creature_classic_stats` SET `health_multiplier` = 81 WHERE `entry` = 250075; -- Gharalis the Abyssal: 400 -> 81
UPDATE `creature_classic_stats` SET `health_multiplier` = 447 WHERE `entry` = 8387011; -- Elder Sendariel: 175 -> 447 (live 4 x 525 / 3)
UPDATE `creature_classic_stats` SET `health_multiplier` = 447 WHERE `entry` = 8387012; -- Lady Starsong: 175 -> 447 (live 4 x 525 / 3)
UPDATE `creature_classic_stats` SET `health_multiplier` = 447 WHERE `entry` = 8387013; -- Baelin Ashleaf: 175 -> 447 (live 4 x 525 / 3)
UPDATE `creature_classic_stats` SET `health_multiplier` = 447 WHERE `entry` = 250078; -- Nythus the Dreambound: 450 -> 447
UPDATE `creature_classic_stats` SET `health_multiplier` = 286 WHERE `entry` = 259867; -- Chillhowl: 210 -> 286
UPDATE `creature_classic_stats` SET `health_multiplier` = 308 WHERE `entry` = 259866; -- Well of Sorrow: 245 -> 308
UPDATE `creature_classic_stats` SET `health_multiplier` = 314 WHERE `entry` = 259907; -- Amethrax: 280 -> 314
UPDATE `creature_classic_stats` SET `health_multiplier` = 125 WHERE `entry` = 259902; -- Khalith the Dreadspinner: 245 -> 125
UPDATE `creature_classic_stats` SET `health_multiplier` = 209 WHERE `entry` = 259904; -- Elder Tangleclaw: 262 -> 209

-- 5) Check: every boss should show its new name, model and a BoundingRadius (no NULLs)
SELECT ct.`entry`, ct.`name`, ct.`subname`, ct.`type`, ctm.`CreatureDisplayID`, ctm.`DisplayScale`, cmi.`BoundingRadius`, cmi.`CombatReach`, cs.`health_multiplier`
FROM `creature_template` ct
LEFT JOIN `creature_template_model` ctm ON ctm.`CreatureID` = ct.`entry` AND ctm.`Idx` = 0
LEFT JOIN `creature_model_info` cmi ON cmi.`DisplayID` = ctm.`CreatureDisplayID`
LEFT JOIN `creature_classic_stats` cs ON cs.`entry` = ct.`entry`
WHERE ct.`entry` IN (249790,249787,253861,250074,250076,250075,8387011,8387012,8387013,250078,259867,259866,259907,259902,259904,274411)
ORDER BY ct.`entry`;
