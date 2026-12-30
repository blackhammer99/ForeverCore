-- Metro: re-apply the open-world respawn times and the rare XP after ForeverCore 0.1.45. FOR THE WORLD DATABASE (forever_world).
--
-- Why: the respawn and rare XP files ran on the rows that existed then. 0.1.45 adds many open-world spawns and creatures, and
-- deletes and inserts others again, which puts their upstream respawn time and XP back.
--
-- Same rules and the same backup tables as 2026_12_22_90_world_metro_reapply_after_0144.sql. New in this one: where upstream changed
-- the respawn time or XP of a row we already had, the backup takes upstream's new value first (steps 1 and 3).
-- The file name is dated 2027_01_24 because upstream's 0.1.45 files go up to 2027_01_24_04 and this one must run after them.
-- Safe to run again.

USE forever_world;

-- 1) Respawn: spawns upstream gave another time since our last run. 30 minutes or longer: keep upstream's time. Shorter: that is the new original.
DELETE b
FROM `metro_respawn_backup` b
JOIN `creature` c ON c.`guid` = b.`guid`
WHERE c.`map` IN (0, 1, 2991)
  AND c.`spawntimesecs` >= 1800
  AND c.`spawntimesecs` <> GREATEST(1800, b.`spawntimesecs` * 5);

UPDATE `metro_respawn_backup` b
JOIN `creature` c ON c.`guid` = b.`guid`
SET b.`spawntimesecs` = c.`spawntimesecs`
WHERE c.`map` IN (0, 1, 2991)
  AND c.`spawntimesecs` > 0
  AND c.`spawntimesecs` < 1800;

-- 2) Respawn: new spawns get their original time backed up, then every backed-up open-world spawn gets x5, minimum 30 min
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

-- 3) Rare XP: a Rare / Rare Elite that is not at 8 now was written by upstream: that is its new original value
UPDATE `metro_backup_rare_xp` b
JOIN `creature_template` ct ON ct.`entry` = b.`entry`
SET b.`ExperienceModifier` = ct.`ExperienceModifier`
WHERE ct.`Classification` IN (2, 4)
  AND ct.`ExperienceModifier` > 0
  AND ct.`ExperienceModifier` <> 8;

-- 4) Rare XP: back up the original value of any creature that is now Rare / Rare Elite, then give every one of them 8x
INSERT IGNORE INTO `metro_backup_rare_xp` (`entry`, `Classification`, `ExperienceModifier`)
SELECT `entry`, `Classification`, `ExperienceModifier`
FROM `creature_template`
WHERE `Classification` IN (2, 4) AND `ExperienceModifier` > 0;

UPDATE `creature_template`
SET `ExperienceModifier` = 8
WHERE `Classification` IN (2, 4) AND `ExperienceModifier` > 0;

-- 5) Rare XP: creatures that are no longer Rare / Rare Elite go back to their original value
UPDATE `creature_template` ct
JOIN `metro_backup_rare_xp` b ON b.`entry` = ct.`entry`
SET ct.`ExperienceModifier` = b.`ExperienceModifier`
WHERE ct.`Classification` NOT IN (2, 4)
  AND ct.`ExperienceModifier` = 8;
