-- Metro: Book of Knowledge, the Sets chapter, client side. FOR THE HOTFIXES DATABASE (forever_hotfixes).
-- Spell 1422017 "Writing a Set Piece": 10 sec (SpellCastTimes row 7), enchanting visual 3182, cast by the server from the book window.
-- IDs: spell 1422017, row 994213 in the spell tables, hotfix_data 910049800-910049807. Safe to run again.

DELETE FROM `spell_name` WHERE `ID` = 1422017;
INSERT INTO `spell_name` (`ID`,`Name`,`VerifiedBuild`) VALUES
(1422017,'Writing a Set Piece',0);

DELETE FROM `spell_misc` WHERE `ID` = 994213;
INSERT INTO `spell_misc` (`ID`,`Attributes1`,`Attributes2`,`Attributes3`,`Attributes4`,`Attributes5`,`Attributes6`,`Attributes7`,`Attributes8`,`Attributes9`,`Attributes10`,`Attributes11`,`Attributes12`,`Attributes13`,`Attributes14`,`Attributes15`,`Attributes16`,`Attributes17`,`DifficultyID`,`CastingTimeIndex`,`DurationIndex`,`PvPDurationIndex`,`RangeIndex`,`SchoolMask`,`Speed`,`LaunchDelay`,`MinDuration`,`SpellIconFileDataID`,`ActiveIconFileDataID`,`ContentTuningID`,`ShowFutureSpellPlayerConditionID`,`SpellVisualScript`,`ActiveSpellVisualScript`,`SpellID`,`VerifiedBuild`) VALUES
(994213,0,0,256,256,0,0,0,0,0,0,0,0,0,0,0,8192,0,0,7,0,0,1,1,0.0,0.0,0,133738,0,0,0,0,0,1422017,0);

DELETE FROM `spell_effect` WHERE `ID` = 994213;
INSERT INTO `spell_effect` (`ID`,`EffectAura`,`DifficultyID`,`EffectIndex`,`Effect`,`EffectAmplitude`,`EffectAttributes`,`EffectAuraPeriod`,`EffectBonusCoefficient`,`EffectChainAmplitude`,`EffectChainTargets`,`EffectItemType`,`EffectMechanic`,`EffectPointsPerResource`,`EffectPosFacing`,`EffectRealPointsPerLevel`,`EffectTriggerSpell`,`BonusCoefficientFromAP`,`PvpMultiplier`,`Coefficient`,`Variance`,`ResourceCoefficient`,`GroupSizeBasePointsCoefficient`,`EffectBasePoints`,`ScalingClass`,`TargetNodeGraph`,`EffectMiscValue1`,`EffectMiscValue2`,`EffectRadiusIndex1`,`EffectRadiusIndex2`,`EffectSpellClassMask1`,`EffectSpellClassMask2`,`EffectSpellClassMask3`,`EffectSpellClassMask4`,`ImplicitTarget1`,`ImplicitTarget2`,`SpellID`,`VerifiedBuild`) VALUES
(994213,0,0,0,3,0.0,0,0,0.0,1.0,0,0,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,0.0,0,0,0,0,0,0,0,0,0,0,1,0,1422017,0);

DELETE FROM `spell_cooldowns` WHERE `ID` = 994213;
INSERT INTO `spell_cooldowns` (`ID`,`DifficultyID`,`CategoryRecoveryTime`,`RecoveryTime`,`StartRecoveryTime`,`AuraSpellID`,`SpellID`,`VerifiedBuild`) VALUES
(994213,0,0,0,1500,0,1422017,0);

DELETE FROM `spell_interrupts` WHERE `ID` = 994213;
INSERT INTO `spell_interrupts` (`ID`,`DifficultyID`,`InterruptFlags`,`AuraInterruptFlags1`,`AuraInterruptFlags2`,`ChannelInterruptFlags1`,`ChannelInterruptFlags2`,`SpellID`,`VerifiedBuild`) VALUES
(994213,0,15,0,0,0,0,1422017,0);

DELETE FROM `spell_categories` WHERE `ID` = 994213;
INSERT INTO `spell_categories` (`ID`,`DifficultyID`,`Category`,`DefenseType`,`DiminishType`,`DispelType`,`Mechanic`,`PreventionType`,`StartRecoveryCategory`,`ChargeCategory`,`SpellID`,`VerifiedBuild`) VALUES
(994213,0,0,1,0,0,0,1,133,0,1422017,0);

DELETE FROM `spell_x_spell_visual` WHERE `ID` = 994213;
INSERT INTO `spell_x_spell_visual` (`ID`,`DifficultyID`,`SpellVisualID`,`Probability`,`Flags`,`Priority`,`SpellIconFileID`,`ActiveIconFileID`,`ViewerUnitConditionID`,`ViewerPlayerConditionID`,`CasterUnitConditionID`,`CasterPlayerConditionID`,`SpellID`,`VerifiedBuild`) VALUES
(994213,0,3182,1.0,0,1,0,0,0,0,0,0,1422017,0);

DELETE FROM `hotfix_blob` WHERE `TableHash` = 3776013982 AND `RecordId` = 1422017 AND `locale` = 'enUS';
INSERT INTO `hotfix_blob` (`TableHash`,`RecordId`,`locale`,`Blob`,`VerifiedBuild`) VALUES
(3776013982,1422017,'enUS',CONCAT('',CHAR(0),'Destroys a set piece and writes it into your Book of Knowledge.',CHAR(0),'',CHAR(0)),0);

DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910049800 AND 910049807;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910049800,910049800,1187407512,1422017,1,0),
(910049801,910049801,3776013982,1422017,1,0),
(910049802,910049802,3322146344,994213,1,0),
(910049803,910049803,4030871717,994213,1,0),
(910049804,910049804,4193483863,994213,1,0),
(910049805,910049805,1720692227,994213,1,0),
(910049806,910049806,666345498,994213,1,0),
(910049807,910049807,3689412649,994213,1,0);
