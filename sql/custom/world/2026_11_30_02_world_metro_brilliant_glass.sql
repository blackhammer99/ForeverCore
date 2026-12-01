-- Metro: Brilliant Glass (990109) loot. FOR THE WORLD DATABASE (forever_world).
-- Opening one Brilliant Glass always gives 1-3 Shards of Glass (990108) and exactly one Stone of Empowerment.
-- The five stones share loot group 1 and their chances add up to 100, so the core always picks exactly one:
--   990103 Stone of Empowerment (+2) 74% | 990104 Greater (+5) 13% | 990105 Superior (+10) 8%
--   990106 Major (+15) 4% | 990107 Grand (+25) 1%
-- Columns are the ones the core reads (LootMgr.cpp). Safe to run again.

DELETE FROM `item_loot_template` WHERE `Entry` = 990109;
INSERT INTO `item_loot_template` (`Entry`,`ItemType`,`Item`,`Chance`,`QuestRequired`,`LootMode`,`GroupId`,`MinCount`,`MaxCount`) VALUES
(990109,0,990108,100,0,1,0,1,3),
(990109,0,990103,74,0,1,1,1,1),
(990109,0,990104,13,0,1,1,1,1),
(990109,0,990105,8,0,1,1,1,1),
(990109,0,990106,4,0,1,1,1,1),
(990109,0,990107,1,0,1,1,1,1);
