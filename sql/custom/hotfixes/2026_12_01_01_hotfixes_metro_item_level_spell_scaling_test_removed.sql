-- Metro: removes the item level scaling TEST from 2026_12_01_00 (Uther's Strength shield 10368). FOR THE HOTFIXES DATABASE.
-- The client doesn't use spell scaling data in item tooltips, so the server now scales item effects in the core instead
-- (SpellInfo.cpp ItemUpgradeEffectScale) and the EmpoweredTooltips addon updates the tooltip.
-- 10368 goes back to the client's own rows (SpellEffect 688280, SpellMisc 322141). hotfix_data Status 2 = removed, so the client
-- drops its copy of the test rows too. Safe to run again.

DELETE FROM `spell_effect` WHERE `ID` = 688280;
DELETE FROM `spell_misc` WHERE `ID` = 322141;

DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910007021 AND 910007022;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910007021,910007021,4030871717,688280,2,0),
(910007022,910007022,3322146344,322141,2,0);
