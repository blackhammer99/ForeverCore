-- Metro: item level scaling for equip / proc spells, TEST on Uther's Strength (item 11302). FOR THE HOTFIXES DATABASE.
-- Uther's Strength: equip spell 8397 (proc trigger, aura 42) casts 10368 "absorb 216 damage, 15 sec" (aura 69 SCHOOL_ABSORB, all schools).
-- Only 10368 changes. Its absorb effect (SpellEffect row 688280) gets ScalingClass -1 and a Coefficient, and its SpellMisc row (322141)
-- gets SPELL_ATTR11_SCALES_WITH_ITEM_LEVEL (0x4 in Attributes12, which is Attributes[11]).
-- The value then becomes RandPropPoints.SuperiorF[0] at the casting item's level x Coefficient (SpellInfo.cpp CalcBaseValue).
-- Uther's Strength is item level 52: SuperiorF[0] = 30, so Coefficient 7.2 gives exactly 216 un-upgraded.
-- Empowered +75 (item level 127): SuperiorF[0] = 66 -> 475. Item level 300: 365 -> 2628.
-- Rows copied from the client files (dbc\enUS) with wdc5.py; only ScalingClass, Coefficient and Attributes12 differ.
-- Needs the SpellInfo.cpp change (GetClassicValueUnlessItemScaled) so the vanilla table doesn't replace the scaled value.
-- Table hashes: SpellEffect 4030871717, SpellMisc 3322146344. hotfix_data 910007021-910007022. Safe to run again.

DELETE FROM `spell_effect` WHERE `ID` = 688280;
INSERT INTO `spell_effect` (`ID`,`EffectAura`,`DifficultyID`,`EffectIndex`,`Effect`,`EffectAmplitude`,`EffectAttributes`,`EffectAuraPeriod`,`EffectBonusCoefficient`,`EffectChainAmplitude`,`EffectChainTargets`,`EffectItemType`,`EffectMechanic`,`EffectPointsPerResource`,`EffectPosFacing`,`EffectRealPointsPerLevel`,`EffectTriggerSpell`,`BonusCoefficientFromAP`,`PvpMultiplier`,`Coefficient`,`Variance`,`ResourceCoefficient`,`GroupSizeBasePointsCoefficient`,`EffectBasePoints`,`ScalingClass`,`TargetNodeGraph`,`EffectMiscValue1`,`EffectMiscValue2`,`EffectRadiusIndex1`,`EffectRadiusIndex2`,`EffectSpellClassMask1`,`EffectSpellClassMask2`,`EffectSpellClassMask3`,`EffectSpellClassMask4`,`ImplicitTarget1`,`ImplicitTarget2`,`SpellID`,`VerifiedBuild`) VALUES
(688280,69,0,0,6,0,0,0,0,1,0,0,0,0,0,0,0,0,1,7.2,0,0,1,216,-1,0,127,0,0,0,0,0,0,0,1,0,10368,0);

DELETE FROM `spell_misc` WHERE `ID` = 322141;
INSERT INTO `spell_misc` (`ID`,`Attributes1`,`Attributes2`,`Attributes3`,`Attributes4`,`Attributes5`,`Attributes6`,`Attributes7`,`Attributes8`,`Attributes9`,`Attributes10`,`Attributes11`,`Attributes12`,`Attributes13`,`Attributes14`,`Attributes15`,`Attributes16`,`Attributes17`,`DifficultyID`,`CastingTimeIndex`,`DurationIndex`,`PvPDurationIndex`,`RangeIndex`,`SchoolMask`,`Speed`,`LaunchDelay`,`MinDuration`,`SpellIconFileDataID`,`ActiveIconFileDataID`,`ContentTuningID`,`ShowFutureSpellPlayerConditionID`,`SpellVisualScript`,`ActiveSpellVisualScript`,`SpellID`,`VerifiedBuild`) VALUES
(322141,262144,0,0,0,0,0,0,0,4096,0,0,4,0,0,0,8192,0,0,1,8,0,1,2,0,0,0,135940,0,0,0,0,0,10368,0);

DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910007021 AND 910007022;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910007021,910007021,4030871717,688280,1,0),
(910007022,910007022,3322146344,322141,1,0);
