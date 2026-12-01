-- Metro: Jewelcrafting stat gems, tier 3 (Jewelcrafting 150-225). FOR THE HOTFIXES DATABASE (forever_hotfixes).
-- Same patterns as tiers 1 and 2 (2026_11_30_10/11, checked in game), same generator. Each cut: 1 raw gem + 1 Shard of Glass.
--   Citrine (3864)           Yellow Gems (2544), Type 4,  learned at 150, yellow/green/grey 175/190/205, item level 40
--   Jade (1529)              Green Gems (2545), Type 12,  learned at 165, 190/205/220, item level 40
--   Iridescent Pearl (5500)  Blue Gems (2546), Type 8,    learned at 180, 205/220/235, item level 40 (Classic has no pearl here)
--   990134  Bold Citrine              8927  +6 Strength
--   990135  Delicate Citrine          8928  +6 Agility
--   990136  Brilliant Citrine         8929  +6 Intellect
--   990137  Keen Citrine              8930  +0.5% Critical Strike Chance
--   990138  Rugged Jade               8931  +3 Strength and +3 Stamina
--   990139  Swift Jade                8932  +3 Agility and +3 Stamina
--   990140  Wise Jade                 8933  +3 Intellect and +3 Spirit
--   990141  Jade of Renewal           8934  0.5% of the damage you deal heals you
--   990142  Polished Iridescent Bead  8935  +0.5% Spell Hit Chance
-- Equip auras:
--   1420247 Keen Citrine: aura 290 MOD_CRIT_PCT 0.5 (melee, ranged and spell crit, like Keen Tigerseye).
--   1420248 Jade of Renewal: aura 4 DUMMY, misc value 990, amount 0.5. Does nothing by itself: mod-jewelcrafting GemEffects.cpp
--     heals the player for that percent of the damage they deal. NEEDS THE REBUILT WORLDSERVER.
--   1420249 Polished Iridescent Bead: aura 55 MOD_SPELL_HIT_CHANCE 0.5 (StatSystem.cpp sums it as a float).
-- IDs checked free: items 990134-990142, spells 1420247-1420258, enchantments 8927-8935, GemProperties 60026-60034,
-- SkillLineAbility 990027-990035. hotfix_data 910006461-910006586. Safe to run again.

-- equip auras used by the gem enchantments (passive, equip, infinite, self: copied from Keen Tigerseye 1420211)
DELETE FROM `spell_name` WHERE `ID` IN (1420247, 1420248, 1420249);
INSERT INTO `spell_name` (`ID`,`Name`,`VerifiedBuild`) VALUES
(1420247,'Keen Citrine',0),
(1420248,'Jade of Renewal',0),
(1420249,'Polished Iridescent Bead',0);

DELETE FROM `spell_misc` WHERE `ID` IN (1420247, 1420248, 1420249);
INSERT INTO `spell_misc` (`ID`,`Attributes1`,`Attributes2`,`Attributes3`,`Attributes4`,`Attributes5`,`Attributes6`,`Attributes7`,`Attributes8`,`Attributes9`,`Attributes10`,`Attributes11`,`Attributes12`,`Attributes13`,`Attributes14`,`Attributes15`,`Attributes16`,`Attributes17`,`DifficultyID`,`CastingTimeIndex`,`DurationIndex`,`PvPDurationIndex`,`RangeIndex`,`SchoolMask`,`Speed`,`LaunchDelay`,`MinDuration`,`SpellIconFileDataID`,`ActiveIconFileDataID`,`ContentTuningID`,`ShowFutureSpellPlayerConditionID`,`SpellVisualScript`,`ActiveSpellVisualScript`,`SpellID`,`VerifiedBuild`) VALUES
(1420247,159383872,32,540673,1048576,0,393224,4096,0,32,2048,4194304,67108864,0,2,16,8192,0,0,1,21,0,1,1,0.0,0.0,0,134117,0,0,0,0,0,1420247,0),
(1420248,159383872,32,540673,1048576,0,393224,4096,0,32,2048,4194304,67108864,0,2,16,8192,0,0,1,21,0,1,1,0.0,0.0,0,134134,0,0,0,0,0,1420248,0),
(1420249,159383872,32,540673,1048576,0,393224,4096,0,32,2048,4194304,67108864,0,2,16,8192,0,0,1,21,0,1,1,0.0,0.0,0,134121,0,0,0,0,0,1420249,0);

