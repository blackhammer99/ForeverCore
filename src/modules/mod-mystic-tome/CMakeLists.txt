# mod-mystic-tome: the Mystic Tome (Enchanting), the bank-anywhere book ported from Metro's AzerothCore Mystic Tome.
# Using it (spell 1422002) opens your bank, through an invisible, unclickable helper banker (990002) that follows you.

option(BUILD_MOD_MYSTIC_TOME "Build the mod-mystic-tome module" 1)
if(NOT BUILD_MOD_MYSTIC_TOME)
  return()
endif()

add_library(mod-mystic-tome STATIC
  ${CMAKE_CURRENT_SOURCE_DIR}/MysticTome.cpp)

target_link_libraries(mod-mystic-tome
  PRIVATE
    trinity-core-interface
  PUBLIC
    game-interface)

set_target_properties(mod-mystic-tome
  PROPERTIES
    FOLDER "modules")

trinity_add_module(mod-mystic-tome AddSC_mod_mystic_tome)
