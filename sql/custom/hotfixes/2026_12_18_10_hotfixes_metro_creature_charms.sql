-- Metro: nine more Ancient Charms, the creature-type ones. FOR THE HOTFIXES DATABASE (forever_hotfixes).
-- Same layout as 997714 in 2026_12_14_96 (item, ItemEffect and ItemXItemEffect share the id; spell category 4700, so using one
-- locks every charm for its own cooldown). Cooldowns are the original items'. hotfix_data 910044500-910044544. Safe to run again.
--   Charm                                              Spell     Cooldown / lock
--   997715 Ancient Charm of Devilsaur Glare               24352     300 sec  (Devilsaur Eye: next attack roots a Beast (doubled if it was moving))
--   997716 Ancient Charm of the Goblin Dragon Gun         13183     300 sec  (Goblin Dragon Gun: fire cone, x2 to Beasts)
--   997717 Ancient Charm of Serpentbane                   1295039   300 sec  (Serpentbane Crown: fire damage, x2 to Beasts and Serpentine)
--   997718 Ancient Charm of the Infernal Lasso            443265    300 sec  (Infernal Lasso: fire over time, Demons and Beasts rooted)
--   997719 Ancient Charm of Flamebreak                    1315878   300 sec  (Flamebreak Talisman: +33 Agility, +33 more with an elemental within 30 yards)
--   997720 Ancient Charm of the Sayaad                    1315557   900 sec  (Sayaad Charm: charms a Humanoid)
--   997721 Ancient Charm of the Tides                     835       900 sec  (Tidal Charm: stun; Naga stunned longer and 80% of the cooldown refunded)
--   997722 Ancient Charm of Theka's Last Breath           1294617   420 sec  (Theka's Last Breath: scarab slow; Qiraji and Silithid stunned)
--   997723 Ancient Charm of Chained Essence               12766     600 sec  (Chained Essence of Eranikus: poison cloud, x2 to Trolls)

DELETE FROM `item` WHERE `ID` IN (997715,997716,997717,997718,997719,997720,997721,997722,997723);
INSERT INTO `item` (`ID`,`ClassID`,`SubclassID`,`Material`,`InventoryType`,`SheatheType`,`ItemPetFoodID`,`SoundOverrideSubclassID`,`IconFileDataID`,`ItemGroupSoundsID`,`ContentTuningID`,`ModifiedCraftingReagentItemID`,`Unknown1200`,`CraftingQualityID`,`ItemSquishEraID`,`RecraftReagentCountPercentage`,`OrderSource`,`VerifiedBuild`) VALUES
(997715,15,0,0,0,0,0,-1,1529347,24,0,0,0,0,0,0.0,0,0),
(997716,15,0,0,0,0,0,-1,1529347,24,0,0,0,0,0,0.0,0,0),
(997717,15,0,0,0,0,0,-1,1529347,24,0,0,0,0,0,0.0,0,0),
(997718,15,0,0,0,0,0,-1,1529347,24,0,0,0,0,0,0.0,0,0),
(997719,15,0,0,0,0,0,-1,1529347,24,0,0,0,0,0,0.0,0,0),
(997720,15,0,0,0,0,0,-1,1529347,24,0,0,0,0,0,0.0,0,0),
(997721,15,0,0,0,0,0,-1,1529347,24,0,0,0,0,0,0.0,0,0),
(997722,15,0,0,0,0,0,-1,1529347,24,0,0,0,0,0,0.0,0,0),
(997723,15,0,0,0,0,0,-1,1529347,24,0,0,0,0,0,0.0,0,0);

