# mod-book-of-knowledge: the Book of Knowledge. Stat scrolls add permanent points to a book that every character carries, shown
# in the BookOfKnowledge addon window. Replaces the buff of mod-stacking-scrolls (that module stays installed but unused).

option(BUILD_MOD_BOOK_OF_KNOWLEDGE "Build the mod-book-of-knowledge module" 1)
if(NOT BUILD_MOD_BOOK_OF_KNOWLEDGE)
  return()
endif()

add_library(mod-book-of-knowledge STATIC
  ${CMAKE_CURRENT_SOURCE_DIR}/BookOfKnowledge.cpp)

target_link_libraries(mod-book-of-knowledge
  PRIVATE
    trinity-core-interface
  PUBLIC
    game-interface)

set_target_properties(mod-book-of-knowledge
  PROPERTIES
    FOLDER "modules")

trinity_add_module(mod-book-of-knowledge AddSC_mod_book_of_knowledge
  CONFIGS
    ${CMAKE_CURRENT_SOURCE_DIR}/conf/mod_book_of_knowledge.conf.dist)
