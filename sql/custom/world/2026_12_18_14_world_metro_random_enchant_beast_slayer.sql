-- Metro: Beast Slayer (enchantment 8822, hotfix file 2026_12_18_14_hotfixes_metro_random_enchant_beast_slayer.sql) in the
-- mod-random-enchants low tier only: the early pool at item level 0-50, beside the +2% zone buckets 8801-8806. Armor and
-- weapons alike (class ANY), like the zone buckets. FOR THE WORLD DATABASE (forever_world). Safe to run again.

DELETE FROM `item_enchantment_random_early_pool` WHERE `enchantID` = 8822;
INSERT INTO `item_enchantment_random_early_pool` (`enchantID`,`min_item_level`,`max_item_level`,`class`,`exclusiveSubClass`,`subclass_mask`,`enabled`,`label`) VALUES
(8822,0,50,'ANY',NULL,0,1,'+4 physical damage against Beasts');

SELECT `enchantID`, `min_item_level`, `max_item_level`, `class`, `label` FROM `item_enchantment_random_early_pool` WHERE `enchantID` BETWEEN 8801 AND 8822 AND `min_item_level` = 0;
