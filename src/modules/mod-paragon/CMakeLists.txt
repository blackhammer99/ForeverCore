# mod-paragon: paragon leveling at the level cap. The XP bar keeps filling at level 60 and every time it fills you gain 1
# permanent talent point (hidden quests 993001-993500, the same system as mod-permanent-talent-scroll) but stay level 60.

option(BUILD_MOD_PARAGON "Build the mod-paragon module" 1)
if(NOT BUILD_MOD_PARAGON)
  return()
endif()

add_library(mod-paragon STATIC
  ${CMAKE_CURRENT_SOURCE_DIR}/Paragon.cpp)

target_link_libraries(mod-paragon
  PRIVATE
    trinity-core-interface
  PUBLIC
    game-interface)

set_target_properties(mod-paragon
  PROPERTIES
    FOLDER "modules")

trinity_add_module(mod-paragon AddSC_mod_paragon
  CONFIGS
    ${CMAKE_CURRENT_SOURCE_DIR}/conf/mod_paragon.conf.dist)
