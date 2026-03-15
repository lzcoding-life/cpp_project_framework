# C++ Industrial Development Template (macOS)

A modern C++ development workflow using:

-   **CMake** -- Build system
-   **vcpkg** -- Dependency manager
-   **VSCode** -- Coding
-   **Xcode** -- Debugging
-   **clang / lldb** -- Compiler and debugger

This template is designed for **macOS development** but is easily
portable to Linux and Windows.

------------------------------------------------------------------------

# 1. Development Architecture

    VSCode (coding)
          │
          ▼
    CMake (build system)
          │
          ▼
    vcpkg (dependency management)
          │
          ▼
    clang compiler
          │
          ▼
    Xcode / LLDB debugging

Advantages:

-   Cross‑platform
-   IDE decoupling
-   Reproducible builds
-   CI/CD friendly

------------------------------------------------------------------------

# 2. Environment Setup

## 2.1 Install Xcode

Install:

Xcode (App Store)

Install Command Line Tools:

``` bash
xcode-select --install
```

Verify:

``` bash
clang --version
```

------------------------------------------------------------------------

## 2.2 Install Homebrew

``` bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

------------------------------------------------------------------------

## 2.3 Install build tools

``` bash
brew install cmake ninja
```

Verify:

``` bash
cmake --version
ninja --version
```

------------------------------------------------------------------------

## 2.4 Install vcpkg

``` bash
git clone https://github.com/microsoft/vcpkg.git
cd vcpkg
./bootstrap-vcpkg.sh
```

Do **NOT** run:

    vcpkg integrate install

We prefer **project-level configuration**.

------------------------------------------------------------------------

# 3. Recommended IDE Setup

## VSCode

Recommended extensions:

-   C/C++
-   CMake Tools
-   clangd

VSCode is used for:

-   Writing code
-   IntelliSense
-   Navigation

------------------------------------------------------------------------

# 4. Industrial Project Structure

    cpp-template
    │
    ├── CMakeLists.txt
    ├── vcpkg.json
    ├── README.md
    │
    ├── cmake
    │   └── compiler_options.cmake
    │
    ├── include
    │   └── app.h
    │
    ├── src
    │   ├── main.cpp
    │   └── app.cpp
    │
    ├── tests
    │   └── test_main.cpp
    │
    ├── scripts
    │   ├── build.sh
    │   └── clean.sh
    │
    └── .vscode

Directory explanation:

  Directory   Purpose
  ----------- ----------------------
  src         Source code
  include     Public headers
  tests       Unit tests
  cmake       Custom CMake modules
  scripts     Build helper scripts

------------------------------------------------------------------------

# 5. Dependency Management (vcpkg)

Use **Manifest Mode**.

Create:

    vcpkg.json

Example:

``` json
{
  "name": "cpp-template",
  "version": "0.1.0",
  "dependencies": [
    "fmt",
    "spdlog"
  ]
}
```

Dependencies will be installed automatically during CMake configuration.

------------------------------------------------------------------------

# 6. CMake Configuration

Main `CMakeLists.txt`:

``` cmake
cmake_minimum_required(VERSION 3.20)

project(cpp_template VERSION 0.1)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

set(CMAKE_EXPORT_COMPILE_COMMANDS ON)

add_compile_options(
    -Wall
    -Wextra
    -Wpedantic
)

# Prefer C++20 `std::format` where available; fmt is optional
find_package(spdlog CONFIG REQUIRED)

include_directories(include)

add_executable(cpp_template
    src/main.cpp
    src/app.cpp
)

target_link_libraries(cpp_template
    PRIVATE
    # fmt omitted by default; prefer `std::format` from C++20
    spdlog::spdlog
)
```

------------------------------------------------------------------------

# 7. Example Code

## include/app.h

``` cpp
#pragma once

void run_app();
```

------------------------------------------------------------------------

## src/app.cpp

``` cpp
#include "app.h"

#include <fmt/core.h>
#include <spdlog/spdlog.h>

void run_app()
{
    fmt::print("Hello from fmt\n");
    spdlog::info("spdlog initialized");
}
```

------------------------------------------------------------------------
#
# src/app.cpp (C++20 std::format example)
#

``` cpp
#include "app.h"

#include <iostream>
#include <format>
#include <spdlog/spdlog.h>

void run_app()
{
    std::cout << std::format("Hello from std::format\n");
    spdlog::info("spdlog initialized");
}
```

`scripts/build.sh`

``` bash
#!/bin/bash

VCPKG_ROOT=~/dev/vcpkg

cmake -B build -S . \
-DCMAKE_TOOLCHAIN_FILE=$VCPKG_ROOT/scripts/buildsystems/vcpkg.cmake \
-G Ninja

cmake --build build
```

Run:

``` bash
bash scripts/build.sh
```

------------------------------------------------------------------------

# 9. Generate Xcode Project (Debugging)

Generate Xcode project:

``` bash
cmake -B build-xcode -S . \
-G Xcode \
-DCMAKE_TOOLCHAIN_FILE=$VCPKG_ROOT/scripts/buildsystems/vcpkg.cmake
```

Open:

``` bash
open build-xcode/cpp_template.xcodeproj
```

In Xcode you can:

-   Set breakpoints
-   Inspect variables
-   Debug with LLDB

------------------------------------------------------------------------

# 10. VSCode Settings

`.vscode/settings.json`

``` json
{
  "cmake.generator": "Ninja",
  "C_Cpp.default.configurationProvider": "ms-vscode.cmake-tools"
}
```

------------------------------------------------------------------------

# 11. Code Quality Tools

Recommended:

    brew install clang-format
    brew install llvm

Tools:

  Tool           Purpose
  -------------- --------------------
  clang-format   code formatting
  clang-tidy     static analysis
  ccache         build acceleration

------------------------------------------------------------------------

# 12. Testing Framework

Recommended frameworks:

-   Catch2
-   GoogleTest

Example install:

    vcpkg install catch2

------------------------------------------------------------------------

# 13. CI/CD

Recommended CI systems:

-   GitHub Actions
-   GitLab CI

CMake projects integrate easily into CI pipelines.

------------------------------------------------------------------------

# 14. Final Template Layout

    cpp-template
    │
    ├── CMakeLists.txt
    ├── vcpkg.json
    │
    ├── include
    │   └── app.h
    │
    ├── src
    │   ├── main.cpp
    │   └── app.cpp
    │
    ├── tests
    │
    ├── cmake
    │
    ├── scripts
    │   ├── build.sh
    │   └── clean.sh
    │
    ├── .vscode
    │   └── settings.json
    │
    └── README.md

------------------------------------------------------------------------

# 15. Benefits of This Setup

-   Cross‑platform
-   IDE independent
-   Reproducible builds
-   Team collaboration friendly
-   CI/CD ready

This represents a **modern industrial C++ development structure**.
