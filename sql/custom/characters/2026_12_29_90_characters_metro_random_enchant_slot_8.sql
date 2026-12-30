-- Metro: random enchants leave enchantment slot 8. FOR THE CHARACTERS DATABASE (forever_characters).
--
-- Why: our random enchants sit in slots 8, 9 and 10 (RandomEnchants.Slots in zz-metro.conf). Since ForeverCore 0.1.45 poisons and shaman
-- imbues use slot 8, so the first one put on a weapon would replace its random enchant for good. This moves the enchant in slot 8 to the
-- free slot 11, on every item (worn, bags, bank, mail, auctions). RandomEnchants.Slots becomes "9,10,11" at the same time.
--
-- `enchantments` holds 13 slots x 3 numbers (id, duration, charges) with a space after each. A random enchant has no duration and no
-- charges; a poison or imbue has a duration, so this never moves one. The old text of every changed item is kept in
-- `metro_item_enchant_slot8_backup`. Safe to run again: a moved item has slot 8 empty.

CREATE TABLE IF NOT EXISTS `metro_item_enchant_slot8_backup` (
  `guid` bigint unsigned NOT NULL COMMENT 'item_instance.guid',
  `enchantments` text NOT NULL COMMENT 'item_instance.enchantments before the move',
  PRIMARY KEY (`guid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

INSERT IGNORE INTO `metro_item_enchant_slot8_backup` (`guid`, `enchantments`)
SELECT `guid`, `enchantments`
FROM `item_instance`
WHERE TRIM(`enchantments`) REGEXP '^([0-9-]+ ){24}[1-9][0-9]* 0 0 ([0-9-]+ ){6}0 0 0( [0-9-]+){3}$';

UPDATE `item_instance`
SET `enchantments` = CONCAT(
    SUBSTRING_INDEX(TRIM(`enchantments`), ' ', 24),                                 -- slots 0 to 7 as they are
    ' 0 0 0 ',                                                                      -- slot 8 empty
    SUBSTRING_INDEX(SUBSTRING_INDEX(TRIM(`enchantments`), ' ', 33), ' ', -6),       -- slots 9 and 10 as they are
    ' ',
    SUBSTRING_INDEX(SUBSTRING_INDEX(TRIM(`enchantments`), ' ', 25), ' ', -1),       -- slot 11: the enchant from slot 8
    ' 0 0 ',
    SUBSTRING_INDEX(TRIM(`enchantments`), ' ', -3),                                 -- slot 12 as it is
    ' ')
WHERE TRIM(`enchantments`) REGEXP '^([0-9-]+ ){24}[1-9][0-9]* 0 0 ([0-9-]+ ){6}0 0 0( [0-9-]+){3}$';
