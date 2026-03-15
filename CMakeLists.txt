cmake_minimum_required(VERSION 3.20)

project(project_framework VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

add_compile_options(
	-Wall
	-Wextra
	-Wpedantic
)

# Load reusable project settings (compiler flags, etc.)
if(EXISTS "${CMAKE_SOURCE_DIR}/cmake/project_settings.cmake")
	include(cmake/project_settings.cmake)
endif()

# Optional find packages (vcpkg manifest will satisfy these when configured)
find_package(fmt CONFIG QUIET)
find_package(spdlog CONFIG QUIET)

# Workspace layout
add_subdirectory(libs)
add_subdirectory(apps)
add_subdirectory(tools)
add_subdirectory(tests)

