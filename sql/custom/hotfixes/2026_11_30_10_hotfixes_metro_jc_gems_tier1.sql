-- Metro: Jewelcrafting stat gems, tier 1 (Jewelcrafting 1-75). FOR THE HOTFIXES DATABASE (forever_hotfixes).
-- Follows 2026_11_30_09 (Sturdy Malachite, Keen Tigerseye, tested in game). Each cut: 1 raw gem + 1 Shard of Glass (990108).
-- Headings follow the raw gem's colour: Tigerseye Yellow Gems (2544), Shadowgem Purple Gems (2547), pearls Blue Gems (2546),
-- Malachite moves to Green Gems (2545). GemProperties Type by the same colour (yellow 4, purple 10, blue 8).
--   Item    Gem                  Enchant  Stats                                          Learned at  Yellow/green/grey
--   990112  Bold Tigerseye       8905     +2 Strength                                    30          55 / 70 / 85
--   990113  Delicate Tigerseye   8906     +2 Agility                                     30          55 / 70 / 85
--   990114  Brilliant Tigerseye  8907     +2 Intellect                                   30          55 / 70 / 85
--   990115  Veiled Shadowgem     8908     +1 Agility, +0.15% dodge (aura 49, 1420212)    40          65 / 80 / 95
--   990116  Mystic Shadowgem     8909     +1 Intellect, +0.5 mana per 5 sec (aura 85     40          65 / 80 / 95
--                                         mana, 1420213)
--   990117  Lustrous Bead        8910     +2 spell damage (aura 13, schools 126:         50          75 / 90 / 105
--                                         damage only, no healing; 1420214)
--   990118  Glinting Bead        8911     +0.25% spell crit (aura 57, 1420215)           50          75 / 90 / 105
-- Decimal amounts: the core keeps aura amounts as doubles and sums dodge, crit and mana regen auras as floats
-- (StatSystem.cpp UpdateDodgePercentage, UpdateSpellCritChance, UpdatePowerRegen), as Keen Tigerseye's +0.25% crit showed in game.
-- Item levels: Tigerseye 20, Shadowgem and pearl 25. Icons: the raw gems' own (Tigerseye 134118, Shadowgem 134074,
-- Small Lustrous Pearl 134122). IDs checked free: items 990112-990118, spells 1420212-1420222, enchantments 8905-8911,
-- GemProperties 60004-60010, SkillLineAbility 990005-990011. hotfix_data 910006121-910006224. Safe to run again.

-- equip auras used by the gem enchantments (passive, equip, infinite, self: copied from Keen Tigerseye 1420211)
DELETE FROM `spell_name` WHERE `ID` IN (1420212, 1420213, 1420214, 1420215);
INSERT INTO `spell_name` (`ID`,`Name`,`VerifiedBuild`) VALUES
(1420212,'Veiled Shadowgem',0),
(1420213,'Mystic Shadowgem',0),
(1420214,'Lustrous Bead',0),
(1420215,'Glinting Bead',0);

DELETE FROM `spell_misc` WHERE `ID` IN (1420212, 1420213, 1420214, 1420215);
INSERT INTO `spell_misc` (`ID`,`Attributes1`,`Attributes2`,`Attributes3`,`Attributes4`,`Attributes5`,`Attributes6`,`Attributes7`,`Attributes8`,`Attributes9`,`Attributes10`,`Attributes11`,`Attributes12`,`Attributes13`,`Attributes14`,`Attributes15`,`Attributes16`,`Attributes17`,`DifficultyID`,`CastingTimeIndex`,`DurationIndex`,`PvPDurationIndex`,`RangeIndex`,`SchoolMask`,`Speed`,`LaunchDelay`,`MinDuration`,`SpellIconFileDataID`,`ActiveIconFileDataID`,`ContentTuningID`,`ShowFutureSpellPlayerConditionID`,`SpellVisualScript`,`ActiveSpellVisualScript`,`SpellID`,`VerifiedBuild`) VALUES
(1420212,159383872,32,540673,1048576,0,393224,4096,0,32,2048,4194304,67108864,0,2,16,8192,0,0,1,21,0,1,1,0.0,0.0,0,134074,0,0,0,0,0,1420212,0),
(1420213,159383872,32,540673,1048576,0,393224,4096,0,32,2048,4194304,67108864,0,2,16,8192,0,0,1,21,0,1,1,0.0,0.0,0,134074,0,0,0,0,0,1420213,0),
(1420214,159383872,32,540673,1048576,0,393224,4096,0,32,2048,4194304,67108864,0,2,16,8192,0,0,1,21,0,1,1,0.0,0.0,0,134122,0,0,0,0,0,1420214,0),
(1420215,159383872,32,540673,1048576,0,393224,4096,0,32,2048,4194304,67108864,0,2,16,8192,0,0,1,21,0,1,1,0.0,0.0,0,134122,0,0,0,0,0,1420215,0);

