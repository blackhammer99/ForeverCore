# mod-item-upgrade: Stones of Empowerment (items 990103-990107) cast Empower Item (spells 1420202-1420206) on gear and raise its
# item level through item bonus lists 61001-61290 (+1 to +290 item levels). Stats, armor and weapon damage follow the item
# level in the WoW Forever client, so the tooltip and the character sheet update by themselves.

option(BUILD_MOD_ITEM_UPGRADE "Build the mod-item-upgrade module" 1)
if(NOT BUILD_MOD_ITEM_UPGRADE)
  return()
endif()

add_library(mod-item-upgrade STATIC
  ${CMAKE_CURRENT_SOURCE_DIR}/ItemUpgrade.cpp)

target_link_libraries(mod-item-upgrade
  PRIVATE
    trinity-core-interface
  PUBLIC
    game-interface)

set_target_properties(mod-item-upgrade
  PROPERTIES
    FOLDER "modules")

trinity_add_module(mod-item-upgrade AddSC_mod_item_upgrade
  CONFIGS
    ${CMAKE_CURRENT_SOURCE_DIR}/conf/item_upgrade.conf.dist)
