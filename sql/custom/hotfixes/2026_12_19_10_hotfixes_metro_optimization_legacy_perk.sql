-- Metro: Legacy perk "Optimization" in the Professions tree, in the empty slot above Working Overtime. FOR THE HOTFIXES DATABASE (forever_hotfixes).
-- The client ships Optimization (spell 1225460, named "Optimization - NYI") as a finished 5-rank perk that Blizzard never placed in a tree:
--   TraitNodeEntry 136851 (MaxRanks 5) -> TraitDefinition 141614 -> spell 1225460 (passive, aura 4, icon 134330).
--   TraitDefinitionEffectPoints 24325 -> curve 97512: rank 1-5 = 1/2/3/4/5% (Blizzard's values, kept).
--   TraitNodeGroupXTraitNode has a gap at Index 7 in group 12440 (Blizzard's removed row); the new link uses it.
-- Those client rows stay as they are; this file only adds the node and its links, renames the spell and rewrites the tooltip.
-- The refund itself is in Spell::TakeReagents (Spell.cpp): now every crafting profession (Alchemy, Blacksmithing, Enchanting,
-- Engineering, Leatherworking, Tailoring, Cooking, First Aid, Jewelcrafting 2933), rolled per material item.
--
-- Professions tree 1187 layout (PosX 2400 / 3300 / 4200 columns, PosY 850 / 1750 / 2650 / 3550 rows):
--   850:  [new: Optimization]  Master Chef         -
--   1750: Working Overtime     Bartering           Dedicated Study
--   2650: Bountiful Harvest    Performance Bonus   -
--   3550: -                    Luremaster          -
-- New node at PosX 2400 / PosY 850, Flags 8 like every other perk in the tree. Only group 12440 (the whole tree, no condition), so it
-- is ungated like the rest of the left column (12441 = 5 points spent, 12442 = 10 points spent). No arrow (no trait_edge row).
--
-- New IDs: trait_node / trait_node_x_trait_node_entry / trait_node_group_x_trait_node 990010 (metro trait rows used so far: 990001-990004).
-- Table hashes from the client files: TraitNode 3779276131, TraitNodeXTraitNodeEntry 2755108430, TraitNodeGroupXTraitNode 447132635,
-- SpellName 1187407512, Spell 3776013982. hotfix_data 910047001-910047005. Safe to run again.

DELETE FROM `trait_node` WHERE `ID` = 990010;
INSERT INTO `trait_node` (`ID`,`TraitTreeID`,`PosX`,`PosY`,`Type`,`Flags`,`TraitSubTreeID`,`VerifiedBuild`) VALUES
(990010,1187,2400,850,0,8,0,0);

DELETE FROM `trait_node_x_trait_node_entry` WHERE `ID` = 990010;
INSERT INTO `trait_node_x_trait_node_entry` (`ID`,`TraitNodeID`,`TraitNodeEntryID`,`Index`,`VerifiedBuild`) VALUES
(990010,990010,136851,100,0);

DELETE FROM `trait_node_group_x_trait_node` WHERE `ID` = 990010;
INSERT INTO `trait_node_group_x_trait_node` (`ID`,`TraitNodeGroupID`,`TraitNodeID`,`Index`,`VerifiedBuild`) VALUES
(990010,12440,990010,7,0);

-- "Optimization - NYI" -> "Optimization"
DELETE FROM `spell_name` WHERE `ID` = 1225460;
INSERT INTO `spell_name` (`ID`,`Name`,`VerifiedBuild`) VALUES
(1225460,'Optimization',0);

-- Tooltip (Spell.db2, client only). Blob = NameSubtext, NUL, Description, NUL, AuraDescription, NUL (the client row has both others empty).
-- Old text: "Materials used by your Engineering, Blacksmithing, Leatherworking, and Tailoring recipes have a $s1% chance per item to be
-- refunded on completing the recipe."
DELETE FROM `hotfix_blob` WHERE `TableHash` = 3776013982 AND `RecordId` = 1225460 AND `locale` = 'enUS';
INSERT INTO `hotfix_blob` (`TableHash`,`RecordId`,`locale`,`Blob`,`VerifiedBuild`) VALUES
(3776013982,1225460,'enUS',CONCAT('',CHAR(0),'Materials used by your Alchemy, Blacksmithing, Enchanting, Engineering, Jewelcrafting, Leatherworking, Tailoring, Cooking, and First Aid recipes have a $s1% chance per item to be refunded on completing the recipe.',CHAR(0),'',CHAR(0)),0);

DELETE FROM `hotfix_data` WHERE `Id` BETWEEN 910047001 AND 910047005;
INSERT INTO `hotfix_data` (`Id`,`UniqueId`,`TableHash`,`RecordId`,`Status`,`VerifiedBuild`) VALUES
(910047001,910047001,3779276131,990010,1,0),
(910047002,910047002,2755108430,990010,1,0),
(910047003,910047003,447132635,990010,1,0),
(910047004,910047004,1187407512,1225460,1,0),
(910047005,910047005,3776013982,1225460,1,0);
