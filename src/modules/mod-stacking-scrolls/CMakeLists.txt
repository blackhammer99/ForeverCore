# mod-stacking-scrolls: Scrolls of Agility, Strength, Intellect, Spirit and Stamina cast one stacking spell per stat
# (80899-80903), +1 per read, ported from Metro's AzerothCore scrolls. Past the 255-stack limit each read still adds +1.

option(BUILD_MOD_STACKING_SCROLLS "Build the mod-stacking-scrolls module" 1)
if(NOT BUILD_MOD_STACKING_SCROLLS)
  return()
endif()

add_library(mod-stacking-scrolls STATIC
  ${CMAKE_CURRENT_SOURCE_DIR}/StackingScrolls.cpp)

target_link_libraries(mod-stacking-scrolls
  PRIVATE
    trinity-core-interface
  PUBLIC
    game-interface)

set_target_properties(mod-stacking-scrolls
  PROPERTIES
    FOLDER "modules")

trinity_add_module(mod-stacking-scrolls AddSC_mod_stacking_scrolls)
