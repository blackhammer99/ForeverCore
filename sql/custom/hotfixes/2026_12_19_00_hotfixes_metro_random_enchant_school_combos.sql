-- Metro: single-school versions of the three all-school caster combo enchants of the random enchant pool. FOR THE HOTFIXES DATABASE (forever_hotfixes).
-- Replaces (in the pool, see world file 2026_12_19_00): 2587 Healing and Spell Damage +13/Intellect +15, 2588 +18/Spell Hit +1%,
-- 2589 +18/Stamina +10. Each becomes one enchant per school (Fire, Frost, Nature, Shadow, Arcane, Holy). The damage part is x1.23
-- (single school is priced 0.73 against 0.90 for all-school on live Forever gear), rounded to the nearest value the client has
-- a school spell for: 13 -> 16, 18 -> 23 (22 has no spell). The healing part is dropped (healers keep the "Increases Healing" rolls).
-- Effect 3 = equip spell (the client's own "+N <School> Spell Damage" spells, checked in SpellEffect.db2: aura 13, one school, value N).
-- Effect 5 = stat (5 Intellect, 7 Stamina). Spell hit is the client's spell 23727 "Increased Spell Hit Chance 1" (aura 55, 1%).
-- 9901-9918 checked free: the client's highest enchantment is 8773, the metro files use 8801-8822, 8964-8970, 9701-9764, 9801-9828.
-- SpellItemEnchantment.db2 table hash 3764045193. hotfix_data 910046001-910046018. Safe to run again.
--   9901 (was 2587) Fire Spell Damage +16/Intellect +15  [spell 9294]
--   9902 (was 2587) Frost Spell Damage +16/Intellect +15  [spell 9304]
--   9903 (was 2587) Nature Spell Damage +16/Intellect +15  [spell 9357]
--   9904 (was 2587) Shadow Spell Damage +16/Intellect +15  [spell 9324]
--   9905 (was 2587) Arcane Spell Damage +16/Intellect +15  [spell 13601]
--   9906 (was 2587) Holy Spell Damage +16/Intellect +15  [spell 21509]
--   9907 (was 2588) Fire Spell Damage +23/Spell Hit +1%  [spell 17747]
--   9908 (was 2588) Frost Spell Damage +23/Spell Hit +1%  [spell 17889]
--   9909 (was 2588) Nature Spell Damage +23/Spell Hit +1%  [spell 17987]
--   9910 (was 2588) Shadow Spell Damage +23/Spell Hit +1%  [spell 14793]
--   9911 (was 2588) Arcane Spell Damage +23/Spell Hit +1%  [spell 17821]
--   9912 (was 2588) Holy Spell Damage +23/Spell Hit +1%  [spell 21514]
--   9913 (was 2589) Fire Spell Damage +23/Stamina +10  [spell 17747]
--   9914 (was 2589) Frost Spell Damage +23/Stamina +10  [spell 17889]
--   9915 (was 2589) Nature Spell Damage +23/Stamina +10  [spell 17987]
--   9916 (was 2589) Shadow Spell Damage +23/Stamina +10  [spell 14793]
--   9917 (was 2589) Arcane Spell Damage +23/Stamina +10  [spell 17821]
--   9918 (was 2589) Holy Spell Damage +23/Stamina +10  [spell 21514]

DELETE FROM `spell_item_enchantment` WHERE `ID` BETWEEN 9901 AND 9918;
INSERT INTO `spell_item_enchantment` (`ID`,`Name`,`HordeName`,`Duration`,`Charges`,`Effect1`,`Effect2`,`Effect3`,`EffectPointsMin1`,`EffectPointsMin2`,`EffectPointsMin3`,`EffectArg1`,`EffectArg2`,`EffectArg3`,`Flags`,`EffectScalingPoints1`,`EffectScalingPoints2`,`EffectScalingPoints3`,`ScalingClass`,`ScalingClassRestricted`,`ConditionID`,`RequiredSkillID`,`RequiredSkillRank`,`MinLevel`,`MaxLevel`,`IconFileDataID`,`MinItemLevel`,`MaxItemLevel`,`TransmogUseConditionID`,`TransmogCost`,`Field_12_1_5_69594_021`,`ItemVisual`,`ItemLevel`,`VerifiedBuild`) VALUES
(9901,'Fire Spell Damage +16/Intellect +15','',0,0,3,5,0,0,15,0,9294,5,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(9902,'Frost Spell Damage +16/Intellect +15','',0,0,3,5,0,0,15,0,9304,5,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(9903,'Nature Spell Damage +16/Intellect +15','',0,0,3,5,0,0,15,0,9357,5,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(9904,'Shadow Spell Damage +16/Intellect +15','',0,0,3,5,0,0,15,0,9324,5,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(9905,'Arcane Spell Damage +16/Intellect +15','',0,0,3,5,0,0,15,0,13601,5,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(9906,'Holy Spell Damage +16/Intellect +15','',0,0,3,5,0,0,15,0,21509,5,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(9907,'Fire Spell Damage +23/Spell Hit +1%','',0,0,3,3,0,0,0,0,17747,23727,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(9908,'Frost Spell Damage +23/Spell Hit +1%','',0,0,3,3,0,0,0,0,17889,23727,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(9909,'Nature Spell Damage +23/Spell Hit +1%','',0,0,3,3,0,0,0,0,17987,23727,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(9910,'Shadow Spell Damage +23/Spell Hit +1%','',0,0,3,3,0,0,0,0,14793,23727,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(9911,'Arcane Spell Damage +23/Spell Hit +1%','',0,0,3,3,0,0,0,0,17821,23727,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(9912,'Holy Spell Damage +23/Spell Hit +1%','',0,0,3,3,0,0,0,0,21514,23727,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(9913,'Fire Spell Damage +23/Stamina +10','',0,0,3,5,0,0,10,0,17747,7,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(9914,'Frost Spell Damage +23/Stamina +10','',0,0,3,5,0,0,10,0,17889,7,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(9915,'Nature Spell Damage +23/Stamina +10','',0,0,3,5,0,0,10,0,17987,7,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(9916,'Shadow Spell Damage +23/Stamina +10','',0,0,3,5,0,0,10,0,14793,7,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(9917,'Arcane Spell Damage +23/Stamina +10','',0,0,3,5,0,0,10,0,17821,7,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(9918,'Holy Spell Damage +23/Stamina +10','',0,0,3,5,0,0,10,0,21514,7,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0);

DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910046001 AND 910046018;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910046001,910046001,3764045193,9901,1,0),
(910046002,910046002,3764045193,9902,1,0),
(910046003,910046003,3764045193,9903,1,0),
(910046004,910046004,3764045193,9904,1,0),
(910046005,910046005,3764045193,9905,1,0),
(910046006,910046006,3764045193,9906,1,0),
(910046007,910046007,3764045193,9907,1,0),
(910046008,910046008,3764045193,9908,1,0),
(910046009,910046009,3764045193,9909,1,0),
(910046010,910046010,3764045193,9910,1,0),
(910046011,910046011,3764045193,9911,1,0),
(910046012,910046012,3764045193,9912,1,0),
(910046013,910046013,3764045193,9913,1,0),
(910046014,910046014,3764045193,9914,1,0),
(910046015,910046015,3764045193,9915,1,0),
(910046016,910046016,3764045193,9916,1,0),
(910046017,910046017,3764045193,9917,1,0),
(910046018,910046018,3764045193,9918,1,0);
