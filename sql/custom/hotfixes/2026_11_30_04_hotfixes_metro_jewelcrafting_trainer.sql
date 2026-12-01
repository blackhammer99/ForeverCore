-- Metro: Jewelcrafting trainer step, part 1. FOR THE HOTFIXES DATABASE (forever_hotfixes).
-- 1. The four rank spells become real profession ranks, like Blacksmithing's 2018 / 3100 / 3538 / 9785.
--    In the client, Apprentice..Artisan Jewelcrafting (1240365-1240368) raise the CHILD line 2934 (effect 1, SPELL_EFFECT_SKILL 118,
--    misc value 2934). Blacksmithing's rank spells raise the PARENT line 164, and the core copies the parent to the child lines
--    (SyncClassicProfessionChildSkills). Learning 1240365 as it is would give the player 2934 only, which is not a primary
--    profession, and recipe skill-ups go to the parent 2933. So effect 1 of each rank spell points at 2933 here; every other
--    column is copied from the client's SpellEffect.db2 row (base points 1-4 = rank 1-4 = 75/150/225/300 through skill tier 577).
--    Effect 0 (SPELL_EFFECT_TRADE_SKILL 47, opens the profession window) is not touched.
--    Their tooltips said "Allows a test professional to make basic contraptions ... [DNT]"; they get Blacksmithing-style text.
-- 2. Recipe "Eternal Belt Buckle" (spell 1420208): 8 Shard of Glass (990108) -> 1 Eternal Belt Buckle (990102).
--    Copied from the client's prototype recipe 1240345 ("Smelt Copper (Test)", already a Jewelcrafting recipe): Attributes1 65584,
--    Attributes14 32, Attributes16 8192, cast time index 14, range 1, school 1, interrupt flags 15, visual 390,
--    effect 24 (create item) base points 1 on the caster (implicit target 1). Without its forge requirement
--    (no SpellCastingRequirements row). Icon: the buckle's own INV_Belt_36 (132525).
--    SkillLineAbility 990002: on Jewelcrafting 2933, learned from the trainer (AcquireMethod 0), skill-ups to the parent through
--    SkillupSkillLineID 2934 as the prototype recipe's row 53851, category 2400 (the prototype recipe's, seen in game).
--    Skill-up colors: orange 1-24, yellow 25-49, green 50-74, grey from 75 (TrivialSkillLineRankLow 25, High 75).
-- Table hashes: SpellEffect 4030871717, Spell 3776013982, SpellName 1187407512, SpellMisc 3322146344, SpellReagents 2875640223,
-- SpellInterrupts 1720692227, SpellXSpellVisual 666345498, SkillLineAbility 4282664694. hotfix_data 910006031-910006045.
-- Safe to run again.

-- rank spells 1240365-1240368: effect 1 raises Jewelcrafting 2933 (was the child line 2934)
DELETE FROM `spell_effect` WHERE `ID` IN (1238689, 1238691, 1238693, 1238695);
INSERT INTO `spell_effect` (`ID`,`EffectAura`,`DifficultyID`,`EffectIndex`,`Effect`,`EffectAmplitude`,`EffectAttributes`,`EffectAuraPeriod`,`EffectBonusCoefficient`,`EffectChainAmplitude`,`EffectChainTargets`,`EffectItemType`,`EffectMechanic`,`EffectPointsPerResource`,`EffectPosFacing`,`EffectRealPointsPerLevel`,`EffectTriggerSpell`,`BonusCoefficientFromAP`,`PvpMultiplier`,`Coefficient`,`Variance`,`ResourceCoefficient`,`GroupSizeBasePointsCoefficient`,`EffectBasePoints`,`ScalingClass`,`TargetNodeGraph`,`EffectMiscValue1`,`EffectMiscValue2`,`EffectRadiusIndex1`,`EffectRadiusIndex2`,`EffectSpellClassMask1`,`EffectSpellClassMask2`,`EffectSpellClassMask3`,`EffectSpellClassMask4`,`ImplicitTarget1`,`ImplicitTarget2`,`SpellID`,`VerifiedBuild`) VALUES
(1238689,0,0,1,118,0.0,0,0,1.0,1.0,0,0,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,1.0,0,0,2933,0,0,0,0,0,0,0,0,0,1240365,0),
(1238691,0,0,1,118,0.0,0,0,1.0,1.0,0,0,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,2.0,0,0,2933,0,0,0,0,0,0,0,0,0,1240366,0),
(1238693,0,0,1,118,0.0,0,0,1.0,1.0,0,0,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,3.0,0,0,2933,0,0,0,0,0,0,0,0,0,1240367,0),
(1238695,0,0,1,118,0.0,0,0,1.0,1.0,0,0,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,4.0,0,0,2933,0,0,0,0,0,0,0,0,0,1240368,0);

