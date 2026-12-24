# SOT — Sands of Time (Unofficial Android Port)

An independent community project exploring a native Android port of **Prince of Persia: The Sands of Time**.

> **Unofficial project:** Not affiliated with or endorsed by Ubisoft. *Prince of Persia* and *The Sands of Time* are trademarks and copyrighted works of their respective owners.

## Project status

**Early setup — engine integration and Android builds are not complete yet.**

The intended direction is a single Android app with native ARM64 execution, touch controls, and a streamlined launch flow. The implementation will be based on publicly available engine-port work, with attribution and license notices preserved.

## Engine research

The existing [pop-sot-android project by Cleverdee](https://github.com/Cleverdee/pop-sot-android) describes a native Android port using static recompilation and a compatibility layer rather than running the game in an emulator. Review its source and license before reusing or adapting any code.

## Game data

This repository must not contain the original game executable, archives, videos, audio, or other copyrighted game assets. Testing requires a legitimate copy of the PC game supplied by the user. Never upload or redistribute those files here.

## Planned milestones

- [ ] Review upstream source, license, build prerequisites, and Android packaging.
- [ ] Establish a reproducible ARM64 Android build.
- [ ] Adapt package identity and SOT branding while preserving required notices.
- [ ] Test game-data loading and launch flow.
- [ ] Test touch controls and performance on real Android devices.
- [ ] Publish an APK only after a successful build and device testing.

## Contributions

Keep changes focused, document the source of reused code, and do not commit proprietary game data, generated executable translations, signing keys, or secrets.
