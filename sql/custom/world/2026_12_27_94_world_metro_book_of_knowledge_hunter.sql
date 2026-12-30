-- Metro: Book of Knowledge, the Class chapter for Hunter, world side. FOR THE WORLD DATABASE (forever_world).
-- 25 Guides of Empowered spells, and the books that teach a spell: once it is known, their drops become the empowered Guide.
-- Guide: Multi-Shot V would teach 25294, which Forever does not have (one rank only), so for every Hunter who knows Multi-Shot (2643) the
-- drop becomes the empowered Multi-Shot. Tables and columns: see 2026_12_26_96 and 2026_12_27_00.
-- pet = 1 (the Pet page) means any beast of a Hunter. This needs the BookOfKnowledge.cpp of the same day: with an older one the page
-- is in the book but gives the pet nothing, and everything else works.
-- Not in on purpose: Aspect of the Monkey and Deterrence (would reach immunity without a cap), Aspect of the Cheetah and the Pack,
-- Scorpid Sting and Wing Clip (nothing worth 2 %), Lacerating Strikes (grows with Mongoose Bite). Drop chances are not touched.
-- Safe to run again.

REPLACE INTO `metro_book_class` (`class`,`singular`,`plural`) VALUES
(3,'Guide','Guides');

DELETE FROM `metro_book_class_page` WHERE `item` BETWEEN 998250 AND 998274;
INSERT INTO `metro_book_class_page` (`item`,`class`,`sort`,`spell`,`aura`,`pet`,`pet2`,`percent`,`weight`,`name`,`text`) VALUES
(998250,3,1,3044,1422500,0,0,2,1,'Arcane Shot','Increases the damage of your Arcane Shot.'),
(998251,3,2,2643,1422501,0,0,2,1,'Multi-Shot','Increases the damage of your Multi-Shot.'),
(998252,3,3,19434,1422502,0,0,2,1,'Aimed Shot','Increases the damage of your Aimed Shot.'),
(998253,3,4,1310687,1422503,0,0,2,1,'Sniper Shot','Increases the damage of your Sniper Shot.'),
(998254,3,5,19503,1422504,0,0,2,1,'Scatter Shot','Increases the damage of your Scatter Shot.'),
(998255,3,6,1510,1422505,0,0,2,1,'Volley','Increases the damage of your Volley.'),
(998256,3,7,1978,1422506,0,0,2,1,'Serpent Sting','Increases the damage of your Serpent Sting.'),
(998257,3,8,3034,1422507,0,0,2,1,'Viper Sting','Increases the mana your Viper Sting drains.'),
(998258,3,9,2973,1422508,0,0,2,1,'Raptor Strike','Increases the damage of your Raptor Strike.'),
(998259,3,10,1495,1422509,0,0,2,1,'Mongoose Bite','Increases the damage of your Mongoose Bite.'),
(998260,3,11,19306,1422510,0,0,2,1,'Counterattack','Increases the damage of your Counterattack.'),
(998261,3,12,1317257,1422511,0,0,2,1,'Strider Kick','Increases the damage of your Strider Kick.'),
(998262,3,13,13795,1422512,0,0,2,1,'Immolation Trap','Increases the damage of your Immolation Trap.'),
(998263,3,14,13813,1422513,0,0,2,1,'Explosive Trap','Increases all damage of your Explosive Trap.'),
(998264,3,15,1499,1422514,0,0,2,1,'Freezing Trap','Increases how long your Freezing Trap holds its target.'),
(998265,3,16,883,1422515,1,0,2,1,'Pet','Increases the damage and health of your pet.'),
(998266,3,17,136,1422516,0,0,2,1,'Mend Pet','Increases the healing of your Mend Pet.'),
(998267,3,18,19574,1422517,0,0,2,1,'Bestial Wrath','Increases the damage bonus your Bestial Wrath gives your pet.'),
(998268,3,19,1293241,1422518,0,0,2,1,'Summon Hawk','Increases the damage of the dive of your Summon Hawk.'),
(998269,3,20,13165,1422519,0,0,2,1,'Aspect of the Hawk','Increases the ranged attack power from your Aspect of the Hawk.'),
(998270,3,21,13161,1422520,0,0,2,1,'Aspect of the Beast','Increases the melee attack power from your Aspect of the Beast.'),
(998271,3,22,20043,1422521,0,0,2,1,'Aspect of the Wild','Increases the Nature resistance from your Aspect of the Wild.'),
(998272,3,23,1299346,1422522,0,0,2,1,'Trueshot Aura','Increases the ranged attack power from your Trueshot Aura.'),
(998273,3,24,3045,1422523,0,0,2,1,'Rapid Fire','Increases the attack speed from your Rapid Fire.'),
(998274,3,25,1130,1422524,0,0,2,1,'Hunter''s Mark','Increases the ranged attack power your Hunter''s Mark gives against the target.');

DELETE FROM `metro_book_class_spell` WHERE `item` BETWEEN 998250 AND 998274;
INSERT INTO `metro_book_class_spell` (`spell`,`item`) VALUES
(20043,998271),
(20190,998271);

REPLACE INTO `metro_book_spellbook` (`item`,`spell`,`page`,`comment`) VALUES
(21304,2643,998251,'Guide: Multi-Shot V'),
(21306,25295,998256,'Guide: Serpent Sting IX'),
(21307,25296,998269,'Guide: Aspect of the Hawk VII');

-- 1422460-1422484: used from the bags; the rest: the exact spells above
DELETE FROM `spell_script_names` WHERE (`spell_id` BETWEEN 1422460 AND 1422484 AND `ScriptName` = 'spell_metro_book_grimoire')
  OR (`spell_id` IN (20043,20190) AND `ScriptName` LIKE 'spell_metro_book_exact_%');
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1422460,'spell_metro_book_grimoire'),
(1422461,'spell_metro_book_grimoire'),
(1422462,'spell_metro_book_grimoire'),
(1422463,'spell_metro_book_grimoire'),
(1422464,'spell_metro_book_grimoire'),
(1422465,'spell_metro_book_grimoire'),
(1422466,'spell_metro_book_grimoire'),
(1422467,'spell_metro_book_grimoire'),
(1422468,'spell_metro_book_grimoire'),
(1422469,'spell_metro_book_grimoire'),
(1422470,'spell_metro_book_grimoire'),
(1422471,'spell_metro_book_grimoire'),
(1422472,'spell_metro_book_grimoire'),
(1422473,'spell_metro_book_grimoire'),
(1422474,'spell_metro_book_grimoire'),
(1422475,'spell_metro_book_grimoire'),
(1422476,'spell_metro_book_grimoire'),
(1422477,'spell_metro_book_grimoire'),
(1422478,'spell_metro_book_grimoire'),
(1422479,'spell_metro_book_grimoire'),
(1422480,'spell_metro_book_grimoire'),
(1422481,'spell_metro_book_grimoire'),
(1422482,'spell_metro_book_grimoire'),
(1422483,'spell_metro_book_grimoire'),
(1422484,'spell_metro_book_grimoire'),
(20043,'spell_metro_book_exact_aura'),
(20190,'spell_metro_book_exact_aura');
