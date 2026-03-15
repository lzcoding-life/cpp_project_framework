## dependencies.cmake
# Centralized dependencies; attempt to find common packages when building workspace.

# Note: Prefer C++20 std::format where available; do not force fmt via vcpkg by default.
find_package(spdlog CONFIG QUIET)
find_package(Boost COMPONENTS asio QUIET)
find_package(Catch2 CONFIG QUIET)
