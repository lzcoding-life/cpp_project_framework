cmake_minimum_required(VERSION 3.21)
project(server LANGUAGES CXX)

add_executable(server main.cpp)

target_include_directories(server PRIVATE ${CMAKE_SOURCE_DIR}/libs/core/include)
target_link_libraries(server PRIVATE core dl)

install(TARGETS server RUNTIME DESTINATION bin)

# Allow building this app standalone (will pull in libs from workspace if available)
if(CMAKE_SOURCE_DIR STREQUAL CMAKE_CURRENT_SOURCE_DIR)
    cmake_minimum_required(VERSION 3.20)
    project(server VERSION 0.1 LANGUAGES CXX)
    set(CMAKE_CXX_STANDARD 17)

    # If workspace libs are available relative to this folder, add them so server builds standalone
    if(EXISTS "${CMAKE_SOURCE_DIR}/../../libs/core/CMakeLists.txt")
        add_subdirectory("${CMAKE_SOURCE_DIR}/../../libs/core" "${CMAKE_BINARY_DIR}/external/core")
    endif()
    if(EXISTS "${CMAKE_SOURCE_DIR}/../../libs/utils/CMakeLists.txt")
        add_subdirectory("${CMAKE_SOURCE_DIR}/../../libs/utils" "${CMAKE_BINARY_DIR}/external/utils")
    endif()
endif()

add_executable(server
        main.cpp
)

target_include_directories(server PRIVATE
        ${CMAKE_SOURCE_DIR}/../../libs/core/include
        ${CMAKE_SOURCE_DIR}/../../libs/utils/include
)

target_link_libraries(server PRIVATE core utils)

if(CMAKE_SOURCE_DIR STREQUAL CMAKE_CURRENT_SOURCE_DIR)
    message(STATUS "Configured standalone app: server")
endif()