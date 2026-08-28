qt_add_qml_module(Core
    URI Core
    VERSION 1.0

    SOURCES
    LogsFilter.cpp
    LogsFilter.h
)

#add_library(Core
 #   LogsFilter.cpp
  #  LogsFilter.h
#)

target_link_libraries(Core
    PUBLIC Qt6::Core
)

target_include_directories(Core
    PUBLIC ${CMAKE_CURRENT_SOURCE_DIR}
)

