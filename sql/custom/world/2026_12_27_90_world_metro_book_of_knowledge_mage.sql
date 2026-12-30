-- Metro: Book of Knowledge, the Class chapter for Mage, world side. FOR THE WORLD DATABASE (forever_world).
-- 26 Tomes of Empowered spells, the Warlock's missing Grimoire of Empowered Shadow Ward, and the books that teach a spell: once it is
-- known, their drops become the empowered item. Tables and columns: see 2026_12_26_96 and 2026_12_27_00. No C++ change is needed.
-- Not in on purpose: Ice Block (immunity), Arcane Power, Ignite (grows with the Fire spells), Dampen and Amplify Magic. Conjure Food VII
-- (22897) only teaches its spell.
-- Arcane Brilliance (18600), Frost Ward V (22890) and Shadow Ward IV (22891) drop from the creatures of the level 60 dungeons: 0.02 at most
-- now, as for the Priest's group Codices (2026_12_27_09). Lord Kazzak (12397) is not touched. Safe to run again.

REPLACE INTO `metro_book_class` (`class`,`singular`,`plural`) VALUES
(8,'Tome','Tomes');

DELETE FROM `metro_book_class_page` WHERE `item` BETWEEN 998180 AND 998206;
INSERT INTO `metro_book_class_page` (`item`,`class`,`sort`,`spell`,`aura`,`pet`,`pet2`,`percent`,`weight`,`name`,`text`) VALUES
(998180,8,1,133,1422350,0,0,2,1,'Fireball','Increases all damage of your Fireball.'),
(998181,8,2,2136,1422351,0,0,2,1,'Fire Blast','Increases the damage of your Fire Blast.'),
(998182,8,3,2948,1422352,0,0,2,1,'Scorch','Increases the damage of your Scorch.'),
(998183,8,4,2120,1422353,0,0,2,1,'Flamestrike','Increases all damage of your Flamestrike.'),
(998184,8,5,11366,1422354,0,0,2,1,'Pyroblast','Increases all damage of your Pyroblast.'),
(998185,8,6,11113,1422355,0,0,2,1,'Blast Wave','Increases the damage of your Blast Wave.'),
(998186,8,7,116,1422356,0,0,2,1,'Frostbolt','Increases the damage of your Frostbolt and Frost Blast.'),
(998187,8,8,401502,1422357,0,0,2,1,'Frostfire Bolt','Increases all damage of your Frostfire Bolt.'),
(998188,8,9,10,1422358,0,0,2,1,'Blizzard','Increases the damage of your Blizzard.'),
(998189,8,10,120,1422359,0,0,2,1,'Cone of Cold','Increases the damage of your Cone of Cold.'),
(998190,8,11,122,1422360,0,0,2,1,'Frost Nova','Increases the damage of your Frost Nova.'),
(998191,8,12,1312002,1422361,0,0,2,1,'Ice Lance','Increases the damage of your Ice Lance.'),
(998192,8,13,5143,1422362,0,0,2,1,'Arcane Missiles','Increases the damage of your Arcane Missiles.'),
(998193,8,14,1449,1422363,0,0,2,1,'Arcane Explosion','Increases the damage of your Arcane Explosion.'),
(998194,8,15,400574,1422364,0,0,2,1,'Arcane Blast','Increases the damage of your Arcane Blast.'),
(998195,8,16,1326079,1422365,0,0,2,1,'Arcane Wrath','Increases the damage of your Arcane Wrath.'),
(998196,8,17,543,1422366,0,0,2,1,'Fire Ward','Increases the Fire damage your Fire Ward absorbs.'),
(998197,8,18,6143,1422367,0,0,2,1,'Frost Ward','Increases the Frost damage your Frost Ward absorbs.'),
(998198,8,19,1463,1422368,0,0,2,1,'Mana Shield','Increases the damage your Mana Shield absorbs.'),
(998199,8,20,11426,1422369,0,0,2,1,'Ice Barrier','Increases the damage your Ice Barrier absorbs.'),
(998200,8,21,168,1422370,0,0,2,1,'Frost Armor','Increases the armor and Frost resistance from your Frost Armor and Ice Armor.'),
(998201,8,22,6117,1422371,0,0,2,1,'Mage Armor','Increases the resistances and mana regeneration from your Mage Armor.'),
(998202,8,23,1459,1422372,0,0,2,1,'Arcane Intellect','Increases the Intellect from your Arcane Intellect and Arcane Brilliance.'),
(998203,8,24,12051,1422373,0,0,2,1,'Evocation','Increases the mana regeneration of your Evocation.'),
(998204,8,25,759,1422374,0,0,2,1,'Mana Gems','Increases the mana your conjured mana gems restore.'),
(998205,8,26,118,1422375,0,0,2,1,'Polymorph','Increases the duration of your Polymorph, whatever the animal.'),
(998206,9,25,6229,1422376,0,0,2,1,'Shadow Ward','Increases the Shadow damage your Shadow Ward absorbs.');

