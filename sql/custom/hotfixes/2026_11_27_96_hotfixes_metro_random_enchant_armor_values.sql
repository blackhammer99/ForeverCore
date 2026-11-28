-- Metro: the random-enchant armor rolls 387 / 388 / 389 give what their tooltips say. FOR THE HOTFIXES DATABASE.
-- In the Forever client these three SpellItemEnchantment rows are named "+17 Armor", "+18 Armor", "+19 Armor" (fixed text, which
-- the tooltip shows) but their EffectPointsMin1 is 81 / 84 / 87, so the server gave 84 armor for a "+18 Armor" roll. AzerothCore's
-- 3.3.5 data has 17 / 18 / 19. Every other value is copied from the client's SpellItemEnchantment.db2; only EffectPointsMin1
-- changes. These are the only value differences between the two clients among the 787 enchants of the random-enchant pool
-- (884 "Armor +$k1" is 60 here and 50 on AzerothCore, but its tooltip reads the value, so it is left as Forever has it).
-- SpellItemEnchantment.db2 table hash 3764045193. hotfix_data 910001626-910001628. Safe to run again.

DELETE FROM `spell_item_enchantment` WHERE `ID` IN (387,388,389);
INSERT INTO `spell_item_enchantment` (`ID`,`Name`,`HordeName`,`Duration`,`Charges`,`Effect1`,`Effect2`,`Effect3`,`EffectPointsMin1`,`EffectPointsMin2`,`EffectPointsMin3`,`EffectArg1`,`EffectArg2`,`EffectArg3`,`Flags`,`EffectScalingPoints1`,`EffectScalingPoints2`,`EffectScalingPoints3`,`ScalingClass`,`ScalingClassRestricted`,`ConditionID`,`RequiredSkillID`,`RequiredSkillRank`,`MinLevel`,`MaxLevel`,`IconFileDataID`,`MinItemLevel`,`MaxItemLevel`,`TransmogUseConditionID`,`TransmogCost`,`Field_12_1_5_69594_021`,`ItemVisual`,`ItemLevel`,`VerifiedBuild`) VALUES
(387,'+17 Armor','',0,0,4,0,0,17,0,0,0,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(388,'+18 Armor','',0,0,4,0,0,18,0,0,0,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(389,'+19 Armor','',0,0,4,0,0,19,0,0,0,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0);

DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910001626 AND 910001628;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910001626,910001626,3764045193,387,1,0),
(910001627,910001627,3764045193,388,1,0),
(910001628,910001628,3764045193,389,1,0);
