-- Metro: re-apply the open-world respawn times and the rare XP after ForeverCore 0.1.42. FOR THE WORLD DATABASE (forever_world).
--
-- Why: 2026_12_03_01_world_metro_open_world_respawn.sql and 2026_12_04_01_world_metro_rare_xp.sql ran once, on the rows that
-- existed then. 0.1.42 adds rows they never saw:
--   * 26 new or re-inserted open-world spawns with a respawn under 30 minutes (Powering the Pylons 16, Menethil Giant
--     Crocolisks 6, Hyjal portal guards 3, one sniff fix).
--   * 2026_12_11_92_world_forever_levels_and_ranks_as_live.sql (and the Rider of the Plaguelands file) change some ranks:
--     newly Rare / Rare Elite (no 8x yet): 3736, 7846, 14454, 14457, 14461, 14464
--     no longer Rare Elite (still 8x):      639, 9025, 9736
--
-- Save this file in D:\ForeverCore\sql\custom\world only AFTER the 0.1.42 merge, so it runs after Karrz1's new files.
-- Same rules and the same backup tables as the two original files. Safe to run again.

USE forever_world;

-- 1) Respawn: new spawns get their original time backed up, then every backed-up open-world spawn gets x5, minimum 30 min
INSERT IGNORE INTO `metro_respawn_backup` (`guid`, `spawntimesecs`)
SELECT `guid`, `spawntimesecs`
FROM `creature`
WHERE `map` IN (0, 1, 2991)
  AND `spawntimesecs` > 0
  AND `spawntimesecs` < 1800;

UPDATE `creature` c
JOIN `metro_respawn_backup` b ON b.`guid` = c.`guid`
SET c.`spawntimesecs` = GREATEST(1800, b.`spawntimesecs` * 5)
WHERE c.`map` IN (0, 1, 2991);

-- 2) Rare XP: back up the original value of any creature that is now Rare / Rare Elite, then give every one of them 8x
INSERT IGNORE INTO `metro_backup_rare_xp` (`entry`, `Classification`, `ExperienceModifier`)
SELECT `entry`, `Classification`, `ExperienceModifier`
FROM `creature_template`
WHERE `Classification` IN (2, 4) AND `ExperienceModifier` > 0;

UPDATE `creature_template`
SET `ExperienceModifier` = 8
WHERE `Classification` IN (2, 4) AND `ExperienceModifier` > 0;

-- 3) Rare XP: creatures that are no longer Rare / Rare Elite go back to their original value
UPDATE `creature_template` ct
JOIN `metro_backup_rare_xp` b ON b.`entry` = ct.`entry`
SET ct.`ExperienceModifier` = b.`ExperienceModifier`
WHERE ct.`Classification` NOT IN (2, 4)
  AND ct.`ExperienceModifier` = 8;

-- 4) Check: open-world spawns still under 30 minutes (should be 0)
SELECT COUNT(*) AS OpenWorldSpawnsUnder30Min
FROM `creature`
WHERE `map` IN (0, 1, 2991) AND `spawntimesecs` > 0 AND `spawntimesecs` < 1800;

-- 5) Check: the nine creatures 0.1.42 changed (Rare = 4, Rare Elite = 2; those two should show 8)
SELECT `entry`, `name`, `Classification`, `ExperienceModifier`
FROM `creature_template`
WHERE `entry` IN (639, 3736, 7846, 9025, 9736, 14454, 14457, 14461, 14464)
ORDER BY `entry`;
