# mod-random-enchants: random enchantments on looted, crafted and quest reward items.
# Ported from the AzerothCore mod-random-enchants module (Metro's version).

option(BUILD_MOD_RANDOM_ENCHANTS "Build the mod-random-enchants module" 1)
if(NOT BUILD_MOD_RANDOM_ENCHANTS)
  return()
endif()

add_library(mod-random-enchants STATIC
  ${CMAKE_CURRENT_SOURCE_DIR}/RandomEnchants.cpp)

target_link_libraries(mod-random-enchants
  PRIVATE
    trinity-core-interface
  PUBLIC
    game-interface)

set_target_properties(mod-random-enchants
  PROPERTIES
    FOLDER "modules")

trinity_add_module(mod-random-enchants AddSC_mod_random_enchants
  CONFIGS
    ${CMAKE_CURRENT_SOURCE_DIR}/conf/random_enchants.conf.dist)
