-- Metro: the random enchant pool gives school spell damage instead of all-school spell damage. FOR THE WORLD DATABASE (forever_world).
-- Checked in the client's SpellItemEnchantment.db2 / SpellEffect.db2: these are the only pool enchants that add damage to every school.
--   early pool (item level below 51): 430 "+9 Spell Power" (damage and healing +9), 2910 "+3 Spell Power" (stat 45, our hotfix row)
--   quality tiers (item level 51+):   431 damage and healing +11 (tier 2), 432 +12 (tier 3),
--                                      2587 +13/Intellect +15, 2588 +18/Spell Hit +1%, 2589 +18/Stamina +10 (tier 3)
-- 430, 2910, 431 and 432 are only removed: both pools already hold every school at 1-14 (early) and 10-53 (tiers 2-5).
-- 2587-2589 become 9901-9918 (hotfix file 2026_12_19_00_hotfixes_metro_random_enchant_school_combos.sql), one per school, tier 3.
-- Not touched: the "Increases Healing" / "+N Healing Spells" rolls (206-212, 2313-2344, 2434, 2590) give healing only, no damage.
-- To undo: the old rows are in 2026_11_27_90_world_metro_random_enchants.sql. Safe to run again.

DELETE FROM `item_enchantment_random_early_pool` WHERE `enchantID` IN (430,2910);

DELETE FROM `item_enchantment_random_tiers` WHERE `enchantID` IN (431,432,2587,2588,2589);
DELETE FROM `item_enchantment_random_tiers` WHERE `enchantID` BETWEEN 9901 AND 9918;
INSERT INTO `item_enchantment_random_tiers` (`enchantID`,`tier`,`class`,`exclusiveSubClass`) VALUES
(9901,3,'ANY',NULL), -- Fire Spell Damage +16/Intellect +15
(9902,3,'ANY',NULL), -- Frost Spell Damage +16/Intellect +15
(9903,3,'ANY',NULL), -- Nature Spell Damage +16/Intellect +15
(9904,3,'ANY',NULL), -- Shadow Spell Damage +16/Intellect +15
(9905,3,'ANY',NULL), -- Arcane Spell Damage +16/Intellect +15
(9906,3,'ANY',NULL), -- Holy Spell Damage +16/Intellect +15
(9907,3,'ANY',NULL), -- Fire Spell Damage +23/Spell Hit +1%
(9908,3,'ANY',NULL), -- Frost Spell Damage +23/Spell Hit +1%
(9909,3,'ANY',NULL), -- Nature Spell Damage +23/Spell Hit +1%
(9910,3,'ANY',NULL), -- Shadow Spell Damage +23/Spell Hit +1%
(9911,3,'ANY',NULL), -- Arcane Spell Damage +23/Spell Hit +1%
(9912,3,'ANY',NULL), -- Holy Spell Damage +23/Spell Hit +1%
(9913,3,'ANY',NULL), -- Fire Spell Damage +23/Stamina +10
(9914,3,'ANY',NULL), -- Frost Spell Damage +23/Stamina +10
(9915,3,'ANY',NULL), -- Nature Spell Damage +23/Stamina +10
(9916,3,'ANY',NULL), -- Shadow Spell Damage +23/Stamina +10
(9917,3,'ANY',NULL), -- Arcane Spell Damage +23/Stamina +10
(9918,3,'ANY',NULL); -- Holy Spell Damage +23/Stamina +10

-- Check: should return no rows
SELECT `enchantID` FROM `item_enchantment_random_early_pool` WHERE `enchantID` IN (430,2910)
UNION ALL
SELECT `enchantID` FROM `item_enchantment_random_tiers` WHERE `enchantID` IN (431,432,2587,2588,2589);

-- Check: should return 18
SELECT COUNT(*) AS SchoolComboRows FROM `item_enchantment_random_tiers` WHERE `enchantID` BETWEEN 9901 AND 9918 AND `tier` = 3;
