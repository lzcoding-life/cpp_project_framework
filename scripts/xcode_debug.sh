#!/usr/bin/env bash
set -euo pipefail

# Usage: scripts/xcode_debug.sh [--regen] [--config Debug|Release] [--target <target>]
# - Generates Xcode project (once) and builds targets. Subsequent runs reuse the generated project
#   unless CMake files changed or --regen is provided.

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
BUILD_DIR=${BUILD_DIR:-"${ROOT_DIR}/build-xcode"}
VCPKG_ROOT=${VCPKG_ROOT:-"$HOME/dev/vcpkg"}
GENERATOR="Xcode"
CONFIG="Debug"
REGEN=0
TARGET=""

while [[ $# -gt 0 ]]; do
  case "$1" in
    --regen) REGEN=1; shift ;;
    --config) CONFIG="$2"; shift 2 ;;
    --target) TARGET="$2"; shift 2 ;;
    -h|--help) echo "Usage: $0 [--regen] [--config Debug|Release] [--target <target>]"; exit 0 ;;
    *) echo "Unknown arg: $1"; exit 1 ;;
  esac
done

echo "Root: ${ROOT_DIR}"
echo "Build dir: ${BUILD_DIR}"
echo "Config: ${CONFIG}"

# Helper: platform-stat mtime
stat_mtime() {
  if [[ "$(uname -s)" == "Darwin" ]]; then
    stat -f %m "$1"
  else
    stat -c %Y "$1"
  fi
}

# Determine whether to run configure
RUN_CONFIGURE=0
if [[ ${REGEN} -eq 1 ]]; then
  RUN_CONFIGURE=1
fi

if [[ ! -f "${BUILD_DIR}/CMakeCache.txt" ]]; then
  RUN_CONFIGURE=1
fi

if [[ ${RUN_CONFIGURE} -eq 0 ]]; then
  # check if any CMake inputs are newer than the cache
  cache_mtime=$(stat_mtime "${BUILD_DIR}/CMakeCache.txt" || echo 0)
  latest=0
  # top-level and cmake dir
  for f in "${ROOT_DIR}/CMakeLists.txt"; do
    if [[ -f "$f" ]]; then
      m=$(stat_mtime "$f")
      (( m > latest )) && latest=$m
    fi
  done
  if [[ -d "${ROOT_DIR}/cmake" ]]; then
    while IFS= read -r -d '' file; do
      m=$(stat_mtime "$file")
      (( m > latest )) && latest=$m
    done < <(find "${ROOT_DIR}/cmake" -type f -print0)
  fi
  if (( latest > cache_mtime )); then
    echo "CMake input files changed since last generation -> regenerating Xcode project"
    RUN_CONFIGURE=1
  fi
fi

if [[ ${RUN_CONFIGURE} -eq 1 ]]; then
  echo "Configuring Xcode project..."
  cmake -S "${ROOT_DIR}" -B "${BUILD_DIR}" -G "${GENERATOR}" \
    -DCMAKE_TOOLCHAIN_FILE="${VCPKG_ROOT}/scripts/buildsystems/vcpkg.cmake" \
    -DCMAKE_BUILD_TYPE=${CONFIG}
else
  echo "Reusing existing Xcode project in ${BUILD_DIR}"
fi

# Build
echo "Building (${CONFIG})..."
if [[ -n "${TARGET}" ]]; then
  cmake --build "${BUILD_DIR}" --config "${CONFIG}" --target "${TARGET}"
else
  cmake --build "${BUILD_DIR}" --config "${CONFIG}"
fi

# Open Xcode project for debugging
proj_count=$(ls "${BUILD_DIR}"/*.xcodeproj 2>/dev/null | wc -l || true)
if [[ ${proj_count} -eq 1 ]]; then
  proj_file=$(ls "${BUILD_DIR}"/*.xcodeproj)
  echo "Opening Xcode project: ${proj_file}"
  open "${proj_file}"
  echo "In Xcode: select the scheme and build configuration '${CONFIG}', then Run/Debug."
else
  echo "Multiple or no .xcodeproj files found in ${BUILD_DIR}. Open the appropriate .xcodeproj manually."
fi

echo "Note: you only need to regenerate the Xcode project if you changed CMake inputs or pass --regen." 
