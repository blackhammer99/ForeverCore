-- Metro: Book of Knowledge, the Class chapter for Priest, world side. FOR THE WORLD DATABASE (forever_world).
-- 23 Codices of Empowered spells, and the three Codices that teach a spell: once it is known, their drops become the empowered Codex.
-- Tables and columns: see 2026_12_26_96 and 2026_12_27_00. No C++ change is needed.
-- Not in on purpose: racial spells, Binding Heal and Lightwell (nobody can learn them), Power Infusion and Shadowform. The group Codices
-- (Prayer of Fortitude 17413 and 17414, Prayer of Shadow Protection 22393) only teach their Prayer and never count for the book.
-- Loot tables are not changed. Safe to run again.

REPLACE INTO `metro_book_class` (`class`,`singular`,`plural`) VALUES
(5,'Codex','Codices');

DELETE FROM `metro_book_class_page` WHERE `item` BETWEEN 998150 AND 998172;
INSERT INTO `metro_book_class_page` (`item`,`class`,`sort`,`spell`,`aura`,`pet`,`pet2`,`percent`,`weight`,`name`,`text`) VALUES
(998150,5,1,585,1422290,0,0,2,1,'Smite','Increases the damage of your Smite.'),
(998151,5,2,14914,1422291,0,0,2,1,'Holy Fire','Increases all damage of your Holy Fire.'),
(998152,5,3,15237,1422292,0,0,2,1,'Holy Nova','Increases the damage and healing of your Holy Nova.'),
(998153,5,4,402174,1422293,0,0,2,1,'Penance','Increases the damage and healing of your Penance.'),
(998154,5,5,8092,1422294,0,0,2,1,'Mind Blast','Increases the damage of your Mind Blast.'),
(998155,5,6,589,1422295,0,0,2,1,'Shadow Word Pain','Increases the damage of your Shadow Word Pain.'),
(998156,5,7,1309595,1422296,0,0,2,1,'Shadow Word Death','Increases the damage of your Shadow Word Death, not what it costs you.'),
(998157,5,8,15407,1422297,0,0,2,1,'Mind Flay','Increases the damage of your Mind Flay.'),
(998158,5,9,2944,1422298,0,0,2,1,'Devouring Plague','Increases the damage and healing of your Devouring Plague.'),
(998159,5,10,15286,1422299,0,0,2,1,'Vampiric Embrace','Increases the healing from your Vampiric Embrace.'),
(998160,5,11,8129,1422300,0,0,2,1,'Mana Burn','Increases the mana your Mana Burn destroys, and with it the damage.'),
(998161,5,12,605,1422301,0,0,2,1,'Mind Control','Increases the duration of your Mind Control.'),
(998162,5,13,2050,1422302,0,0,2,1,'Heal','Increases the healing of your Lesser Heal and Heal.'),
(998163,5,14,2060,1422303,0,0,2,1,'Greater Heal','Increases the healing of your Greater Heal.'),
(998164,5,15,2061,1422304,0,0,2,1,'Flash Heal','Increases the healing of your Flash Heal.'),
(998165,5,16,139,1422305,0,0,2,1,'Renew','Increases the healing of your Renew.'),
(998166,5,17,596,1422306,0,0,2,1,'Prayer of Healing','Increases the healing of your Prayer of Healing.'),
(998167,5,18,401859,1422307,0,0,2,1,'Prayer of Mending','Increases the healing of your Prayer of Mending.'),
(998168,5,19,17,1422308,0,0,2,1,'Power Word Shield','Increases the damage your Power Word Shield absorbs.'),
(998169,5,20,588,1422309,0,0,2,1,'Inner Fire','Increases the armor from your Inner Fire.'),
(998170,5,21,1243,1422310,0,0,2,1,'Power Word Fortitude','Increases the Stamina from your Power Word and Prayer of Fortitude.'),
(998171,5,22,14752,1422311,0,0,2,1,'Divine Spirit','Increases the Spirit from your Divine Spirit and Prayer of Spirit.'),
(998172,5,23,976,1422312,0,0,2,1,'Shadow Protection','Increases the resistance from your Shadow Protection and its Prayer.');

REPLACE INTO `metro_book_spellbook` (`item`,`spell`,`page`,`comment`) VALUES
(21284,25314,998163,'Codex of Greater Heal V'),
(21285,25315,998165,'Codex of Renew X'),
(21287,25316,998166,'Codex of Prayer of Healing V');

-- 1422260-1422282: Codices used from the bags. Devouring Plague heals for its damage, which already has the bonus: not twice.
DELETE FROM `spell_script_names` WHERE (`spell_id` BETWEEN 1422260 AND 1422282 AND `ScriptName` = 'spell_metro_book_grimoire')
  OR (`spell_id` IN (2944,19276,19277,19278,19279,19280) AND `ScriptName` = 'spell_metro_book_leech');
INSERT INTO `spell_script_names` (`spell_id`,`ScriptName`) VALUES
(1422260,'spell_metro_book_grimoire'),
(1422261,'spell_metro_book_grimoire'),
(1422262,'spell_metro_book_grimoire'),
(1422263,'spell_metro_book_grimoire'),
(1422264,'spell_metro_book_grimoire'),
(1422265,'spell_metro_book_grimoire'),
(1422266,'spell_metro_book_grimoire'),
(1422267,'spell_metro_book_grimoire'),
(1422268,'spell_metro_book_grimoire'),
(1422269,'spell_metro_book_grimoire'),
(1422270,'spell_metro_book_grimoire'),
(1422271,'spell_metro_book_grimoire'),
(1422272,'spell_metro_book_grimoire'),
(1422273,'spell_metro_book_grimoire'),
(1422274,'spell_metro_book_grimoire'),
(1422275,'spell_metro_book_grimoire'),
(1422276,'spell_metro_book_grimoire'),
(1422277,'spell_metro_book_grimoire'),
(1422278,'spell_metro_book_grimoire'),
(1422279,'spell_metro_book_grimoire'),
(1422280,'spell_metro_book_grimoire'),
(1422281,'spell_metro_book_grimoire'),
(1422282,'spell_metro_book_grimoire'),
(2944,'spell_metro_book_leech'),
(19276,'spell_metro_book_leech'),
(19277,'spell_metro_book_leech'),
(19278,'spell_metro_book_leech'),
(19279,'spell_metro_book_leech'),
(19280,'spell_metro_book_leech');
