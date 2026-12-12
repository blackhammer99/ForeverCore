-- Metro: Classic-style Horde shaman totems. FOR THE WORLD DATABASE (forever_world).
-- Orc (RaceID 2) and Troll (RaceID 8) totems use the same models as Tauren (RaceID 6), the way all Horde totems looked in Classic.
-- Totem.cpp asks SpellMgr::GetModelForTotem(spell, race), which reads `spell_totem_model` once at server start.
-- Only spells that already have a Tauren row are changed (all 25 Orc/Troll pairs). 188592 (Orc-only row, 59800) is left alone.
-- Totem spells with no row in this table already use their creature's default model for every race, so they need nothing.
-- Safe to run again.
--
-- To undo: set Orc rows back to 30756 (air) / 30757 (earth) / 30758 (fire) / 30759 (water)
--          and Troll rows back to 30760 (air) / 30761 (earth) / 30762 (fire) / 30763 (water).
--          Tauren models: 4590 (air) / 4588 (earth) / 4589 (fire) / 4587 (water).

UPDATE `spell_totem_model` AS o
JOIN `spell_totem_model` AS t ON t.`SpellID` = o.`SpellID` AND t.`RaceID` = 6
SET o.`DisplayID` = t.`DisplayID`
WHERE o.`RaceID` IN (2, 8);
