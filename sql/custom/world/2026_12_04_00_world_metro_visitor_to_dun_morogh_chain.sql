-- Earthseer Farsen chain (Dun Morogh): A Visitor to Dun Morogh (96408) could not be taken, so the whole chain was dead.
--
-- 2026_10_24_50 made 96408 an optional breadcrumb for Farsen's Watch (BreadcrumbForQuestId = 96392, 96392 PrevQuestID = 0).
-- 2026_11_25_40 (missing Forever quests, batch 4) then set 96392 PrevQuestID = 96408. That is a deadlock:
--   - a breadcrumb can only be taken while its target quest can be taken (Player::SatisfyQuestBreadcrumbQuest)
--   - 96392 could only be taken after 96408 was turned in (Player::SatisfyQuestPreviousQuest)
-- so Beldin Steelgrill never offered 96408 and Farsen never offered 96392.
-- DBErrors.log: "Quest 96392 should not be unlocked by breadcrumb quest 96408".
-- Fix: restore the 2026_10_24_50 chain (breadcrumb stays optional, no previous-quest lock on 96392). Safe to run again.

INSERT INTO `quest_template_addon` (`ID`,`PrevQuestID`,`BreadcrumbForQuestId`) VALUES
(96408,0,96392),
(96392,0,0)
ON DUPLICATE KEY UPDATE `PrevQuestID` = VALUES(`PrevQuestID`), `BreadcrumbForQuestId` = VALUES(`BreadcrumbForQuestId`);
