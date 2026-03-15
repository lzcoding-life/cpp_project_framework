(The file `/Users/lzcoding/Documents/Code/cpp_env/project_framework/README.md` exists, but is empty)
# cpp-workspace

This repository is organized as a CMake workspace with multiple independent subprojects (libraries, apps, tools and tests). Each subproject can be built either from the workspace root or configured and built standalone.

Quick layout:

```
cpp-workspace
│
├── CMakeLists.txt
├── vcpkg.json
├── README.md
│
├── cmake
│   ├── compiler_options.cmake
│   └── project_settings.cmake
│
├── libs
│   ├── core
│   └── utils
│
├── apps
│   ├── server
│   └── client
│
├── tools
│   └── benchmark
│
├── tests
│   └── test_core.cpp
│
├── scripts
│   └── build.sh
│
└── build
```

Prerequisites
-------------

- CMake 3.20+
- Ninja (or other generator)
- A C++17-capable compiler (Clang on macOS)
- Optional: `vcpkg` for dependency management

Building the whole workspace (recommended)
----------------------------------------

You can build the entire workspace from the repository root. Examples for each platform:

macOS / Linux (bash):

```bash
# set VCPKG_ROOT to your vcpkg checkout if needed
export VCPKG_ROOT=${VCPKG_ROOT:-$HOME/dev/vcpkg}

cmake -S . -B build -G Ninja \
	-DCMAKE_TOOLCHAIN_FILE=${VCPKG_ROOT}/scripts/buildsystems/vcpkg.cmake

# Build using CMake's portable parallel option (replace $(nproc) with $(sysctl -n hw.ncpu) on macOS)
cmake --build build --parallel $(nproc)
ctest --test-dir build
```

Or use the provided helper script (auto-detects CPU count):

```bash
bash scripts/build.sh
```

Windows (PowerShell):

```powershell
# set VCPKG_ROOT to your vcpkg checkout if needed
$env:VCPKG_ROOT = $env:VCPKG_ROOT -or "$env:USERPROFILE\dev\vcpkg"

# Use the included PowerShell script which configures with Visual Studio and builds with MSBuild parallelism
.
\scripts\build.ps1
```

Or explicit CMake (example):

```powershell
cmake -S . -B build -G "Visual Studio 17 2022" -A x64 \
	-DCMAKE_TOOLCHAIN_FILE=$env:VCPKG_ROOT\scripts\buildsystems\vcpkg.cmake
cmake --build build --config Release -- /m
```

Building a single subproject standalone
-------------------------------------

Each subproject is authored to be "standalone-capable": you can configure and build it directly. When built standalone the subproject will attempt to add the workspace libraries if they are present in the expected relative locations.

Examples:

# Build `libs/core` only
```bash
cmake -S libs/core -B build-core -G Ninja
cmake --build build-core
```

# Build `apps/server` standalone (it will pull in `libs/core` and `libs/utils` if available)
```bash
cmake -S apps/server -B build-server -G Ninja
cmake --build build-server
```

# Run the server executable (when built standalone the binary is in the build dir)
```bash
./build-server/server
```

Notes about paths
-----------------

- Standalone build logic expects the repository layout to be unchanged. For example `apps/server` assumes `../../libs/core` and `../../libs/utils` exist when adding them as subdirectories.
- If you move folders or want to build a subproject outside the repository, prefer using the workspace top-level `cmake -S . -B build` flow and then build the specific target.

Next steps / Optional
---------------------

- Add `install()` and `export()` rules to libraries to make them discoverable by `find_package()` when installed.
- Add a `vcpkg.json` manifest with third-party dependencies (e.g., `fmt`, `spdlog`, `catch2`).
- Integrate a test framework (Catch2 / GoogleTest) and CI workflow.

Xcode debugging (macOS)
-----------------------

If you prefer to debug in Xcode while building from the command line, use the provided helper script which generates an Xcode project once and reuses it for subsequent builds:

1. Generate Xcode project and build (Debug):

```bash
# set VCPKG_ROOT if you use vcpkg
export VCPKG_ROOT=${VCPKG_ROOT:-$HOME/dev/vcpkg}

bash scripts/xcode_debug.sh --config Debug
```

2. Open Xcode and debug:

- The script will `open` the generated `.xcodeproj` in `build-xcode/` after building. In Xcode select the appropriate Scheme (e.g., `server`) and the `Debug` configuration, then Run/Debug.

3. Iterative development workflow:

- Make code changes in your editor.
- Rebuild from the command line (no need to regenerate the Xcode project):

```bash
bash scripts/xcode_debug.sh
```

- Xcode will pick up the rebuilt binaries if you launched the project from the same `build-xcode` directory.

4. Force regenerate the Xcode project (when you change CMakeLists or wish to reconfigure):

```bash
bash scripts/xcode_debug.sh --regen
```

Notes
-----
- Do not delete `build-xcode/` between builds if you want to reuse the Xcode project. Running `scripts/clean.sh` will remove it.
- On macOS, Xcode debugging will use the binaries produced in the Xcode-generated build directory. Ensure you build the matching configuration (`Debug`/`Release`).

