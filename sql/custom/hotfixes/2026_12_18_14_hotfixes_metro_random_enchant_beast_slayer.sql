-- Metro: Beast Slayer for the random enchant pool. FOR THE HOTFIXES DATABASE (forever_hotfixes).
-- Enchantment 8822 puts Forever's own equip spell 423299 "Beast Slayer Equip Bonus" (+4 physical damage done to Beasts, aura 59
-- creature mask 1) on the item, the same way the area damage enchants 8801-8821 carry theirs. 8822 checked free: client's highest
-- enchantment is 8773, the metro random enchant files use 8801-8821 and 8964-8970. hotfix_data 910045100. Safe to run again.

DELETE FROM `spell_item_enchantment` WHERE `ID` = 8822;
INSERT INTO `spell_item_enchantment` (`ID`,`Name`,`HordeName`,`Duration`,`Charges`,`Effect1`,`Effect2`,`Effect3`,`EffectPointsMin1`,`EffectPointsMin2`,`EffectPointsMin3`,`EffectArg1`,`EffectArg2`,`EffectArg3`,`Flags`,`EffectScalingPoints1`,`EffectScalingPoints2`,`EffectScalingPoints3`,`ScalingClass`,`ScalingClassRestricted`,`ConditionID`,`RequiredSkillID`,`RequiredSkillRank`,`MinLevel`,`MaxLevel`,`IconFileDataID`,`MinItemLevel`,`MaxItemLevel`,`TransmogUseConditionID`,`TransmogCost`,`Field_12_1_5_69594_021`,`ItemVisual`,`ItemLevel`,`VerifiedBuild`) VALUES
(8822,'+4 physical damage against Beasts','',0,0,3,0,0,0,0,0,423299,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0);

DELETE FROM `hotfix_data` WHERE `Id` = 910045100;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910045100,910045100,3764045193,8822,1,0);
