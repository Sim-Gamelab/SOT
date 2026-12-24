# SOT native Android build prerequisite checker.
# Run from the SOT repository root in PowerShell after initializing the engine submodule.
# This checks local prerequisites only; it does not download proprietary game data or build an APK.

$ErrorActionPreference = "Stop"
$Root = (Get-Location).Path
$Engine = Join-Path $Root "engine"
$Android = Join-Path $Engine "android"
$ThirdParty = $env:SOT_THIRDPARTY

function Check-Path([string]$Label, [string]$Path) {
    if ([string]::IsNullOrWhiteSpace($Path)) {
        Write-Host "[MISSING] $Label : path not configured" -ForegroundColor Red
        return $false
    }
    if (Test-Path $Path) {
        Write-Host "[OK]      $Label : $Path" -ForegroundColor Green
        return $true
    }
    Write-Host "[MISSING] $Label : $Path" -ForegroundColor Red
    return $false
}

Write-Host "SOT build prerequisite check" -ForegroundColor Cyan
Write-Host "Repository: $Root"
Write-Host ""

$ok = $true
$ok = (Check-Path "Engine submodule" (Join-Path $Engine ".git")) -and $ok
$ok = (Check-Path "Android build script" (Join-Path $Android "build.ps1")) -and $ok
$ok = (Check-Path "Third-party toolchain root (SOT_THIRDPARTY)" $ThirdParty) -and $ok

if ($ThirdParty) {
    $tools = Join-Path $ThirdParty "tools"
    $sdk = Join-Path $tools "android-sdk"
    $ndk = Join-Path $sdk "ndk\27.2.12479018"
    $jdk = Join-Path $tools "jdk21"
    $ok = (Check-Path "Android SDK" $sdk) -and $ok
    $ok = (Check-Path "Android NDK 27.2.12479018" $ndk) -and $ok
    $ok = (Check-Path "JDK 21" (Join-Path $jdk "bin\java.exe")) -and $ok
    $ok = (Check-Path "SDL2 source" (Join-Path $ThirdParty "SDL2")) -and $ok
    $ok = (Check-Path "wgpu-native Android library" (Join-Path $ThirdParty "wgpu\lib\libwgpu_native.a")) -and $ok
}

$ghidra = $env:SOT_GHIDRA
if (-not $ghidra) { $ghidra = $env:GHIDRA_HOME }
$ok = (Check-Path "Ghidra installation (SOT_GHIDRA or GHIDRA_HOME)" $ghidra) -and $ok
$ok = (Check-Path "Ghidra export script" (Join-Path $Engine "ghidra\export.sh")) -and $ok
$ok = (Check-Path "Ghidra function export output" (Join-Path $Root "work\functions.json")) -and $ok
$ok = (Check-Path "Owned PC game executable (local only)" (Join-Path $Root "work\pop.exe")) -and $ok

Write-Host ""
if ($ok) {
    Write-Host "Prerequisite paths look present. This is not a build/test result." -ForegroundColor Green
    Write-Host "Next: run .\engine\android\build.ps1 -Debug after reviewing upstream build instructions."
    exit 0
} else {
    Write-Host "Prerequisites are incomplete. Fix the [MISSING] entries before attempting the APK build." -ForegroundColor Yellow
    exit 1
}
