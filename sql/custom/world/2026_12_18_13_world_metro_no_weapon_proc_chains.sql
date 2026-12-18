-- Metro: withdrawn (18 Dec 2026). This file briefly stopped weapon proc spells from rolling weapon procs themselves
-- (Strength of Stone chaining into more Strength of Stone); the chains are wanted, so nothing is changed. If an earlier
-- version of this file already ran, its table is removed here. FOR THE WORLD DATABASE (forever_world). Safe to run again.

DROP TABLE IF EXISTS `metro_spell_no_weapon_procs`;
