cmake_minimum_required(VERSION 3.21)

# Allow standalone configuration
if(CMAKE_SOURCE_DIR STREQUAL CMAKE_CURRENT_SOURCE_DIR)
  project(core VERSION 0.1 LANGUAGES CXX)
endif()

option(BUILD_SHARED_CORE "Build core as shared library" ${BUILD_SHARED_LIBS})

if(BUILD_SHARED_CORE)
  add_library(core SHARED src/core.cpp)
else()
  add_library(core STATIC src/core.cpp)
endif()

target_include_directories(core
  PUBLIC
    $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
    $<INSTALL_INTERFACE:include>
)

target_compile_features(core PUBLIC cxx_std_20)

find_package(fmt CONFIG QUIET)
## Prefer C++20 `std::format` when available; only link `fmt` if present on the system.
find_package(fmt CONFIG QUIET)
if(TARGET fmt::fmt)
  target_link_libraries(core PUBLIC fmt::fmt)
endif()

find_package(spdlog CONFIG QUIET)
if(TARGET spdlog::spdlog)
  target_link_libraries(core PUBLIC spdlog::spdlog)
endif()

set_target_properties(core PROPERTIES
  ARCHIVE_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/lib
  LIBRARY_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/lib
)

include(GNUInstallDirs)

install(TARGETS core
  EXPORT coreTargets
  ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}
  LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
  RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
  INCLUDES DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}
)

install(DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}/include/ DESTINATION ${CMAKE_INSTALL_INCLUDEDIR})

install(EXPORT coreTargets
  FILE coreTargets.cmake
  NAMESPACE core::
  DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/core
)

include(CMakePackageConfigHelpers)
write_basic_package_version_file(${CMAKE_CURRENT_BINARY_DIR}/coreConfigVersion.cmake
  VERSION ${PROJECT_VERSION}
  COMPATIBILITY AnyNewerVersion)

configure_package_config_file(${CMAKE_CURRENT_SOURCE_DIR}/cmake/coreConfig.cmake.in
  ${CMAKE_CURRENT_BINARY_DIR}/coreConfig.cmake
  INSTALL_DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/core)

install(FILES ${CMAKE_CURRENT_BINARY_DIR}/coreConfig.cmake ${CMAKE_CURRENT_BINARY_DIR}/coreConfigVersion.cmake
  DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/core)

if(CMAKE_SOURCE_DIR STREQUAL CMAKE_CURRENT_SOURCE_DIR)
  message(STATUS "Configured standalone project: core (shared=${BUILD_SHARED_CORE})")
endif()
