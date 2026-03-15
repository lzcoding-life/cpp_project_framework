"""
Auto-generate CMake options for modules under ${PROJECT_SOURCE_DIR}/modules.
For each subdirectory `modules/<name>` this will create an option
  ENABLE_MODULE_<NAME>
default ON.
"""

if(EXISTS "${PROJECT_SOURCE_DIR}/modules")
  file(GLOB MODULE_DIRS RELATIVE "${PROJECT_SOURCE_DIR}/modules" "${PROJECT_SOURCE_DIR}/modules/*")
  foreach(m ${MODULE_DIRS})
    if(IS_DIRECTORY "${PROJECT_SOURCE_DIR}/modules/${m}")
      string(TOUPPER "${m}" M_UP)
      set(opt "ENABLE_MODULE_${M_UP}")
      if(NOT DEFINED ${opt})
        option(${opt} "Enable module ${m}" ON)
      endif()
    endif()
  endforeach()
endif()