DELETE FROM `spell_effect` WHERE `ID` IN (1420247, 1420248, 1420249);
INSERT INTO `spell_effect` (`ID`,`EffectAura`,`DifficultyID`,`EffectIndex`,`Effect`,`EffectAmplitude`,`EffectAttributes`,`EffectAuraPeriod`,`EffectBonusCoefficient`,`EffectChainAmplitude`,`EffectChainTargets`,`EffectItemType`,`EffectMechanic`,`EffectPointsPerResource`,`EffectPosFacing`,`EffectRealPointsPerLevel`,`EffectTriggerSpell`,`BonusCoefficientFromAP`,`PvpMultiplier`,`Coefficient`,`Variance`,`ResourceCoefficient`,`GroupSizeBasePointsCoefficient`,`EffectBasePoints`,`ScalingClass`,`TargetNodeGraph`,`EffectMiscValue1`,`EffectMiscValue2`,`EffectRadiusIndex1`,`EffectRadiusIndex2`,`EffectSpellClassMask1`,`EffectSpellClassMask2`,`EffectSpellClassMask3`,`EffectSpellClassMask4`,`ImplicitTarget1`,`ImplicitTarget2`,`SpellID`,`VerifiedBuild`) VALUES
(1420247,290,0,0,6,0.0,0,0,0.0,1.0,0,0,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,0.5,0,0,0,0,0,0,0,0,0,0,1,0,1420247,0),
(1420248,4,0,0,6,0.0,0,0,0.0,1.0,0,0,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,0.5,0,0,990,0,0,0,0,0,0,0,1,0,1420248,0),
(1420249,55,0,0,6,0.0,0,0,0.0,1.0,0,0,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,0.5,0,0,0,0,0,0,0,0,0,0,1,0,1420249,0);

