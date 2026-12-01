-- Metro: Jewelcrafting skill tiers. FOR THE WORLD DATABASE (forever_world).
-- The client's prototype Jewelcrafting (SkillLine 2933 / child 2934) has SkillRaceClassInfo rows 2508 and 2509 that point at
-- SkillTiers 577 and 578. Neither exists in skill_tiers (checked 2026-11-30: only 41 of 41/577/578 is there), so the core
-- treats the profession as a level-based skill and a trainer rank spell would not set the 75/150/225/300 cap.
-- 577 and 578 copy tier 41 (Blacksmithing, Mining, Alchemy and the other primary professions) exactly. skill_tiers is a
-- server-only table: no hotfix needed. Restart the worldserver after running. Safe to run again.

DELETE FROM `skill_tiers` WHERE `ID` IN (577, 578);
INSERT INTO `skill_tiers` (`ID`,`Value1`,`Value2`,`Value3`,`Value4`,`Value5`,`Value6`,`Value7`,`Value8`,`Value9`,`Value10`,`Value11`,`Value12`,`Value13`,`Value14`,`Value15`,`Value16`) VALUES
(577,75,150,225,300,375,450,525,600,700,800,900,1000,0,0,0,0),
(578,75,150,225,300,375,450,525,600,700,800,900,1000,0,0,0,0);
