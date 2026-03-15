
# Allow standalone configuration when this folder is the project root
if(CMAKE_SOURCE_DIR STREQUAL CMAKE_CURRENT_SOURCE_DIR)
  cmake_minimum_required(VERSION 3.20)
  project(utils VERSION 0.1 LANGUAGES CXX)
  set(CMAKE_CXX_STANDARD 17)
endif()

add_library(utils STATIC
    src/utils.cpp
)

target_include_directories(utils
  PUBLIC
    $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
    $<INSTALL_INTERFACE:include>
)

set_target_properties(utils PROPERTIES
    ARCHIVE_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/lib
)

if(CMAKE_SOURCE_DIR STREQUAL CMAKE_CURRENT_SOURCE_DIR)
  message(STATUS "Configured standalone project: utils")
endif()

# Install / Export support for find_package()
include(GNUInstallDirs)

install(TARGETS utils
  EXPORT utilsTargets
  ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}
  LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
  RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
  INCLUDES DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}
)

install(DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}/include/ DESTINATION ${CMAKE_INSTALL_INCLUDEDIR})

install(EXPORT utilsTargets
  FILE utilsTargets.cmake
  NAMESPACE utils::
  DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/utils
)

include(CMakePackageConfigHelpers)

write_basic_package_version_file(
  ${CMAKE_CURRENT_BINARY_DIR}/utilsConfigVersion.cmake
  VERSION ${PROJECT_VERSION}
  COMPATIBILITY AnyNewerVersion
)

configure_package_config_file(
  ${CMAKE_CURRENT_SOURCE_DIR}/cmake/utilsConfig.cmake.in
  ${CMAKE_CURRENT_BINARY_DIR}/utilsConfig.cmake
  INSTALL_DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/utils
)

install(FILES
  ${CMAKE_CURRENT_BINARY_DIR}/utilsConfig.cmake
  ${CMAKE_CURRENT_BINARY_DIR}/utilsConfigVersion.cmake
  DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/utils
)
