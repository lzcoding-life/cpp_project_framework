if(MSVC)
  add_compile_options(/W4 /permissive-)
else()
  add_compile_options(-Wall -Wextra -Wpedantic)
endif()

if(NOT DEFINED ENABLE_WARNINGS)
  set(ENABLE_WARNINGS ON CACHE BOOL "Enable warnings")
endif()
