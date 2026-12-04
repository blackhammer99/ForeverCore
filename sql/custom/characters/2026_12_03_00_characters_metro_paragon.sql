-- Metro: paragon leveling (src/modules/mod-paragon), characters side. FOR THE CHARACTERS DATABASE.
-- XP earned towards the next paragon level, per character (the paragon levels themselves are hidden quests in
-- character_queststatus_rewarded). Safe to run again: it never deletes saved progress.

CREATE TABLE IF NOT EXISTS `character_paragon` (
  `guid` bigint unsigned NOT NULL DEFAULT '0' COMMENT 'characters.guid',
  `xp` int unsigned NOT NULL DEFAULT '0' COMMENT 'XP towards the next paragon level',
  PRIMARY KEY (`guid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
