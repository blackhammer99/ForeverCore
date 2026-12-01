-- Metro: Jewelcrafting trainer step, part 2. FOR THE WORLD DATABASE (forever_world).
-- Needs the hotfix file 2026_11_30_04_hotfixes_metro_jewelcrafting_trainer.sql (rank spells on skill line 2933, recipe 1420208).
--
-- NPC 990001 "Kizzle Brightcut" <Jewelcrafting Trainer>: a copy of Brikk Keencraft (2836, the neutral goblin Master Blacksmith of
-- Booty Bay, faction 120). The copy is made from YOUR live rows (temporary tables), so every column the live tables have is kept;
-- only the entry, name, title and gossip menu change. Same model (7161), same level and health (creature_template_difficulty).
-- Brikk's blacksmith hammer is not copied (no creature_equip_template row).
-- No spawn here: stand where the trainer should be and type .npc add 990001 (saves a permanent spawn).
--
-- Gossip menu 990001: one option "Train me." (OptionNpc 3 = trainer, the "Train me." broadcast text 3266 of Brikk's menu 2784).
-- No gossip_menu row: the window shows the core's default greeting. GossipOptionID 99000101 (our own; sniffed ones are 93-95 million).
--
-- Trainer 990001 (Type 2, tradeskills) with Blizzard's own Jewelcrafting trainer greeting (trainer 29). Ranks cost and gate exactly as
-- Blacksmithing's (trainer 1002836, Brikk Keencraft):
--   1240365 Apprentice   9 copper     level 5
--   1240366 Journeyman   4 silver 50  level 10, Jewelcrafting 50
--   1240367 Expert       45 silver    level 20, Jewelcrafting 125
--   1240368 Artisan      5 gold       level 35, Jewelcrafting 200
--   1420208 Eternal Belt Buckle (8 Shard of Glass)   1 silver, Jewelcrafting 1
-- Safe to run again.

-- creature_template 990001 (copy of 2836)
DELETE FROM `creature_template` WHERE `entry` = 990001;
DROP TEMPORARY TABLE IF EXISTS `metro_jc_trainer`;
CREATE TEMPORARY TABLE `metro_jc_trainer` SELECT * FROM `creature_template` WHERE `entry` = 2836;
UPDATE `metro_jc_trainer` SET `entry` = 990001, `name` = 'Kizzle Brightcut', `subname` = 'Jewelcrafting Trainer', `VerifiedBuild` = 0;
INSERT INTO `creature_template` SELECT * FROM `metro_jc_trainer`;
DROP TEMPORARY TABLE `metro_jc_trainer`;

-- creature_template_model (copy of 2836)
DELETE FROM `creature_template_model` WHERE `CreatureID` = 990001;
DROP TEMPORARY TABLE IF EXISTS `metro_jc_trainer_model`;
CREATE TEMPORARY TABLE `metro_jc_trainer_model` SELECT * FROM `creature_template_model` WHERE `CreatureID` = 2836;
UPDATE `metro_jc_trainer_model` SET `CreatureID` = 990001, `VerifiedBuild` = 0;
INSERT INTO `creature_template_model` SELECT * FROM `metro_jc_trainer_model`;
DROP TEMPORARY TABLE `metro_jc_trainer_model`;

-- creature_template_difficulty (copy of 2836: level, health, ...)
DELETE FROM `creature_template_difficulty` WHERE `Entry` = 990001;
DROP TEMPORARY TABLE IF EXISTS `metro_jc_trainer_difficulty`;
CREATE TEMPORARY TABLE `metro_jc_trainer_difficulty` SELECT * FROM `creature_template_difficulty` WHERE `Entry` = 2836;
UPDATE `metro_jc_trainer_difficulty` SET `Entry` = 990001, `VerifiedBuild` = 0;
INSERT INTO `creature_template_difficulty` SELECT * FROM `metro_jc_trainer_difficulty`;
DROP TEMPORARY TABLE `metro_jc_trainer_difficulty`;

-- creature_classic_level: level 54, as Brikk Keencraft
DELETE FROM `creature_classic_level` WHERE `entry` = 990001;
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`)
SELECT 990001, `level_min`, `level_max` FROM `creature_classic_level` WHERE `entry` = 2836;

-- gossip: menu 990001 with one "Train me." option
DELETE FROM `creature_template_gossip` WHERE `CreatureID` = 990001;
INSERT INTO `creature_template_gossip` (`CreatureID`,`MenuID`,`VerifiedBuild`) VALUES
(990001,990001,0);

DELETE FROM `gossip_menu_option` WHERE `MenuID` = 990001;
INSERT INTO `gossip_menu_option` (`MenuID`,`GossipOptionID`,`OptionID`,`OptionNpc`,`OptionText`,`OptionBroadcastTextID`,`Language`,`Flags`,`ActionMenuID`,`ActionPoiID`,`GossipNpcOptionID`,`BoxCoded`,`BoxMoney`,`BoxText`,`BoxBroadcastTextID`,`SpellID`,`OverrideIconID`,`VerifiedBuild`) VALUES
(990001,99000101,0,3,'Train me.',3266,0,0,0,0,NULL,0,0,'',0,NULL,NULL,0);

-- trainer 990001
DELETE FROM `trainer` WHERE `Id` = 990001;
INSERT INTO `trainer` (`Id`,`Type`,`Greeting`,`VerifiedBuild`) VALUES
(990001,2,'Greetings!  Can I teach you how to cut precious gems and craft jewelry?',0);

DELETE FROM `trainer_spell` WHERE `TrainerId` = 990001;
INSERT INTO `trainer_spell` (`TrainerId`,`SpellId`,`MoneyCost`,`ReqSkillLine`,`ReqSkillRank`,`ReqAbility1`,`ReqAbility2`,`ReqAbility3`,`ReqLevel`,`VerifiedBuild`) VALUES
(990001,1240365,9,0,0,0,0,0,5,0),
(990001,1240366,450,2933,50,0,0,0,10,0),
(990001,1240367,4500,2933,125,0,0,0,20,0),
(990001,1240368,50000,2933,200,0,0,0,35,0),
(990001,1420208,100,2933,1,0,0,0,0,0);

DELETE FROM `creature_trainer` WHERE `CreatureID` = 990001;
INSERT INTO `creature_trainer` (`CreatureID`,`TrainerID`,`MenuID`,`OptionID`) VALUES
(990001,990001,990001,0);
