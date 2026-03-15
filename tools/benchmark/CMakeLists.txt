
# Standalone-capable benchmark tool
if(CMAKE_SOURCE_DIR STREQUAL CMAKE_CURRENT_SOURCE_DIR)
    cmake_minimum_required(VERSION 3.20)
    project(benchmark VERSION 0.1 LANGUAGES CXX)
    set(CMAKE_CXX_STANDARD 17)

    if(EXISTS "${CMAKE_SOURCE_DIR}/../../libs/core/CMakeLists.txt")
        add_subdirectory("${CMAKE_SOURCE_DIR}/../../libs/core" "${CMAKE_BINARY_DIR}/external/core")
    endif()
endif()

add_executable(benchmark
        main.cpp
)

target_include_directories(benchmark PRIVATE ${CMAKE_SOURCE_DIR}/../../libs/core/include)
target_link_libraries(benchmark PRIVATE core)

if(CMAKE_SOURCE_DIR STREQUAL CMAKE_CURRENT_SOURCE_DIR)
    message(STATUS "Configured standalone tool: benchmark")
endif()
