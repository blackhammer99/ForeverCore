-- Metro: Ancient Orb of Arcana (random enchant reroller). FOR THE WORLD DATABASE (forever_world).
-- Needs the hotfix file 2026_12_08_00_hotfixes_metro_ancient_orb_of_arcana.sql.
--   Spell 1420304 -> spell_random_enchants_reroll (src/modules/mod-random-enchants).
--   Trainer 990001 (Kizzle Brightcut): recipe 1420305 Ancient Orb of Arcana (5 Shard of Glass), 1 silver, Jewelcrafting 1.
-- Safe to run again.

DELETE FROM `spell_script_names` WHERE `ScriptName` = 'spell_random_enchants_reroll';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1420304,'spell_random_enchants_reroll');

DELETE FROM `trainer_spell` WHERE `TrainerId` = 990001 AND `SpellId` = 1420305;
INSERT INTO `trainer_spell` (`TrainerId`,`SpellId`,`MoneyCost`,`ReqSkillLine`,`ReqSkillRank`,`ReqAbility1`,`ReqAbility2`,`ReqAbility3`,`ReqLevel`,`VerifiedBuild`) VALUES
(990001,1420305,100,2933,1,0,0,0,0,0);
