-- Metro: Book of Knowledge, half the chance for Virulent Bloom. FOR THE WORLD DATABASE (forever_world).
-- New column metro_book_page_source.factor: multiplies the creature's chance by level and rank (1 = normal, 0.5 = half).
-- It does nothing on rows that have a chance of their own. All rows of one creature and method should have the same factor.
-- Plants and venomous creatures (item 998003, not bosses) get 0.5: there are far more of them than of any other group.
-- Wind and rock elementals and all bosses keep the normal chance. Safe to run again.

SET @missing := (SELECT COUNT(*) = 0 FROM information_schema.COLUMNS WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'metro_book_page_source' AND COLUMN_NAME = 'factor');
SET @sql := IF(@missing, 'ALTER TABLE `metro_book_page_source` ADD COLUMN `factor` FLOAT NOT NULL DEFAULT 1 COMMENT ''Multiplies the chance by level and rank'' AFTER `chance`', 'DO 0');
PREPARE stmt FROM @sql;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

UPDATE `metro_book_page_source` SET `factor` = 0.5 WHERE `item` = 998003 AND `method` = 0 AND `boss` = 0;
