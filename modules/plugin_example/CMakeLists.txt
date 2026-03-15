cmake_minimum_required(VERSION 3.21)
project(plugin_example LANGUAGES CXX)

add_library(plugin_example SHARED plugin.cpp)

target_include_directories(plugin_example PRIVATE ${CMAKE_SOURCE_DIR}/libs/core/include)
target_link_libraries(plugin_example PRIVATE core)

set_target_properties(plugin_example PROPERTIES
  PREFIX "" # so library is plugin_example.so (on macOS you may get .dylib)
)

install(TARGETS plugin_example
  LIBRARY DESTINATION lib/plugins
  ARCHIVE DESTINATION lib/plugins
)
