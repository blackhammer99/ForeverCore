-- Metro: Avenger's Shield as a 1-rank Protection talent, directly below Stoicism, with the SoD rune's values.
-- The SoD rune ability (407669) is not in client 71139; the rune passive 409933 only points at it. The client does have another
-- Avenger's Shield: 470264 (throws the shield: trigger missile, 35 yd/sec) -> 470265 (407 Holy damage, scaling 9.1% spell power and
-- 9.1% attack power, plus Dazed: 50% slower for 5 sec). Neither has a class, cooldown or cost, and neither is used by any NPC
-- (creature_template_spell and smart_scripts checked 2026-11-27), so they are changed in place to the SoD rune's values:
--   470264: 30 sec cooldown (1.5 sec global cooldown), 26% of base mana, 30 yd range (was 100), Paladin class, no longer hidden
--   470265: hits 3 targets (was 1) for both the damage and the Daze, Paladin class
-- Talent: trait tree 1100, PosX 5020 / PosY 5130 (Stoicism is node 105639 at PosY 4530). Same row and groups as Iron Creed
-- (node 110879): 12481 = row group (TraitCond 50985: 25 points spent in group 12750), 11541 = Protection group. No arrow.
-- Tooltip: 470264 has no Spell.db2 text, so it gets one through hotfix_blob that shows 470265's text ($@spelldesc470265);
-- that text already reads its target count from the spell ($x1), so it says 3 after this change.
-- Spellbook: the client lists a known spell only if a SkillLineAbility row puts it on a class tab. 470264 had none, so it was
-- learned but never shown; it now gets one on skill line 267 (Protection), the same as Holy Shield (20925, row 11893).
-- New rows use ID 990001-990004 (none of these tables has rows there); hotfix_data rows 910001008-910001024. Safe to run again.

-- 470264: range 30 yd (SpellRange 4 = Medium Range, 0-30 yd; was 6 = Vision Range), and Attributes1 0 (was 384 = 0x80 DO_NOT_DISPLAY,
-- which hides it from the spellbook, aura icons and combat log, + 0x100 DO_NOT_LOG). Every other value is the client's.
DELETE FROM `spell_misc` WHERE `ID` = 763000;
INSERT INTO `spell_misc` (`ID`,`Attributes1`,`Attributes2`,`Attributes3`,`Attributes4`,`Attributes5`,`Attributes6`,`Attributes7`,`Attributes8`,`Attributes9`,`Attributes10`,`Attributes11`,`Attributes12`,`Attributes13`,`Attributes14`,`Attributes15`,`Attributes16`,`Attributes17`,`DifficultyID`,`CastingTimeIndex`,`DurationIndex`,`PvPDurationIndex`,`RangeIndex`,`SchoolMask`,`Speed`,`LaunchDelay`,`MinDuration`,`SpellIconFileDataID`,`ActiveIconFileDataID`,`ContentTuningID`,`ShowFutureSpellPlayerConditionID`,`SpellVisualScript`,`ActiveSpellVisualScript`,`SpellID`,`VerifiedBuild`) VALUES
(763000,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,8192,0,0,1,0,0,4,2,35.0,0.0,0,135874,0,0,0,0,0,470264,0);

-- 470264: 30 sec cooldown, 1.5 sec global cooldown (StartRecoveryCategory 133 below, as on Holy Shield and Holy Shock)
DELETE FROM `spell_cooldowns` WHERE `ID` = 990001;
INSERT INTO `spell_cooldowns` (`ID`,`DifficultyID`,`CategoryRecoveryTime`,`RecoveryTime`,`StartRecoveryTime`,`AuraSpellID`,`SpellID`,`VerifiedBuild`) VALUES
(990001,0,0,30000,1500,0,470264,0);