-- rank spell tooltips (Spell.db2, client only): blob = NameSubtext, NUL, Description, NUL, AuraDescription, NUL
DELETE FROM `hotfix_blob` WHERE `TableHash` = 3776013982 AND `RecordId` IN (1240365, 1240366, 1240367, 1240368) AND `locale` = 'enUS';
INSERT INTO `hotfix_blob` (`TableHash`,`RecordId`,`locale`,`Blob`,`VerifiedBuild`) VALUES
(3776013982,1240365,'enUS',CONCAT('Apprentice',CHAR(0),'Allows a Jewelcrafter to cut gems and craft jewelry up to a maximum potential skill of 75.  Requires glass recovered from scrapped gear.',CHAR(0),'',CHAR(0)),0),
(3776013982,1240366,'enUS',CONCAT('Journeyman',CHAR(0),'Allows a Jewelcrafter to cut gems and craft jewelry up to a maximum potential skill of 150.',CHAR(0),'',CHAR(0)),0),
(3776013982,1240367,'enUS',CONCAT('Expert',CHAR(0),'Allows a Jewelcrafter to cut gems and craft jewelry up to a maximum potential skill of 225.',CHAR(0),'',CHAR(0)),0),
(3776013982,1240368,'enUS',CONCAT('Artisan',CHAR(0),'Allows a Jewelcrafter to cut gems and craft jewelry up to a maximum potential skill of 300.',CHAR(0),'',CHAR(0)),0);

-- Spell 1420208 Eternal Belt Buckle (recipe)
DELETE FROM `spell_name` WHERE `ID` = 1420208;
INSERT INTO `spell_name` (`ID`,`Name`,`VerifiedBuild`) VALUES
(1420208,'Eternal Belt Buckle',0);

DELETE FROM `spell_misc` WHERE `ID` = 1420208;
INSERT INTO `spell_misc` (`ID`,`Attributes1`,`Attributes2`,`Attributes3`,`Attributes4`,`Attributes5`,`Attributes6`,`Attributes7`,`Attributes8`,`Attributes9`,`Attributes10`,`Attributes11`,`Attributes12`,`Attributes13`,`Attributes14`,`Attributes15`,`Attributes16`,`Attributes17`,`DifficultyID`,`CastingTimeIndex`,`DurationIndex`,`PvPDurationIndex`,`RangeIndex`,`SchoolMask`,`Speed`,`LaunchDelay`,`MinDuration`,`SpellIconFileDataID`,`ActiveIconFileDataID`,`ContentTuningID`,`ShowFutureSpellPlayerConditionID`,`SpellVisualScript`,`ActiveSpellVisualScript`,`SpellID`,`VerifiedBuild`) VALUES
(1420208,65584,0,0,0,0,0,0,0,0,0,0,0,0,32,0,8192,0,0,14,0,0,1,1,0.0,0.0,0,132525,0,0,0,0,0,1420208,0);

DELETE FROM `spell_effect` WHERE `ID` = 1420208;
INSERT INTO `spell_effect` (`ID`,`EffectAura`,`DifficultyID`,`EffectIndex`,`Effect`,`EffectAmplitude`,`EffectAttributes`,`EffectAuraPeriod`,`EffectBonusCoefficient`,`EffectChainAmplitude`,`EffectChainTargets`,`EffectItemType`,`EffectMechanic`,`EffectPointsPerResource`,`EffectPosFacing`,`EffectRealPointsPerLevel`,`EffectTriggerSpell`,`BonusCoefficientFromAP`,`PvpMultiplier`,`Coefficient`,`Variance`,`ResourceCoefficient`,`GroupSizeBasePointsCoefficient`,`EffectBasePoints`,`ScalingClass`,`TargetNodeGraph`,`EffectMiscValue1`,`EffectMiscValue2`,`EffectRadiusIndex1`,`EffectRadiusIndex2`,`EffectSpellClassMask1`,`EffectSpellClassMask2`,`EffectSpellClassMask3`,`EffectSpellClassMask4`,`ImplicitTarget1`,`ImplicitTarget2`,`SpellID`,`VerifiedBuild`) VALUES
(1420208,0,0,0,24,0.0,0,0,0.0,1.0,0,990102,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,1.0,0,0,0,0,0,0,0,0,0,0,1,0,1420208,0);

