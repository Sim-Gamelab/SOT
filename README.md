# SOT: Prince of Persia: The Sands of Time Android Port (Unofficial)

**SOT** is an independent, open-source community project working on a native **ARM64 Android port** of **Prince of Persia: The Sands of Time** (PC version). It builds on the [pop-sot-android](https://github.com/Cleverdee/pop-sot-android) engine, which uses static recompilation instead of an emulator.

> Unofficial, non-commercial project; not affiliated with or endorsed by Ubisoft. The game and its assets remain the property of their respective rights holders. No game files are included: you need your own legitimate PC copy.

| | |
|---|---|
| Platform | Android (ARM64) |
| Target test device | Samsung Galaxy A16 5G (4 GB RAM) |
| Method | Static recompilation, no emulator |
| Status | In development, see [Status](#status) |

## Engine dependency

The upstream native Android port is linked as the Git submodule at [engine/](https://github.com/Cleverdee/pop-sot-android). It uses static recompilation and an Android compatibility layer rather than an emulator. Its MIT license and notices are retained inside the submodule.

Clone this repository with submodules enabled:

```sh
git clone --recurse-submodules https://github.com/simgamelabs/SOT.git
```

If already cloned, initialize it with:

```sh
git submodule update --init --recursive
```

## Local build preparation

The upstream build script currently assumes a toolchain at `E:\\cricket-apk\\port\\third_party`. SOT now includes a helper to patch that path in your local submodule working tree:

```powershell
$env:SOT_THIRDPARTY = "D:\\AndroidPort\\third_party"
.\tools\prepare-local-build.ps1
```

That directory must contain the upstream-required toolchain layout, including `tools\\android-sdk` (with NDK `27.2.12479018`), `tools\\jdk21`, `SDL2`, and `wgpu`. This helper edits only the local submodule checkout; it does not change the upstream repository or commit a patch to it. It does not download the toolchain or build the APK. Run `.\\tools\\check-build-prerequisites.ps1` from the SOT repository root to list missing local prerequisites before attempting a build.

The upstream build also needs a legitimate PC copy of the game, the Ghidra-generated function list, and the generated native code. Follow the upstream build instructions in [engine/android/README.md](https://github.com/Cleverdee/pop-sot-android/blob/main/android/README.md). The initial native build may take 20–60 minutes after prerequisites are ready.

## Automated source checks

GitHub Actions now checks that the pinned engine files exist, parses the PowerShell helper/build scripts, and verifies that the named proprietary game assets are not tracked. This is a source-integrity check only; it does not generate the Ghidra translation or compile an APK.

## Status

- [x] Create SOT repository and project documentation.
- [x] Pin the upstream native Android engine as a source dependency.
- [x] Add a local helper for overriding the upstream hardcoded toolchain path.
- [x] Add a PowerShell prerequisite checker for the local native build environment.
- [x] Add Windows CI checks for source layout, PowerShell syntax, and tracked game-asset names.
- [ ] Make the complete toolchain setup reproducible without developer-specific folders.
- [ ] Rename the Android app/package to SOT (after validating all package references).
- [ ] Implement and verify streamlined first-run/direct-launch behavior.
- [ ] Build and test an APK on physical ARM64 Android hardware.
- [ ] Publish only after a successful build and device testing.

**No APK has been built or tested from this repository yet.** The helper is a source-level preparation step only; it is not evidence of a successful build.

## Game data

Do not commit or redistribute `POP.EXE`, game archives, videos, audio, generated executable translations, or other proprietary game data. Use a legitimate copy of the PC game for local testing.

## Disclaimer

SOT is an unofficial community project. *Prince of Persia* and *The Sands of Time* are trademarks and copyrighted works of their respective owners.
