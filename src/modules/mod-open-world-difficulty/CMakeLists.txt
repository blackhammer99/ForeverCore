# mod-open-world-difficulty: creature health, damage, healing, mana, armor and attack speed multipliers, open world only.
# Ported from the AzerothCore mod-open-world-difficulty module (Metro's settings).

option(BUILD_MOD_OPEN_WORLD_DIFFICULTY "Build the mod-open-world-difficulty module" 1)
if(NOT BUILD_MOD_OPEN_WORLD_DIFFICULTY)
  return()
endif()

add_library(mod-open-world-difficulty STATIC
  ${CMAKE_CURRENT_SOURCE_DIR}/OpenWorldDifficulty.cpp)

target_link_libraries(mod-open-world-difficulty
  PRIVATE
    trinity-core-interface
  PUBLIC
    game-interface)

set_target_properties(mod-open-world-difficulty
  PROPERTIES
    FOLDER "modules")

trinity_add_module(mod-open-world-difficulty AddSC_mod_open_world_difficulty
  CONFIGS
    ${CMAKE_CURRENT_SOURCE_DIR}/conf/mod_open_world_difficulty.conf.dist)
