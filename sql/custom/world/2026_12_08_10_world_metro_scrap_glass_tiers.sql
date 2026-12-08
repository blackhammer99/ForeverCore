-- Metro: Scrap Gear glass tiers, loot. FOR THE WORLD DATABASE (forever_world).
-- Needs the hotfix file 2026_12_08_10_hotfixes_metro_scrap_glass_tiers.sql (Murky Glass 990173, Radiant Glass 990174) and the
-- updated src/modules/mod-jewelcrafting/ScrapGear.cpp. Every glass always gives 1-3 Shards of Glass (990108), unchanged.
-- The stones in each glass share loot group 1 and their chances add up to 100, so the core always picks exactly one.
--   990173 Murky Glass (from green items):     990103 Stone of Empowerment (+2) 100%
--   990109 Brilliant Glass (from blue items):  990103 (+2) 75% | 990104 Greater (+5) 25%
--   990174 Radiant Glass (from epic+ items):   990104 Greater (+5) 65% | 990105 Superior (+10) 20% | 990106 Major (+15) 13% | 990107 Grand (+25) 2%
-- This replaces Brilliant Glass's old loot (74/13/8/4/1 over all five stones) from 2026_11_30_02_world_metro_brilliant_glass.sql.
-- Columns as that file (the ones LootMgr.cpp reads). Safe to run again.

DELETE FROM `item_loot_template` WHERE `Entry` IN (990173, 990109, 990174);
INSERT INTO `item_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`) VALUES
-- Murky Glass
(990173,0,990108,100,0,1,0,1,3),
(990173,0,990103,100,0,1,1,1,1),
-- Brilliant Glass
(990109,0,990108,100,0,1,0,1,3),
(990109,0,990103,75,0,1,1,1,1),
(990109,0,990104,25,0,1,1,1,1),
-- Radiant Glass
(990174,0,990108,100,0,1,0,1,3),
(990174,0,990104,65,0,1,1,1,1),
(990174,0,990105,20,0,1,1,1,1),
(990174,0,990106,13,0,1,1,1,1),
(990174,0,990107,2,0,1,1,1,1);
