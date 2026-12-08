-- Run this FIRST in HeidiSQL. Every count must be 0, otherwise one of the new IDs is already taken (tell Claude which).
SELECT 'item 990173-990174' AS what, COUNT(*) AS taken FROM `forever_hotfixes`.`item` WHERE `ID` IN (990173, 990174)
UNION ALL SELECT 'item_sparse 990173-990174', COUNT(*) FROM `forever_hotfixes`.`item_sparse` WHERE `ID` IN (990173, 990174)
UNION ALL SELECT 'hotfix_data 910011236-910011241', COUNT(*) FROM `forever_hotfixes`.`hotfix_data` WHERE `Id` BETWEEN 910011236 AND 910011241
UNION ALL SELECT 'item_loot_template 990173-990174', COUNT(*) FROM `forever_world`.`item_loot_template` WHERE `Entry` IN (990173, 990174);
