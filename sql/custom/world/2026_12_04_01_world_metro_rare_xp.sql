-- ForeverCore: rare and rare-elite creatures give 8x kill experience
-- Matches the AzerothCore server: ExperienceModifier = 8 on rank 2 (Rare Elite) and rank 4 (Rare).
-- ForeverCore names the column `Classification` (AzerothCore calls it `rank`); the values are the same:
--   2 = Rare Elite, 4 = Rare.
-- The core's normal elite bonus still stacks on top, exactly like AzerothCore:
--   Rare       = 8x
--   Rare Elite = 8x * 2   = 16x in the open world (8x * 2.5 = 20x in 5-player dungeons on ForeverCore)
-- Creatures with ExperienceModifier 0 (deliberately no XP) are left alone.
-- Safe to run more than once: the backup keeps the ORIGINAL values from the first run.

USE forever_world;

-- 1) Backup of the original values (for undo)
CREATE TABLE IF NOT EXISTS `metro_backup_rare_xp` (
  `entry` INT UNSIGNED NOT NULL,
  `Classification` TINYINT UNSIGNED NOT NULL,
  `ExperienceModifier` FLOAT NOT NULL,
  PRIMARY KEY (`entry`)
);

INSERT IGNORE INTO `metro_backup_rare_xp` (`entry`, `Classification`, `ExperienceModifier`)
SELECT `entry`, `Classification`, `ExperienceModifier`
FROM `creature_template`
WHERE `Classification` IN (2, 4) AND `ExperienceModifier` > 0;

-- 2) Apply 8x
UPDATE `creature_template`
SET `ExperienceModifier` = 8
WHERE `Classification` IN (2, 4) AND `ExperienceModifier` > 0;

-- 3) Verify (should show only 8, plus any 0 rows that were left alone)
SELECT `Classification`,
       CASE `Classification` WHEN 2 THEN 'Rare Elite' WHEN 4 THEN 'Rare' END AS RankName,
       `ExperienceModifier`,
       COUNT(*) AS Creatures
FROM `creature_template`
WHERE `Classification` IN (2, 4)
GROUP BY `Classification`, `ExperienceModifier`
ORDER BY `Classification`, Creatures DESC;

-- UNDO (only if you ever want the old values back):
-- UPDATE `creature_template` ct
-- JOIN `metro_backup_rare_xp` b ON b.`entry` = ct.`entry`
-- SET ct.`ExperienceModifier` = b.`ExperienceModifier`;
