-- Metro: stacking stat scrolls, ported from AzerothCore. FOR THE HOTFIXES DATABASE (forever_hotfixes).
-- The world row (spell_script_names) is sql/custom/world/2026_12_03_10_world_metro_stacking_scrolls.sql; the C++ that lets the
-- buff keep growing past 255 stacks is src/modules/mod-stacking-scrolls.
--
-- AzerothCore (item_template + Spell.dbc, checked 2026-12-03): every rank of each stat scroll casts one custom spell per stat,
-- 80899 Agility, 80900 Strength, 80901 Intellect, 80902 Spirit, 80903 Stamina. Each one is the rank 1 scroll spell with:
-- +1 to the stat per read (base points 1), up to 255 stacks, no time limit (duration index 21), not dispellable, description
-- "... Does not persist through death." Item use: charges -1, cooldown 1000 ms, no category. The Scroll of Protection
-- (AzerothCore's experience scroll, Knowledge 80904) is NOT ported: Scrolls of Protection are left as they are.
--
-- Here: the same five spell IDs (free in the client's SpellName.db2 and in every hotfix file), each a copy of ForeverCore's
-- own rank 1 scroll (client rows, same as hotfix file 2026_11_14_55: visual, icon, 30 yd range, interrupts, global cooldown)
-- with the AzerothCore changes above. Two changes for this client: SpellAuraOptions.CumulativeAura 255 (the stack limit), and
-- Attributes9 4096 (SPELL_ATTR8_AURA_POINTS_ON_CLIENT) so the buff tooltip shows the real total, also past 255.
-- Scrolls I-IV of the five stats (20 items) are pointed at the new spells by replacing their client ItemEffect rows.
--
-- IDs: spells 80899-80903; row IDs 994001-994005 in every spell table (free in the client files and every hotfix file);
-- hotfix_data 910010001-910010065. Safe to run again.

DELETE FROM `spell_name` WHERE `ID` IN (80899,80900,80901,80902,80903);
INSERT INTO `spell_name` (`ID`,`Name`,`VerifiedBuild`) VALUES
(80899,'Agility',0),
(80900,'Strength',0),
(80901,'Intellect',0),
(80902,'Spirit',0),
(80903,'Stamina',0);

-- copied from the rank 1 scroll's SpellMisc row; DurationIndex 30 (30 min) -> 21 (no limit), Attributes9 0 -> 4096
DELETE FROM `spell_misc` WHERE `ID` IN (994001,994002,994003,994004,994005);
INSERT INTO `spell_misc` (`ID`,`Attributes1`,`Attributes2`,`Attributes3`,`Attributes4`,`Attributes5`,`Attributes6`,`Attributes7`,`Attributes8`,`Attributes9`,`Attributes10`,`Attributes11`,`Attributes12`,`Attributes13`,`Attributes14`,`Attributes15`,`Attributes16`,`Attributes17`,`DifficultyID`,`CastingTimeIndex`,`DurationIndex`,`PvPDurationIndex`,`RangeIndex`,`SchoolMask`,`Speed`,`LaunchDelay`,`MinDuration`,`SpellIconFileDataID`,`ActiveIconFileDataID`,`ContentTuningID`,`ShowFutureSpellPlayerConditionID`,`SpellVisualScript`,`ActiveSpellVisualScript`,`SpellID`,`VerifiedBuild`) VALUES
(994001,65536,0,256,256,0,0,0,0,4096,0,0,0,0,0,0,8192,0,0,1,21,0,4,8,0.0,0.0,0,135879,0,0,0,0,0,80899,0),
(994002,65536,0,256,256,0,0,0,0,4096,0,0,0,0,0,0,8192,0,0,1,21,0,4,8,0.0,0.0,0,136101,0,0,0,0,0,80900,0),
(994003,65536,0,256,256,0,0,0,0,4096,0,0,0,0,0,0,8192,0,0,1,21,0,4,8,0.0,0.0,0,135932,0,0,0,0,0,80901,0),
(994004,65536,0,256,256,0,0,0,0,4096,0,0,0,0,0,0,8192,0,0,1,21,0,4,8,0.0,0.0,0,136126,0,0,0,0,0,80902,0),
(994005,65536,0,256,256,0,0,0,0,4096,0,0,0,0,0,0,8192,0,0,1,21,0,4,8,0.0,0.0,0,136112,0,0,0,0,0,80903,0);

-- apply aura (6), mod stat (29), +1 per stack, misc = stat (0 Strength, 1 Agility, 2 Stamina, 3 Intellect, 4 Spirit), target ally (21)
DELETE FROM `spell_effect` WHERE `ID` IN (994001,994002,994003,994004,994005);
INSERT INTO `spell_effect` (`ID`,`EffectAura`,`DifficultyID`,`EffectIndex`,`Effect`,`EffectAmplitude`,`EffectAttributes`,`EffectAuraPeriod`,`EffectBonusCoefficient`,`EffectChainAmplitude`,`EffectChainTargets`,`EffectItemType`,`EffectMechanic`,`EffectPointsPerResource`,`EffectPosFacing`,`EffectRealPointsPerLevel`,`EffectTriggerSpell`,`BonusCoefficientFromAP`,`PvpMultiplier`,`Coefficient`,`Variance`,`ResourceCoefficient`,`GroupSizeBasePointsCoefficient`,`EffectBasePoints`,`ScalingClass`,`TargetNodeGraph`,`EffectMiscValue1`,`EffectMiscValue2`,`EffectRadiusIndex1`,`EffectRadiusIndex2`,`EffectSpellClassMask1`,`EffectSpellClassMask2`,`EffectSpellClassMask3`,`EffectSpellClassMask4`,`ImplicitTarget1`,`ImplicitTarget2`,`SpellID`,`VerifiedBuild`) VALUES
(994001,29,0,0,6,0.0,0,0,0.0,1.0,0,0,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,1.0,0,0,1,0,0,0,0,0,0,0,21,0,80899,0),
(994002,29,0,0,6,0.0,0,0,0.0,1.0,0,0,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,1.0,0,0,0,0,0,0,0,0,0,0,21,0,80900,0),
(994003,29,0,0,6,0.0,0,0,0.0,1.0,0,0,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,1.0,0,0,3,0,0,0,0,0,0,0,21,0,80901,0),
(994004,29,0,0,6,0.0,0,0,0.0,1.0,0,0,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,1.0,0,0,4,0,0,0,0,0,0,0,21,0,80902,0),
(994005,29,0,0,6,0.0,0,0,0.0,1.0,0,0,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,1.0,0,0,2,0,0,0,0,0,0,0,21,0,80903,0);

-- 255 stacks (the most the client and the core can count; mod-stacking-scrolls keeps adding past it)
DELETE FROM `spell_aura_options` WHERE `ID` IN (994001,994002,994003,994004,994005);
INSERT INTO `spell_aura_options` (`ID`,`DifficultyID`,`CumulativeAura`,`ProcCategoryRecovery`,`ProcChance`,`ProcCharges`,`SpellProcsPerMinuteID`,`ProcTypeMask1`,`ProcTypeMask2`,`SpellID`,`VerifiedBuild`) VALUES
(994001,0,255,0,0,0,0,0,0,80899,0),
(994002,0,255,0,0,0,0,0,0,80900,0),
(994003,0,255,0,0,0,0,0,0,80901,0),
(994004,0,255,0,0,0,0,0,0,80902,0),
(994005,0,255,0,0,0,0,0,0,80903,0);

-- copied from the rank 1 scroll; DispelType 1 (magic) -> 0, as on AzerothCore
DELETE FROM `spell_categories` WHERE `ID` IN (994001,994002,994003,994004,994005);
INSERT INTO `spell_categories` (`ID`,`DifficultyID`,`Category`,`DefenseType`,`DiminishType`,`DispelType`,`Mechanic`,`PreventionType`,`StartRecoveryCategory`,`ChargeCategory`,`SpellID`,`VerifiedBuild`) VALUES
(994001,0,0,1,0,0,0,1,133,0,80899,0),
(994002,0,0,1,0,0,0,1,133,0,80900,0),
(994003,0,0,1,0,0,0,1,133,0,80901,0),
(994004,0,0,1,0,0,0,1,133,0,80902,0),
(994005,0,0,1,0,0,0,1,133,0,80903,0);

-- copied from the rank 1 scroll: global cooldown 1.5 sec
DELETE FROM `spell_cooldowns` WHERE `ID` IN (994001,994002,994003,994004,994005);
INSERT INTO `spell_cooldowns` (`ID`,`DifficultyID`,`CategoryRecoveryTime`,`RecoveryTime`,`StartRecoveryTime`,`AuraSpellID`,`SpellID`,`VerifiedBuild`) VALUES
(994001,0,0,0,1500,0,80899,0),
(994002,0,0,0,1500,0,80900,0),
(994003,0,0,0,1500,0,80901,0),
(994004,0,0,0,1500,0,80902,0),
(994005,0,0,0,1500,0,80903,0);

DELETE FROM `spell_interrupts` WHERE `ID` IN (994001,994002,994003,994004,994005);
INSERT INTO `spell_interrupts` (`ID`,`DifficultyID`,`InterruptFlags`,`AuraInterruptFlags1`,`AuraInterruptFlags2`,`ChannelInterruptFlags1`,`ChannelInterruptFlags2`,`SpellID`,`VerifiedBuild`) VALUES
(994001,0,15,0,0,0,0,80899,0),
(994002,0,15,0,0,0,0,80900,0),
(994003,0,15,0,0,0,0,80901,0),
(994004,0,15,0,0,0,0,80902,0),
(994005,0,15,0,0,0,0,80903,0);

DELETE FROM `spell_x_spell_visual` WHERE `ID` IN (994001,994002,994003,994004,994005);
INSERT INTO `spell_x_spell_visual` (`ID`,`DifficultyID`,`SpellVisualID`,`Probability`,`Flags`,`Priority`,`SpellIconFileID`,`ActiveIconFileID`,`ViewerUnitConditionID`,`ViewerPlayerConditionID`,`CasterUnitConditionID`,`CasterPlayerConditionID`,`SpellID`,`VerifiedBuild`) VALUES
(994001,0,78,1.0,0,1,0,0,0,0,0,0,80899,0),
(994002,0,217,1.0,0,1,0,0,0,0,0,0,80900,0),
(994003,0,158,1.0,0,1,0,0,0,0,0,0,80901,0),
(994004,0,335,1.0,0,1,0,0,0,0,0,0,80902,0),
(994005,0,216,1.0,0,1,0,0,0,0,0,0,80903,0);

-- Spell.db2 rows (the client ignores a hotfix-only spell without one): NameSubtext, NUL, Description, NUL, AuraDescription, NUL.
-- Texts are the AzerothCore ones.
DELETE FROM `hotfix_blob` WHERE `TableHash` = 3776013982 AND `RecordId` IN (80899,80900,80901,80902,80903) AND `locale` = 'enUS';
INSERT INTO `hotfix_blob` (`TableHash`,`RecordId`,`locale`,`Blob`,`VerifiedBuild`) VALUES
(3776013982,80899,'enUS',CONCAT('',CHAR(0),'Increases the target''s Agility by $s1. Does not persist through death.',CHAR(0),'Agility increased by $s1.',CHAR(0)),0),
(3776013982,80900,'enUS',CONCAT('',CHAR(0),'Increases the target''s Strength by $s1. Does not persist through death.',CHAR(0),'Strength increased by $s1.',CHAR(0)),0),
(3776013982,80901,'enUS',CONCAT('',CHAR(0),'Increases the target''s Intellect by $s1. Does not persist through death.',CHAR(0),'Intellect increased by $s1.',CHAR(0)),0),
(3776013982,80902,'enUS',CONCAT('',CHAR(0),'Increases the target''s Spirit by $s1. Does not persist through death.',CHAR(0),'Spirit increased by $s1.',CHAR(0)),0),
(3776013982,80903,'enUS',CONCAT('',CHAR(0),'Increases the target''s Stamina by $s1. Does not persist through death.',CHAR(0),'Stamina increased by $s1.',CHAR(0)),0);

-- the scrolls' use effects (client ItemEffect rows, same IDs) now cast the stacking spells; values as AzerothCore:
-- charges -1 (used up), cooldown 1000 ms, no category cooldown, no category
-- 97470: item 3012 Scroll of Agility
-- 97243: item 1477 Scroll of Agility II
-- 97972: item 4425 Scroll of Agility III
-- 99182: item 10309 Scroll of Agility IV
-- 97131: item 954 Scroll of Strength
-- 97398: item 2289 Scroll of Strength II
-- 97973: item 4426 Scroll of Strength III
-- 98965: item 10310 Scroll of Strength IV
-- 97133: item 955 Scroll of Intellect
-- 97399: item 2290 Scroll of Intellect II
-- 97673: item 4419 Scroll of Intellect III
-- 98964: item 10308 Scroll of Intellect IV
-- 97272: item 1181 Scroll of Spirit
-- 97283: item 1712 Scroll of Spirit II
-- 97889: item 4424 Scroll of Spirit III
-- 98306: item 10306 Scroll of Spirit IV
-- 97271: item 1180 Scroll of Stamina
-- 97282: item 1711 Scroll of Stamina II
-- 97566: item 4422 Scroll of Stamina III
-- 98307: item 10307 Scroll of Stamina IV
DELETE FROM `item_effect` WHERE `ID` IN (97470,97243,97972,99182,97131,97398,97973,98965,97133,97399,97673,98964,97272,97283,97889,98306,97271,97282,97566,98307);
INSERT INTO `item_effect` (`ID`,`LegacySlotIndex`,`TriggerType`,`Charges`,`CoolDownMSec`,`CategoryCoolDownMSec`,`SpellCategoryID`,`SpellID`,`ChrSpecializationID`,`PlayerConditionID`,`VerifiedBuild`) VALUES
(97470,0,0,-1,1000,-1,0,80899,0,0,0),
(97243,0,0,-1,1000,-1,0,80899,0,0,0),
(97972,0,0,-1,1000,-1,0,80899,0,0,0),
(99182,0,0,-1,1000,-1,0,80899,0,0,0),
(97131,0,0,-1,1000,-1,0,80900,0,0,0),
(97398,0,0,-1,1000,-1,0,80900,0,0,0),
(97973,0,0,-1,1000,-1,0,80900,0,0,0),
(98965,0,0,-1,1000,-1,0,80900,0,0,0),
(97133,0,0,-1,1000,-1,0,80901,0,0,0),
(97399,0,0,-1,1000,-1,0,80901,0,0,0),
(97673,0,0,-1,1000,-1,0,80901,0,0,0),
(98964,0,0,-1,1000,-1,0,80901,0,0,0),
(97272,0,0,-1,1000,-1,0,80902,0,0,0),
(97283,0,0,-1,1000,-1,0,80902,0,0,0),
(97889,0,0,-1,1000,-1,0,80902,0,0,0),
(98306,0,0,-1,1000,-1,0,80902,0,0,0),
(97271,0,0,-1,1000,-1,0,80903,0,0,0),
(97282,0,0,-1,1000,-1,0,80903,0,0,0),
(97566,0,0,-1,1000,-1,0,80903,0,0,0),
(98307,0,0,-1,1000,-1,0,80903,0,0,0);

-- hotfix_data: SpellName 1187407512, Spell 3776013982, SpellMisc 3322146344, SpellEffect 4030871717, SpellAuraOptions
-- 4096770149, SpellCategories 3689412649, SpellCooldowns 4193483863, SpellInterrupts 1720692227, SpellXSpellVisual 666345498,
-- ItemEffect 1073915313 (hashes from the client files)
DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910010001 AND 910010065;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910010001,910010001,1187407512,80899,1,0),
(910010002,910010002,3776013982,80899,1,0),
(910010003,910010003,1187407512,80900,1,0),
(910010004,910010004,3776013982,80900,1,0),
(910010005,910010005,1187407512,80901,1,0),
(910010006,910010006,3776013982,80901,1,0),
(910010007,910010007,1187407512,80902,1,0),
(910010008,910010008,3776013982,80902,1,0),
(910010009,910010009,1187407512,80903,1,0),
(910010010,910010010,3776013982,80903,1,0),
(910010011,910010011,3322146344,994001,1,0),
(910010012,910010012,3322146344,994002,1,0),
(910010013,910010013,3322146344,994003,1,0),
(910010014,910010014,3322146344,994004,1,0),
(910010015,910010015,3322146344,994005,1,0),
(910010016,910010016,4030871717,994001,1,0),
(910010017,910010017,4030871717,994002,1,0),
(910010018,910010018,4030871717,994003,1,0),
(910010019,910010019,4030871717,994004,1,0),
(910010020,910010020,4030871717,994005,1,0),
(910010021,910010021,4096770149,994001,1,0),
(910010022,910010022,4096770149,994002,1,0),
(910010023,910010023,4096770149,994003,1,0),
(910010024,910010024,4096770149,994004,1,0),
(910010025,910010025,4096770149,994005,1,0),
(910010026,910010026,3689412649,994001,1,0),
(910010027,910010027,3689412649,994002,1,0),
(910010028,910010028,3689412649,994003,1,0),
(910010029,910010029,3689412649,994004,1,0),
(910010030,910010030,3689412649,994005,1,0),
(910010031,910010031,4193483863,994001,1,0),
(910010032,910010032,4193483863,994002,1,0),
(910010033,910010033,4193483863,994003,1,0),
(910010034,910010034,4193483863,994004,1,0),
(910010035,910010035,4193483863,994005,1,0),
(910010036,910010036,1720692227,994001,1,0),
(910010037,910010037,1720692227,994002,1,0),
(910010038,910010038,1720692227,994003,1,0),
(910010039,910010039,1720692227,994004,1,0),
(910010040,910010040,1720692227,994005,1,0),
(910010041,910010041,666345498,994001,1,0),
(910010042,910010042,666345498,994002,1,0),
(910010043,910010043,666345498,994003,1,0),
(910010044,910010044,666345498,994004,1,0),
(910010045,910010045,666345498,994005,1,0),
(910010046,910010046,1073915313,97470,1,0),
(910010047,910010047,1073915313,97243,1,0),
(910010048,910010048,1073915313,97972,1,0),
(910010049,910010049,1073915313,99182,1,0),
(910010050,910010050,1073915313,97131,1,0),
(910010051,910010051,1073915313,97398,1,0),
(910010052,910010052,1073915313,97973,1,0),
(910010053,910010053,1073915313,98965,1,0),
(910010054,910010054,1073915313,97133,1,0),
(910010055,910010055,1073915313,97399,1,0),
(910010056,910010056,1073915313,97673,1,0),
(910010057,910010057,1073915313,98964,1,0),
(910010058,910010058,1073915313,97272,1,0),
(910010059,910010059,1073915313,97283,1,0),
(910010060,910010060,1073915313,97889,1,0),
(910010061,910010061,1073915313,98306,1,0),
(910010062,910010062,1073915313,97271,1,0),
(910010063,910010063,1073915313,97282,1,0),
(910010064,910010064,1073915313,97566,1,0),
(910010065,910010065,1073915313,98307,1,0);
