-- Metro: Jewelcrafting "Scrap Gear" (spell 1420207). FOR THE HOTFIXES DATABASE (forever_hotfixes).
-- Breaks a weapon or piece of armor (uncommon or better, the same items Disenchanting takes) into one Brilliant Glass (990109),
-- returns socketed gems and refunds 50-100% of any Empowerment as Stones of Empowerment. The work is done by
-- src/modules/mod-jewelcrafting (spell_jewelcrafting_scrap_gear); the world file 2026_11_30_03 links the script.
--   Spell 1420207 "Scrap Gear": effect 156 (SPELL_EFFECT_ENCHANT_ITEM_PRISMATIC), misc value 0, used only for its item targeting
--     (the module prevents the effect), as the Eternal Belt Buckle and the Stones of Empowerment. Any item class here
--     (SpellEquippedItems class -1); the module allows only what Disenchanting allows.
--     Copied from the client's Disenchant spell 13262: Attributes1 272 (is ability, not logged), Attributes3 8192
--     (enchant own item only), Attributes16 8192, cast time index 14, range 1, school 1, interrupt flags 31, visual 3220,
--     item target (Targets 16). Disenchant has no SpellLevels or SpellEquippedItems row; the -1 SpellEquippedItems row is the
--     one the Stones of Empowerment use. Icon: Brilliant Glass's own icon INV_Stone_01 (135227).
--   SkillLineAbility 990001: Scrap Gear on Jewelcrafting 2933, learned by itself once Jewelcrafting is 1 or more
--     (AcquireMethod 1, MinSkillLineRank 1), exactly like Disenchant's row 7316 on Enchanting 333.
--     No trivial ranks or skill-ups in the row: the module gives the skill-ups from the scrapped item.
--     Client SkillLineAbility IDs end at 60362.
-- Table hashes: SpellName 1187407512, SpellMisc 3322146344, SpellEffect 4030871717, SpellEquippedItems 3830102996,
-- SpellTargetRestrictions 3764692828, SpellInterrupts 1720692227, SpellXSpellVisual 666345498, Spell 3776013982,
-- SkillLineAbility 4282664694. hotfix_data 910006021-910006029. Safe to run again.

-- Spell 1420207 Scrap Gear
DELETE FROM `spell_name` WHERE `ID` = 1420207;
INSERT INTO `spell_name` (`ID`,`Name`,`VerifiedBuild`) VALUES
(1420207,'Scrap Gear',0);

DELETE FROM `spell_misc` WHERE `ID` = 1420207;
INSERT INTO `spell_misc` (`ID`,`Attributes1`,`Attributes2`,`Attributes3`,`Attributes4`,`Attributes5`,`Attributes6`,`Attributes7`,`Attributes8`,`Attributes9`,`Attributes10`,`Attributes11`,`Attributes12`,`Attributes13`,`Attributes14`,`Attributes15`,`Attributes16`,`Attributes17`,`DifficultyID`,`CastingTimeIndex`,`DurationIndex`,`PvPDurationIndex`,`RangeIndex`,`SchoolMask`,`Speed`,`LaunchDelay`,`MinDuration`,`SpellIconFileDataID`,`ActiveIconFileDataID`,`ContentTuningID`,`ShowFutureSpellPlayerConditionID`,`SpellVisualScript`,`ActiveSpellVisualScript`,`SpellID`,`VerifiedBuild`) VALUES
(1420207,272,0,8192,0,0,0,0,0,0,0,0,0,0,0,0,8192,0,0,14,0,0,1,1,0.0,0.0,0,135227,0,0,0,0,0,1420207,0);

DELETE FROM `spell_effect` WHERE `ID` = 1420207;
INSERT INTO `spell_effect` (`ID`,`EffectAura`,`DifficultyID`,`EffectIndex`,`Effect`,`EffectAmplitude`,`EffectAttributes`,`EffectAuraPeriod`,`EffectBonusCoefficient`,`EffectChainAmplitude`,`EffectChainTargets`,`EffectItemType`,`EffectMechanic`,`EffectPointsPerResource`,`EffectPosFacing`,`EffectRealPointsPerLevel`,`EffectTriggerSpell`,`BonusCoefficientFromAP`,`PvpMultiplier`,`Coefficient`,`Variance`,`ResourceCoefficient`,`GroupSizeBasePointsCoefficient`,`EffectBasePoints`,`ScalingClass`,`TargetNodeGraph`,`EffectMiscValue1`,`EffectMiscValue2`,`EffectRadiusIndex1`,`EffectRadiusIndex2`,`EffectSpellClassMask1`,`EffectSpellClassMask2`,`EffectSpellClassMask3`,`EffectSpellClassMask4`,`ImplicitTarget1`,`ImplicitTarget2`,`SpellID`,`VerifiedBuild`) VALUES
(1420207,0,0,0,156,0.0,0,0,0.0,1.0,0,0,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,1420207,0);

