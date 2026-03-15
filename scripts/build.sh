#!/usr/bin/env bash

# Cross-platform build script for Unix-like systems (macOS / Linux)
set -euo pipefail

VCPKG_ROOT=${VCPKG_ROOT:-$HOME/dev/vcpkg}
GENERATOR=${GENERATOR:-Ninja}
BUILD_DIR=${BUILD_DIR:-build}

# Determine parallel job count if not provided
: ${JOBS:=""}
if [ -z "${JOBS}" ]; then
	case "$(uname -s)" in
		Linux*) JOBS=$(nproc);;
		Darwin*) JOBS=$(sysctl -n hw.ncpu);;
		*) JOBS=2;;
	esac
fi

cmake -S . -B "${BUILD_DIR}" -G "${GENERATOR}" \
	-DCMAKE_TOOLCHAIN_FILE="${VCPKG_ROOT}/scripts/buildsystems/vcpkg.cmake"

# Use CMake's parallel build option (portable)
cmake --build "${BUILD_DIR}" --parallel "${JOBS}"
