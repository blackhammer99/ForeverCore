# mod-jewelcrafting: Jewelcrafting systems that are not plain recipes.
#   ScrapGear.cpp   Scrap Gear (spell 1420207) breaks weapons and armor into Brilliant Glass (990109), returns socketed gems and
#                   refunds part of an item's Empowerment as Stones of Empowerment. Holds AddSC_mod_jewelcrafting.
#   GemEffects.cpp  gem effects the core does not have (Renewal: a share of the damage you deal heals you).
#   AncientOrbs.cpp Ancient Orbs: fully stackable area gems (count x value), and the designs Scrap Gear hands out.
#   AncientCharms.cpp Ancient Charms (on-use effects as bag items with one shared cooldown) and the biome bonuses
#                   the client only names in tooltips (doubled in Snowy areas and the like).
#   ShieldEnchants.cpp shield enchant formulas (Enchanting) that Scrap Gear hands out.
#   CreatureTypeBonuses.cpp creature families and the bonuses against them (Earth Elementals, Undead, Naga ...).
#   CharmEffects.cpp rules of the creature-type charms (Devilsaur Glare, Flamebreak, Sayaad Charm, Tidal Charm).
#   AncientOrbProcs.cpp proc rates of the Ancient Orbs that copy an item's proc (procs per minute or chance x orb count).

option(BUILD_MOD_JEWELCRAFTING "Build the mod-jewelcrafting module" 1)
if(NOT BUILD_MOD_JEWELCRAFTING)
  return()
endif()

add_library(mod-jewelcrafting STATIC
  ${CMAKE_CURRENT_SOURCE_DIR}/ScrapGear.cpp
  ${CMAKE_CURRENT_SOURCE_DIR}/GemEffects.cpp
  ${CMAKE_CURRENT_SOURCE_DIR}/AncientOrbs.cpp
  ${CMAKE_CURRENT_SOURCE_DIR}/AncientCharms.cpp
  ${CMAKE_CURRENT_SOURCE_DIR}/ShieldEnchants.cpp
  ${CMAKE_CURRENT_SOURCE_DIR}/CreatureTypeBonuses.cpp
  ${CMAKE_CURRENT_SOURCE_DIR}/AncientOrbProcs.cpp
  ${CMAKE_CURRENT_SOURCE_DIR}/CharmEffects.cpp)

target_link_libraries(mod-jewelcrafting
  PRIVATE
    trinity-core-interface
  PUBLIC
    game-interface)

set_target_properties(mod-jewelcrafting
  PROPERTIES
    FOLDER "modules")

trinity_add_module(mod-jewelcrafting AddSC_mod_jewelcrafting)
