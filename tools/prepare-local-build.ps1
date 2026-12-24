# Prepare the upstream engine build script for a local toolchain path.
# Run from the SOT repository root in PowerShell after initializing submodules.
# This changes only the local engine submodule working tree; it does not commit upstream changes.

$ErrorActionPreference = "Stop"
$EngineBuild = Join-Path $PSScriptRoot "..\engine\android\build.ps1"
$EngineBuild = [System.IO.Path]::GetFullPath($EngineBuild)

if (-not (Test-Path $EngineBuild)) {
    throw "Engine build script not found: $EngineBuild. Run: git submodule update --init --recursive"
}

if (-not $env:SOT_THIRDPARTY) {
    throw "Set SOT_THIRDPARTY to the folder containing tools\android-sdk, tools\jdk21, SDL2, and wgpu."
}

$source = [System.IO.File]::ReadAllText($EngineBuild)
$old = '$CricketTP = "E:\cricket-apk\port\third_party"'
$new = '$CricketTP = if ($env:SOT_THIRDPARTY) { [System.IO.Path]::GetFullPath($env:SOT_THIRDPARTY) } else { "E:\cricket-apk\port\third_party" }'

if ($source.Contains($new)) {
    Write-Host "Build script already supports SOT_THIRDPARTY."
    exit 0
}
if (-not $source.Contains($old)) {
    throw "Expected hardcoded toolchain line was not found; upstream build script may have changed. No file was modified."
}

$source = $source.Replace($old, $new)
[System.IO.File]::WriteAllText($EngineBuild, $source, [System.Text.UTF8Encoding]::new($false))
Write-Host "Patched local engine/android/build.ps1 to use SOT_THIRDPARTY."
Write-Host "This is a local-only patch inside the submodule and is not committed to GitHub."
Write-Host "Next, place the upstream-required SDK/NDK, JDK 21, SDL2, and wgpu toolchain under that directory."
