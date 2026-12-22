-- Metro: re-apply the open-world respawn times and the rare XP after ForeverCore 0.1.44. FOR THE WORLD DATABASE (forever_world).
--
-- Why: the respawn and rare XP files ran on the rows that existed then. 0.1.44 adds or re-inserts rows they never saw:
--   * new open-world spawns with a 5 minute respawn (48188002 Thera Duskwhisper, 48199500, and any other under 30 minutes).
--   * creature_template rows that 0.1.44 deletes and inserts again, which would lose the 8x if they are Rare / Rare Elite.
--
-- Same rules and the same backup tables as 2026_12_12_90_world_metro_reapply_after_0142.sql. Safe to run again.
-- Must run AFTER Karrz1's 0.1.44 files (update_to_0144.cmd copies it into sql\custom\world after the merge).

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
