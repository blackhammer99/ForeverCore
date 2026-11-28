# mod-permanent-talent-scroll: Scroll of Ancient Portents (item 64005) casts Talent (spell 81012) for 1 permanent talent point,
# up to 255. Ported from Metro's AzerothCore lua_scripts/permanent_talent_scroll.lua.

option(BUILD_MOD_PERMANENT_TALENT_SCROLL "Build the mod-permanent-talent-scroll module" 1)
if(NOT BUILD_MOD_PERMANENT_TALENT_SCROLL)
  return()
endif()

add_library(mod-permanent-talent-scroll STATIC
  ${CMAKE_CURRENT_SOURCE_DIR}/PermanentTalentScroll.cpp)

target_link_libraries(mod-permanent-talent-scroll
  PRIVATE
    trinity-core-interface
  PUBLIC
    game-interface)

set_target_properties(mod-permanent-talent-scroll
  PROPERTIES
    FOLDER "modules")

trinity_add_module(mod-permanent-talent-scroll AddSC_mod_permanent_talent_scroll)
