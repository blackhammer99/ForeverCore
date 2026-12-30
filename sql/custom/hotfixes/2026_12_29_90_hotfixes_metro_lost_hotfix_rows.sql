-- Metro: tells the client again about 19 records that two later files knocked out. FOR THE HOTFIXES DATABASE (forever_hotfixes).
--
-- The client only learns about a custom record through its hotfix_data row. Two pairs of files used the same hotfix_data Ids, and the file
-- that ran second deleted the rows of the first:
--   2026_12_19_20 (Mystic Tome, 910046000-910046024) deleted 910046001-910046018 of 2026_12_19_00: the random enchants 9901-9918
--     (single-school spell damage with Intellect, Spell Hit or Stamina). They worked, but had no line on the tooltip.
--   2026_12_18_14 (Beast Slayer, 910045100) deleted 910045100 of 2026_12_18_12: item effect 997970, the "use" of formula 997920.
-- The records themselves are still in spell_item_enchantment and item_effect. Same rows here with new Ids, 910060001-910060019 (checked free
-- in every file of sql\custom\hotfixes). Safe to run again.

DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910060001 AND 910060019;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910060001,910060001,3764045193,9901,1,0),
(910060002,910060002,3764045193,9902,1,0),
(910060003,910060003,3764045193,9903,1,0),
(910060004,910060004,3764045193,9904,1,0),
(910060005,910060005,3764045193,9905,1,0),
(910060006,910060006,3764045193,9906,1,0),
(910060007,910060007,3764045193,9907,1,0),
(910060008,910060008,3764045193,9908,1,0),
(910060009,910060009,3764045193,9909,1,0),
(910060010,910060010,3764045193,9910,1,0),
(910060011,910060011,3764045193,9911,1,0),
(910060012,910060012,3764045193,9912,1,0),
(910060013,910060013,3764045193,9913,1,0),
(910060014,910060014,3764045193,9914,1,0),
(910060015,910060015,3764045193,9915,1,0),
(910060016,910060016,3764045193,9916,1,0),
(910060017,910060017,3764045193,9917,1,0),
(910060018,910060018,3764045193,9918,1,0),
(910060019,910060019,1073915313,997970,1,0);

-- Check: enchants_known must be 18, enchants_exist 18, formula_known 1
SELECT (SELECT COUNT(DISTINCT `RecordId`) FROM `hotfix_data` WHERE `TableHash` = 3764045193 AND `RecordId` BETWEEN 9901 AND 9918) AS enchants_known,
       (SELECT COUNT(*) FROM `spell_item_enchantment` WHERE `ID` BETWEEN 9901 AND 9918) AS enchants_exist,
       (SELECT COUNT(*) FROM `hotfix_data` WHERE `TableHash` = 1073915313 AND `RecordId` = 997970) AS formula_known;
