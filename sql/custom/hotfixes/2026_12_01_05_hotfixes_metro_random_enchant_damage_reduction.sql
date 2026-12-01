-- Metro: Damage Reduction random enchants for mod-random-enchants. FOR THE HOTFIXES DATABASE (forever_hotfixes).
-- Each is a stat enchantment (Effect 5) of stat 36, which this server turns into damage reduction (Player.cpp, 10 points = 1% less
-- damage taken, no cap; see 2026_12_01_04). The text on the item is the enchantment's Name, so it reads like the other random enchants.
-- Enchantment values (stat points / percent) by layer, against the area damage enchants of the same layers (+2% zones, +3% biomes,
-- +5% dungeons, which only work in their areas). Damage reduction works everywhere, so it is kept lower:
--   8964  early pool, item level 0-26    5 = 0.5%
--   8965  early pool, item level 27-50  10 = 1%
--   8966  tier 1 (item level 51+)       10 = 1%
--   8967  tier 2                        15 = 1.5%
--   8968  tier 3                        20 = 2%
--   8969  tier 4                        25 = 2.5%
--   8970  tier 5                        30 = 3%
-- Enchantment values are flat: they do not grow with item upgrades. The world file
-- 2026_12_01_05_world_metro_random_enchant_damage_reduction.sql puts them in the pools (armor only).
-- IDs checked free: enchantments 8964-8970 (client's highest is 8773, custom files use up to 8963).
-- Table hash SpellItemEnchantment 3764045193. hotfix_data 910007041-910007047. Safe to run again.

DELETE FROM `spell_item_enchantment` WHERE `ID` BETWEEN 8964 AND 8970;
INSERT INTO `spell_item_enchantment` (`ID`,`Name`,`HordeName`,`Duration`,`Charges`,`Effect1`,`Effect2`,`Effect3`,`EffectPointsMin1`,`EffectPointsMin2`,`EffectPointsMin3`,`EffectArg1`,`EffectArg2`,`EffectArg3`,`Flags`,`EffectScalingPoints1`,`EffectScalingPoints2`,`EffectScalingPoints3`,`ScalingClass`,`ScalingClassRestricted`,`ConditionID`,`RequiredSkillID`,`RequiredSkillRank`,`MinLevel`,`MaxLevel`,`IconFileDataID`,`MinItemLevel`,`MaxItemLevel`,`TransmogUseConditionID`,`TransmogCost`,`Field_12_1_5_69594_021`,`ItemVisual`,`ItemLevel`,`VerifiedBuild`) VALUES
(8964,'+0.5% Damage Reduction','',0,0,5,0,0,5,0,0,36,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(8965,'+1% Damage Reduction','',0,0,5,0,0,10,0,0,36,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(8966,'+1% Damage Reduction','',0,0,5,0,0,10,0,0,36,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(8967,'+1.5% Damage Reduction','',0,0,5,0,0,15,0,0,36,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(8968,'+2% Damage Reduction','',0,0,5,0,0,20,0,0,36,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(8969,'+2.5% Damage Reduction','',0,0,5,0,0,25,0,0,36,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(8970,'+3% Damage Reduction','',0,0,5,0,0,30,0,0,36,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0);

DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910007041 AND 910007047;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910007041,910007041,3764045193,8964,1,0),
(910007042,910007042,3764045193,8965,1,0),
(910007043,910007043,3764045193,8966,1,0),
(910007044,910007044,3764045193,8967,1,0),
(910007045,910007045,3764045193,8968,1,0),
(910007046,910007046,3764045193,8969,1,0),
(910007047,910007047,3764045193,8970,1,0);
