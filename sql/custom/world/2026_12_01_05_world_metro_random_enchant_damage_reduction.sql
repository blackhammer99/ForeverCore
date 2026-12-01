-- Metro: puts the Damage Reduction enchantments (8964-8970, hotfixes file 2026_12_01_05_hotfixes_metro_random_enchant_damage_reduction.sql)
-- into the mod-random-enchants pools. FOR THE WORLD DATABASE. Armor only (weapons keep their offensive rolls).
--   early pool (item level below 51):  8964 +0.5% at 0-26, 8965 +1% at 27-50
--   quality tiers (item level 51+):    8966 +1% tier 1, 8967 +1.5% tier 2, 8968 +2% tier 3, 8969 +2.5% tier 4, 8970 +3% tier 5
-- Safe to run again.

DELETE FROM `item_enchantment_random_early_pool` WHERE `enchantID` BETWEEN 8964 AND 8970;
INSERT INTO `item_enchantment_random_early_pool` (`enchantID`,`min_item_level`,`max_item_level`,`class`,`exclusiveSubClass`,`subclass_mask`,`enabled`,`label`) VALUES
(8964,0,26,'ARMOR',NULL,0,1,'+0.5% Damage Reduction'),
(8965,27,50,'ARMOR',NULL,0,1,'+1% Damage Reduction');

DELETE FROM `item_enchantment_random_tiers` WHERE `enchantID` BETWEEN 8964 AND 8970;
INSERT INTO `item_enchantment_random_tiers` (`enchantID`,`tier`,`class`,`exclusiveSubClass`) VALUES
(8966,1,'ARMOR',NULL), -- +1% Damage Reduction
(8967,2,'ARMOR',NULL), -- +1.5% Damage Reduction
(8968,3,'ARMOR',NULL), -- +2% Damage Reduction
(8969,4,'ARMOR',NULL), -- +2.5% Damage Reduction
(8970,5,'ARMOR',NULL); -- +3% Damage Reduction