DELETE FROM `spell_effect` WHERE `ID` IN (1420212, 1420213, 1420214, 1420215);
INSERT INTO `spell_effect` (`ID`,`EffectAura`,`DifficultyID`,`EffectIndex`,`Effect`,`EffectAmplitude`,`EffectAttributes`,`EffectAuraPeriod`,`EffectBonusCoefficient`,`EffectChainAmplitude`,`EffectChainTargets`,`EffectItemType`,`EffectMechanic`,`EffectPointsPerResource`,`EffectPosFacing`,`EffectRealPointsPerLevel`,`EffectTriggerSpell`,`BonusCoefficientFromAP`,`PvpMultiplier`,`Coefficient`,`Variance`,`ResourceCoefficient`,`GroupSizeBasePointsCoefficient`,`EffectBasePoints`,`ScalingClass`,`TargetNodeGraph`,`EffectMiscValue1`,`EffectMiscValue2`,`EffectRadiusIndex1`,`EffectRadiusIndex2`,`EffectSpellClassMask1`,`EffectSpellClassMask2`,`EffectSpellClassMask3`,`EffectSpellClassMask4`,`ImplicitTarget1`,`ImplicitTarget2`,`SpellID`,`VerifiedBuild`) VALUES
(1420212,49,0,0,6,0.0,0,0,0.0,1.0,0,0,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,0.15,0,0,0,0,0,0,0,0,0,0,1,0,1420212,0),
(1420213,85,0,0,6,0.0,0,0,0.0,1.0,0,0,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,0.5,0,0,0,0,0,0,0,0,0,0,1,0,1420213,0),
(1420214,13,0,0,6,0.0,0,0,0.0,1.0,0,0,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,2.0,0,0,126,0,0,0,0,0,0,0,1,0,1420214,0),
(1420215,57,0,0,6,0.0,0,0,0.0,1.0,0,0,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,0.25,0,0,0,0,0,0,0,0,0,0,1,0,1420215,0);