-- gem enchantments (Effect 5 = stat: 3 Agility, 4 Strength, 5 Intellect, 6 Spirit, 7 Stamina; Effect 3 = equip spell)
DELETE FROM `spell_item_enchantment` WHERE `ID` IN (8927, 8928, 8929, 8930, 8931, 8932, 8933, 8934, 8935);
INSERT INTO `spell_item_enchantment` (`ID`,`Name`,`HordeName`,`Duration`,`Charges`,`Effect1`,`Effect2`,`Effect3`,`EffectPointsMin1`,`EffectPointsMin2`,`EffectPointsMin3`,`EffectArg1`,`EffectArg2`,`EffectArg3`,`Flags`,`EffectScalingPoints1`,`EffectScalingPoints2`,`EffectScalingPoints3`,`ScalingClass`,`ScalingClassRestricted`,`ConditionID`,`RequiredSkillID`,`RequiredSkillRank`,`MinLevel`,`MaxLevel`,`IconFileDataID`,`MinItemLevel`,`MaxItemLevel`,`TransmogUseConditionID`,`TransmogCost`,`Field_12_1_5_69594_021`,`ItemVisual`,`ItemLevel`,`VerifiedBuild`) VALUES
(8927,'+6 Strength','',0,0,5,0,0,6,0,0,4,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(8928,'+6 Agility','',0,0,5,0,0,6,0,0,3,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(8929,'+6 Intellect','',0,0,5,0,0,6,0,0,5,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(8930,'+0.5% Critical Strike Chance','',0,0,3,0,0,0,0,0,1420247,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(8931,'+3 Strength and +3 Stamina','',0,0,5,5,0,3,3,0,4,7,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(8932,'+3 Agility and +3 Stamina','',0,0,5,5,0,3,3,0,3,7,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(8933,'+3 Intellect and +3 Spirit','',0,0,5,5,0,3,3,0,5,6,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(8934,'0.5% of the damage you deal heals you','',0,0,3,0,0,0,0,0,1420248,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(8935,'+0.5% Spell Hit Chance','',0,0,3,0,0,0,0,0,1420249,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0);

DELETE FROM `gem_properties` WHERE `ID` IN (60026, 60027, 60028, 60029, 60030, 60031, 60032, 60033, 60034);
INSERT INTO `gem_properties` (`ID`,`EnchantId`,`Type`,`VerifiedBuild`) VALUES
(60026,8927,4,0),
(60027,8928,4,0),
(60028,8929,4,0),
(60029,8930,4,0),
(60030,8931,12,0),
(60031,8932,12,0),
(60032,8933,12,0),
(60033,8934,12,0),
(60034,8935,8,0);

-- gem items (copied from Sturdy Malachite 990110: class 3 subclass 0, green, stacks to 200, sound group 24)
DELETE FROM `item` WHERE `ID` IN (990134, 990135, 990136, 990137, 990138, 990139, 990140, 990141, 990142);
INSERT INTO `item` (`ID`,`ClassID`,`SubclassID`,`Material`,`InventoryType`,`SheatheType`,`ItemPetFoodID`,`SoundOverrideSubclassID`,`IconFileDataID`,`ItemGroupSoundsID`,`ContentTuningID`,`ModifiedCraftingReagentItemID`,`Unknown1200`,`CraftingQualityID`,`ItemSquishEraID`,`RecraftReagentCountPercentage`,`OrderSource`,`VerifiedBuild`) VALUES
(990134,3,0,0,0,0,0,-1,134117,24,0,0,0,0,0,0.0,0,0),
(990135,3,0,0,0,0,0,-1,134117,24,0,0,0,0,0,0.0,0,0),
(990136,3,0,0,0,0,0,-1,134117,24,0,0,0,0,0,0.0,0,0),
(990137,3,0,0,0,0,0,-1,134117,24,0,0,0,0,0,0.0,0,0),
(990138,3,0,0,0,0,0,-1,134134,24,0,0,0,0,0,0.0,0,0),
(990139,3,0,0,0,0,0,-1,134134,24,0,0,0,0,0,0.0,0,0),
(990140,3,0,0,0,0,0,-1,134134,24,0,0,0,0,0,0.0,0,0),
(990141,3,0,0,0,0,0,-1,134134,24,0,0,0,0,0,0.0,0,0),
(990142,3,0,0,0,0,0,-1,134121,24,0,0,0,0,0,0.0,0,0);

DELETE FROM `item_sparse` WHERE `ID` IN (990134, 990135, 990136, 990137, 990138, 990139, 990140, 990141, 990142);
INSERT INTO `item_sparse` (`ID`,`Description`,`Display3`,`Display2`,`Display1`,`Display`,`ExpansionID`,`DmgVariance`,`LimitCategory`,`DurationInInventory`,`QualityModifier`,`BagFamily`,`StartQuestID`,`LanguageID`,`ItemRange`,`StatPercentageOfSocket1`,`StatPercentageOfSocket2`,`StatPercentageOfSocket3`,`StatPercentageOfSocket4`,`StatPercentageOfSocket5`,`StatPercentageOfSocket6`,`StatPercentageOfSocket7`,`StatPercentageOfSocket8`,`StatPercentageOfSocket9`,`StatPercentageOfSocket10`,`StatPercentEditor1`,`StatPercentEditor2`,`StatPercentEditor3`,`StatPercentEditor4`,`StatPercentEditor5`,`StatPercentEditor6`,`StatPercentEditor7`,`StatPercentEditor8`,`StatPercentEditor9`,`StatPercentEditor10`,`StatModifierBonusStat1`,`StatModifierBonusStat2`,`StatModifierBonusStat3`,`StatModifierBonusStat4`,`StatModifierBonusStat5`,`StatModifierBonusStat6`,`StatModifierBonusStat7`,`StatModifierBonusStat8`,`StatModifierBonusStat9`,`StatModifierBonusStat10`,`Stackable`,`MaxCount`,`MinReputation`,`RequiredAbility`,`AllowableRace1`,`AllowableRace2`,`SellPrice`,`BuyPrice`,`VendorStackCount`,`PriceVariance`,`PriceRandomValue`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`FactionRelated`,`ModifiedCraftingReagentItemID`,`ContentTuningID`,`PlayerLevelToItemLevelCurveID`,`ItemLevelOffsetCurveID`,`ItemLevelOffsetItemLevel`,`ItemSquishEraID`,`ItemNameDescriptionID`,`RequiredTransmogHoliday`,`RequiredHoliday`,`GemProperties`,`SocketMatchEnchantmentId`,`TotemCategoryID`,`InstanceBound`,`ZoneBound1`,`ZoneBound2`,`ItemSet`,`LockID`,`PageID`,`ItemDelay`,`MinFactionID`,`RequiredSkillRank`,`RequiredSkill`,`ItemLevel`,`AllowableClass`,`ArtifactID`,`SpellWeight`,`SpellWeightCategory`,`SocketType1`,`SocketType2`,`SocketType3`,`SheatheType`,`Material`,`PageMaterialID`,`Bonding`,`DamageDamageType`,`ContainerSlots`,`RequiredPVPMedal`,`RequiredPVPRank`,`RequiredLevel`,`InventoryType`,`OverallQualityID`,`AmmunitionType`,`VerifiedBuild`) VALUES
(990134,'','','','','Bold Citrine',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,200,0,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60026,0,0,0,0,0,0,0,0,0,0,0,0,40,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0),
(990135,'','','','','Delicate Citrine',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,200,0,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60027,0,0,0,0,0,0,0,0,0,0,0,0,40,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0),
(990136,'','','','','Brilliant Citrine',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,200,0,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60028,0,0,0,0,0,0,0,0,0,0,0,0,40,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0),
(990137,'','','','','Keen Citrine',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,200,0,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60029,0,0,0,0,0,0,0,0,0,0,0,0,40,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0),
(990138,'','','','','Rugged Jade',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,200,0,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60030,0,0,0,0,0,0,0,0,0,0,0,0,40,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0),
(990139,'','','','','Swift Jade',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,200,0,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60031,0,0,0,0,0,0,0,0,0,0,0,0,40,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0),
(990140,'','','','','Wise Jade',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,200,0,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60032,0,0,0,0,0,0,0,0,0,0,0,0,40,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0),
(990141,'','','','','Jade of Renewal',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,200,0,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60033,0,0,0,0,0,0,0,0,0,0,0,0,40,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0),
(990142,'','','','','Polished Iridescent Bead',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,200,0,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60034,0,0,0,0,0,0,0,0,0,0,0,0,40,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0);

DELETE FROM `item_search_name` WHERE `ID` IN (990134, 990135, 990136, 990137, 990138, 990139, 990140, 990141, 990142);
INSERT INTO `item_search_name` (`ID`,`Display`,`OverallQualityID`,`ExpansionID`,`MinFactionID`,`MinReputation`,`AllowableClass`,`RequiredLevel`,`RequiredSkill`,`RequiredSkillRank`,`RequiredAbility`,`ItemLevel`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`AllowableRace1`,`AllowableRace2`,`VerifiedBuild`) VALUES
(990134,'Bold Citrine',2,0,0,0,-1,0,0,0,0,40,0,0,0,0,0,-1,-1,0),
(990135,'Delicate Citrine',2,0,0,0,-1,0,0,0,0,40,0,0,0,0,0,-1,-1,0),
(990136,'Brilliant Citrine',2,0,0,0,-1,0,0,0,0,40,0,0,0,0,0,-1,-1,0),
(990137,'Keen Citrine',2,0,0,0,-1,0,0,0,0,40,0,0,0,0,0,-1,-1,0),
(990138,'Rugged Jade',2,0,0,0,-1,0,0,0,0,40,0,0,0,0,0,-1,-1,0),
(990139,'Swift Jade',2,0,0,0,-1,0,0,0,0,40,0,0,0,0,0,-1,-1,0),
(990140,'Wise Jade',2,0,0,0,-1,0,0,0,0,40,0,0,0,0,0,-1,-1,0),
(990141,'Jade of Renewal',2,0,0,0,-1,0,0,0,0,40,0,0,0,0,0,-1,-1,0),
(990142,'Polished Iridescent Bead',2,0,0,0,-1,0,0,0,0,40,0,0,0,0,0,-1,-1,0);

-- recipes (copied from Sturdy Malachite 1420209): 1 raw gem + 1 Shard of Glass (990108)
DELETE FROM `spell_name` WHERE `ID` IN (1420250, 1420251, 1420252, 1420253, 1420254, 1420255, 1420256, 1420257, 1420258);
INSERT INTO `spell_name` (`ID`,`Name`,`VerifiedBuild`) VALUES
(1420250,'Bold Citrine',0),
(1420251,'Delicate Citrine',0),
(1420252,'Brilliant Citrine',0),
(1420253,'Keen Citrine',0),
(1420254,'Rugged Jade',0),
(1420255,'Swift Jade',0),
(1420256,'Wise Jade',0),
(1420257,'Jade of Renewal',0),
(1420258,'Polished Iridescent Bead',0);

DELETE FROM `spell_misc` WHERE `ID` IN (1420250, 1420251, 1420252, 1420253, 1420254, 1420255, 1420256, 1420257, 1420258);
INSERT INTO `spell_misc` (`ID`,`Attributes1`,`Attributes2`,`Attributes3`,`Attributes4`,`Attributes5`,`Attributes6`,`Attributes7`,`Attributes8`,`Attributes9`,`Attributes10`,`Attributes11`,`Attributes12`,`Attributes13`,`Attributes14`,`Attributes15`,`Attributes16`,`Attributes17`,`DifficultyID`,`CastingTimeIndex`,`DurationIndex`,`PvPDurationIndex`,`RangeIndex`,`SchoolMask`,`Speed`,`LaunchDelay`,`MinDuration`,`SpellIconFileDataID`,`ActiveIconFileDataID`,`ContentTuningID`,`ShowFutureSpellPlayerConditionID`,`SpellVisualScript`,`ActiveSpellVisualScript`,`SpellID`,`VerifiedBuild`) VALUES
(1420250,65584,0,0,0,0,0,0,0,0,0,0,0,0,32,0,8192,0,0,14,0,0,1,1,0.0,0.0,0,134117,0,0,0,0,0,1420250,0),
(1420251,65584,0,0,0,0,0,0,0,0,0,0,0,0,32,0,8192,0,0,14,0,0,1,1,0.0,0.0,0,134117,0,0,0,0,0,1420251,0),
(1420252,65584,0,0,0,0,0,0,0,0,0,0,0,0,32,0,8192,0,0,14,0,0,1,1,0.0,0.0,0,134117,0,0,0,0,0,1420252,0),
(1420253,65584,0,0,0,0,0,0,0,0,0,0,0,0,32,0,8192,0,0,14,0,0,1,1,0.0,0.0,0,134117,0,0,0,0,0,1420253,0),
(1420254,65584,0,0,0,0,0,0,0,0,0,0,0,0,32,0,8192,0,0,14,0,0,1,1,0.0,0.0,0,134134,0,0,0,0,0,1420254,0),
(1420255,65584,0,0,0,0,0,0,0,0,0,0,0,0,32,0,8192,0,0,14,0,0,1,1,0.0,0.0,0,134134,0,0,0,0,0,1420255,0),
(1420256,65584,0,0,0,0,0,0,0,0,0,0,0,0,32,0,8192,0,0,14,0,0,1,1,0.0,0.0,0,134134,0,0,0,0,0,1420256,0),
(1420257,65584,0,0,0,0,0,0,0,0,0,0,0,0,32,0,8192,0,0,14,0,0,1,1,0.0,0.0,0,134134,0,0,0,0,0,1420257,0),
(1420258,65584,0,0,0,0,0,0,0,0,0,0,0,0,32,0,8192,0,0,14,0,0,1,1,0.0,0.0,0,134121,0,0,0,0,0,1420258,0);

DELETE FROM `spell_effect` WHERE `ID` IN (1420250, 1420251, 1420252, 1420253, 1420254, 1420255, 1420256, 1420257, 1420258);
INSERT INTO `spell_effect` (`ID`,`EffectAura`,`DifficultyID`,`EffectIndex`,`Effect`,`EffectAmplitude`,`EffectAttributes`,`EffectAuraPeriod`,`EffectBonusCoefficient`,`EffectChainAmplitude`,`EffectChainTargets`,`EffectItemType`,`EffectMechanic`,`EffectPointsPerResource`,`EffectPosFacing`,`EffectRealPointsPerLevel`,`EffectTriggerSpell`,`BonusCoefficientFromAP`,`PvpMultiplier`,`Coefficient`,`Variance`,`ResourceCoefficient`,`GroupSizeBasePointsCoefficient`,`EffectBasePoints`,`ScalingClass`,`TargetNodeGraph`,`EffectMiscValue1`,`EffectMiscValue2`,`EffectRadiusIndex1`,`EffectRadiusIndex2`,`EffectSpellClassMask1`,`EffectSpellClassMask2`,`EffectSpellClassMask3`,`EffectSpellClassMask4`,`ImplicitTarget1`,`ImplicitTarget2`,`SpellID`,`VerifiedBuild`) VALUES
(1420250,0,0,0,24,0.0,0,0,0.0,1.0,0,990134,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,1.0,0,0,0,0,0,0,0,0,0,0,1,0,1420250,0),
(1420251,0,0,0,24,0.0,0,0,0.0,1.0,0,990135,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,1.0,0,0,0,0,0,0,0,0,0,0,1,0,1420251,0),
(1420252,0,0,0,24,0.0,0,0,0.0,1.0,0,990136,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,1.0,0,0,0,0,0,0,0,0,0,0,1,0,1420252,0),
(1420253,0,0,0,24,0.0,0,0,0.0,1.0,0,990137,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,1.0,0,0,0,0,0,0,0,0,0,0,1,0,1420253,0),
(1420254,0,0,0,24,0.0,0,0,0.0,1.0,0,990138,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,1.0,0,0,0,0,0,0,0,0,0,0,1,0,1420254,0),
(1420255,0,0,0,24,0.0,0,0,0.0,1.0,0,990139,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,1.0,0,0,0,0,0,0,0,0,0,0,1,0,1420255,0),
(1420256,0,0,0,24,0.0,0,0,0.0,1.0,0,990140,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,1.0,0,0,0,0,0,0,0,0,0,0,1,0,1420256,0),
(1420257,0,0,0,24,0.0,0,0,0.0,1.0,0,990141,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,1.0,0,0,0,0,0,0,0,0,0,0,1,0,1420257,0),
(1420258,0,0,0,24,0.0,0,0,0.0,1.0,0,990142,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,1.0,0,0,0,0,0,0,0,0,0,0,1,0,1420258,0);

DELETE FROM `spell_reagents` WHERE `ID` IN (1420250, 1420251, 1420252, 1420253, 1420254, 1420255, 1420256, 1420257, 1420258);
INSERT INTO `spell_reagents` (`ID`,`SpellID`,`Reagent1`,`Reagent2`,`Reagent3`,`Reagent4`,`Reagent5`,`Reagent6`,`Reagent7`,`Reagent8`,`ReagentCount1`,`ReagentCount2`,`ReagentCount3`,`ReagentCount4`,`ReagentCount5`,`ReagentCount6`,`ReagentCount7`,`ReagentCount8`,`ReagentRecraftCount1`,`ReagentRecraftCount2`,`ReagentRecraftCount3`,`ReagentRecraftCount4`,`ReagentRecraftCount5`,`ReagentRecraftCount6`,`ReagentRecraftCount7`,`ReagentRecraftCount8`,`ReagentSource1`,`ReagentSource2`,`ReagentSource3`,`ReagentSource4`,`ReagentSource5`,`ReagentSource6`,`ReagentSource7`,`ReagentSource8`,`VerifiedBuild`) VALUES
(1420250,1420250,3864,990108,0,0,0,0,0,0,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(1420251,1420251,3864,990108,0,0,0,0,0,0,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(1420252,1420252,3864,990108,0,0,0,0,0,0,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(1420253,1420253,3864,990108,0,0,0,0,0,0,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(1420254,1420254,1529,990108,0,0,0,0,0,0,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(1420255,1420255,1529,990108,0,0,0,0,0,0,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(1420256,1420256,1529,990108,0,0,0,0,0,0,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(1420257,1420257,1529,990108,0,0,0,0,0,0,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(1420258,1420258,5500,990108,0,0,0,0,0,0,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0);

DELETE FROM `spell_interrupts` WHERE `ID` IN (1420250, 1420251, 1420252, 1420253, 1420254, 1420255, 1420256, 1420257, 1420258);
INSERT INTO `spell_interrupts` (`ID`,`DifficultyID`,`InterruptFlags`,`AuraInterruptFlags1`,`AuraInterruptFlags2`,`ChannelInterruptFlags1`,`ChannelInterruptFlags2`,`SpellID`,`VerifiedBuild`) VALUES
(1420250,0,15,0,0,0,0,1420250,0),
(1420251,0,15,0,0,0,0,1420251,0),
(1420252,0,15,0,0,0,0,1420252,0),
(1420253,0,15,0,0,0,0,1420253,0),
(1420254,0,15,0,0,0,0,1420254,0),
(1420255,0,15,0,0,0,0,1420255,0),
(1420256,0,15,0,0,0,0,1420256,0),
(1420257,0,15,0,0,0,0,1420257,0),
(1420258,0,15,0,0,0,0,1420258,0);

DELETE FROM `spell_x_spell_visual` WHERE `ID` IN (1420250, 1420251, 1420252, 1420253, 1420254, 1420255, 1420256, 1420257, 1420258);
INSERT INTO `spell_x_spell_visual` (`ID`,`DifficultyID`,`SpellVisualID`,`Probability`,`Flags`,`Priority`,`SpellIconFileID`,`ActiveIconFileID`,`ViewerUnitConditionID`,`ViewerPlayerConditionID`,`CasterUnitConditionID`,`CasterPlayerConditionID`,`SpellID`,`VerifiedBuild`) VALUES
(1420250,0,390,1.0,0,1,0,0,0,0,0,0,1420250,0),
(1420251,0,390,1.0,0,1,0,0,0,0,0,0,1420251,0),
(1420252,0,390,1.0,0,1,0,0,0,0,0,0,1420252,0),
(1420253,0,390,1.0,0,1,0,0,0,0,0,0,1420253,0),
(1420254,0,390,1.0,0,1,0,0,0,0,0,0,1420254,0),
(1420255,0,390,1.0,0,1,0,0,0,0,0,0,1420255,0),
(1420256,0,390,1.0,0,1,0,0,0,0,0,0,1420256,0),
(1420257,0,390,1.0,0,1,0,0,0,0,0,0,1420257,0),
(1420258,0,390,1.0,0,1,0,0,0,0,0,0,1420258,0);

-- Spell.db2 rows for the recipes (the client ignores a hotfix-only spell without one): NameSubtext, NUL, Description, NUL, AuraDescription, NUL
DELETE FROM `hotfix_blob` WHERE `TableHash` = 3776013982 AND `RecordId` IN (1420250, 1420251, 1420252, 1420253, 1420254, 1420255, 1420256, 1420257, 1420258) AND `locale` = 'enUS';
INSERT INTO `hotfix_blob` (`TableHash`,`RecordId`,`locale`,`Blob`,`VerifiedBuild`) VALUES
(3776013982,1420250,'enUS',CONCAT('',CHAR(0),'',CHAR(0),'',CHAR(0)),0),
(3776013982,1420251,'enUS',CONCAT('',CHAR(0),'',CHAR(0),'',CHAR(0)),0),
(3776013982,1420252,'enUS',CONCAT('',CHAR(0),'',CHAR(0),'',CHAR(0)),0),
(3776013982,1420253,'enUS',CONCAT('',CHAR(0),'',CHAR(0),'',CHAR(0)),0),
(3776013982,1420254,'enUS',CONCAT('',CHAR(0),'',CHAR(0),'',CHAR(0)),0),
(3776013982,1420255,'enUS',CONCAT('',CHAR(0),'',CHAR(0),'',CHAR(0)),0),
(3776013982,1420256,'enUS',CONCAT('',CHAR(0),'',CHAR(0),'',CHAR(0)),0),
(3776013982,1420257,'enUS',CONCAT('',CHAR(0),'',CHAR(0),'',CHAR(0)),0),
(3776013982,1420258,'enUS',CONCAT('',CHAR(0),'',CHAR(0),'',CHAR(0)),0);

-- recipes on Jewelcrafting 2933, learned from the trainer, skill-ups through 2934
DELETE FROM `skill_line_ability` WHERE `ID` IN (990027, 990028, 990029, 990030, 990031, 990032, 990033, 990034, 990035);
INSERT INTO `skill_line_ability` (`AbilityVerb`,`AbilityAllVerb`,`ID`,`SkillLine`,`Spell`,`MinSkillLineRank`,`ClassMask`,`SupercedesSpell`,`AcquireMethod`,`TrivialSkillLineRankHigh`,`TrivialSkillLineRankLow`,`Flags`,`NumSkillUps`,`UniqueBit`,`TradeSkillCategoryID`,`SkillupSkillLineID`,`Field_5_5_4_67090_0141`,`Field_5_5_4_67090_0142`,`RaceMask1`,`RaceMask2`,`VerifiedBuild`) VALUES
('','',990027,2933,1420250,150,0,0,0,205,175,0,1,0,2544,2934,0,0,0,0,0),
('','',990028,2933,1420251,150,0,0,0,205,175,0,1,0,2544,2934,0,0,0,0,0),
('','',990029,2933,1420252,150,0,0,0,205,175,0,1,0,2544,2934,0,0,0,0,0),
('','',990030,2933,1420253,150,0,0,0,205,175,0,1,0,2544,2934,0,0,0,0,0),
('','',990031,2933,1420254,165,0,0,0,220,190,0,1,0,2545,2934,0,0,0,0,0),
('','',990032,2933,1420255,165,0,0,0,220,190,0,1,0,2545,2934,0,0,0,0,0),
('','',990033,2933,1420256,165,0,0,0,220,190,0,1,0,2545,2934,0,0,0,0,0),
('','',990034,2933,1420257,165,0,0,0,220,190,0,1,0,2545,2934,0,0,0,0,0),
('','',990035,2933,1420258,180,0,0,0,235,205,0,1,0,2546,2934,0,0,0,0,0);

DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910006461 AND 910006586;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910006461,910006461,1187407512,1420247,1,0),
(910006462,910006462,3322146344,1420247,1,0),
(910006463,910006463,4030871717,1420247,1,0),
(910006464,910006464,1187407512,1420248,1,0),
(910006465,910006465,3322146344,1420248,1,0),
(910006466,910006466,4030871717,1420248,1,0),
(910006467,910006467,1187407512,1420249,1,0),
(910006468,910006468,3322146344,1420249,1,0),
(910006469,910006469,4030871717,1420249,1,0),
(910006470,910006470,3764045193,8927,1,0),
(910006471,910006471,2617305709,60026,1,0),
(910006472,910006472,1344507586,990134,1,0),
(910006473,910006473,2442913102,990134,1,0),
(910006474,910006474,428746933,990134,1,0),
(910006475,910006475,1187407512,1420250,1,0),
(910006476,910006476,3322146344,1420250,1,0),
(910006477,910006477,4030871717,1420250,1,0),
(910006478,910006478,2875640223,1420250,1,0),
(910006479,910006479,1720692227,1420250,1,0),
(910006480,910006480,666345498,1420250,1,0),
(910006481,910006481,3776013982,1420250,1,0),
(910006482,910006482,4282664694,990027,1,0),
(910006483,910006483,3764045193,8928,1,0),
(910006484,910006484,2617305709,60027,1,0),
(910006485,910006485,1344507586,990135,1,0),
(910006486,910006486,2442913102,990135,1,0),
(910006487,910006487,428746933,990135,1,0),
(910006488,910006488,1187407512,1420251,1,0),
(910006489,910006489,3322146344,1420251,1,0),
(910006490,910006490,4030871717,1420251,1,0),
(910006491,910006491,2875640223,1420251,1,0),
(910006492,910006492,1720692227,1420251,1,0),
(910006493,910006493,666345498,1420251,1,0),
(910006494,910006494,3776013982,1420251,1,0),
(910006495,910006495,4282664694,990028,1,0),
(910006496,910006496,3764045193,8929,1,0),
(910006497,910006497,2617305709,60028,1,0),
(910006498,910006498,1344507586,990136,1,0),
(910006499,910006499,2442913102,990136,1,0),
(910006500,910006500,428746933,990136,1,0),
(910006501,910006501,1187407512,1420252,1,0),
(910006502,910006502,3322146344,1420252,1,0),
(910006503,910006503,4030871717,1420252,1,0),
(910006504,910006504,2875640223,1420252,1,0),
(910006505,910006505,1720692227,1420252,1,0),
(910006506,910006506,666345498,1420252,1,0),
(910006507,910006507,3776013982,1420252,1,0),
(910006508,910006508,4282664694,990029,1,0),
(910006509,910006509,3764045193,8930,1,0),
(910006510,910006510,2617305709,60029,1,0),
(910006511,910006511,1344507586,990137,1,0),
(910006512,910006512,2442913102,990137,1,0),
(910006513,910006513,428746933,990137,1,0),
(910006514,910006514,1187407512,1420253,1,0),
(910006515,910006515,3322146344,1420253,1,0),
(910006516,910006516,4030871717,1420253,1,0),
(910006517,910006517,2875640223,1420253,1,0),
(910006518,910006518,1720692227,1420253,1,0),
(910006519,910006519,666345498,1420253,1,0),
(910006520,910006520,3776013982,1420253,1,0),
(910006521,910006521,4282664694,990030,1,0),
(910006522,910006522,3764045193,8931,1,0),
(910006523,910006523,2617305709,60030,1,0),
(910006524,910006524,1344507586,990138,1,0),
(910006525,910006525,2442913102,990138,1,0),
(910006526,910006526,428746933,990138,1,0),
(910006527,910006527,1187407512,1420254,1,0),
(910006528,910006528,3322146344,1420254,1,0),
(910006529,910006529,4030871717,1420254,1,0),
(910006530,910006530,2875640223,1420254,1,0),
(910006531,910006531,1720692227,1420254,1,0),
(910006532,910006532,666345498,1420254,1,0),
(910006533,910006533,3776013982,1420254,1,0),
(910006534,910006534,4282664694,990031,1,0),
(910006535,910006535,3764045193,8932,1,0),
(910006536,910006536,2617305709,60031,1,0),
(910006537,910006537,1344507586,990139,1,0),
(910006538,910006538,2442913102,990139,1,0),
(910006539,910006539,428746933,990139,1,0),
(910006540,910006540,1187407512,1420255,1,0),
(910006541,910006541,3322146344,1420255,1,0),
(910006542,910006542,4030871717,1420255,1,0),
(910006543,910006543,2875640223,1420255,1,0),
(910006544,910006544,1720692227,1420255,1,0),
(910006545,910006545,666345498,1420255,1,0),
(910006546,910006546,3776013982,1420255,1,0),
(910006547,910006547,4282664694,990032,1,0),
(910006548,910006548,3764045193,8933,1,0),
(910006549,910006549,2617305709,60032,1,0),
(910006550,910006550,1344507586,990140,1,0),
(910006551,910006551,2442913102,990140,1,0),
(910006552,910006552,428746933,990140,1,0),
(910006553,910006553,1187407512,1420256,1,0),
(910006554,910006554,3322146344,1420256,1,0),
(910006555,910006555,4030871717,1420256,1,0),
(910006556,910006556,2875640223,1420256,1,0),
(910006557,910006557,1720692227,1420256,1,0),
(910006558,910006558,666345498,1420256,1,0),
(910006559,910006559,3776013982,1420256,1,0),
(910006560,910006560,4282664694,990033,1,0),
(910006561,910006561,3764045193,8934,1,0),
(910006562,910006562,2617305709,60033,1,0),
(910006563,910006563,1344507586,990141,1,0),
(910006564,910006564,2442913102,990141,1,0),
(910006565,910006565,428746933,990141,1,0),
(910006566,910006566,1187407512,1420257,1,0),
(910006567,910006567,3322146344,1420257,1,0),
(910006568,910006568,4030871717,1420257,1,0),
(910006569,910006569,2875640223,1420257,1,0),
(910006570,910006570,1720692227,1420257,1,0),
(910006571,910006571,666345498,1420257,1,0),
(910006572,910006572,3776013982,1420257,1,0),
(910006573,910006573,4282664694,990034,1,0),
(910006574,910006574,3764045193,8935,1,0),
(910006575,910006575,2617305709,60034,1,0),
(910006576,910006576,1344507586,990142,1,0),
(910006577,910006577,2442913102,990142,1,0),
(910006578,910006578,428746933,990142,1,0),
(910006579,910006579,1187407512,1420258,1,0),
(910006580,910006580,3322146344,1420258,1,0),
(910006581,910006581,4030871717,1420258,1,0),
(910006582,910006582,2875640223,1420258,1,0),
(910006583,910006583,1720692227,1420258,1,0),
(910006584,910006584,666345498,1420258,1,0),
(910006585,910006585,3776013982,1420258,1,0),
(910006586,910006586,4282664694,990035,1,0);