DELETE FROM `spell_equipped_items` WHERE `ID` = 1420207;
INSERT INTO `spell_equipped_items` (`ID`,`SpellID`,`EquippedItemClass`,`EquippedItemInvTypes`,`EquippedItemSubclass`,`VerifiedBuild`) VALUES
(1420207,1420207,-1,0,0,0);

DELETE FROM `spell_target_restrictions` WHERE `ID` = 1420207;
INSERT INTO `spell_target_restrictions` (`ID`,`DifficultyID`,`ConeDegrees`,`MaxTargets`,`MaxTargetLevel`,`TargetCreatureType`,`Targets`,`Width`,`SpellID`,`VerifiedBuild`) VALUES
(1420207,0,0.0,0,0,0,16,0.0,1420207,0);

DELETE FROM `spell_interrupts` WHERE `ID` = 1420207;
INSERT INTO `spell_interrupts` (`ID`,`DifficultyID`,`InterruptFlags`,`AuraInterruptFlags1`,`AuraInterruptFlags2`,`ChannelInterruptFlags1`,`ChannelInterruptFlags2`,`SpellID`,`VerifiedBuild`) VALUES
(1420207,0,31,0,0,0,0,1420207,0);

DELETE FROM `spell_x_spell_visual` WHERE `ID` = 1420207;
INSERT INTO `spell_x_spell_visual` (`ID`,`DifficultyID`,`SpellVisualID`,`Probability`,`Flags`,`Priority`,`SpellIconFileID`,`ActiveIconFileID`,`ViewerUnitConditionID`,`ViewerPlayerConditionID`,`CasterUnitConditionID`,`CasterPlayerConditionID`,`SpellID`,`VerifiedBuild`) VALUES
(1420207,0,3220,1.0,0,1,0,0,0,0,0,0,1420207,0);

-- tooltip (Spell.db2, client only): blob = NameSubtext, NUL, Description, NUL, AuraDescription, NUL
DELETE FROM `hotfix_blob` WHERE `TableHash` = 3776013982 AND `RecordId` = 1420207 AND `locale` = 'enUS';
INSERT INTO `hotfix_blob` (`TableHash`,`RecordId`,`locale`,`Blob`,`VerifiedBuild`) VALUES
(3776013982,1420207,'enUS',CONCAT('',CHAR(0),'Breaks a weapon or piece of armor of uncommon quality or better into Brilliant Glass. Socketed gems are returned and part of any Empowerment comes back as Stones of Empowerment. Enchantments are lost.',CHAR(0),'',CHAR(0)),0);

-- Scrap Gear on Jewelcrafting, learned by itself at Jewelcrafting 1 (as Disenchant on Enchanting)
DELETE FROM `skill_line_ability` WHERE `ID` = 990001;
INSERT INTO `skill_line_ability` (`AbilityVerb`,`AbilityAllVerb`,`ID`,`SkillLine`,`Spell`,`MinSkillLineRank`,`ClassMask`,`SupercedesSpell`,`AcquireMethod`,`TrivialSkillLineRankHigh`,`TrivialSkillLineRankLow`,`Flags`,`NumSkillUps`,`UniqueBit`,`TradeSkillCategoryID`,`SkillupSkillLineID`,`Field_5_5_4_67090_0141`,`Field_5_5_4_67090_0142`,`RaceMask1`,`RaceMask2`,`VerifiedBuild`) VALUES
('','',990001,2933,1420207,1,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0);

DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910006021 AND 910006029;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910006021,910006021,1187407512,1420207,1,0),
(910006022,910006022,3322146344,1420207,1,0),
(910006023,910006023,4030871717,1420207,1,0),
(910006024,910006024,3830102996,1420207,1,0),
(910006025,910006025,3764692828,1420207,1,0),
(910006026,910006026,1720692227,1420207,1,0),
(910006027,910006027,666345498,1420207,1,0),
(910006028,910006028,3776013982,1420207,1,0),
(910006029,910006029,4282664694,990001,1,0);