DELETE FROM `spell_categories` WHERE `ID` = 990001;
INSERT INTO `spell_categories` (`ID`,`DifficultyID`,`Category`,`DefenseType`,`DiminishType`,`DispelType`,`Mechanic`,`PreventionType`,`StartRecoveryCategory`,`ChargeCategory`,`SpellID`,`VerifiedBuild`) VALUES
(990001,0,0,0,0,0,0,1,133,0,470264,0);

-- 470264: 26% of base mana (PowerType 0 = mana)
DELETE FROM `spell_power` WHERE `ID` = 990001;
INSERT INTO `spell_power` (`ID`,`OrderIndex`,`ManaCost`,`ManaCostPerLevel`,`ManaPerSecond`,`PowerDisplayID`,`AltPowerBarID`,`PowerCostPct`,`PowerCostMaxPct`,`OptionalCostPct`,`PowerPctPerSecond`,`PowerType`,`RequiredAuraSpellID`,`OptionalCost`,`SpellID`,`VerifiedBuild`) VALUES
(990001,0,0,0,0,0,0,26.0,0.0,0.0,0.0,0,0,0,470264,0);

-- 470264 and 470265: Paladin class (SpellClassSet 10)
DELETE FROM `spell_class_options` WHERE `ID` IN (990001,990002);
INSERT INTO `spell_class_options` (`ID`,`SpellID`,`ModalNextSpell`,`SpellClassSet`,`SpellClassMask1`,`SpellClassMask2`,`SpellClassMask3`,`SpellClassMask4`,`VerifiedBuild`) VALUES
(990001,470264,0,10,0,0,0,0,0),
(990002,470265,0,10,0,0,0,0,0);

-- 470265: EffectChainTargets 3 (was 1) on the damage (effect 0) and the Daze (effect 1). Every other value is the client's.
DELETE FROM `spell_effect` WHERE `ID` IN (1185278,1185279);
INSERT INTO `spell_effect` (`ID`,`EffectAura`,`DifficultyID`,`EffectIndex`,`Effect`,`EffectAmplitude`,`EffectAttributes`,`EffectAuraPeriod`,`EffectBonusCoefficient`,`EffectChainAmplitude`,`EffectChainTargets`,`EffectItemType`,`EffectMechanic`,`EffectPointsPerResource`,`EffectPosFacing`,`EffectRealPointsPerLevel`,`EffectTriggerSpell`,`BonusCoefficientFromAP`,`PvpMultiplier`,`Coefficient`,`Variance`,`ResourceCoefficient`,`GroupSizeBasePointsCoefficient`,`EffectBasePoints`,`ScalingClass`,`TargetNodeGraph`,`EffectMiscValue1`,`EffectMiscValue2`,`EffectRadiusIndex1`,`EffectRadiusIndex2`,`EffectSpellClassMask1`,`EffectSpellClassMask2`,`EffectSpellClassMask3`,`EffectSpellClassMask4`,`ImplicitTarget1`,`ImplicitTarget2`,`SpellID`,`VerifiedBuild`) VALUES
(1185278,0,0,0,2,0.0,0,0,0.091,1.0,3,0,0,0.0,0.0,0.0,0,0.091,1.0,0.0,0.201474,0.0,1.0,407.0,0,0,0,0,0,0,0,0,0,0,6,0,470265,0),
(1185279,33,0,1,6,0.0,0,0,0.0,1.0,3,0,11,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,-50.0,0,0,0,0,0,0,0,0,0,0,6,0,470265,0);

-- 470264 in the Protection spellbook tab (skill line 267). Values copied from Holy Shield's row 11893.
DELETE FROM `skill_line_ability` WHERE `ID` = 990001;
INSERT INTO `skill_line_ability` (`AbilityVerb`,`AbilityAllVerb`,`ID`,`SkillLine`,`Spell`,`MinSkillLineRank`,`ClassMask`,`SupercedesSpell`,`AcquireMethod`,`TrivialSkillLineRankHigh`,`TrivialSkillLineRankLow`,`Flags`,`NumSkillUps`,`UniqueBit`,`TradeSkillCategoryID`,`SkillupSkillLineID`,`Field_5_5_4_67090_0141`,`Field_5_5_4_67090_0142`,`RaceMask1`,`RaceMask2`,`VerifiedBuild`) VALUES
('','',990001,267,470264,1,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0);

