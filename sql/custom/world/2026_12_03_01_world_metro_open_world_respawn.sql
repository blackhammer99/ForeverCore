-- Metro: open-world respawn times, matching the AzerothCore server. FOR THE WORLD DATABASE (forever_world).
-- Rule (same as AzerothCore): every creature on the open-world maps that respawns faster than 30 minutes
-- gets its respawn time multiplied by 5, with a 30 minute (1800 second) minimum.
--   Examples: 5 min -> 30 min, 6 min -> 30 min, 8:20 -> 41:40, 10 min -> 50 min, 15 min -> 75 min.
-- Open-world maps: 0 (Eastern Kingdoms), 1 (Kalimdor), 2991 (the third map upstream treats as open world).
-- Not touched: dungeons, raids, battlegrounds, other maps, anything already 30 min or longer,
-- spawns with a respawn time of 0, and all gameobjects (herbs, ore, chests, Waylaid Crates).
--
-- The original times are saved in metro_respawn_backup, so this file is safe to run again
-- (it always works from the original time, never multiplies twice).
-- To undo it later, run this in forever_world:
--   UPDATE creature c JOIN metro_respawn_backup b ON b.guid = c.guid SET c.spawntimesecs = b.spawntimesecs;

CREATE TABLE IF NOT EXISTS `metro_respawn_backup` (
  `guid` BIGINT UNSIGNED NOT NULL,
  `spawntimesecs` INT UNSIGNED NOT NULL,
  PRIMARY KEY (`guid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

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
