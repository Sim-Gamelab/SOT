# SOT — Sands of Time (Unofficial Android Port)

An independent community project exploring a native Android port of **Prince of Persia: The Sands of Time**.

> Unofficial, non-commercial project; not affiliated with or endorsed by Ubisoft. The game and its assets remain the property of their respective rights holders.

## Engine dependency

The upstream native Android port is linked as the Git submodule at [engine/](https://github.com/Cleverdee/pop-sot-android). It uses static recompilation and an Android compatibility layer rather than an emulator. Its MIT license and notices are retained inside the submodule.

Clone this repository with submodules enabled:

```sh
git clone --recurse-submodules https://github.com/Sim-Gamelab/SOT.git
```

If already cloned, initialize it with:

```sh
git submodule update --init --recursive
```

## Status

- [x] Create SOT repository and project documentation.
- [x] Pin the upstream native Android engine as a source dependency.
- [ ] Copy/vendor engine sources into the main repository (optional; submodule currently keeps upstream separate).
- [ ] Rename the Android app/package to SOT.
- [ ] Remove developer-specific absolute paths from build configuration.
- [ ] Implement and verify streamlined first-run/direct-launch behavior.
- [ ] Build and test an APK on physical ARM64 Android hardware.
- [ ] Publish only after a successful build and device testing.

**No APK has been built or tested from this repository yet.** Linking the engine is not the same as a successful build.

## Game data

Do not commit or redistribute POP.EXE, game archives, videos, audio, generated executable translations, or other proprietary game data. Use a legitimate copy of the PC game for local testing and follow the upstream build instructions in [engine/android/README.md](https://github.com/Cleverdee/pop-sot-android/blob/main/android/README.md).

## Disclaimer

SOT is an unofficial community project. *Prince of Persia* and *The Sands of Time* are trademarks and copyrighted works of their respective owners.
