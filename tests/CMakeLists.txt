cmake_minimum_required(VERSION 3.20)


# Allow tests to be configured standalone; if so, pull in libs when available
if(CMAKE_SOURCE_DIR STREQUAL CMAKE_CURRENT_SOURCE_DIR)
    cmake_minimum_required(VERSION 3.20)
    project(tests VERSION 0.1 LANGUAGES CXX)
    set(CMAKE_CXX_STANDARD 17)

    if(EXISTS "${CMAKE_SOURCE_DIR}/../libs/core/CMakeLists.txt")
        add_subdirectory("${CMAKE_SOURCE_DIR}/../libs/core" "${CMAKE_BINARY_DIR}/external/core")
    endif()
endif()

add_executable(test_core
        test_core.cpp
)

target_include_directories(test_core PRIVATE
        ${CMAKE_SOURCE_DIR}/../libs/core/include
)

target_link_libraries(test_core PRIVATE core)

enable_testing()
add_test(NAME core_smoke COMMAND test_core)

if(CMAKE_SOURCE_DIR STREQUAL CMAKE_CURRENT_SOURCE_DIR)
    message(STATUS "Configured standalone project: tests")
endif()
