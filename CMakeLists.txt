cmake_minimum_required(VERSION 3.21)

project(
	project_framework
	VERSION 0.1
	LANGUAGES CXX
)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

list(APPEND CMAKE_MODULE_PATH "${PROJECT_SOURCE_DIR}/cmake")

include(project_options)
include(compiler_warnings)
include(sanitizer)
include(dependencies OPTIONAL)
include(feature_options OPTIONAL)

# Enable clang-tidy if available via environment variable
if(DEFINED ENV{ENABLE_CLANG_TIDY} AND NOT "$ENV{ENABLE_CLANG_TIDY}" STREQUAL "0")
	find_program(CLANG_TIDY_EXE NAMES clang-tidy)
	if(CLANG_TIDY_EXE)
		set(CMAKE_CXX_CLANG_TIDY "${CLANG_TIDY_EXE}")
	endif()
endif()

# Workspace layout
add_subdirectory(libs)
add_subdirectory(modules)
add_subdirectory(apps)
add_subdirectory(tests)
add_subdirectory(tools)


