# mod-profession-experience: crafting, gathering and fishing give a small amount of experience. Port of the AzerothCore
# mod-profession-experience module (same settings, same formula). Needs the three Metro core hooks
# (OnUpdateCraftingSkill / OnUpdateGatheringSkill / OnUpdateFishingSkill in ScriptMgr).

option(BUILD_MOD_PROFESSION_EXPERIENCE "Build the mod-profession-experience module" 1)
if(NOT BUILD_MOD_PROFESSION_EXPERIENCE)
  return()
endif()

add_library(mod-profession-experience STATIC
  ${CMAKE_CURRENT_SOURCE_DIR}/ProfessionExperience.cpp)

target_link_libraries(mod-profession-experience
  PRIVATE
    trinity-core-interface
  PUBLIC
    game-interface)

set_target_properties(mod-profession-experience
  PROPERTIES
    FOLDER "modules")

trinity_add_module(mod-profession-experience AddSC_mod_profession_experience
  CONFIGS
    ${CMAKE_CURRENT_SOURCE_DIR}/conf/mod_profession_experience.conf.dist)
