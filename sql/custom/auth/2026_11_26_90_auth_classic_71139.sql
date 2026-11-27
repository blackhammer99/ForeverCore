-- WoW Forever client 1.60.1.71139 (local install, .build.info on 25 November 2026). Added locally, not yet in upstream ForeverCore.
-- Realm 70 stays on its own gamebuild. A 71139 client sees and joins it because bnetserver.conf and worldserver.conf have 71139 in
-- Realm.AlsoAcceptBuilds; this row lets bnetserver and worldserver accept that client.
-- No auth key is known for 71139: keep Network.SkipBuildAuthKeyCheck = 1 in worldserver.conf.
-- bnetserver and worldserver read build_info only at startup: restart both once after this update. Safe to run again.
DELETE FROM `build_info` WHERE `build`=71139;
INSERT INTO `build_info` (`build`,`majorVersion`,`minorVersion`,`bugfixVersion`,`hotfixVersion`) VALUES
(71139,1,60,1,NULL);
