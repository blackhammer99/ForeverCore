-- Metro: Book of Knowledge, the armor scrolls. FOR THE HOTFIXES DATABASE (forever_hotfixes).
-- Scroll of Protection I-IV (3013, 1478, 4421, 10305) cast the new spell 1422003 "Armor" instead of the 30 min armor buffs
-- 8091, 8094, 8095 and 12175. mod-book-of-knowledge then adds 1 point (8 Armor) to the book.
-- A new spell because the old ones share one buff group: using one would take another scroll or elixir style buff off you.
-- 1422003: instant dummy effect on yourself; icon, visual, global cooldown and interrupts of the client's Scroll of Protection.
-- The scrolls' ItemEffect rows (client IDs 97475, 97244, 97678, 98305) keep their values: used up, 1 sec cooldown.
-- IDs: spell 1422003, row ID 994006 in the spell tables, hotfix_data 910048006-910048017. Safe to run again.

DELETE FROM `spell_name` WHERE `ID` IN (1422003);
INSERT INTO `spell_name` (`ID`,`Name`,`VerifiedBuild`) VALUES
(1422003,'Armor',0);

DELETE FROM `spell_misc` WHERE `ID` IN (994006);
INSERT INTO `spell_misc` (`ID`,`Attributes1`,`Attributes2`,`Attributes3`,`Attributes4`,`Attributes5`,`Attributes6`,`Attributes7`,`Attributes8`,`Attributes9`,`Attributes10`,`Attributes11`,`Attributes12`,`Attributes13`,`Attributes14`,`Attributes15`,`Attributes16`,`Attributes17`,`DifficultyID`,`CastingTimeIndex`,`DurationIndex`,`PvPDurationIndex`,`RangeIndex`,`SchoolMask`,`Speed`,`LaunchDelay`,`MinDuration`,`SpellIconFileDataID`,`ActiveIconFileDataID`,`ContentTuningID`,`ShowFutureSpellPlayerConditionID`,`SpellVisualScript`,`ActiveSpellVisualScript`,`SpellID`,`VerifiedBuild`) VALUES
(994006,65536,0,256,256,0,0,0,0,0,0,0,0,0,0,0,8192,0,0,1,0,0,1,8,0.0,0.0,0,132341,0,0,0,0,0,1422003,0);

DELETE FROM `spell_effect` WHERE `ID` IN (994006);
INSERT INTO `spell_effect` (`ID`,`EffectAura`,`DifficultyID`,`EffectIndex`,`Effect`,`EffectAmplitude`,`EffectAttributes`,`EffectAuraPeriod`,`EffectBonusCoefficient`,`EffectChainAmplitude`,`EffectChainTargets`,`EffectItemType`,`EffectMechanic`,`EffectPointsPerResource`,`EffectPosFacing`,`EffectRealPointsPerLevel`,`EffectTriggerSpell`,`BonusCoefficientFromAP`,`PvpMultiplier`,`Coefficient`,`Variance`,`ResourceCoefficient`,`GroupSizeBasePointsCoefficient`,`EffectBasePoints`,`ScalingClass`,`TargetNodeGraph`,`EffectMiscValue1`,`EffectMiscValue2`,`EffectRadiusIndex1`,`EffectRadiusIndex2`,`EffectSpellClassMask1`,`EffectSpellClassMask2`,`EffectSpellClassMask3`,`EffectSpellClassMask4`,`ImplicitTarget1`,`ImplicitTarget2`,`SpellID`,`VerifiedBuild`) VALUES
(994006,0,0,0,3,0.0,0,0,0.0,1.0,0,0,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,0.0,0,0,0,0,0,0,0,0,0,0,1,0,1422003,0);

DELETE FROM `spell_cooldowns` WHERE `ID` IN (994006);
INSERT INTO `spell_cooldowns` (`ID`,`DifficultyID`,`CategoryRecoveryTime`,`RecoveryTime`,`StartRecoveryTime`,`AuraSpellID`,`SpellID`,`VerifiedBuild`) VALUES
(994006,0,0,0,1500,0,1422003,0);

DELETE FROM `spell_interrupts` WHERE `ID` IN (994006);
INSERT INTO `spell_interrupts` (`ID`,`DifficultyID`,`InterruptFlags`,`AuraInterruptFlags1`,`AuraInterruptFlags2`,`ChannelInterruptFlags1`,`ChannelInterruptFlags2`,`SpellID`,`VerifiedBuild`) VALUES
(994006,0,15,0,0,0,0,1422003,0);

DELETE FROM `spell_x_spell_visual` WHERE `ID` IN (994006);
INSERT INTO `spell_x_spell_visual` (`ID`,`DifficultyID`,`SpellVisualID`,`Probability`,`Flags`,`Priority`,`SpellIconFileID`,`ActiveIconFileID`,`ViewerUnitConditionID`,`ViewerPlayerConditionID`,`CasterUnitConditionID`,`CasterPlayerConditionID`,`SpellID`,`VerifiedBuild`) VALUES
(994006,0,196,1.0,0,1,0,0,0,0,0,0,1422003,0);

DELETE FROM `spell_categories` WHERE `ID` IN (994006);
INSERT INTO `spell_categories` (`ID`,`DifficultyID`,`Category`,`DefenseType`,`DiminishType`,`DispelType`,`Mechanic`,`PreventionType`,`StartRecoveryCategory`,`ChargeCategory`,`SpellID`,`VerifiedBuild`) VALUES
(994006,0,0,1,0,0,0,1,133,0,1422003,0);

-- tooltip (Spell.db2 row; the client ignores a new spell without one)
DELETE FROM `hotfix_blob` WHERE `TableHash` = 3776013982 AND `RecordId` = 1422003 AND `locale` = 'enUS';
INSERT INTO `hotfix_blob` (`TableHash`,`RecordId`,`locale`,`Blob`,`VerifiedBuild`) VALUES
(3776013982,1422003,'enUS',CONCAT('',CHAR(0),'Adds 8 Armor to your Book of Knowledge.',CHAR(0),'',CHAR(0)),0);

DELETE FROM `item_effect` WHERE `ID` IN (97475,97244,97678,98305);
INSERT INTO `item_effect` (`ID`,`LegacySlotIndex`,`TriggerType`,`Charges`,`CoolDownMSec`,`CategoryCoolDownMSec`,`SpellCategoryID`,`SpellID`,`ChrSpecializationID`,`PlayerConditionID`,`VerifiedBuild`) VALUES
(97475,0,0,-1,1000,-1,0,1422003,0,0,0),
(97244,0,0,-1,1000,-1,0,1422003,0,0,0),
(97678,0,0,-1,1000,-1,0,1422003,0,0,0),
(98305,0,0,-1,1000,-1,0,1422003,0,0,0);

DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910048006 AND 910048017;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910048006,910048006,1187407512,1422003,1,0),
(910048007,910048007,3776013982,1422003,1,0),
(910048008,910048008,3322146344,994006,1,0),
(910048009,910048009,4030871717,994006,1,0),
(910048010,910048010,4193483863,994006,1,0),
(910048011,910048011,1720692227,994006,1,0),
(910048012,910048012,666345498,994006,1,0),
(910048013,910048013,3689412649,994006,1,0),
(910048014,910048014,1073915313,97475,1,0),
(910048015,910048015,1073915313,97244,1,0),
(910048016,910048016,1073915313,97678,1,0),
(910048017,910048017,1073915313,98305,1,0);