DELETE FROM `item_sparse` WHERE `ID` IN (997715,997716,997717,997718,997719,997720,997721,997722,997723);
INSERT INTO `item_sparse` (`ID`,`Description`,`Display3`,`Display2`,`Display1`,`Display`,`ExpansionID`,`DmgVariance`,`LimitCategory`,`DurationInInventory`,`QualityModifier`,`BagFamily`,`StartQuestID`,`LanguageID`,`ItemRange`,`StatPercentageOfSocket1`,`StatPercentageOfSocket2`,`StatPercentageOfSocket3`,`StatPercentageOfSocket4`,`StatPercentageOfSocket5`,`StatPercentageOfSocket6`,`StatPercentageOfSocket7`,`StatPercentageOfSocket8`,`StatPercentageOfSocket9`,`StatPercentageOfSocket10`,`StatPercentEditor1`,`StatPercentEditor2`,`StatPercentEditor3`,`StatPercentEditor4`,`StatPercentEditor5`,`StatPercentEditor6`,`StatPercentEditor7`,`StatPercentEditor8`,`StatPercentEditor9`,`StatPercentEditor10`,`StatModifierBonusStat1`,`StatModifierBonusStat2`,`StatModifierBonusStat3`,`StatModifierBonusStat4`,`StatModifierBonusStat5`,`StatModifierBonusStat6`,`StatModifierBonusStat7`,`StatModifierBonusStat8`,`StatModifierBonusStat9`,`StatModifierBonusStat10`,`Stackable`,`MaxCount`,`MinReputation`,`RequiredAbility`,`AllowableRace1`,`AllowableRace2`,`SellPrice`,`BuyPrice`,`VendorStackCount`,`PriceVariance`,`PriceRandomValue`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`FactionRelated`,`ModifiedCraftingReagentItemID`,`ContentTuningID`,`PlayerLevelToItemLevelCurveID`,`ItemLevelOffsetCurveID`,`ItemLevelOffsetItemLevel`,`ItemSquishEraID`,`ItemNameDescriptionID`,`RequiredTransmogHoliday`,`RequiredHoliday`,`GemProperties`,`SocketMatchEnchantmentId`,`TotemCategoryID`,`InstanceBound`,`ZoneBound1`,`ZoneBound2`,`ItemSet`,`LockID`,`PageID`,`ItemDelay`,`MinFactionID`,`RequiredSkillRank`,`RequiredSkill`,`ItemLevel`,`AllowableClass`,`ArtifactID`,`SpellWeight`,`SpellWeightCategory`,`SocketType1`,`SocketType2`,`SocketType3`,`SheatheType`,`Material`,`PageMaterialID`,`Bonding`,`DamageDamageType`,`ContainerSlots`,`RequiredPVPMedal`,`RequiredPVPRank`,`RequiredLevel`,`InventoryType`,`OverallQualityID`,`AmmunitionType`,`VerifiedBuild`) VALUES
(997715,'Shares a cooldown with every Ancient Charm.','','','','Ancient Charm of Devilsaur Glare',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60,-1,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,4,0,0),
(997716,'Shares a cooldown with every Ancient Charm.','','','','Ancient Charm of the Goblin Dragon Gun',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60,-1,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,4,0,0),
(997717,'Shares a cooldown with every Ancient Charm.','','','','Ancient Charm of Serpentbane',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60,-1,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,4,0,0),
(997718,'Shares a cooldown with every Ancient Charm.','','','','Ancient Charm of the Infernal Lasso',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60,-1,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,4,0,0),
(997719,'Shares a cooldown with every Ancient Charm.','','','','Ancient Charm of Flamebreak',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60,-1,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,4,0,0),
(997720,'Shares a cooldown with every Ancient Charm.','','','','Ancient Charm of the Sayaad',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60,-1,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,4,0,0),
(997721,'Shares a cooldown with every Ancient Charm.','','','','Ancient Charm of the Tides',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60,-1,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,4,0,0),
(997722,'Shares a cooldown with every Ancient Charm.','','','','Ancient Charm of Theka''s Last Breath',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60,-1,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,4,0,0),
(997723,'Shares a cooldown with every Ancient Charm.','','','','Ancient Charm of Chained Essence',0,0.0,0,0,0.0,0,0,0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0.0,0,0,0,0,0,0,0,0,0,0,-1,-1,-1,-1,-1,-1,-1,-1,-1,-1,1,1,0,0,-1,-1,0,0,1,1.0,1.0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,60,-1,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,4,0,0);

DELETE FROM `item_search_name` WHERE `ID` IN (997715,997716,997717,997718,997719,997720,997721,997722,997723);
INSERT INTO `item_search_name` (`ID`,`Display`,`OverallQualityID`,`ExpansionID`,`MinFactionID`,`MinReputation`,`AllowableClass`,`RequiredLevel`,`RequiredSkill`,`RequiredSkillRank`,`RequiredAbility`,`ItemLevel`,`Flags1`,`Flags2`,`Flags3`,`Flags4`,`Flags5`,`AllowableRace1`,`AllowableRace2`,`VerifiedBuild`) VALUES
(997715,'Ancient Charm of Devilsaur Glare',4,0,0,0,-1,0,0,0,0,60,0,0,0,0,0,-1,-1,0),
(997716,'Ancient Charm of the Goblin Dragon Gun',4,0,0,0,-1,0,0,0,0,60,0,0,0,0,0,-1,-1,0),
(997717,'Ancient Charm of Serpentbane',4,0,0,0,-1,0,0,0,0,60,0,0,0,0,0,-1,-1,0),
(997718,'Ancient Charm of the Infernal Lasso',4,0,0,0,-1,0,0,0,0,60,0,0,0,0,0,-1,-1,0),
(997719,'Ancient Charm of Flamebreak',4,0,0,0,-1,0,0,0,0,60,0,0,0,0,0,-1,-1,0),
(997720,'Ancient Charm of the Sayaad',4,0,0,0,-1,0,0,0,0,60,0,0,0,0,0,-1,-1,0),
(997721,'Ancient Charm of the Tides',4,0,0,0,-1,0,0,0,0,60,0,0,0,0,0,-1,-1,0),
(997722,'Ancient Charm of Theka''s Last Breath',4,0,0,0,-1,0,0,0,0,60,0,0,0,0,0,-1,-1,0),
(997723,'Ancient Charm of Chained Essence',4,0,0,0,-1,0,0,0,0,60,0,0,0,0,0,-1,-1,0);

