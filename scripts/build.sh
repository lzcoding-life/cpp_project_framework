#!/usr/bin/env bash
set -euo pipefail

# workspace build helper
VCPKG_ROOT=${VCPKG_ROOT:-$HOME/dev/vcpkg}
GENERATOR=${GENERATOR:-Ninja}
BUILD_DIR=${BUILD_DIR:-build}

JOBS=${JOBS:-}
if [ -z "${JOBS}" ]; then
	case "$(uname -s)" in
		Linux*) JOBS=$(nproc);;
		Darwin*) JOBS=$(sysctl -n hw.ncpu);;
		*) JOBS=2;;
	esac
fi

cmake -S . -B "${BUILD_DIR}" -G "${GENERATOR}" \
	-DCMAKE_TOOLCHAIN_FILE="${VCPKG_ROOT}/scripts/buildsystems/vcpkg.cmake"

cmake --build "${BUILD_DIR}" --parallel "${JOBS}"
