Param(
  [string] $VCPKG_ROOT = "$env:VCPKG_ROOT",
  [string] $Generator = "Visual Studio 17 2022",
  [string] $Arch = "x64",
  [string] $BuildDir = "build",
  [string] $Config = "Release"
)

if (-not $VCPKG_ROOT) {
  $VCPKG_ROOT = "$env:USERPROFILE\dev\vcpkg"
}

$toolchain = Join-Path $VCPKG_ROOT "scripts\buildsystems\vcpkg.cmake"

Write-Host "Configuring with generator: $Generator, arch: $Arch"
cmake -S . -B $BuildDir -G $Generator -A $Arch -DCMAKE_TOOLCHAIN_FILE="$toolchain"

Write-Host "Building ($Config)..."
cmake --build $BuildDir --config $Config -- /m