DELETE FROM `spell_reagents` WHERE `ID` = 1420208;
INSERT INTO `spell_reagents` (`ID`,`SpellID`,`Reagent1`,`Reagent2`,`Reagent3`,`Reagent4`,`Reagent5`,`Reagent6`,`Reagent7`,`Reagent8`,`ReagentCount1`,`ReagentCount2`,`ReagentCount3`,`ReagentCount4`,`ReagentCount5`,`ReagentCount6`,`ReagentCount7`,`ReagentCount8`,`ReagentRecraftCount1`,`ReagentRecraftCount2`,`ReagentRecraftCount3`,`ReagentRecraftCount4`,`ReagentRecraftCount5`,`ReagentRecraftCount6`,`ReagentRecraftCount7`,`ReagentRecraftCount8`,`ReagentSource1`,`ReagentSource2`,`ReagentSource3`,`ReagentSource4`,`ReagentSource5`,`ReagentSource6`,`ReagentSource7`,`ReagentSource8`,`VerifiedBuild`) VALUES
(1420208,1420208,990108,0,0,0,0,0,0,0,8,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0);

DELETE FROM `spell_interrupts` WHERE `ID` = 1420208;
INSERT INTO `spell_interrupts` (`ID`,`DifficultyID`,`InterruptFlags`,`AuraInterruptFlags1`,`AuraInterruptFlags2`,`ChannelInterruptFlags1`,`ChannelInterruptFlags2`,`SpellID`,`VerifiedBuild`) VALUES
(1420208,0,15,0,0,0,0,1420208,0);

DELETE FROM `spell_x_spell_visual` WHERE `ID` = 1420208;
INSERT INTO `spell_x_spell_visual` (`ID`,`DifficultyID`,`SpellVisualID`,`Probability`,`Flags`,`Priority`,`SpellIconFileID`,`ActiveIconFileID`,`ViewerUnitConditionID`,`ViewerPlayerConditionID`,`CasterUnitConditionID`,`CasterPlayerConditionID`,`SpellID`,`VerifiedBuild`) VALUES
(1420208,0,390,1.0,0,1,0,0,0,0,0,0,1420208,0);

-- the recipe on Jewelcrafting, learned from the trainer
DELETE FROM `skill_line_ability` WHERE `ID` = 990002;
INSERT INTO `skill_line_ability` (`AbilityVerb`,`AbilityAllVerb`,`ID`,`SkillLine`,`Spell`,`MinSkillLineRank`,`ClassMask`,`SupercedesSpell`,`AcquireMethod`,`TrivialSkillLineRankHigh`,`TrivialSkillLineRankLow`,`Flags`,`NumSkillUps`,`UniqueBit`,`TradeSkillCategoryID`,`SkillupSkillLineID`,`Field_5_5_4_67090_0141`,`Field_5_5_4_67090_0142`,`RaceMask1`,`RaceMask2`,`VerifiedBuild`) VALUES
('','',990002,2933,1420208,1,0,0,0,75,25,0,1,0,2400,2934,0,0,0,0,0);

DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910006031 AND 910006045;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910006031,910006031,4030871717,1238689,1,0),
(910006032,910006032,4030871717,1238691,1,0),
(910006033,910006033,4030871717,1238693,1,0),
(910006034,910006034,4030871717,1238695,1,0),
(910006035,910006035,3776013982,1240365,1,0),
(910006036,910006036,3776013982,1240366,1,0),
(910006037,910006037,3776013982,1240367,1,0),
(910006038,910006038,3776013982,1240368,1,0),
(910006039,910006039,1187407512,1420208,1,0),
(910006040,910006040,3322146344,1420208,1,0),
(910006041,910006041,4030871717,1420208,1,0),
(910006042,910006042,2875640223,1420208,1,0),
(910006043,910006043,1720692227,1420208,1,0),
(910006044,910006044,666345498,1420208,1,0),
(910006045,910006045,4282664694,990002,1,0);
