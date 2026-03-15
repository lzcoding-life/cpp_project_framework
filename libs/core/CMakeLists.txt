cmake_minimum_required(VERSION 3.21)
project(core LANGUAGES CXX)

add_library(core
  src/core.cpp
)

target_include_directories(core
  PUBLIC
    $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
    $<INSTALL_INTERFACE:include>
)

find_package(fmt CONFIG QUIET)
if(TARGET fmt::fmt)
  target_link_libraries(core PUBLIC fmt::fmt)
endif()

target_compile_features(core PUBLIC cxx_std_20)

install(TARGETS core EXPORT coreTargets
  ARCHIVE DESTINATION lib
  LIBRARY DESTINATION lib
  RUNTIME DESTINATION bin
  INCLUDES DESTINATION include
)

install(DIRECTORY include/ DESTINATION include)

install(EXPORT coreTargets
  FILE coreTargets.cmake
  NAMESPACE core::
  DESTINATION lib/cmake/core
)

include(CMakePackageConfigHelpers)
write_basic_package_version_file(${CMAKE_CURRENT_BINARY_DIR}/coreConfigVersion.cmake
  VERSION ${PROJECT_VERSION}
  COMPATIBILITY AnyNewerVersion)

configure_package_config_file(${CMAKE_CURRENT_SOURCE_DIR}/cmake/coreConfig.cmake.in
  ${CMAKE_CURRENT_BINARY_DIR}/coreConfig.cmake
  INSTALL_DESTINATION lib/cmake/core)

install(FILES ${CMAKE_CURRENT_BINARY_DIR}/coreConfig.cmake ${CMAKE_CURRENT_BINARY_DIR}/coreConfigVersion.cmake
  DESTINATION lib/cmake/core)

# Allow this folder to be configured standalone or as part of the workspace.
if(CMAKE_SOURCE_DIR STREQUAL CMAKE_CURRENT_SOURCE_DIR)
  cmake_minimum_required(VERSION 3.20)
  project(core VERSION 0.1 LANGUAGES CXX)
  set(CMAKE_CXX_STANDARD 17)
endif()

add_library(core STATIC
    src/core.cpp
)

target_include_directories(core
    PUBLIC
      $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
      $<INSTALL_INTERFACE:include>
)

if(TARGET fmt::fmt)
    target_link_libraries(core PUBLIC fmt::fmt)
endif()

if(TARGET spdlog::spdlog)
    target_link_libraries(core PUBLIC spdlog::spdlog)
endif()

set_target_properties(core PROPERTIES
    ARCHIVE_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/lib
)

if(CMAKE_SOURCE_DIR STREQUAL CMAKE_CURRENT_SOURCE_DIR)
  message(STATUS "Configured standalone project: core")
endif()

# Install / Export support for find_package()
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

write_basic_package_version_file(
    ${CMAKE_CURRENT_BINARY_DIR}/coreConfigVersion.cmake
    VERSION ${PROJECT_VERSION}
    COMPATIBILITY AnyNewerVersion
)

configure_package_config_file(
    ${CMAKE_CURRENT_SOURCE_DIR}/cmake/coreConfig.cmake.in
    ${CMAKE_CURRENT_BINARY_DIR}/coreConfig.cmake
    INSTALL_DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/core
)

install(FILES
    ${CMAKE_CURRENT_BINARY_DIR}/coreConfig.cmake
    ${CMAKE_CURRENT_BINARY_DIR}/coreConfigVersion.cmake
    DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/core
)
