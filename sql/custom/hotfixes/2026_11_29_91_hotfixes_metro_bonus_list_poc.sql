-- Metro: proof of concept for item upgrades and sockets through item bonus lists. FOR THE HOTFIXES DATABASE.
-- Nothing in the game uses these rows until an item is created with the bonus list, so this file is harmless to keep or remove.
--   Bonus list 60001 = "upgrade rank" test: +10 item level (ItemBonus type 1) and a green "Upgraded 1/10" line under the
--                      item name (ItemBonus type 4, ItemNameDescription 990001).
--   Bonus list 60002 = "belt buckle" test: adds 1 prismatic socket (ItemBonus type 6, value 1 = one socket, value 7 = prismatic).
-- Forever's own client data never uses ItemBonus types 1, 4 or 6, so this checks that the 1.60 client draws them.
-- Table hashes from the client files (dbc\enUS): ItemBonus 2199425034, ItemNameDescription 1891821565.
-- Client ranges: ItemBonus IDs 5022-31636, bonus lists 3407-13932, ItemNameDescription 13921-14527.
-- New IDs: item_bonus 9900001-9900003, bonus lists 60001-60002, item_name_description 990001, hotfix_data 910002001-910002004.
-- Safe to run again.

DELETE FROM `item_name_description` WHERE `ID` = 990001;
INSERT INTO `item_name_description` (`ID`,`Description`,`Color`,`VerifiedBuild`) VALUES
(990001,'Upgraded 1/10',65280,0);

DELETE FROM `item_bonus` WHERE `ID` BETWEEN 9900001 AND 9900003;
INSERT INTO `item_bonus` (`ID`,`Value1`,`Value2`,`Value3`,`Value4`,`ParentItemBonusListID`,`Type`,`OrderIndex`,`VerifiedBuild`) VALUES
(9900001,10,0,0,0,60001,1,0,0),       -- bonus list 60001: +10 item level
(9900002,990001,0,0,0,60001,4,1,0),   -- bonus list 60001: name subtitle "Upgraded 1/10"
(9900003,1,7,0,0,60002,6,0,0);        -- bonus list 60002: 1 prismatic socket

DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910002001 AND 910002004;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910002001,910002001,1891821565,990001,1,0),
(910002002,910002002,2199425034,9900001,1,0),
(910002003,910002003,2199425034,9900002,1,0),
(910002004,910002004,2199425034,9900003,1,0);
