-- Run this FIRST in HeidiSQL. Every count must be 0, otherwise one of the new IDs is already taken (tell Claude which).
SELECT 'spell_name 1420304-1420305' AS what, COUNT(*) AS taken FROM `forever_hotfixes`.`spell_name` WHERE `ID` IN (1420304, 1420305)
UNION ALL SELECT 'item 990172', COUNT(*) FROM `forever_hotfixes`.`item` WHERE `ID` = 990172
UNION ALL SELECT 'item_effect 990008', COUNT(*) FROM `forever_hotfixes`.`item_effect` WHERE `ID` = 990008
UNION ALL SELECT 'item_x_item_effect 990008', COUNT(*) FROM `forever_hotfixes`.`item_x_item_effect` WHERE `ID` = 990008
UNION ALL SELECT 'skill_line_ability 990064', COUNT(*) FROM `forever_hotfixes`.`skill_line_ability` WHERE `ID` = 990064
UNION ALL SELECT 'hotfix_data 910011206-910011227', COUNT(*) FROM `forever_hotfixes`.`hotfix_data` WHERE `Id` BETWEEN 910011206 AND 910011227
UNION ALL SELECT 'spell_script_names reroll (old binding)', COUNT(*) FROM `forever_world`.`spell_script_names` WHERE `ScriptName` = 'spell_random_enchants_reroll';
