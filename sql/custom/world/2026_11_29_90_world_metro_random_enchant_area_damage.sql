-- Metro: puts the area damage enchantments (8801-8821, hotfixes file 2026_11_29_90_hotfixes_metro_random_enchant_area_damage.sql)
-- into the mod-random-enchants pools. FOR THE WORLD DATABASE.
--   low tier    item level 0-50 (early pool):          8801-8806  +2% zone buckets
--   middle tier item level 27-50 (early pool):         8807-8815  +3% biomes
--   top tier    item level 51+ (quality tiers 1-5):    8807-8815  +3% biomes and 8816-8821 +5% end-game dungeons
-- Armor and weapons alike (class ANY). Safe to run again.

DELETE FROM `item_enchantment_random_early_pool` WHERE `enchantID` BETWEEN 8801 AND 8821;
INSERT INTO `item_enchantment_random_early_pool` (`enchantID`,`min_item_level`,`max_item_level`,`class`,`exclusiveSubClass`,`subclass_mask`,`enabled`,`label`) VALUES
(8801,0,50,'ANY',NULL,0,1,'+2% damage in Elwynn Forest, Westfall, Redridge Mountains and The Deadmines'),
(8802,0,50,'ANY',NULL,0,1,'+2% damage in Tirisfal Glades, Silverpine Forest and Shadowfang Keep'),
(8803,0,50,'ANY',NULL,0,1,'+2% damage in The Barrens and Stonetalon Mountains'),
(8804,0,50,'ANY',NULL,0,1,'+2% damage in Silverpine Forest and Hillsbrad Foothills'),
(8805,0,50,'ANY',NULL,0,1,'+2% damage in Ashenvale, Darkshore and Teldrassil'),
(8806,0,50,'ANY',NULL,0,1,'+2% damage in Dun Morogh, Loch Modan and the Wetlands'),
(8807,27,50,'ANY',NULL,0,1,'+3% damage in Forest and Grassland areas'),
(8808,27,50,'ANY',NULL,0,1,'+3% damage in Mountainous areas'),
(8809,27,50,'ANY',NULL,0,1,'+3% damage in Wasteland areas'),
(8810,27,50,'ANY',NULL,0,1,'+3% damage in Haunted areas'),
(8811,27,50,'ANY',NULL,0,1,'+3% damage in Cavernous or Underground areas'),
(8812,27,50,'ANY',NULL,0,1,'+3% damage in a Stronghold or City'),
(8813,27,50,'ANY',NULL,0,1,'+3% damage in Swamp areas'),
(8814,27,50,'ANY',NULL,0,1,'+3% damage in Desert areas'),
(8815,27,50,'ANY',NULL,0,1,'+3% damage in Snowy areas');

DELETE FROM `item_enchantment_random_tiers` WHERE `enchantID` BETWEEN 8801 AND 8821;
INSERT INTO `item_enchantment_random_tiers` (`enchantID`,`tier`,`class`,`exclusiveSubClass`) VALUES
(8807,1,'ANY',NULL), -- +3% damage in Forest and Grassland areas
(8807,2,'ANY',NULL),
(8807,3,'ANY',NULL),
(8807,4,'ANY',NULL),
(8807,5,'ANY',NULL),
(8808,1,'ANY',NULL), -- +3% damage in Mountainous areas
(8808,2,'ANY',NULL),
(8808,3,'ANY',NULL),
(8808,4,'ANY',NULL),
(8808,5,'ANY',NULL),
(8809,1,'ANY',NULL), -- +3% damage in Wasteland areas
(8809,2,'ANY',NULL),
(8809,3,'ANY',NULL),
(8809,4,'ANY',NULL),
(8809,5,'ANY',NULL),
(8810,1,'ANY',NULL), -- +3% damage in Haunted areas
(8810,2,'ANY',NULL),
(8810,3,'ANY',NULL),
(8810,4,'ANY',NULL),
(8810,5,'ANY',NULL),
(8811,1,'ANY',NULL), -- +3% damage in Cavernous or Underground areas
(8811,2,'ANY',NULL),
(8811,3,'ANY',NULL),
(8811,4,'ANY',NULL),
(8811,5,'ANY',NULL),
(8812,1,'ANY',NULL), -- +3% damage in a Stronghold or City
(8812,2,'ANY',NULL),
(8812,3,'ANY',NULL),
(8812,4,'ANY',NULL),
(8812,5,'ANY',NULL),
(8813,1,'ANY',NULL), -- +3% damage in Swamp areas
(8813,2,'ANY',NULL),
(8813,3,'ANY',NULL),
(8813,4,'ANY',NULL),
(8813,5,'ANY',NULL),
(8814,1,'ANY',NULL), -- +3% damage in Desert areas
(8814,2,'ANY',NULL),
(8814,3,'ANY',NULL),
(8814,4,'ANY',NULL),
(8814,5,'ANY',NULL),
(8815,1,'ANY',NULL), -- +3% damage in Snowy areas
(8815,2,'ANY',NULL),
(8815,3,'ANY',NULL),
(8815,4,'ANY',NULL),
(8815,5,'ANY',NULL),
(8816,1,'ANY',NULL), -- +5% damage in Blackrock Mountain
(8816,2,'ANY',NULL),
(8816,3,'ANY',NULL),
(8816,4,'ANY',NULL),
(8816,5,'ANY',NULL),
(8817,1,'ANY',NULL), -- +5% damage in Dire Maul
(8817,2,'ANY',NULL),
(8817,3,'ANY',NULL),
(8817,4,'ANY',NULL),
(8817,5,'ANY',NULL),
(8818,1,'ANY',NULL), -- +5% damage in Scholomance and Stratholme
(8818,2,'ANY',NULL),
(8818,3,'ANY',NULL),
(8818,4,'ANY',NULL),
(8818,5,'ANY',NULL),
(8819,1,'ANY',NULL), -- +5% damage in Blackmaw Hold
(8819,2,'ANY',NULL),
(8819,3,'ANY',NULL),
(8819,4,'ANY',NULL),
(8819,5,'ANY',NULL),
(8820,1,'ANY',NULL), -- +5% damage in The Shaper's Terrace
(8820,2,'ANY',NULL),
(8820,3,'ANY',NULL),
(8820,4,'ANY',NULL),
(8820,5,'ANY',NULL),
(8821,1,'ANY',NULL), -- +5% damage in The Drowned City
(8821,2,'ANY',NULL),
(8821,3,'ANY',NULL),
(8821,4,'ANY',NULL),
(8821,5,'ANY',NULL);
