# mod-eternal-belt-buckle: Eternal Belt Buckle (item 990102) casts spell 1420201 on a piece of gear and adds one prismatic socket
# through item bonus list 60010 (the WoW Forever client no longer draws socket enchantments, it draws bonus-list sockets).

option(BUILD_MOD_ETERNAL_BELT_BUCKLE "Build the mod-eternal-belt-buckle module" 1)
if(NOT BUILD_MOD_ETERNAL_BELT_BUCKLE)
  return()
endif()

add_library(mod-eternal-belt-buckle STATIC
  ${CMAKE_CURRENT_SOURCE_DIR}/EternalBeltBuckle.cpp)

target_link_libraries(mod-eternal-belt-buckle
  PRIVATE
    trinity-core-interface
  PUBLIC
    game-interface)

set_target_properties(mod-eternal-belt-buckle
  PROPERTIES
    FOLDER "modules")

trinity_add_module(mod-eternal-belt-buckle AddSC_mod_eternal_belt_buckle)
