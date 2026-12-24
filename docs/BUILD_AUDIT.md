# SOT Native Build Audit

Last reviewed: 2026-12-24

## Confirmed repository wiring

- SOT pins `Cleverdee/pop-sot-android` as the `engine/` submodule.
- The upstream root README describes the Sands of Time static-recompilation Android port.
- The upstream Android build script expects Windows PowerShell, Android SDK/NDK r27, JDK 21, SDL2, wgpu-native, Ghidra-generated function metadata, and a locally owned PC game executable.
- The upstream script currently hardcodes `E:\\cricket-apk\\port\\third_party` and a developer-specific game folder path. SOT's local helper can replace the toolchain path in a local checkout; it does not change upstream files or build the APK.
- The upstream Android Gradle project uses application ID `com.cleverdee.popsot`; the SOT branding/package change has not been implemented.

## Blockers / caveats found

1. The upstream `android/README.md` contains Cricket 07-specific instructions and filenames, despite being linked from the Sands of Time project. Treat the root README and actual `android/build.ps1` as the more relevant initial references, and verify all paths before a real build.
2. The build script requires a local `work/pop.exe` and `work/functions.json`; the function list is generated from the user's own game executable with Ghidra. These files are not part of the public SOT repository.
3. The native build is Windows-specific in its current form and can take a long time on first translation/compile. No remote CI workflow has been configured to build this yet.
4. A successful APK build, install, launch, gameplay test, or Galaxy A16 5G performance test has **not** been performed by this repository setup work.

## Safe next steps when a Windows laptop is available

1. Clone SOT with submodules and run `tools/check-build-prerequisites.ps1`.
2. Install/configure the exact toolchain listed by the upstream build script, then run `tools/prepare-local-build.ps1`.
3. Use a legally obtained PC game copy locally to generate `work/pop.exe` and `work/functions.json`.
4. Attempt a debug APK build and fix errors from real logs before changing the app package or first-run flow.
5. Install on an ARM64 phone and verify boot, asset import, menus, controls, audio, rendering, suspend/resume, and sustained performance.
6. Only after this baseline works, implement SOT branding and investigate bundling game data into a user-built APK. Do not publish proprietary game assets or a game-containing APK.

## Asset policy

Do not commit or publish the original executable, game archives, videos, audio, generated translated game code, or other proprietary game data. The project should remain source-only unless a lawful distribution basis is established.
