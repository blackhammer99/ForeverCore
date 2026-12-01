-- Metro: give the Magnificent Jeweler's Setting recipe (spell 1420208) its Spell.db2 row. FOR THE HOTFIXES DATABASE (forever_hotfixes).
-- Tested in game 2026-11-30: the server taught 1420208 (character_spell has it, so the trainer now refuses it silently), but the client
-- never showed "You have learned how to create a new item", never lists it in the Jewelcrafting window and keeps offering it at the
-- trainer, even on the client's own SkillLineAbility row 53851 (2026_11_30_07). The client does not treat the spell as existing.
-- Every new spell of ours that the client does accept (1420201 the setting's use spell, 1420207 Scrap Gear) has a Spell.db2 row
-- (hotfix_blob, table hash 3776013982); 2026_11_30_04 gave the recipe none. This adds it, with an empty name subtext and
-- description (a recipe's tooltip shows the item it makes).
--   Blob = NameSubtext, NUL, Description, NUL, AuraDescription, NUL. hotfix_data 910006081. Safe to run again.

DELETE FROM `hotfix_blob` WHERE `TableHash` = 3776013982 AND `RecordId` = 1420208 AND `locale` = 'enUS';
INSERT INTO `hotfix_blob` (`TableHash`,`RecordId`,`locale`,`Blob`,`VerifiedBuild`) VALUES
(3776013982,1420208,'enUS',CONCAT('',CHAR(0),'',CHAR(0),'',CHAR(0)),0);

DELETE FROM `hotfix_data` WHERE `Id` = 910006081;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910006081,910006081,3776013982,1420208,1,0);