-- 470264 tooltip (Spell.db2, client only): blob = NameSubtext, NUL, Description, NUL, AuraDescription, NUL
DELETE FROM `hotfix_blob` WHERE `TableHash` = 3776013982 AND `RecordId` = 470264 AND `locale` = 'enUS';
INSERT INTO `hotfix_blob` (`TableHash`,`RecordId`,`locale`,`Blob`,`VerifiedBuild`) VALUES
(3776013982,470264,'enUS',CONCAT('',CHAR(0),'$@spelldesc470265',CHAR(0),'',CHAR(0)),0);

-- Talent node
DELETE FROM `trait_definition` WHERE `ID` = 990002;
INSERT INTO `trait_definition` (`ID`,`OverrideName`,`OverrideSubtext`,`OverrideDescription`,`SpellID`,`OverrideIcon`,`OverridesSpellID`,`VisibleSpellID`,`VerifiedBuild`) VALUES
(990002,'','','',470264,0,0,0,0);

DELETE FROM `trait_node_entry` WHERE `ID` = 990002;
INSERT INTO `trait_node_entry` (`ID`,`TraitDefinitionID`,`MaxRanks`,`NodeEntryType`,`TraitSubTreeID`,`VerifiedBuild`) VALUES
(990002,990002,1,1,0,0);

DELETE FROM `trait_node` WHERE `ID` = 990002;
INSERT INTO `trait_node` (`ID`,`TraitTreeID`,`PosX`,`PosY`,`Type`,`Flags`,`TraitSubTreeID`,`VerifiedBuild`) VALUES
(990002,1100,5020,5130,0,0,0,0);

DELETE FROM `trait_node_x_trait_node_entry` WHERE `ID` = 990002;
INSERT INTO `trait_node_x_trait_node_entry` (`ID`,`TraitNodeID`,`TraitNodeEntryID`,`Index`,`VerifiedBuild`) VALUES
(990002,990002,990002,100,0);

DELETE FROM `trait_node_group_x_trait_node` WHERE `ID` IN (990003,990004);
INSERT INTO `trait_node_group_x_trait_node` (`ID`,`TraitNodeGroupID`,`TraitNodeID`,`Index`,`VerifiedBuild`) VALUES
(990003,12481,990002,6,0),
(990004,11541,990002,23,0);

-- hotfix_data: table hashes from the client files
-- SpellMisc 3322146344, SpellCooldowns 4193483863, SpellCategories 3689412649, SpellPower 2712461791, SpellClassOptions 680438657,
-- SpellEffect 4030871717, Spell 3776013982, TraitDefinition 2995956864, TraitNodeEntry 2196297174, TraitNode 3779276131,
-- TraitNodeXTraitNodeEntry 2755108430, TraitNodeGroupXTraitNode 447132635, SkillLineAbility 4282664694
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910001008 AND 910001024;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910001008,910001008,3322146344,763000,1,0),
(910001009,910001009,4193483863,990001,1,0),
(910001010,910001010,3689412649,990001,1,0),
(910001011,910001011,2712461791,990001,1,0),
(910001012,910001012,680438657,990001,1,0),
(910001013,910001013,680438657,990002,1,0),
(910001014,910001014,4030871717,1185278,1,0),
(910001015,910001015,4030871717,1185279,1,0),
(910001016,910001016,3776013982,470264,1,0),
(910001017,910001017,2995956864,990002,1,0),
(910001018,910001018,2196297174,990002,1,0),
(910001019,910001019,3779276131,990002,1,0),
(910001020,910001020,2755108430,990002,1,0),
(910001021,910001021,447132635,990003,1,0),
(910001022,910001022,447132635,990004,1,0),
(910001023,910001023,4282664694,990001,1,0);