DELETE FROM `metro_book_class_spell` WHERE `item` BETWEEN 998180 AND 998206;
INSERT INTO `metro_book_class_spell` (`spell`,`item`) VALUES
(5405,998204),
(10052,998204),
(10057,998204),
(10058,998204),
(6229,998206),
(11739,998206),
(11740,998206),
(28610,998206);

REPLACE INTO `metro_book_spellbook` (`item`,`spell`,`page`,`comment`) VALUES
(21214,25304,998186,'Tome of Frostbolt XI'),
(21279,25306,998180,'Tome of Fireball XII'),
(21280,25345,998192,'Tome of Arcane Missiles VIII'),
(18600,23028,998202,'Tome of Arcane Brilliance'),
(22890,28609,998197,'Tome of Frost Ward V'),
(22739,28271,998205,'Tome of Polymorph: Turtle'),
(22891,28610,998206,'Grimoire of Shadow Ward IV');

UPDATE `creature_loot_template` SET `Chance` = 0.02 WHERE `ItemType` = 0 AND `Item` IN (18600,22890,22891) AND `Chance` > 0.02 AND `Entry` <> 12397;

-- 1422320-1422346: used from the bags; the rest: the exact spells above
DELETE FROM `spell_script_names` WHERE (`spell_id` BETWEEN 1422320 AND 1422346 AND `ScriptName` = 'spell_metro_book_grimoire')
  OR (`spell_id` IN (5405,10052,10057,10058,6229,11739,11740,28610) AND `ScriptName` LIKE 'spell_metro_book_exact_%');
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1422320,'spell_metro_book_grimoire'),
(1422321,'spell_metro_book_grimoire'),
(1422322,'spell_metro_book_grimoire'),
(1422323,'spell_metro_book_grimoire'),
(1422324,'spell_metro_book_grimoire'),
(1422325,'spell_metro_book_grimoire'),
(1422326,'spell_metro_book_grimoire'),
(1422327,'spell_metro_book_grimoire'),
(1422328,'spell_metro_book_grimoire'),
(1422329,'spell_metro_book_grimoire'),
(1422330,'spell_metro_book_grimoire'),
(1422331,'spell_metro_book_grimoire'),
(1422332,'spell_metro_book_grimoire'),
(1422333,'spell_metro_book_grimoire'),
(1422334,'spell_metro_book_grimoire'),
(1422335,'spell_metro_book_grimoire'),
(1422336,'spell_metro_book_grimoire'),
(1422337,'spell_metro_book_grimoire'),
(1422338,'spell_metro_book_grimoire'),
(1422339,'spell_metro_book_grimoire'),
(1422340,'spell_metro_book_grimoire'),
(1422341,'spell_metro_book_grimoire'),
(1422342,'spell_metro_book_grimoire'),
(1422343,'spell_metro_book_grimoire'),
(1422344,'spell_metro_book_grimoire'),
(1422345,'spell_metro_book_grimoire'),
(1422346,'spell_metro_book_grimoire'),
(5405,'spell_metro_book_exact_energize'),
(10052,'spell_metro_book_exact_energize'),
(10057,'spell_metro_book_exact_energize'),
(10058,'spell_metro_book_exact_energize'),
(6229,'spell_metro_book_exact_aura'),
(11739,'spell_metro_book_exact_aura'),
(11740,'spell_metro_book_exact_aura'),
(28610,'spell_metro_book_exact_aura');
