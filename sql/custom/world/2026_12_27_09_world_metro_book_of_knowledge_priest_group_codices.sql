-- Metro: Book of Knowledge, the Priest's group Codices count for the book. FOR THE WORLD DATABASE (forever_world).
-- The first copy still teaches its Prayer. Once the Prayer is known, the same drop becomes an empowered Codex (this replaces what the
-- comment in 2026_12_27_07 says about these three):
--   Codex: Prayer of Fortitude (17413) and Prayer of Fortitude II (17414)  ->  Codex of Empowered Power Word: Fortitude (998170)
--   Codex: Prayer of Shadow Protection (22393)                             ->  Codex of Empowered Shadow Protection (998172)
-- They dropped far too often for that: up to 0.63 from dungeon creatures, doubled by our rate for blue items (Rate.Drop.Item.Rare = 2), so a
-- full clear of Blackrock Spire gave about 2.75 Prayer of Fortitude II. Now 0.02 at most, 0.04 % with the rate: a little under the 0.05 %
-- of the book's own Codices from trash. Lower chances stay as they are.
-- Not touched: Lord Kazzak (12397) and the shared raid boss list (reference 30171, one of many items).
-- A later file that adds these items again brings its own chance: run the UPDATE again in a new file then. Safe to run again.

REPLACE INTO `metro_book_spellbook` (`item`,`spell`,`page`,`comment`) VALUES
(17413,21562,998170,'Codex: Prayer of Fortitude'),
(17414,21564,998170,'Codex: Prayer of Fortitude II'),
(22393,27683,998172,'Codex: Prayer of Shadow Protection');

UPDATE `creature_loot_template` SET `Chance` = 0.02 WHERE `ItemType` = 0 AND `Item` IN (17413,17414,22393) AND `Chance` > 0.02 AND `Entry` <> 12397;
