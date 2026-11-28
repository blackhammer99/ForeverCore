-- Metro: Scroll of Ancient Portents (item 64005) / Talent (spell 81012), world side. FOR THE WORLD DATABASE (forever_world).
-- The item and spell are in sql/custom/hotfixes/2026_11_27_95_hotfixes_metro_talent_scroll.sql; the C++ is
-- src/modules/mod-permanent-talent-scroll.
--
-- 1) Hidden quests 991001-991255: quest 991000 + n is permanent talent point n. They have no giver and are never offered;
--    the scroll marks the next one rewarded and each is worth 1 talent point (TraitCurrencySource in the hotfix file).
--    Flags 1024 = tracking quest (never shown). Every other column keeps its default.
-- 2) spell_script_names: spell 81012 -> spell_permanent_talent_scroll.
-- 3) Scroll rewards: the end quest of every dungeon that has one on ForeverCore (Metro's rule: one chain per dungeon, the one that
--    concludes the dungeon's questing; one per faction where the factions have their own). Givers and boss drops checked in
--    forever_world 2026-11-27. 1 scroll each, in RewardItem1, or RewardItem2 where RewardItem1 already holds an item.
--    No dungeon quest at all on ForeverCore: The Shaper's Terrace, Krol'dok Stronghold, Karazhan Crypts, Demon Fall Canyon,
--    Manor Mistmantle. WoW Forever has no achievements, so AzerothCore's achievement 13 / 948 rewards are not ported.
-- 4) The scroll is taken off the AzerothCore quests that are not dungeon end quests (this file's first version gave it there).
-- Safe to run again.

DELETE FROM `quest_template` WHERE `ID` BETWEEN 991001 AND 991255;
INSERT INTO `quest_template` (`ID`,`QuestType`,`Flags`,`LogTitle`,`VerifiedBuild`) VALUES
(991001,2,1024,'Permanent Talent Point 1',0),
(991002,2,1024,'Permanent Talent Point 2',0),
(991003,2,1024,'Permanent Talent Point 3',0),
(991004,2,1024,'Permanent Talent Point 4',0),
(991005,2,1024,'Permanent Talent Point 5',0),
(991006,2,1024,'Permanent Talent Point 6',0),
(991007,2,1024,'Permanent Talent Point 7',0),
(991008,2,1024,'Permanent Talent Point 8',0),
(991009,2,1024,'Permanent Talent Point 9',0),
(991010,2,1024,'Permanent Talent Point 10',0),
(991011,2,1024,'Permanent Talent Point 11',0),
(991012,2,1024,'Permanent Talent Point 12',0),
(991013,2,1024,'Permanent Talent Point 13',0),
(991014,2,1024,'Permanent Talent Point 14',0),
(991015,2,1024,'Permanent Talent Point 15',0),
(991016,2,1024,'Permanent Talent Point 16',0),
(991017,2,1024,'Permanent Talent Point 17',0),
(991018,2,1024,'Permanent Talent Point 18',0),
(991019,2,1024,'Permanent Talent Point 19',0),
(991020,2,1024,'Permanent Talent Point 20',0),
(991021,2,1024,'Permanent Talent Point 21',0),
(991022,2,1024,'Permanent Talent Point 22',0),
(991023,2,1024,'Permanent Talent Point 23',0),
(991024,2,1024,'Permanent Talent Point 24',0),
(991025,2,1024,'Permanent Talent Point 25',0),
(991026,2,1024,'Permanent Talent Point 26',0),
(991027,2,1024,'Permanent Talent Point 27',0),
(991028,2,1024,'Permanent Talent Point 28',0),
(991029,2,1024,'Permanent Talent Point 29',0),
(991030,2,1024,'Permanent Talent Point 30',0),
(991031,2,1024,'Permanent Talent Point 31',0),
(991032,2,1024,'Permanent Talent Point 32',0),
(991033,2,1024,'Permanent Talent Point 33',0),
(991034,2,1024,'Permanent Talent Point 34',0),
(991035,2,1024,'Permanent Talent Point 35',0),
(991036,2,1024,'Permanent Talent Point 36',0),
(991037,2,1024,'Permanent Talent Point 37',0),
(991038,2,1024,'Permanent Talent Point 38',0),
(991039,2,1024,'Permanent Talent Point 39',0),
(991040,2,1024,'Permanent Talent Point 40',0),
(991041,2,1024,'Permanent Talent Point 41',0),
(991042,2,1024,'Permanent Talent Point 42',0),
(991043,2,1024,'Permanent Talent Point 43',0),
(991044,2,1024,'Permanent Talent Point 44',0),
(991045,2,1024,'Permanent Talent Point 45',0),
(991046,2,1024,'Permanent Talent Point 46',0),
(991047,2,1024,'Permanent Talent Point 47',0),
(991048,2,1024,'Permanent Talent Point 48',0),
(991049,2,1024,'Permanent Talent Point 49',0),
(991050,2,1024,'Permanent Talent Point 50',0),
(991051,2,1024,'Permanent Talent Point 51',0),
(991052,2,1024,'Permanent Talent Point 52',0),
(991053,2,1024,'Permanent Talent Point 53',0),
(991054,2,1024,'Permanent Talent Point 54',0),
(991055,2,1024,'Permanent Talent Point 55',0),
(991056,2,1024,'Permanent Talent Point 56',0),
(991057,2,1024,'Permanent Talent Point 57',0),
(991058,2,1024,'Permanent Talent Point 58',0),
(991059,2,1024,'Permanent Talent Point 59',0),
(991060,2,1024,'Permanent Talent Point 60',0),
(991061,2,1024,'Permanent Talent Point 61',0),
(991062,2,1024,'Permanent Talent Point 62',0),
(991063,2,1024,'Permanent Talent Point 63',0),
(991064,2,1024,'Permanent Talent Point 64',0),
(991065,2,1024,'Permanent Talent Point 65',0),
(991066,2,1024,'Permanent Talent Point 66',0),
(991067,2,1024,'Permanent Talent Point 67',0),
(991068,2,1024,'Permanent Talent Point 68',0),
(991069,2,1024,'Permanent Talent Point 69',0),
(991070,2,1024,'Permanent Talent Point 70',0),
(991071,2,1024,'Permanent Talent Point 71',0),
(991072,2,1024,'Permanent Talent Point 72',0),
(991073,2,1024,'Permanent Talent Point 73',0),
(991074,2,1024,'Permanent Talent Point 74',0),
(991075,2,1024,'Permanent Talent Point 75',0),
(991076,2,1024,'Permanent Talent Point 76',0),
(991077,2,1024,'Permanent Talent Point 77',0),
(991078,2,1024,'Permanent Talent Point 78',0),
(991079,2,1024,'Permanent Talent Point 79',0),
(991080,2,1024,'Permanent Talent Point 80',0),
(991081,2,1024,'Permanent Talent Point 81',0),
(991082,2,1024,'Permanent Talent Point 82',0),
(991083,2,1024,'Permanent Talent Point 83',0),
(991084,2,1024,'Permanent Talent Point 84',0),
(991085,2,1024,'Permanent Talent Point 85',0),
(991086,2,1024,'Permanent Talent Point 86',0),
(991087,2,1024,'Permanent Talent Point 87',0),
(991088,2,1024,'Permanent Talent Point 88',0),
(991089,2,1024,'Permanent Talent Point 89',0),
(991090,2,1024,'Permanent Talent Point 90',0),
(991091,2,1024,'Permanent Talent Point 91',0),
(991092,2,1024,'Permanent Talent Point 92',0),
(991093,2,1024,'Permanent Talent Point 93',0),
(991094,2,1024,'Permanent Talent Point 94',0),
(991095,2,1024,'Permanent Talent Point 95',0),
(991096,2,1024,'Permanent Talent Point 96',0),
(991097,2,1024,'Permanent Talent Point 97',0),
(991098,2,1024,'Permanent Talent Point 98',0),
(991099,2,1024,'Permanent Talent Point 99',0),
(991100,2,1024,'Permanent Talent Point 100',0),
(991101,2,1024,'Permanent Talent Point 101',0),
(991102,2,1024,'Permanent Talent Point 102',0),
(991103,2,1024,'Permanent Talent Point 103',0),
(991104,2,1024,'Permanent Talent Point 104',0),
(991105,2,1024,'Permanent Talent Point 105',0),
(991106,2,1024,'Permanent Talent Point 106',0),
(991107,2,1024,'Permanent Talent Point 107',0),
(991108,2,1024,'Permanent Talent Point 108',0),
(991109,2,1024,'Permanent Talent Point 109',0),
(991110,2,1024,'Permanent Talent Point 110',0),
(991111,2,1024,'Permanent Talent Point 111',0),
(991112,2,1024,'Permanent Talent Point 112',0),
(991113,2,1024,'Permanent Talent Point 113',0),
(991114,2,1024,'Permanent Talent Point 114',0),
(991115,2,1024,'Permanent Talent Point 115',0),
(991116,2,1024,'Permanent Talent Point 116',0),
(991117,2,1024,'Permanent Talent Point 117',0),
(991118,2,1024,'Permanent Talent Point 118',0),
(991119,2,1024,'Permanent Talent Point 119',0),
(991120,2,1024,'Permanent Talent Point 120',0),
(991121,2,1024,'Permanent Talent Point 121',0),
(991122,2,1024,'Permanent Talent Point 122',0),
(991123,2,1024,'Permanent Talent Point 123',0),
(991124,2,1024,'Permanent Talent Point 124',0),
(991125,2,1024,'Permanent Talent Point 125',0),
(991126,2,1024,'Permanent Talent Point 126',0),
(991127,2,1024,'Permanent Talent Point 127',0),
(991128,2,1024,'Permanent Talent Point 128',0),
(991129,2,1024,'Permanent Talent Point 129',0),
(991130,2,1024,'Permanent Talent Point 130',0),
(991131,2,1024,'Permanent Talent Point 131',0),
(991132,2,1024,'Permanent Talent Point 132',0),
(991133,2,1024,'Permanent Talent Point 133',0),
(991134,2,1024,'Permanent Talent Point 134',0),
(991135,2,1024,'Permanent Talent Point 135',0),
(991136,2,1024,'Permanent Talent Point 136',0),
(991137,2,1024,'Permanent Talent Point 137',0),
(991138,2,1024,'Permanent Talent Point 138',0),
(991139,2,1024,'Permanent Talent Point 139',0),
(991140,2,1024,'Permanent Talent Point 140',0),
(991141,2,1024,'Permanent Talent Point 141',0),
(991142,2,1024,'Permanent Talent Point 142',0),
(991143,2,1024,'Permanent Talent Point 143',0),
(991144,2,1024,'Permanent Talent Point 144',0),
(991145,2,1024,'Permanent Talent Point 145',0),
(991146,2,1024,'Permanent Talent Point 146',0),
(991147,2,1024,'Permanent Talent Point 147',0),
(991148,2,1024,'Permanent Talent Point 148',0),
(991149,2,1024,'Permanent Talent Point 149',0),
(991150,2,1024,'Permanent Talent Point 150',0),
(991151,2,1024,'Permanent Talent Point 151',0),
(991152,2,1024,'Permanent Talent Point 152',0),
(991153,2,1024,'Permanent Talent Point 153',0),
(991154,2,1024,'Permanent Talent Point 154',0),
(991155,2,1024,'Permanent Talent Point 155',0),
(991156,2,1024,'Permanent Talent Point 156',0),
(991157,2,1024,'Permanent Talent Point 157',0),
(991158,2,1024,'Permanent Talent Point 158',0),
(991159,2,1024,'Permanent Talent Point 159',0),
(991160,2,1024,'Permanent Talent Point 160',0),
(991161,2,1024,'Permanent Talent Point 161',0),
(991162,2,1024,'Permanent Talent Point 162',0),
(991163,2,1024,'Permanent Talent Point 163',0),
(991164,2,1024,'Permanent Talent Point 164',0),
(991165,2,1024,'Permanent Talent Point 165',0),
(991166,2,1024,'Permanent Talent Point 166',0),
(991167,2,1024,'Permanent Talent Point 167',0),
(991168,2,1024,'Permanent Talent Point 168',0),
(991169,2,1024,'Permanent Talent Point 169',0),
(991170,2,1024,'Permanent Talent Point 170',0),
(991171,2,1024,'Permanent Talent Point 171',0),
(991172,2,1024,'Permanent Talent Point 172',0),
(991173,2,1024,'Permanent Talent Point 173',0),
(991174,2,1024,'Permanent Talent Point 174',0),
(991175,2,1024,'Permanent Talent Point 175',0),
(991176,2,1024,'Permanent Talent Point 176',0),
(991177,2,1024,'Permanent Talent Point 177',0),
(991178,2,1024,'Permanent Talent Point 178',0),
(991179,2,1024,'Permanent Talent Point 179',0),
(991180,2,1024,'Permanent Talent Point 180',0),
(991181,2,1024,'Permanent Talent Point 181',0),
(991182,2,1024,'Permanent Talent Point 182',0),
(991183,2,1024,'Permanent Talent Point 183',0),
(991184,2,1024,'Permanent Talent Point 184',0),
(991185,2,1024,'Permanent Talent Point 185',0),
(991186,2,1024,'Permanent Talent Point 186',0),
(991187,2,1024,'Permanent Talent Point 187',0),
(991188,2,1024,'Permanent Talent Point 188',0),
(991189,2,1024,'Permanent Talent Point 189',0),
(991190,2,1024,'Permanent Talent Point 190',0),
(991191,2,1024,'Permanent Talent Point 191',0),
(991192,2,1024,'Permanent Talent Point 192',0),
(991193,2,1024,'Permanent Talent Point 193',0),
(991194,2,1024,'Permanent Talent Point 194',0),
(991195,2,1024,'Permanent Talent Point 195',0),
(991196,2,1024,'Permanent Talent Point 196',0),
(991197,2,1024,'Permanent Talent Point 197',0),
(991198,2,1024,'Permanent Talent Point 198',0),
(991199,2,1024,'Permanent Talent Point 199',0),
(991200,2,1024,'Permanent Talent Point 200',0),
(991201,2,1024,'Permanent Talent Point 201',0),
(991202,2,1024,'Permanent Talent Point 202',0),
(991203,2,1024,'Permanent Talent Point 203',0),
(991204,2,1024,'Permanent Talent Point 204',0),
(991205,2,1024,'Permanent Talent Point 205',0),
(991206,2,1024,'Permanent Talent Point 206',0),
(991207,2,1024,'Permanent Talent Point 207',0),
(991208,2,1024,'Permanent Talent Point 208',0),
(991209,2,1024,'Permanent Talent Point 209',0),
(991210,2,1024,'Permanent Talent Point 210',0),
(991211,2,1024,'Permanent Talent Point 211',0),
(991212,2,1024,'Permanent Talent Point 212',0),
(991213,2,1024,'Permanent Talent Point 213',0),
(991214,2,1024,'Permanent Talent Point 214',0),
(991215,2,1024,'Permanent Talent Point 215',0),
(991216,2,1024,'Permanent Talent Point 216',0),
(991217,2,1024,'Permanent Talent Point 217',0),
(991218,2,1024,'Permanent Talent Point 218',0),
(991219,2,1024,'Permanent Talent Point 219',0),
(991220,2,1024,'Permanent Talent Point 220',0),
(991221,2,1024,'Permanent Talent Point 221',0),
(991222,2,1024,'Permanent Talent Point 222',0),
(991223,2,1024,'Permanent Talent Point 223',0),
(991224,2,1024,'Permanent Talent Point 224',0),
(991225,2,1024,'Permanent Talent Point 225',0),
(991226,2,1024,'Permanent Talent Point 226',0),
(991227,2,1024,'Permanent Talent Point 227',0),
(991228,2,1024,'Permanent Talent Point 228',0),
(991229,2,1024,'Permanent Talent Point 229',0),
(991230,2,1024,'Permanent Talent Point 230',0),
(991231,2,1024,'Permanent Talent Point 231',0),
(991232,2,1024,'Permanent Talent Point 232',0),
(991233,2,1024,'Permanent Talent Point 233',0),
(991234,2,1024,'Permanent Talent Point 234',0),
(991235,2,1024,'Permanent Talent Point 235',0),
(991236,2,1024,'Permanent Talent Point 236',0),
(991237,2,1024,'Permanent Talent Point 237',0),
(991238,2,1024,'Permanent Talent Point 238',0),
(991239,2,1024,'Permanent Talent Point 239',0),
(991240,2,1024,'Permanent Talent Point 240',0),
(991241,2,1024,'Permanent Talent Point 241',0),
(991242,2,1024,'Permanent Talent Point 242',0),
(991243,2,1024,'Permanent Talent Point 243',0),
(991244,2,1024,'Permanent Talent Point 244',0),
(991245,2,1024,'Permanent Talent Point 245',0),
(991246,2,1024,'Permanent Talent Point 246',0),
(991247,2,1024,'Permanent Talent Point 247',0),
(991248,2,1024,'Permanent Talent Point 248',0),
(991249,2,1024,'Permanent Talent Point 249',0),
(991250,2,1024,'Permanent Talent Point 250',0),
(991251,2,1024,'Permanent Talent Point 251',0),
(991252,2,1024,'Permanent Talent Point 252',0),
(991253,2,1024,'Permanent Talent Point 253',0),
(991254,2,1024,'Permanent Talent Point 254',0),
(991255,2,1024,'Permanent Talent Point 255',0);

DELETE FROM `spell_script_names` WHERE `spell_id` = 81012 AND `ScriptName` = 'spell_permanent_talent_scroll';
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(81012,'spell_permanent_talent_scroll');

-- Not dungeon end quests: scroll removed (only where it is the scroll)
UPDATE `quest_template` SET `RewardItem2` = 0, `RewardAmount2` = 0 WHERE `ID` = 1267 AND `RewardItem2` = 64005; -- The Missing Diplomat
UPDATE `quest_template` SET `RewardItem2` = 0, `RewardAmount2` = 0 WHERE `ID` = 3525 AND `RewardItem2` = 64005; -- Extinguishing the Idol
UPDATE `quest_template` SET `RewardItem2` = 0, `RewardAmount2` = 0 WHERE `ID` = 7046 AND `RewardItem2` = 64005; -- The Scepter of Celebras
UPDATE `quest_template` SET `RewardItem1` = 0, `RewardAmount1` = 0 WHERE `ID` = 3512 AND `RewardItem1` = 64005; -- In Eranikus' Own Words
UPDATE `quest_template` SET `RewardItem2` = 0, `RewardAmount2` = 0 WHERE `ID` = 4743 AND `RewardItem2` = 64005; -- Seal of Ascension

-- Dungeon end quests: 1 scroll
UPDATE `quest_template` SET `RewardItem1` = 64005, `RewardAmount1` = 1 WHERE `ID` = 5761 AND `RewardItem1` IN (0,64005); -- Slaying the Beast (Ragefire Chasm: Taragaman's heart)
UPDATE `quest_template` SET `RewardItem1` = 64005, `RewardAmount1` = 1 WHERE `ID` = 914 AND `RewardItem1` IN (0,64005); -- Leaders of the Fang (Wailing Caverns)
UPDATE `quest_template` SET `RewardItem1` = 64005, `RewardAmount1` = 1 WHERE `ID` = 166 AND `RewardItem1` IN (0,64005); -- The Defias Brotherhood (Deadmines: VanCleef's head)
UPDATE `quest_template` SET `RewardItem2` = 64005, `RewardAmount2` = 1 WHERE `ID` = 1014 AND `RewardItem2` IN (0,64005); -- Arugal Must Die (Shadowfang Keep: Arugal's head; RewardItem1 keeps its item)
UPDATE `quest_template` SET `RewardItem1` = 64005, `RewardAmount1` = 1 WHERE `ID` = 1200 AND `RewardItem1` IN (0,64005); -- Blackfathom Villainy (Blackfathom Deeps, Alliance: Kelris's head)
UPDATE `quest_template` SET `RewardItem1` = 64005, `RewardAmount1` = 1 WHERE `ID` = 6561 AND `RewardItem1` IN (0,64005); -- Blackfathom Villainy (Blackfathom Deeps, Horde: Kelris's head)
UPDATE `quest_template` SET `RewardItem1` = 64005, `RewardAmount1` = 1 WHERE `ID` = 391 AND `RewardItem1` IN (0,64005); -- The Stockade Riots (The Stockade: Bazil Thredd's head)
UPDATE `quest_template` SET `RewardItem1` = 64005, `RewardAmount1` = 1 WHERE `ID` = 2841 AND `RewardItem1` IN (0,64005); -- Rig Wars (Gnomeregan, Alliance: Thermaplugg)
UPDATE `quest_template` SET `RewardItem1` = 64005, `RewardAmount1` = 1 WHERE `ID` = 2929 AND `RewardItem1` IN (0,64005); -- The Grand Betrayal (Gnomeregan, Horde: Thermaplugg)
UPDATE `quest_template` SET `RewardItem2` = 64005, `RewardAmount2` = 1 WHERE `ID` = 1101 AND `RewardItem2` IN (0,64005); -- The Crone of the Kraul (Razorfen Kraul, Alliance: Charlga; RewardItem1 keeps its item)
UPDATE `quest_template` SET `RewardItem2` = 64005, `RewardAmount2` = 1 WHERE `ID` = 1102 AND `RewardItem2` IN (0,64005); -- A Vengeful Fate (Razorfen Kraul, Horde: Charlga; RewardItem1 keeps its item)
UPDATE `quest_template` SET `RewardItem1` = 64005, `RewardAmount1` = 1 WHERE `ID` = 1053 AND `RewardItem1` IN (0,64005); -- In the Name of the Light (Scarlet Monastery, Alliance: Whitemane)
UPDATE `quest_template` SET `RewardItem1` = 64005, `RewardAmount1` = 1 WHERE `ID` = 1048 AND `RewardItem1` IN (0,64005); -- Into The Scarlet Monastery (Scarlet Monastery, Horde: Whitemane)
UPDATE `quest_template` SET `RewardItem2` = 64005, `RewardAmount2` = 1 WHERE `ID` = 3636 AND `RewardItem2` IN (0,64005); -- Bring the Light (Razorfen Downs, Alliance: Amnennar; RewardItem1 keeps its item)
UPDATE `quest_template` SET `RewardItem2` = 64005, `RewardAmount2` = 1 WHERE `ID` = 3341 AND `RewardItem2` IN (0,64005); -- Bring the End (Razorfen Downs, Horde: Amnennar's skull; RewardItem1 keeps its item)
UPDATE `quest_template` SET `RewardItem1` = 64005, `RewardAmount1` = 1 WHERE `ID` = 2278 AND `RewardItem1` IN (0,64005); -- The Platinum Discs (Uldaman: the Discs of Norgannon after Archaedas; slot 1 if free)
UPDATE `quest_template` SET `RewardItem2` = 64005, `RewardAmount2` = 1 WHERE `ID` = 2278 AND `RewardItem1` NOT IN (0,64005) AND `RewardItem2` IN (0,64005); -- The Platinum Discs (else slot 2)
UPDATE `quest_template` SET `RewardItem2` = 64005, `RewardAmount2` = 1 WHERE `ID` = 2770 AND `RewardItem2` IN (0,64005); -- Gahz'rilla (Zul'Farrak (no Classic quest for Chief Ukorz); RewardItem1 keeps its item)
UPDATE `quest_template` SET `RewardItem1` = 64005, `RewardAmount1` = 1 WHERE `ID` = 7065 AND `RewardItem1` IN (0,64005); -- Corruption of Earth and Seed (Maraudon, Alliance: Princess Theradras)
UPDATE `quest_template` SET `RewardItem1` = 64005, `RewardAmount1` = 1 WHERE `ID` = 7064 AND `RewardItem1` IN (0,64005); -- Corruption of Earth and Seed (Maraudon, Horde: Princess Theradras)
UPDATE `quest_template` SET `RewardItem2` = 64005, `RewardAmount2` = 1 WHERE `ID` = 3373 AND `RewardItem2` IN (0,64005); -- The Essence of Eranikus (Sunken Temple: starts from the Essence the Shade of Eranikus drops; RewardItem1 keeps its item)
UPDATE `quest_template` SET `RewardItem1` = 64005, `RewardAmount1` = 1 WHERE `ID` = 4004 AND `RewardItem1` IN (0,64005); -- The Princess Saved? (Blackrock Depths, Alliance: after Emperor Thaurissan)
UPDATE `quest_template` SET `RewardItem1` = 64005, `RewardAmount1` = 1 WHERE `ID` = 4363 AND `RewardItem1` IN (0,64005); -- The Princess's Surprise (Blackrock Depths, Horde: after Emperor Thaurissan)
UPDATE `quest_template` SET `RewardItem1` = 64005, `RewardAmount1` = 1 WHERE `ID` = 5081 AND `RewardItem1` IN (0,64005); -- Maxwell's Mission (Lower Blackrock Spire, Alliance: Overlord Wyrmthalak)
UPDATE `quest_template` SET `RewardItem1` = 64005, `RewardAmount1` = 1 WHERE `ID` = 4903 AND `RewardItem1` IN (0,64005); -- Warlord's Command (Lower Blackrock Spire, Horde: Overlord Wyrmthalak)
UPDATE `quest_template` SET `RewardItem1` = 64005, `RewardAmount1` = 1 WHERE `ID` = 7761 AND `RewardItem1` IN (0,64005); -- Blackhand's Command (Upper Blackrock Spire: General Drakkisath and the Orb of Command)
UPDATE `quest_template` SET `RewardItem1` = 64005, `RewardAmount1` = 1 WHERE `ID` = 5526 AND `RewardItem1` IN (0,64005); -- Shards of the Felvine (Dire Maul East: Alzzin the Wildshaper)
UPDATE `quest_template` SET `RewardItem1` = 64005, `RewardAmount1` = 1 WHERE `ID` = 7877 AND `RewardItem1` IN (0,64005); -- The Treasure of the Shen'dralar (Dire Maul West: after Prince Tortheldrin)
UPDATE `quest_template` SET `RewardItem1` = 64005, `RewardAmount1` = 1 WHERE `ID` = 7703 AND `RewardItem1` IN (0,64005); -- Unfinished Gordok Business (Dire Maul North: King Gordok tribute)
UPDATE `quest_template` SET `RewardItem1` = 64005, `RewardAmount1` = 1 WHERE `ID` = 5263 AND `RewardItem1` IN (0,64005); -- Above and Beyond (Stratholme Live: after Balnazzar's head)
UPDATE `quest_template` SET `RewardItem1` = 64005, `RewardAmount1` = 1 WHERE `ID` = 5125 AND `RewardItem1` IN (0,64005); -- Aurius' Reckoning (Stratholme Undead: Baron Rivendare)
UPDATE `quest_template` SET `RewardItem2` = 64005, `RewardAmount2` = 1 WHERE `ID` = 5466 AND `RewardItem2` IN (0,64005); -- The Lich, Ras Frostwhisper (Scholomance (no Classic quest for Gandling); RewardItem1 keeps its item)
UPDATE `quest_template` SET `RewardItem1` = 64005, `RewardAmount1` = 1 WHERE `ID` = 92422 AND `RewardItem1` IN (0,64005); -- The Wrath of Rath'mael (Ruins of Lordaeron: Rath'mael)
UPDATE `quest_template` SET `RewardItem1` = 64005, `RewardAmount1` = 1 WHERE `ID` = 96393 AND `RewardItem1` IN (0,64005); -- Old Ironforge Incursion (The Hall of Thanes: Durgen Dirgehammer)
UPDATE `quest_template` SET `RewardItem1` = 64005, `RewardAmount1` = 1 WHERE `ID` = 92459 AND `RewardItem1` IN (0,64005); -- Friend of the Kirin Tor (City of Dalaran, Alliance: Heart of Disruption (Shade of the Archmage))
UPDATE `quest_template` SET `RewardItem1` = 64005, `RewardAmount1` = 1 WHERE `ID` = 97287 AND `RewardItem1` IN (0,64005); -- Shrewd Negotiations (City of Dalaran, Horde: Heart of Disruption (Shade of the Archmage))
UPDATE `quest_template` SET `RewardItem1` = 64005, `RewardAmount1` = 1 WHERE `ID` = 96772 AND `RewardItem1` IN (0,64005); -- The Dragon's Journal (Alcaz Prison, Alliance: Blazeroar's journal)
UPDATE `quest_template` SET `RewardItem1` = 64005, `RewardAmount1` = 1 WHERE `ID` = 96335 AND `RewardItem1` IN (0,64005); -- The Man in the Iron Chains (Alcaz Prison, both factions: The Questioner)
UPDATE `quest_template` SET `RewardItem1` = 64005, `RewardAmount1` = 1 WHERE `ID` = 98824 AND `RewardItem1` IN (0,64005); -- Prehistoric Prism (Excavation Site: Wetlands, Alliance: end of the relic chain)
UPDATE `quest_template` SET `RewardItem1` = 64005, `RewardAmount1` = 1 WHERE `ID` = 98823 AND `RewardItem1` IN (0,64005); -- Earthen Echo (Excavation Site: Wetlands, Horde: end of the relic chain)
UPDATE `quest_template` SET `RewardItem1` = 64005, `RewardAmount1` = 1 WHERE `ID` = 95791 AND `RewardItem1` IN (0,64005); -- The Saltseer Captain (The Drowned City: Captain Dreadrise (no quest for Min'loth))
UPDATE `quest_template` SET `RewardItem1` = 64005, `RewardAmount1` = 1 WHERE `ID` = 92069 AND `RewardItem1` IN (0,64005); -- Claws That Rend, Tusks that Gore (Blackmaw Hold: Bonesnout and Withermaw (no quest for the last boss))
