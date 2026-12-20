-- Metro: Mystic Tome, the bank-anywhere book (Enchanting). FOR THE WORLD DATABASE (forever_world).
-- Needs the hotfix file 2026_12_19_20_hotfixes_metro_mystic_tome.sql (item 997930, recipe 1422001, use spell 1422002).
--
-- 1) The use spell 1422002 runs the mod-mystic-tome script (spell_metro_mystic_tome).
--
-- 2) NPC 990002 "Mystic Tome": an invisible banker the client needs to open the bank on (the Forever client ignores a bank
--    opened on the player, which is what .bank does). You never see or click it. A copy of Viznik Goldgrubber (2625, the
--    Booty Bay banker), made from YOUR live rows (temporary tables), so every column the live tables have is kept.
--    Changed: entry, name, subname, faction 35 (friendly to everyone), npcflag 131072 (banker only), unit_flags + 0x300
--    (can't be attacked by players or creatures) + 0x2000000 (can't be selected or clicked), no AI or script.
--    Model 11686, the client's invisible trigger model (the "Event Generator 001" and other invisible stalkers use it).
--    The script summons it on you, seen only by you; it follows you and goes away after 10 min. No spawn.
--
-- 3) The recipe is taught by every trainer that teaches Runed Silver Rod (7795, the client's Enchanting recipe of the same
--    skill range), for 4 silver 75 copper at Enchanting 110: the AzerothCore recipe 58565 costs 475 copper at Inscription 110
--    from all three Inscription trainers (119, 120, 121).
-- Safe to run again.

-- 1) script
DELETE FROM `spell_script_names` WHERE `spell_id` = 1422002 AND `ScriptName` = 'spell_metro_mystic_tome';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1422002,'spell_metro_mystic_tome');

-- 2) creature_template 990002 (copy of 2625)
DELETE FROM `creature_template` WHERE `entry` = 990002;
DROP TEMPORARY TABLE IF EXISTS `metro_mystic_teller`;
CREATE TEMPORARY TABLE `metro_mystic_teller` SELECT * FROM `creature_template` WHERE `entry` = 2625;
UPDATE `metro_mystic_teller` SET `entry` = 990002, `name` = 'Mystic Tome', `femaleName` = NULL, `subname` = '',
  `faction` = 35, `npcflag` = 131072, `unit_flags` = `unit_flags` | 0x300 | 0x2000000, `AIName` = '', `ScriptName` = '', `VerifiedBuild` = 0;
INSERT INTO `creature_template` SELECT * FROM `metro_mystic_teller`;
DROP TEMPORARY TABLE `metro_mystic_teller`;

-- creature_template_model: the invisible trigger model 11686 (the ghost models 29707/29708 are not in the Forever client)
DELETE FROM `creature_template_model` WHERE `CreatureID` = 990002;
INSERT INTO `creature_template_model` (`CreatureID`,`Idx`,`CreatureDisplayID`,`DisplayScale`,`Probability`,`VerifiedBuild`) VALUES
(990002,0,11686,1,1,0);

-- creature_template_difficulty (copy of 2625: level, health, ...)
DELETE FROM `creature_template_difficulty` WHERE `Entry` = 990002;
DROP TEMPORARY TABLE IF EXISTS `metro_mystic_teller_difficulty`;
CREATE TEMPORARY TABLE `metro_mystic_teller_difficulty` SELECT * FROM `creature_template_difficulty` WHERE `Entry` = 2625;
UPDATE `metro_mystic_teller_difficulty` SET `Entry` = 990002, `VerifiedBuild` = 0;
INSERT INTO `creature_template_difficulty` SELECT * FROM `metro_mystic_teller_difficulty`;
DROP TEMPORARY TABLE `metro_mystic_teller_difficulty`;

-- creature_classic_level: as Viznik Goldgrubber
DELETE FROM `creature_classic_level` WHERE `entry` = 990002;
INSERT INTO `creature_classic_level` (`entry`,`level_min`,`level_max`)
SELECT 990002, `level_min`, `level_max` FROM `creature_classic_level` WHERE `entry` = 2625;

-- 3) the recipe at every trainer that teaches Runed Silver Rod (7795)
DELETE FROM `trainer_spell` WHERE `SpellId` = 1422001;
INSERT INTO `trainer_spell` (`TrainerId`,`SpellId`,`MoneyCost`,`ReqSkillLine`,`ReqSkillRank`,`ReqAbility1`,`ReqAbility2`,`ReqAbility3`,`ReqLevel`,`VerifiedBuild`)
SELECT DISTINCT `TrainerId`, 1422001, 475, 333, 110, 0, 0, 0, 0, 0 FROM `trainer_spell` WHERE `SpellId` = 7795;
