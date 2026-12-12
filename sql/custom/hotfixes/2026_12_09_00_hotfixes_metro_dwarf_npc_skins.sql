-- Metro: open the Dwarf NPC-only skin colors (Dark Iron grey and the other NPC skins) to players. FOR THE HOTFIXES DATABASE (forever_hotfixes).
-- Same idea as the AzerothCore patch-c CharSections work, but on the Forever client the skins already live in ChrCustomizationChoice.db2:
-- Dwarf Skin Color options are 30 (male) and 35 (female). Player skins use ChrCustomizationReq 141 (flags 3, any class, any race).
-- The NPC skins use ChrCustomizationReq 12 (flags 2, no HasRequirements bit), which the client hides from the create screen and barber.
-- This hotfix only changes ChrCustomizationReqID 12 -> 141 on those 20 choices; every other value is copied unchanged from the client DB2.
-- Server side needs nothing: ValidateAppearance already accepts req 12 and req 141.
-- Not included: the Death Knight only skins (req 91/93, class mask 32) and the req 10 (flags 4) skin 550/633.
-- Male NPC skins appear after the 9 normal skins plus the 2 newer ones, so the first one is the 10th entry in the list.
-- ChrCustomizationChoice table hash 1746734909. hotfix_data 910011242-910011261. Safe to run again.

DELETE FROM `chr_customization_choice` WHERE `ID` IN (533,534,535,536,537,538,539,540,541,542,546,547,548,549,624,625,629,630,631,632) AND `VerifiedBuild` = 0;
INSERT INTO `chr_customization_choice` (`Name`,`ID`,`ChrCustomizationOptionID`,`ChrCustomizationReqID`,`ChrCustomizationVisReqID`,`SortOrder`,`UiOrderIndex`,`Flags`,`AddedInPatch`,`SoundKitID`,`SwatchColor1`,`SwatchColor2`,`VerifiedBuild`) VALUES
('',533,30,141,0,9,9,0,90001,0,0,0,0),
('',534,30,141,0,10,10,0,90001,0,0,0,0),
('',535,30,141,0,11,11,0,90001,0,0,0,0),
('',536,30,141,0,12,12,0,90001,0,0,0,0),
('',537,30,141,0,13,13,0,90001,0,0,0,0),
('',538,30,141,0,14,14,0,90001,0,0,0,0),
('',539,30,141,0,15,15,0,90001,0,0,0,0),
('',540,30,141,0,16,16,0,90001,0,0,0,0),
('',541,30,141,0,17,17,0,90001,0,0,0,0),
('',542,30,141,0,18,18,0,90001,0,0,0,0),
('',546,30,141,0,22,22,0,90001,0,0,0,0),
('',547,30,141,0,23,23,0,90001,0,0,0,0),
('',548,30,141,0,24,24,0,90001,0,0,0,0),
('',549,30,141,0,25,25,0,90001,0,0,0,0),
('',624,35,141,0,9,9,0,90001,0,0,0,0),
('',625,35,141,0,10,10,0,90001,0,0,0,0),
('',629,35,141,0,14,14,0,90001,0,0,0,0),
('',630,35,141,0,15,15,0,90001,0,0,0,0),
('',631,35,141,0,16,16,0,90001,0,0,0,0),
('',632,35,141,0,17,17,0,90001,0,0,0,0);

DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910011242 AND 910011261;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910011242,910011242,1746734909,533,1,0),
(910011243,910011243,1746734909,534,1,0),
(910011244,910011244,1746734909,535,1,0),
(910011245,910011245,1746734909,536,1,0),
(910011246,910011246,1746734909,537,1,0),
(910011247,910011247,1746734909,538,1,0),
(910011248,910011248,1746734909,539,1,0),
(910011249,910011249,1746734909,540,1,0),
(910011250,910011250,1746734909,541,1,0),
(910011251,910011251,1746734909,542,1,0),
(910011252,910011252,1746734909,546,1,0),
(910011253,910011253,1746734909,547,1,0),
(910011254,910011254,1746734909,548,1,0),
(910011255,910011255,1746734909,549,1,0),
(910011256,910011256,1746734909,624,1,0),
(910011257,910011257,1746734909,625,1,0),
(910011258,910011258,1746734909,629,1,0),
(910011259,910011259,1746734909,630,1,0),
(910011260,910011260,1746734909,631,1,0),
(910011261,910011261,1746734909,632,1,0);
