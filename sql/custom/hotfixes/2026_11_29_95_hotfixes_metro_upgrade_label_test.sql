-- Metro: TEST - which item bonus type the WoW Forever client draws as an upgrade label. FOR THE HOTFIXES DATABASE.
-- Each bonus list below only adds a label (no stats), so the copies of one item made with .additem can be compared side by side.
-- Bonus list 60001's type 4 line ("Upgraded 1/10", priority 0) did not show, so these try the other ways:
--   60020  type 4  NAME_SUBTITLE        ItemNameDescription 990011, priority 1   -> green line under the name?
--   60021  type 31 OVERRIDE_NAME        ItemNameDescription 990011               -> line under the name / name change?
--   60022  type 30 DESCRIPTION_TEXT     ItemNameDescription 990011               -> yellow description text at the bottom?
--   60023  type 5  SUFFIX               ItemNameDescription 990012, priority 0   -> added to the item name, like "of the Bear"
-- ItemNameDescription rows: 990011 "Empowered +10" and 990012 "of Empowerment +10", both green (65280, the color of Forever's
-- own green rows). Forever's random suffixes use type 5 with ItemNameDescription rows the same way (bonus list 12688 -> 14296).
-- Table hashes from the client files: ItemBonus 2199425034, ItemNameDescription 1891821565.
-- New IDs: item_bonus 9900020-9900023, item_name_description 990011-990012, hotfix_data 910002041-910002046. Safe to run again.

DELETE FROM `item_name_description` WHERE `ID` IN (990011,990012);
INSERT INTO `item_name_description` (`ID`,`Description`,`Color`,`VerifiedBuild`) VALUES
(990011,'Empowered +10',65280,0),
(990012,'of Empowerment +10',65280,0);

DELETE FROM `item_bonus` WHERE `ID` BETWEEN 9900020 AND 9900023;
INSERT INTO `item_bonus` (`ID`,`Value1`,`Value2`,`Value3`,`Value4`,`ParentItemBonusListID`,`Type`,`OrderIndex`,`VerifiedBuild`) VALUES
(9900020,990011,1,0,0,60020,4,0,0),
(9900021,990011,0,0,0,60021,31,0,0),
(9900022,990011,0,0,0,60022,30,0,0),
(9900023,990012,0,0,0,60023,5,0,0);

DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910002041 AND 910002046;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910002041,910002041,1891821565,990011,1,0),
(910002042,910002042,1891821565,990012,1,0),
(910002043,910002043,2199425034,9900020,1,0),
(910002044,910002044,2199425034,9900021,1,0),
(910002045,910002045,2199425034,9900022,1,0),
(910002046,910002046,2199425034,9900023,1,0);
