#!/usr/bin/env bash
set -euo pipefail

# Bootstrap vcpkg locally if not present
VCPKG_ROOT=${VCPKG_ROOT:-$HOME/dev/vcpkg}

if [[ ! -d "$VCPKG_ROOT" ]]; then
  echo "Cloning vcpkg into $VCPKG_ROOT"
  git clone https://github.com/microsoft/vcpkg.git "$VCPKG_ROOT"
  "$VCPKG_ROOT/bootstrap-vcpkg.sh"
else
  echo "vcpkg already present at $VCPKG_ROOT"
fi

echo "You can now run: cmake -S . -B build -DCMAKE_TOOLCHAIN_FILE=$VCPKG_ROOT/scripts/buildsystems/vcpkg.cmake"
