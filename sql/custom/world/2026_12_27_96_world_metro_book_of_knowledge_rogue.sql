-- Metro: Book of Knowledge, the Class chapter for Rogue, world side. FOR THE WORLD DATABASE (forever_world).
-- 21 Handbooks of Empowered spells, and the books that teach a spell: once it is known, their drops become the empowered Handbook.
-- Tables and columns: see 2026_12_26_96 and 2026_12_27_00. No C++ change is needed.
-- Not in on purpose: Evasion (would reach immunity without a cap), Sprint, Kidney Shot, Cheap Shot, Gouge, Death Mark (grows with the
-- attacks it stores), Crippling, Mind-numbing and Wound Poison, Kick, Vanish, Cold Blood, Preparation, Premeditation.
-- Manual of Eviscerate IX (24102, the 12 Blackhand Assassins in Blackrock Spire) goes from 10 to 0.2 each, which is 0.4 % with our rate
-- for blue items (Rate.Drop.Item.Rare = 2) and about 5 % for a whole clear, like Ferocious Bite V. Safe to run again.

REPLACE INTO `metro_book_class` (`class`,`singular`,`plural`) VALUES
(4,'Handbook','Handbooks');

DELETE FROM `metro_book_class_page` WHERE `item` BETWEEN 998280 AND 998300;
INSERT INTO `metro_book_class_page` (`item`,`class`,`sort`,`spell`,`aura`,`pet`,`pet2`,`percent`,`weight`,`name`,`text`) VALUES
(998280,4,1,1752,1422570,0,0,2,1,'Sinister Strike','Increases the damage of your Sinister Strike.'),
(998281,4,2,53,1422571,0,0,2,1,'Backstab','Increases the damage of your Backstab.'),
(998282,4,3,8676,1422572,0,0,2,1,'Ambush','Increases the damage of your Ambush.'),
(998283,4,4,703,1422573,0,0,2,1,'Garrote','Increases the damage of your Garrote.'),
(998284,4,5,16511,1422574,0,0,2,1,'Hemorrhage','Increases the damage of your Hemorrhage.'),
(998285,4,6,14278,1422575,0,0,2,1,'Ghostly Strike','Increases the damage of your Ghostly Strike.'),
(998286,4,7,399956,1422576,0,0,2,1,'Mutilate','Increases the damage of your Mutilate with both weapons.'),
(998287,4,8,14251,1422577,0,0,2,1,'Riposte','Increases the damage of your Riposte.'),
(998288,4,9,2098,1422578,0,0,2,1,'Eviscerate','Increases the damage of your Eviscerate.'),
(998289,4,10,1943,1422579,0,0,2,1,'Rupture','Increases the damage of your Rupture.'),
(998290,4,11,5171,1422580,0,0,2,1,'Slice and Dice','Increases the attack speed from your Slice and Dice.'),
(998291,4,12,8647,1422581,0,0,2,1,'Expose Armor','Increases the armor your Expose Armor takes from the target.'),
(998292,4,13,8681,1422582,0,0,2,1,'Instant Poison','Increases the damage of your Instant Poison.'),
(998293,4,14,2835,1422583,0,0,2,1,'Deadly Poison','Increases the damage of your Deadly Poison.'),
(998294,4,15,1329283,1422584,0,0,2,1,'Shank','Increases the damage of your Shank and the energy it gives.'),
(998295,4,16,13877,1422585,0,0,2,1,'Blade Flurry','Increases the attack speed from your Blade Flurry.'),
(998296,4,17,13750,1422586,0,0,2,1,'Adrenaline Rush','Increases the energy regeneration from your Adrenaline Rush.'),
(998297,4,18,1784,1422587,0,0,2,1,'Stealth','Lowers the speed penalty of your Stealth, up to normal running speed.'),
(998298,4,19,2070,1422588,0,0,2,1,'Sap','Increases the duration of your Sap.'),
(998299,4,20,2094,1422589,0,0,2,1,'Blind','Increases the duration of your Blind.'),
(998300,4,21,1966,1422590,0,0,2,1,'Feint','Increases the threat your Feint takes away.');

REPLACE INTO `metro_book_spellbook` (`item`,`spell`,`page`,`comment`) VALUES
(21300,25300,998281,'Handbook of Backstab IX'),
(21302,25347,998293,'Handbook of Deadly Poison V'),
(21303,25302,998300,'Handbook of Feint V'),
(24102,31016,998288,'Manual of Eviscerate IX');

UPDATE `creature_loot_template` SET `Chance` = 0.2 WHERE `Entry` = 10318 AND `ItemType` = 0 AND `Item` = 24102 AND `Chance` > 0.2;

-- 1422540-1422560: used from the bags
DELETE FROM `spell_script_names` WHERE `spell_id` BETWEEN 1422540 AND 1422560 AND `ScriptName` = 'spell_metro_book_grimoire';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1422540,'spell_metro_book_grimoire'),
(1422541,'spell_metro_book_grimoire'),
(1422542,'spell_metro_book_grimoire'),
(1422543,'spell_metro_book_grimoire'),
(1422544,'spell_metro_book_grimoire'),
(1422545,'spell_metro_book_grimoire'),
(1422546,'spell_metro_book_grimoire'),
(1422547,'spell_metro_book_grimoire'),
(1422548,'spell_metro_book_grimoire'),
(1422549,'spell_metro_book_grimoire'),
(1422550,'spell_metro_book_grimoire'),
(1422551,'spell_metro_book_grimoire'),
(1422552,'spell_metro_book_grimoire'),
(1422553,'spell_metro_book_grimoire'),
(1422554,'spell_metro_book_grimoire'),
(1422555,'spell_metro_book_grimoire'),
(1422556,'spell_metro_book_grimoire'),
(1422557,'spell_metro_book_grimoire'),
(1422558,'spell_metro_book_grimoire'),
(1422559,'spell_metro_book_grimoire'),
(1422560,'spell_metro_book_grimoire');
