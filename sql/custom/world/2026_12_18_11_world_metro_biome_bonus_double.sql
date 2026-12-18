-- Metro: metro_biome_spell_bonus.value FLOAT -> DOUBLE. FOR THE WORLD DATABASE (forever_world).
-- A FLOAT column is read back as text with 6 digits, so a spell id in `value` (kind 5 "also cast spell") came back rounded:
-- Yjn'raathma's Snowy Fire damage 1306934 was read as 1306930. DOUBLE keeps every digit (same fix as metro_creature_bonus in the
-- 97 file). The Yjn'raathma row is written again so it holds the exact id. Safe to run again.

ALTER TABLE `metro_biome_spell_bonus` MODIFY `value` DOUBLE NOT NULL DEFAULT 0;

UPDATE `metro_biome_spell_bonus` SET `value` = 1306934 WHERE `spell_id` = 1306933 AND `kind` = 5;

SELECT `spell_id`, `biome_id`, `kind`, `value` FROM `metro_biome_spell_bonus` WHERE `kind` = 5;
