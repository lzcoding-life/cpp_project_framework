option(ENABLE_SANITIZER "Enable sanitizer" OFF)
option(BUILD_SHARED_LIBS "Build shared libs" OFF)

set(CMAKE_POSITION_INDEPENDENT_CODE ON)

if(ENABLE_SANITIZER)
  if(NOT MSVC)
    add_compile_options(-fsanitize=address -fsanitize=undefined)
    add_link_options(-fsanitize=address -fsanitize=undefined)
  endif()
endif()
