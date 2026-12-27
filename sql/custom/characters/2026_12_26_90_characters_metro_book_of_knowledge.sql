-- Metro: Book of Knowledge (src/modules/mod-book-of-knowledge), characters side. FOR THE CHARACTERS DATABASE (forever_characters).
-- The points each character has collected. Chapter 1 = Attributes, entry = the stat (0 Strength, 1 Agility, 2 Stamina,
-- 3 Intellect, 4 Spirit). Later chapters (elements, sets, utility) use the same table.
-- Safe to run again: it never deletes saved points.

CREATE TABLE IF NOT EXISTS `character_book_of_knowledge` (
  `guid` bigint unsigned NOT NULL DEFAULT '0' COMMENT 'characters.guid',
  `chapter` tinyint unsigned NOT NULL DEFAULT '0' COMMENT '1 = Attributes',
  `entry` int unsigned NOT NULL DEFAULT '0' COMMENT 'Chapter 1: 0 Strength, 1 Agility, 2 Stamina, 3 Intellect, 4 Spirit',
  `points` int unsigned NOT NULL DEFAULT '0' COMMENT 'Points collected',
  PRIMARY KEY (`guid`,`chapter`,`entry`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
