#!/usr/bin/env bash

set -euo pipefail

echo "Cleaning CMake / build artifacts..."

# common build / install directories
rm -rf build build-* install install-* out bin

# remove CMake cache files and generated build files
find . -type f -name 'CMakeCache.txt' -print -delete
find . -type d -name 'CMakeFiles' -print -exec rm -rf {} +
find . -type f -name 'cmake_install.cmake' -print -delete
find . -type f -name '*.ninja' -print -delete
find . -type f -name '*.vcxproj*' -print -delete

echo "Done."