DELETE FROM `item_effect` WHERE `ID` IN (997715,997716,997717,997718,997719,997720,997721,997722,997723);
INSERT INTO `item_effect` (`ID`,`LegacySlotIndex`,`TriggerType`,`Charges`,`CoolDownMSec`,`CategoryCoolDownMSec`,`SpellCategoryID`,`SpellID`,`ChrSpecializationID`,`PlayerConditionID`,`VerifiedBuild`) VALUES
(997715,0,0,0,300000,300000,4700,24352,0,0,0),
(997716,0,0,0,300000,300000,4700,13183,0,0,0),
(997717,0,0,0,300000,300000,4700,1295039,0,0,0),
(997718,0,0,0,300000,300000,4700,443265,0,0,0),
(997719,0,0,0,300000,300000,4700,1315878,0,0,0),
(997720,0,0,0,900000,900000,4700,1315557,0,0,0),
(997721,0,0,0,900000,900000,4700,835,0,0,0),
(997722,0,0,0,420000,420000,4700,1294617,0,0,0),
(997723,0,0,0,600000,600000,4700,12766,0,0,0);

DELETE FROM `item_x_item_effect` WHERE `ID` IN (997715,997716,997717,997718,997719,997720,997721,997722,997723);
INSERT INTO `item_x_item_effect` (`ID`,`ItemEffectID`,`ItemID`,`VerifiedBuild`) VALUES
(997715,997715,997715,0),
(997716,997716,997716,0),
(997717,997717,997717,0),
(997718,997718,997718,0),
(997719,997719,997719,0),
(997720,997720,997720,0),
(997721,997721,997721,0),
(997722,997722,997722,0),
(997723,997723,997723,0);

DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910044500 AND 910044544;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910044500,910044500,1344507586,997715,1,0),
(910044501,910044501,2442913102,997715,1,0),
(910044502,910044502,428746933,997715,1,0),
(910044503,910044503,1073915313,997715,1,0),
(910044504,910044504,13330255,997715,1,0),
(910044505,910044505,1344507586,997716,1,0),
(910044506,910044506,2442913102,997716,1,0),
(910044507,910044507,428746933,997716,1,0),
(910044508,910044508,1073915313,997716,1,0),
(910044509,910044509,13330255,997716,1,0),
(910044510,910044510,1344507586,997717,1,0),
(910044511,910044511,2442913102,997717,1,0),
(910044512,910044512,428746933,997717,1,0),
(910044513,910044513,1073915313,997717,1,0),
(910044514,910044514,13330255,997717,1,0),
(910044515,910044515,1344507586,997718,1,0),
(910044516,910044516,2442913102,997718,1,0),
(910044517,910044517,428746933,997718,1,0),
(910044518,910044518,1073915313,997718,1,0),
(910044519,910044519,13330255,997718,1,0),
(910044520,910044520,1344507586,997719,1,0),
(910044521,910044521,2442913102,997719,1,0),
(910044522,910044522,428746933,997719,1,0),
(910044523,910044523,1073915313,997719,1,0),
(910044524,910044524,13330255,997719,1,0),
(910044525,910044525,1344507586,997720,1,0),
(910044526,910044526,2442913102,997720,1,0),
(910044527,910044527,428746933,997720,1,0),
(910044528,910044528,1073915313,997720,1,0),
(910044529,910044529,13330255,997720,1,0),
(910044530,910044530,1344507586,997721,1,0),
(910044531,910044531,2442913102,997721,1,0),
(910044532,910044532,428746933,997721,1,0),
(910044533,910044533,1073915313,997721,1,0),
(910044534,910044534,13330255,997721,1,0),
(910044535,910044535,1344507586,997722,1,0),
(910044536,910044536,2442913102,997722,1,0),
(910044537,910044537,428746933,997722,1,0),
(910044538,910044538,1073915313,997722,1,0),
(910044539,910044539,13330255,997722,1,0),
(910044540,910044540,1344507586,997723,1,0),
(910044541,910044541,2442913102,997723,1,0),
(910044542,910044542,428746933,997723,1,0),
(910044543,910044543,1073915313,997723,1,0),
(910044544,910044544,13330255,997723,1,0);
