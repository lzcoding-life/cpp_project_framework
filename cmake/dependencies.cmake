## dependencies.cmake
# Centralized dependencies; attempt to find common packages when building workspace.

find_package(fmt CONFIG QUIET)
find_package(spdlog CONFIG QUIET)
find_package(Boost COMPONENTS asio QUIET)
find_package(Catch2 CONFIG QUIET)
