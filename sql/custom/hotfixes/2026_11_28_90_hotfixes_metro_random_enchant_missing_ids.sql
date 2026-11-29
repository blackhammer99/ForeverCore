-- Metro: 25 of the 44 random-enchant ids the Forever client lacks, added so mod-random-enchants rolls them as on AzerothCore. FOR THE HOTFIXES DATABASE.
-- Values copied from Metro's AzerothCore SpellItemEnchantment.dbc (3.3.5). Every spell they point at was checked in ForeverCore's own
-- SpellName.db2 / SpellEffect.db2 (dbc\enUS, client 1.60.1) and does what the enchant name says there:
--   Slaying: 15688 Beast 42, 12823 Demon 36, 24291 Dragonkin 48, 22836 Elemental 36, 15689 Beast 105, 17324 Beast 132, 14098 Demon 117,
--            21966 Dragonkin 60, 24292 Dragonkin 117, 21937 Giant 40, 4651 +28 damage vs Demons,
--            29113 +85 spell damage vs Undead/Demons, 28890 +58 spell damage vs Undead (the AzerothCore name says +60; named +58 here so
--            the tooltip matches what the spell gives).
--   13889 Minor Speed: Forever's spell gives 4% run speed.
-- Stat enchants use the same stat ids as the client (36 haste, 43 mana per 5 sec., 45 spell power, 3 agility, 4 strength, 7 stamina).
-- 3289 / 3315 (Mount Speed) have no effect in the AzerothCore data either: name only, as there. Their AzerothCore Flags 1 is left at 0
-- here (Flags 1 means something else in this client).
-- Not in this file: 2969 / 2970 (need a gem-color condition this client has no table for) and 17 enchants whose spells this client
-- does not have (2661, 2671, 2673, 2718, 2719, 3093, 3247, 3965, 3969, 3971, 3972, 3979-3984).
-- SpellItemEnchantment.db2 table hash 3764045193. hotfix_data 910001629-910001653. Safe to run again.

DELETE FROM `spell_item_enchantment` WHERE `ID` IN (2881,2910,3306,3303,3958,3959,3960,3961,3962,3963,3964,3966,3967,3968,3970,3973,3974,3975,3976,3977,2939,2940,3232,3289,3315);
INSERT INTO `spell_item_enchantment` (`ID`,`Name`,`HordeName`,`Duration`,`Charges`,`Effect1`,`Effect2`,`Effect3`,`EffectPointsMin1`,`EffectPointsMin2`,`EffectPointsMin3`,`EffectArg1`,`EffectArg2`,`EffectArg3`,`Flags`,`EffectScalingPoints1`,`EffectScalingPoints2`,`EffectScalingPoints3`,`ScalingClass`,`ScalingClassRestricted`,`ConditionID`,`RequiredSkillID`,`RequiredSkillRank`,`MinLevel`,`MaxLevel`,`IconFileDataID`,`MinItemLevel`,`MaxItemLevel`,`TransmogUseConditionID`,`TransmogCost`,`Field_12_1_5_69594_021`,`ItemVisual`,`ItemLevel`,`VerifiedBuild`) VALUES
(2881,'+1 Mana per 5 sec.','',0,0,5,0,0,1,0,0,43,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(2910,'+3 Spell Power','',0,0,5,0,0,3,0,0,45,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(3306,'2 mana per 5 sec.','',0,0,5,0,0,2,0,0,43,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(3303,'+8 Haste Rating','',0,0,5,0,0,8,0,0,36,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(3958,'+42 Attack Power vs Beasts','',0,0,3,0,0,0,0,0,15688,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(3959,'+36 Attack Power vs Demons','',0,0,3,0,0,0,0,0,12823,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(3960,'+48 Attack Power vs Dragonkin','',0,0,3,0,0,0,0,0,24291,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(3961,'+36 Attack Power vs Elementals','',0,0,3,0,0,0,0,0,22836,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(3962,'+105 Attack Power vs Beasts','',0,0,3,0,0,0,0,0,15689,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(3963,'+132 Attack Power vs Beasts','',0,0,3,0,0,0,0,0,17324,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(3964,'+117 Attack Power vs Demons','',0,0,3,0,0,0,0,0,14098,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(3966,'+60 Attack Power vs Dragonkin','',0,0,3,0,0,0,0,0,21966,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(3967,'+117 Attack Power vs Dragonkin','',0,0,3,0,0,0,0,0,24292,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(3968,'+58 Spell Damage vs Undead','',0,0,3,0,0,0,0,0,28890,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(3970,'+85 Spell Damage vs Undead/Demons','',0,0,3,0,0,0,0,0,29113,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(3973,'+36 AP vs Elementals; +15 Fire/Nature Resistance','',0,0,3,4,4,0,15,15,22836,2,3,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(3974,'+36 AP vs Elementals; +25 Fire/Nature Resistance','',0,0,3,4,4,0,25,25,22836,2,3,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(3975,'+40 AP vs Giants; +15 Strength/Stamina','',0,0,3,5,5,0,15,15,21937,4,7,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(3976,'+40 AP vs Giants; +25 Strength/Stamina','',0,0,3,5,5,0,25,25,21937,4,7,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(3977,'+28 Attack Damage vs Demons','',0,0,3,0,0,0,0,0,4651,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(2939,'Minor Speed and +6 Agility','',0,0,3,5,0,0,6,0,13889,3,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(2940,'Minor Speed and +9 Stamina','',0,0,3,5,0,0,9,0,13889,7,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(3232,'+15 Stamina and Minor Speed Increase','',0,0,3,5,0,0,15,0,13889,7,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(3289,'+10% Mount Speed','',0,0,0,0,0,0,0,0,0,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(3315,'+3% Mount Speed','',0,0,0,0,0,0,0,0,0,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0);

DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910001629 AND 910001653;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910001629,910001629,3764045193,2881,1,0),
(910001630,910001630,3764045193,2910,1,0),
(910001631,910001631,3764045193,3306,1,0),
(910001632,910001632,3764045193,3303,1,0),
(910001633,910001633,3764045193,3958,1,0),
(910001634,910001634,3764045193,3959,1,0),
(910001635,910001635,3764045193,3960,1,0),
(910001636,910001636,3764045193,3961,1,0),
(910001637,910001637,3764045193,3962,1,0),
(910001638,910001638,3764045193,3963,1,0),
(910001639,910001639,3764045193,3964,1,0),
(910001640,910001640,3764045193,3966,1,0),
(910001641,910001641,3764045193,3967,1,0),
(910001642,910001642,3764045193,3968,1,0),
(910001643,910001643,3764045193,3970,1,0),
(910001644,910001644,3764045193,3973,1,0),
(910001645,910001645,3764045193,3974,1,0),
(910001646,910001646,3764045193,3975,1,0),
(910001647,910001647,3764045193,3976,1,0),
(910001648,910001648,3764045193,3977,1,0),
(910001649,910001649,3764045193,2939,1,0),
(910001650,910001650,3764045193,2940,1,0),
(910001651,910001651,3764045193,3232,1,0),
(910001652,910001652,3764045193,3289,1,0),
(910001653,910001653,3764045193,3315,1,0);