-- gem enchantments (Effect 5 = stat: 3 Agility, 4 Strength, 5 Intellect, 6 Spirit, 7 Stamina; Effect 3 = equip spell)
DELETE FROM `spell_item_enchantment` WHERE `ID` IN (8905, 8906, 8907, 8908, 8909, 8910, 8911);
INSERT INTO `spell_item_enchantment` (`ID`,`Name`,`HordeName`,`Duration`,`Charges`,`Effect1`,`Effect2`,`Effect3`,`EffectPointsMin1`,`EffectPointsMin2`,`EffectPointsMin3`,`EffectArg1`,`EffectArg2`,`EffectArg3`,`Flags`,`EffectScalingPoints1`,`EffectScalingPoints2`,`EffectScalingPoints3`,`ScalingClass`,`ScalingClassRestricted`,`ConditionID`,`RequiredSkillID`,`RequiredSkillRank`,`MinLevel`,`MaxLevel`,`IconFileDataID`,`MinItemLevel`,`MaxItemLevel`,`TransmogUseConditionID`,`TransmogCost`,`Field_12_1_5_69594_021`,`ItemVisual`,`ItemLevel`,`VerifiedBuild`) VALUES
(8905,'+2 Strength','',0,0,5,0,0,2,0,0,4,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(8906,'+2 Agility','',0,0,5,0,0,2,0,0,3,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(8907,'+2 Intellect','',0,0,5,0,0,2,0,0,5,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(8908,'+1 Agility and +0.15% Dodge','',0,0,5,3,0,1,0,0,3,1420212,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(8909,'+1 Intellect and +0.5 Mana every 5 sec.','',0,0,5,3,0,1,0,0,5,1420213,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(8910,'+2 Spell Damage','',0,0,3,0,0,0,0,0,1420214,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0),
(8911,'+0.25% Spell Critical Strike Chance','',0,0,3,0,0,0,0,0,1420215,0,0,0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,0);

DELETE FROM `gem_properties` WHERE `ID` IN (60004, 60005, 60006, 60007, 60008, 60009, 60010);
INSERT INTO `gem_properties` (`ID`,`EnchantId`,`Type`,`VerifiedBuild`) VALUES
(60004,8905,4,0),
(60005,8906,4,0),
(60006,8907,4,0),
(60007,8908,10,0),
(60008,8909,10,0),
(60009,8910,8,0),
(60010,8911,8,0);

-- gem items (copied from Sturdy Malachite 990110: class 3 subclass 0, green, stacks to 200, sound group 24)
DELETE FROM `item` WHERE `ID` IN (990112, 990113, 990114, 990115, 990116, 990117, 990118);
INSERT INTO `item` (`ID`,`ClassID`,`SubclassID`,`Material`,`InventoryType`,`SheatheType`,`ItemPetFoodID`,`SoundOverrideSubclassID`,`IconFileDataID`,`ItemGroupSoundsID`,`ContentTuningID`,`ModifiedCraftingReagentItemID`,`Unknown1200`,`CraftingQualityID`,`ItemSquishEraID`,`RecraftReagentCountPercentage`,`OrderSource`,`VerifiedBuild`) VALUES
(990112,3,0,0,0,0,0,-1,134118,24,0,0,0,0,0,0.0,0,0),
(990113,3,0,0,0,0,0,-1,134118,24,0,0,0,0,0,0.0,0,0),
(990114,3,0,0,0,0,0,-1,134118,24,0,0,0,0,0,0.0,0,0),
(990115,3,0,0,0,0,0,-1,134074,24,0,0,0,0,0,0.0,0,0),
(990116,3,0,0,0,0,0,-1,134074,24,0,0,0,0,0,0.0,0,0),
(990117,3,0,0,0,0,0,-1,134122,24,0,0,0,0,0,0.0,0,0),
(990118,3,0,0,0,0,0,-1,134122,24,0,0,0,0,0,0.0,0,0);

DELETE FROM `item_sparse` WHERE `ID` IN (990112, 990113, 990114, 990115, 990116, 990117, 990118);
INSERT INTO `item_sparse` (`ID`,`Description`,`Display3`,`Display2`,`Display1`,`Display`,`ExpansionID`,`DmgVariance`,`LimitCategory`,`DurationInInventory`,`QualityModifier`,`BagFamily`,`StartQuestID`,`LanguageID`,`ItemRange`,`StatPercentageOfSocket1`,`StatPercentageOfSocket2`,`StatPercentageOfSocket3`,`StatPercentageOfSocket4`,`StatPercentageOfSocket5`,`StatPercentageOfSocket6`,`StatPercentageOfSocket7`,`StatPercentageOfSocket8`,`StatPercentageOfSocket9`,`StatPercentageOfSocket10`,`StatPercentEditor1`,`StatPercentEditor2`,`StatPercentEditor3`,`StatPercentEditor4`,`StatPercentEditor5`,`StatPercentEditor6`,`StatPercentEditor7`,`StatPercentEditor8`,`StatPercentEditor9`,`StatPercentEditor10`,`StatModifierBonusStat1`,`StatModifierBonusStat2`,`StatModifierBonusStat3`,`StatModifierBonusStat4`,`StatModifierBonusStat5`,`StatModifierBonusStat6`,`StatModifierBonusStat7`,`StatModifierBonusStat8`,`StatModifierBonusStat9`,`StatModifierBonusStat10`,`Stackable`,`MaxCount`,`MinReputation`,`RequiredAbility`,`AllowableRace1`,`AllowableRace2`,`SellPrice`,`BuyPrice`,`VendorStackCount`,`PriceVariance`,`PriceRandomValue`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`FactionRelated`,`ModifiedCraftingReagentItemID`,`ContentTuningID`,`PlayerLevelToItemLevelCurveID`,`ItemLevelOffsetCurveID`,`ItemLevelOffsetItemLevel`,`ItemSquishEraID`,`ItemNameDescriptionID`,`RequiredTransmogHoliday`,`RequiredHoliday`,`GemProperties`,`SocketMatchEnchantmentId`,`TotemCategoryID`,`InstanceBound`,`ZoneBound1`,`ZoneBound2`,`ItemSet`,`LockID`,`PageID`,`ItemDelay`,`MinFactionID`,`RequiredSkillRank`,`RequiredSkill`,`ItemLevel`,`AllowableClass`,`ArtifactID`,`SpellWeight`,`SpellWeightCategory`,`SocketType1`,`SocketType2`,`SocketType3`,`SheatheType`,`Material`,`PageMaterialID`,`Bonding`,`DamageDamageType`,`ContainerSlots`,`RequiredPVPMedal`,`RequiredPVPRank`,`RequiredLevel`,`InventoryType`,`OverallQualityID`,`AmmunitionType`,`VerifiedBuild`) VALUES
(990112,'','','','','Bold Tigerseye',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,200,0,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60004,0,0,0,0,0,0,0,0,0,0,0,0,20,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0),
(990113,'','','','','Delicate Tigerseye',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,200,0,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60005,0,0,0,0,0,0,0,0,0,0,0,0,20,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0),
(990114,'','','','','Brilliant Tigerseye',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,200,0,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60006,0,0,0,0,0,0,0,0,0,0,0,0,20,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0),
(990115,'','','','','Veiled Shadowgem',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,200,0,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60007,0,0,0,0,0,0,0,0,0,0,0,0,25,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0),
(990116,'','','','','Mystic Shadowgem',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,200,0,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60008,0,0,0,0,0,0,0,0,0,0,0,0,25,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0),
(990117,'','','','','Lustrous Bead',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,200,0,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60009,0,0,0,0,0,0,0,0,0,0,0,0,25,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0),
(990118,'','','','','Glinting Bead',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,200,0,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60010,0,0,0,0,0,0,0,0,0,0,0,0,25,-1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,0);

DELETE FROM `item_search_name` WHERE `ID` IN (990112, 990113, 990114, 990115, 990116, 990117, 990118);
INSERT INTO `item_search_name` (`ID`,`Display`,`OverallQualityID`,`ExpansionID`,`MinFactionID`,`MinReputation`,`AllowableClass`,`RequiredLevel`,`RequiredSkill`,`RequiredSkillRank`,`RequiredAbility`,`ItemLevel`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`AllowableRace1`,`AllowableRace2`,`VerifiedBuild`) VALUES
(990112,'Bold Tigerseye',2,0,0,0,-1,0,0,0,0,20,0,0,0,0,0,-1,-1,0),
(990113,'Delicate Tigerseye',2,0,0,0,-1,0,0,0,0,20,0,0,0,0,0,-1,-1,0),
(990114,'Brilliant Tigerseye',2,0,0,0,-1,0,0,0,0,20,0,0,0,0,0,-1,-1,0),
(990115,'Veiled Shadowgem',2,0,0,0,-1,0,0,0,0,25,0,0,0,0,0,-1,-1,0),
(990116,'Mystic Shadowgem',2,0,0,0,-1,0,0,0,0,25,0,0,0,0,0,-1,-1,0),
(990117,'Lustrous Bead',2,0,0,0,-1,0,0,0,0,25,0,0,0,0,0,-1,-1,0),
(990118,'Glinting Bead',2,0,0,0,-1,0,0,0,0,25,0,0,0,0,0,-1,-1,0);

-- recipes (copied from Sturdy Malachite 1420209): 1 raw gem + 1 Shard of Glass (990108)
DELETE FROM `spell_name` WHERE `ID` IN (1420216, 1420217, 1420218, 1420219, 1420220, 1420221, 1420222);
INSERT INTO `spell_name` (`ID`,`Name`,`VerifiedBuild`) VALUES
(1420216,'Bold Tigerseye',0),
(1420217,'Delicate Tigerseye',0),
(1420218,'Brilliant Tigerseye',0),
(1420219,'Veiled Shadowgem',0),
(1420220,'Mystic Shadowgem',0),
(1420221,'Lustrous Bead',0),
(1420222,'Glinting Bead',0);

DELETE FROM `spell_misc` WHERE `ID` IN (1420216, 1420217, 1420218, 1420219, 1420220, 1420221, 1420222);
INSERT INTO `spell_misc` (`ID`,`Attributes1`,`Attributes2`,`Attributes3`,`Attributes4`,`Attributes5`,`Attributes6`,`Attributes7`,`Attributes8`,`Attributes9`,`Attributes10`,`Attributes11`,`Attributes12`,`Attributes13`,`Attributes14`,`Attributes15`,`Attributes16`,`Attributes17`,`DifficultyID`,`CastingTimeIndex`,`DurationIndex`,`PvPDurationIndex`,`RangeIndex`,`SchoolMask`,`Speed`,`LaunchDelay`,`MinDuration`,`SpellIconFileDataID`,`ActiveIconFileDataID`,`ContentTuningID`,`ShowFutureSpellPlayerConditionID`,`SpellVisualScript`,`ActiveSpellVisualScript`,`SpellID`,`VerifiedBuild`) VALUES
(1420216,65584,0,0,0,0,0,0,0,0,0,0,0,0,32,0,8192,0,0,14,0,0,1,1,0.0,0.0,0,134118,0,0,0,0,0,1420216,0),
(1420217,65584,0,0,0,0,0,0,0,0,0,0,0,0,32,0,8192,0,0,14,0,0,1,1,0.0,0.0,0,134118,0,0,0,0,0,1420217,0),
(1420218,65584,0,0,0,0,0,0,0,0,0,0,0,0,32,0,8192,0,0,14,0,0,1,1,0.0,0.0,0,134118,0,0,0,0,0,1420218,0),
(1420219,65584,0,0,0,0,0,0,0,0,0,0,0,0,32,0,8192,0,0,14,0,0,1,1,0.0,0.0,0,134074,0,0,0,0,0,1420219,0),
(1420220,65584,0,0,0,0,0,0,0,0,0,0,0,0,32,0,8192,0,0,14,0,0,1,1,0.0,0.0,0,134074,0,0,0,0,0,1420220,0),
(1420221,65584,0,0,0,0,0,0,0,0,0,0,0,0,32,0,8192,0,0,14,0,0,1,1,0.0,0.0,0,134122,0,0,0,0,0,1420221,0),
(1420222,65584,0,0,0,0,0,0,0,0,0,0,0,0,32,0,8192,0,0,14,0,0,1,1,0.0,0.0,0,134122,0,0,0,0,0,1420222,0);

DELETE FROM `spell_effect` WHERE `ID` IN (1420216, 1420217, 1420218, 1420219, 1420220, 1420221, 1420222);
INSERT INTO `spell_effect` (`ID`,`EffectAura`,`DifficultyID`,`EffectIndex`,`Effect`,`EffectAmplitude`,`EffectAttributes`,`EffectAuraPeriod`,`EffectBonusCoefficient`,`EffectChainAmplitude`,`EffectChainTargets`,`EffectItemType`,`EffectMechanic`,`EffectPointsPerResource`,`EffectPosFacing`,`EffectRealPointsPerLevel`,`EffectTriggerSpell`,`BonusCoefficientFromAP`,`PvpMultiplier`,`Coefficient`,`Variance`,`ResourceCoefficient`,`GroupSizeBasePointsCoefficient`,`EffectBasePoints`,`ScalingClass`,`TargetNodeGraph`,`EffectMiscValue1`,`EffectMiscValue2`,`EffectRadiusIndex1`,`EffectRadiusIndex2`,`EffectSpellClassMask1`,`EffectSpellClassMask2`,`EffectSpellClassMask3`,`EffectSpellClassMask4`,`ImplicitTarget1`,`ImplicitTarget2`,`SpellID`,`VerifiedBuild`) VALUES
(1420216,0,0,0,24,0.0,0,0,0.0,1.0,0,990112,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,1.0,0,0,0,0,0,0,0,0,0,0,1,0,1420216,0),
(1420217,0,0,0,24,0.0,0,0,0.0,1.0,0,990113,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,1.0,0,0,0,0,0,0,0,0,0,0,1,0,1420217,0),
(1420218,0,0,0,24,0.0,0,0,0.0,1.0,0,990114,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,1.0,0,0,0,0,0,0,0,0,0,0,1,0,1420218,0),
(1420219,0,0,0,24,0.0,0,0,0.0,1.0,0,990115,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,1.0,0,0,0,0,0,0,0,0,0,0,1,0,1420219,0),
(1420220,0,0,0,24,0.0,0,0,0.0,1.0,0,990116,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,1.0,0,0,0,0,0,0,0,0,0,0,1,0,1420220,0),
(1420221,0,0,0,24,0.0,0,0,0.0,1.0,0,990117,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,1.0,0,0,0,0,0,0,0,0,0,0,1,0,1420221,0),
(1420222,0,0,0,24,0.0,0,0,0.0,1.0,0,990118,0,0.0,0.0,0.0,0,0.0,1.0,0.0,0.0,0.0,1.0,1.0,0,0,0,0,0,0,0,0,0,0,1,0,1420222,0);

DELETE FROM `spell_reagents` WHERE `ID` IN (1420216, 1420217, 1420218, 1420219, 1420220, 1420221, 1420222);
INSERT INTO `spell_reagents` (`ID`,`SpellID`,`Reagent1`,`Reagent2`,`Reagent3`,`Reagent4`,`Reagent5`,`Reagent6`,`Reagent7`,`Reagent8`,`ReagentCount1`,`ReagentCount2`,`ReagentCount3`,`ReagentCount4`,`ReagentCount5`,`ReagentCount6`,`ReagentCount7`,`ReagentCount8`,`ReagentRecraftCount1`,`ReagentRecraftCount2`,`ReagentRecraftCount3`,`ReagentRecraftCount4`,`ReagentRecraftCount5`,`ReagentRecraftCount6`,`ReagentRecraftCount7`,`ReagentRecraftCount8`,`ReagentSource1`,`ReagentSource2`,`ReagentSource3`,`ReagentSource4`,`ReagentSource5`,`ReagentSource6`,`ReagentSource7`,`ReagentSource8`,`VerifiedBuild`) VALUES
(1420216,1420216,818,990108,0,0,0,0,0,0,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(1420217,1420217,818,990108,0,0,0,0,0,0,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(1420218,1420218,818,990108,0,0,0,0,0,0,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(1420219,1420219,1210,990108,0,0,0,0,0,0,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(1420220,1420220,1210,990108,0,0,0,0,0,0,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(1420221,1420221,5498,990108,0,0,0,0,0,0,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0),
(1420222,1420222,5498,990108,0,0,0,0,0,0,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0);

DELETE FROM `spell_interrupts` WHERE `ID` IN (1420216, 1420217, 1420218, 1420219, 1420220, 1420221, 1420222);
INSERT INTO `spell_interrupts` (`ID`,`DifficultyID`,`InterruptFlags`,`AuraInterruptFlags1`,`AuraInterruptFlags2`,`ChannelInterruptFlags1`,`ChannelInterruptFlags2`,`SpellID`,`VerifiedBuild`) VALUES
(1420216,0,15,0,0,0,0,1420216,0),
(1420217,0,15,0,0,0,0,1420217,0),
(1420218,0,15,0,0,0,0,1420218,0),
(1420219,0,15,0,0,0,0,1420219,0),
(1420220,0,15,0,0,0,0,1420220,0),
(1420221,0,15,0,0,0,0,1420221,0),
(1420222,0,15,0,0,0,0,1420222,0);

DELETE FROM `spell_x_spell_visual` WHERE `ID` IN (1420216, 1420217, 1420218, 1420219, 1420220, 1420221, 1420222);
INSERT INTO `spell_x_spell_visual` (`ID`,`DifficultyID`,`SpellVisualID`,`Probability`,`Flags`,`Priority`,`SpellIconFileID`,`ActiveIconFileID`,`ViewerUnitConditionID`,`ViewerPlayerConditionID`,`CasterUnitConditionID`,`CasterPlayerConditionID`,`SpellID`,`VerifiedBuild`) VALUES
(1420216,0,390,1.0,0,1,0,0,0,0,0,0,1420216,0),
(1420217,0,390,1.0,0,1,0,0,0,0,0,0,1420217,0),
(1420218,0,390,1.0,0,1,0,0,0,0,0,0,1420218,0),
(1420219,0,390,1.0,0,1,0,0,0,0,0,0,1420219,0),
(1420220,0,390,1.0,0,1,0,0,0,0,0,0,1420220,0),
(1420221,0,390,1.0,0,1,0,0,0,0,0,0,1420221,0),
(1420222,0,390,1.0,0,1,0,0,0,0,0,0,1420222,0);

-- Spell.db2 rows for the recipes (the client ignores a hotfix-only spell without one): NameSubtext, NUL, Description, NUL, AuraDescription, NUL
DELETE FROM `hotfix_blob` WHERE `TableHash` = 3776013982 AND `RecordId` IN (1420216, 1420217, 1420218, 1420219, 1420220, 1420221, 1420222) AND `locale` = 'enUS';
INSERT INTO `hotfix_blob` (`TableHash`,`RecordId`,`locale`,`Blob`,`VerifiedBuild`) VALUES
(3776013982,1420216,'enUS',CONCAT('',CHAR(0),'',CHAR(0),'',CHAR(0)),0),
(3776013982,1420217,'enUS',CONCAT('',CHAR(0),'',CHAR(0),'',CHAR(0)),0),
(3776013982,1420218,'enUS',CONCAT('',CHAR(0),'',CHAR(0),'',CHAR(0)),0),
(3776013982,1420219,'enUS',CONCAT('',CHAR(0),'',CHAR(0),'',CHAR(0)),0),
(3776013982,1420220,'enUS',CONCAT('',CHAR(0),'',CHAR(0),'',CHAR(0)),0),
(3776013982,1420221,'enUS',CONCAT('',CHAR(0),'',CHAR(0),'',CHAR(0)),0),
(3776013982,1420222,'enUS',CONCAT('',CHAR(0),'',CHAR(0),'',CHAR(0)),0);

-- recipes on Jewelcrafting 2933, learned from the trainer, skill-ups through 2934
DELETE FROM `skill_line_ability` WHERE `ID` IN (990005, 990006, 990007, 990008, 990009, 990010, 990011);
INSERT INTO `skill_line_ability` (`AbilityVerb`,`AbilityAllVerb`,`ID`,`SkillLine`,`Spell`,`MinSkillLineRank`,`ClassMask`,`SupercedesSpell`,`AcquireMethod`,`TrivialSkillLineRankHigh`,`TrivialSkillLineRankLow`,`Flags`,`NumSkillUps`,`UniqueBit`,`TradeSkillCategoryID`,`SkillupSkillLineID`,`Field_5_5_4_67090_0141`,`Field_5_5_4_67090_0142`,`RaceMask1`,`RaceMask2`,`VerifiedBuild`) VALUES
('','',990005,2933,1420216,30,0,0,0,85,55,0,1,0,2544,2934,0,0,0,0,0),
('','',990006,2933,1420217,30,0,0,0,85,55,0,1,0,2544,2934,0,0,0,0,0),
('','',990007,2933,1420218,30,0,0,0,85,55,0,1,0,2544,2934,0,0,0,0,0),
('','',990008,2933,1420219,40,0,0,0,95,65,0,1,0,2547,2934,0,0,0,0,0),
('','',990009,2933,1420220,40,0,0,0,95,65,0,1,0,2547,2934,0,0,0,0,0),
('','',990010,2933,1420221,50,0,0,0,105,75,0,1,0,2546,2934,0,0,0,0,0),
('','',990011,2933,1420222,50,0,0,0,105,75,0,1,0,2546,2934,0,0,0,0,0);

-- Sturdy Malachite (recipe row 990003) moves from "Jewelcrafting (PROTOTYPE)" (2400) to Green Gems (2545)
UPDATE `skill_line_ability` SET `TradeSkillCategoryID` = 2545 WHERE `ID` = 990003;

DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910006121 AND 910006224;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910006121,910006121,1187407512,1420212,1,0),
(910006122,910006122,3322146344,1420212,1,0),
(910006123,910006123,4030871717,1420212,1,0),
(910006124,910006124,1187407512,1420213,1,0),
(910006125,910006125,3322146344,1420213,1,0),
(910006126,910006126,4030871717,1420213,1,0),
(910006127,910006127,1187407512,1420214,1,0),
(910006128,910006128,3322146344,1420214,1,0),
(910006129,910006129,4030871717,1420214,1,0),
(910006130,910006130,1187407512,1420215,1,0),
(910006131,910006131,3322146344,1420215,1,0),
(910006132,910006132,4030871717,1420215,1,0),
(910006133,910006133,3764045193,8905,1,0),
(910006134,910006134,2617305709,60004,1,0),
(910006135,910006135,1344507586,990112,1,0),
(910006136,910006136,2442913102,990112,1,0),
(910006137,910006137,428746933,990112,1,0),
(910006138,910006138,1187407512,1420216,1,0),
(910006139,910006139,3322146344,1420216,1,0),
(910006140,910006140,4030871717,1420216,1,0),
(910006141,910006141,2875640223,1420216,1,0),
(910006142,910006142,1720692227,1420216,1,0),
(910006143,910006143,666345498,1420216,1,0),
(910006144,910006144,3776013982,1420216,1,0),
(910006145,910006145,4282664694,990005,1,0),
(910006146,910006146,3764045193,8906,1,0),
(910006147,910006147,2617305709,60005,1,0),
(910006148,910006148,1344507586,990113,1,0),
(910006149,910006149,2442913102,990113,1,0),
(910006150,910006150,428746933,990113,1,0),
(910006151,910006151,1187407512,1420217,1,0),
(910006152,910006152,3322146344,1420217,1,0),
(910006153,910006153,4030871717,1420217,1,0),
(910006154,910006154,2875640223,1420217,1,0),
(910006155,910006155,1720692227,1420217,1,0),
(910006156,910006156,666345498,1420217,1,0),
(910006157,910006157,3776013982,1420217,1,0),
(910006158,910006158,4282664694,990006,1,0),
(910006159,910006159,3764045193,8907,1,0),
(910006160,910006160,2617305709,60006,1,0),
(910006161,910006161,1344507586,990114,1,0),
(910006162,910006162,2442913102,990114,1,0),
(910006163,910006163,428746933,990114,1,0),
(910006164,910006164,1187407512,1420218,1,0),
(910006165,910006165,3322146344,1420218,1,0),
(910006166,910006166,4030871717,1420218,1,0),
(910006167,910006167,2875640223,1420218,1,0),
(910006168,910006168,1720692227,1420218,1,0),
(910006169,910006169,666345498,1420218,1,0),
(910006170,910006170,3776013982,1420218,1,0),
(910006171,910006171,4282664694,990007,1,0),
(910006172,910006172,3764045193,8908,1,0),
(910006173,910006173,2617305709,60007,1,0),
(910006174,910006174,1344507586,990115,1,0),
(910006175,910006175,2442913102,990115,1,0),
(910006176,910006176,428746933,990115,1,0),
(910006177,910006177,1187407512,1420219,1,0),
(910006178,910006178,3322146344,1420219,1,0),
(910006179,910006179,4030871717,1420219,1,0),
(910006180,910006180,2875640223,1420219,1,0),
(910006181,910006181,1720692227,1420219,1,0),
(910006182,910006182,666345498,1420219,1,0),
(910006183,910006183,3776013982,1420219,1,0),
(910006184,910006184,4282664694,990008,1,0),
(910006185,910006185,3764045193,8909,1,0),
(910006186,910006186,2617305709,60008,1,0),
(910006187,910006187,1344507586,990116,1,0),
(910006188,910006188,2442913102,990116,1,0),
(910006189,910006189,428746933,990116,1,0),
(910006190,910006190,1187407512,1420220,1,0),
(910006191,910006191,3322146344,1420220,1,0),
(910006192,910006192,4030871717,1420220,1,0),
(910006193,910006193,2875640223,1420220,1,0),
(910006194,910006194,1720692227,1420220,1,0),
(910006195,910006195,666345498,1420220,1,0),
(910006196,910006196,3776013982,1420220,1,0),
(910006197,910006197,4282664694,990009,1,0),
(910006198,910006198,3764045193,8910,1,0),
(910006199,910006199,2617305709,60009,1,0),
(910006200,910006200,1344507586,990117,1,0),
(910006201,910006201,2442913102,990117,1,0),
(910006202,910006202,428746933,990117,1,0),
(910006203,910006203,1187407512,1420221,1,0),
(910006204,910006204,3322146344,1420221,1,0),
(910006205,910006205,4030871717,1420221,1,0),
(910006206,910006206,2875640223,1420221,1,0),
(910006207,910006207,1720692227,1420221,1,0),
(910006208,910006208,666345498,1420221,1,0),
(910006209,910006209,3776013982,1420221,1,0),
(910006210,910006210,4282664694,990010,1,0),
(910006211,910006211,3764045193,8911,1,0),
(910006212,910006212,2617305709,60010,1,0),
(910006213,910006213,1344507586,990118,1,0),
(910006214,910006214,2442913102,990118,1,0),
(910006215,910006215,428746933,990118,1,0),
(910006216,910006216,1187407512,1420222,1,0),
(910006217,910006217,3322146344,1420222,1,0),
(910006218,910006218,4030871717,1420222,1,0),
(910006219,910006219,2875640223,1420222,1,0),
(910006220,910006220,1720692227,1420222,1,0),
(910006221,910006221,666345498,1420222,1,0),
(910006222,910006222,3776013982,1420222,1,0),
(910006223,910006223,4282664694,990011,1,0),
(910006224,910006224,4282664694,990003,1,0);
