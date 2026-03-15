cmake_minimum_required(VERSION 3.21)

# Modules aggregator — only add subdirectories when the corresponding
# ENABLE_MODULE_<NAME> option (created by cmake/feature_options.cmake) is ON.

if(EXISTS "${CMAKE_SOURCE_DIR}/modules")
  file(GLOB MODULE_DIRS RELATIVE "${CMAKE_SOURCE_DIR}/modules" "${CMAKE_SOURCE_DIR}/modules/*")
  foreach(m ${MODULE_DIRS})
    if(IS_DIRECTORY "${CMAKE_SOURCE_DIR}/modules/${m}")
      string(TOUPPER "${m}" M_UP)
      set(opt "ENABLE_MODULE_${M_UP}")
      if(DEFINED ${opt} AND ${${opt}})
        add_subdirectory("${CMAKE_SOURCE_DIR}/modules/${m}")
      endif()
    endif()
  endforeach()
endif()
