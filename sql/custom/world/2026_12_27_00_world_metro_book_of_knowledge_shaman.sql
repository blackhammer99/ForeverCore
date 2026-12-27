-- Metro: Book of Knowledge, the Class chapter for Shaman and the spell books of both classes, world side. FOR THE WORLD DATABASE (forever_world).
--   metro_book_class        what a class calls its items (Grimoire, Tablet)
--   metro_book_class_page   the 28 Shaman Tablets (see 2026_12_26_96 for the columns)
--   metro_book_class_spell  spells whose class mask is shared with others: the module raises exactly these by the page's percent
--   metro_book_spellbook    items that teach a spell. When the looter already knows it, the drop becomes the empowered item `page`, at the
--                           same chance; a spare copy in the bags counts as one too. Loot tables are not changed.
-- Read by src/modules/mod-book-of-knowledge at server start. Safe to run again.

CREATE TABLE IF NOT EXISTS `metro_book_class` (
  `class` TINYINT UNSIGNED NOT NULL,
  `singular` VARCHAR(30) NOT NULL,
  `plural` VARCHAR(30) NOT NULL,
  PRIMARY KEY (`class`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `metro_book_class_spell` (
  `spell` INT UNSIGNED NOT NULL,
  `item` INT UNSIGNED NOT NULL COMMENT 'metro_book_class_page.item',
  PRIMARY KEY (`spell`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `metro_book_spellbook` (
  `item` INT UNSIGNED NOT NULL COMMENT 'the item that teaches the spell',
  `spell` INT UNSIGNED NOT NULL COMMENT 'the spell it teaches',
  `page` INT UNSIGNED NOT NULL COMMENT 'metro_book_class_page.item',
  `comment` VARCHAR(100) NOT NULL DEFAULT '',
  PRIMARY KEY (`item`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

REPLACE INTO `metro_book_class` (`class`,`singular`,`plural`) VALUES
(7,'Tablet','Tablets'),
(9,'Grimoire','Grimoires');

DELETE FROM `metro_book_class_page` WHERE `item` BETWEEN 998060 AND 998087;
INSERT INTO `metro_book_class_page` (`item`,`class`,`sort`,`spell`,`aura`,`pet`,`pet2`,`percent`,`weight`,`name`,`text`) VALUES
(998060,7,1,403,1422110,0,0,2,1,'Lightning Bolt','Increases the damage of your Lightning Bolt.'),
(998061,7,2,421,1422111,0,0,2,1,'Chain Lightning','Increases the damage of your Chain Lightning.'),
(998062,7,3,8042,1422112,0,0,2,1,'Earth Shock','Increases the damage of your Earth Shock.'),
(998063,7,4,8050,1422113,0,0,2,1,'Flame Shock','Increases all damage of your Flame Shock.'),
(998064,7,5,8056,1422114,0,0,2,1,'Frost Shock','Increases the damage of your Frost Shock.'),
(998065,7,6,408341,1422115,0,0,2,1,'Fire Nova','Increases the damage of your Fire Nova.'),
(998066,7,7,17364,1422116,0,0,2,1,'Stormstrike','Increases the weapon damage of your Stormstrike.'),
(998067,7,8,324,1422117,0,0,2,1,'Lightning Shield','Increases the damage of your Lightning Shield.'),
(998068,7,9,3599,1422118,0,0,2,1,'Searing Totem','Increases the damage of your Searing Totem.'),
(998069,7,10,8190,1422119,0,0,2,1,'Magma Totem','Increases the damage of your Magma Totem.'),
(998070,7,11,8017,1422120,0,0,2,1,'Rockbiter Weapon','Increases the attack power of your Rockbiter Weapon.'),
(998071,7,12,8024,1422121,0,0,2,1,'Flametongue Weapon','Increases the fire damage of your Flametongue Weapon.'),
(998072,7,13,8033,1422122,0,0,2,1,'Frostbrand Weapon','Increases the frost damage of your Frostbrand Weapon.'),
(998073,7,14,8232,1422123,0,0,2,1,'Windfury Weapon','Increases the extra attack power of your Windfury Weapon.'),
(998074,7,15,331,1422124,0,0,2,1,'Healing Wave','Increases the healing of your Healing Wave.'),
(998075,7,16,8004,1422125,0,0,2,1,'Lesser Healing Wave','Increases the healing of your Lesser Healing Wave.'),
(998076,7,17,1064,1422126,0,0,2,1,'Chain Heal','Increases the healing of your Chain Heal.'),
(998077,7,18,408521,1422127,0,0,2,1,'Riptide','Increases the healing of your Riptide.'),
(998078,7,19,5394,1422128,0,0,2,1,'Healing Stream Totem','Increases the healing of your Healing Stream Totem.'),
(998079,7,20,408510,1422129,0,0,2,1,'Water Shield','Increases the mana you gain from Water Shield.'),
(998080,7,21,5675,1422130,0,0,2,1,'Mana Spring Totem','Increases the mana of your Mana Spring Totem.'),
(998081,7,22,16190,1422131,0,0,2,1,'Mana Tide Totem','Increases the mana of your Mana Tide Totem.'),
(998082,7,23,8075,1422132,0,0,2,1,'Strength of Earth Totem','Increases the Strength from your Strength of Earth Totem.'),
(998083,7,24,8835,1422133,0,0,2,1,'Grace of Air Totem','Increases the Agility from your Grace of Air Totem.'),
(998084,7,25,8071,1422134,0,0,2,1,'Stoneskin Totem','Increases the damage your Stoneskin and Windwall Totems block.'),
(998085,7,26,8512,1422135,0,0,2,1,'Windfury Totem','Increases the damage of your extra attacks from Windfury Totem.'),
(998086,7,27,8227,1422136,0,0,2,1,'Flametongue Totem','Increases the fire damage of your Flametongue Totem.'),
(998087,7,28,5730,1422137,0,0,2,1,'Stoneclaw Totem','Increases the health of your Stoneclaw Totem.');

REPLACE INTO `metro_book_class_spell` (`spell`,`item`) VALUES
(3606,998068),
(6350,998068),
(6351,998068),
(6352,998068),
(10435,998068),
(10436,998068),
(16191,998081),
(17355,998081),
(17360,998081);

REPLACE INTO `metro_book_spellbook` (`item`,`spell`,`page`,`comment`) VALUES
(23320,29228,998063,'Tablet of Flame Shock VI'),
(21291,25357,998074,'Tablet of Healing Wave X'),
(21292,25361,998082,'Tablet of Strength of Earth Totem V'),
(21293,25359,998083,'Tablet of Grace of Air Totem III'),
(21281,25307,998030,'Grimoire of Shadow Bolt X'),
(21282,25309,998037,'Grimoire of Immolate VIII'),
(21283,25311,998038,'Grimoire of Corruption VII');

-- 1422080-1422107: Tablets used from the bags; the rest: the damage spells of Searing Totem, the mana aura of Mana Tide Totem
DELETE FROM `spell_script_names` WHERE (`spell_id` BETWEEN 1422080 AND 1422107 AND `ScriptName` = 'spell_metro_book_grimoire') OR `ScriptName` IN ('spell_metro_book_exact_damage','spell_metro_book_exact_aura');
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1422080,'spell_metro_book_grimoire'),
(1422081,'spell_metro_book_grimoire'),
(1422082,'spell_metro_book_grimoire'),
(1422083,'spell_metro_book_grimoire'),
(1422084,'spell_metro_book_grimoire'),
(1422085,'spell_metro_book_grimoire'),
(1422086,'spell_metro_book_grimoire'),
(1422087,'spell_metro_book_grimoire'),
(1422088,'spell_metro_book_grimoire'),
(1422089,'spell_metro_book_grimoire'),
(1422090,'spell_metro_book_grimoire'),
(1422091,'spell_metro_book_grimoire'),
(1422092,'spell_metro_book_grimoire'),
(1422093,'spell_metro_book_grimoire'),
(1422094,'spell_metro_book_grimoire'),
(1422095,'spell_metro_book_grimoire'),
(1422096,'spell_metro_book_grimoire'),
(1422097,'spell_metro_book_grimoire'),
(1422098,'spell_metro_book_grimoire'),
(1422099,'spell_metro_book_grimoire'),
(1422100,'spell_metro_book_grimoire'),
(1422101,'spell_metro_book_grimoire'),
(1422102,'spell_metro_book_grimoire'),
(1422103,'spell_metro_book_grimoire'),
(1422104,'spell_metro_book_grimoire'),
(1422105,'spell_metro_book_grimoire'),
(1422106,'spell_metro_book_grimoire'),
(1422107,'spell_metro_book_grimoire'),
(3606,'spell_metro_book_exact_damage'),
(6350,'spell_metro_book_exact_damage'),
(6351,'spell_metro_book_exact_damage'),
(6352,'spell_metro_book_exact_damage'),
(10435,'spell_metro_book_exact_damage'),
(10436,'spell_metro_book_exact_damage'),
(16191,'spell_metro_book_exact_aura'),
(17355,'spell_metro_book_exact_aura'),
(17360,'spell_metro_book_exact_aura');
