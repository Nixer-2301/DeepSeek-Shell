# Wallpaper avatars and native theme/window review

Date: 2026-10-24. Version remains `1.2.0-dev-4` / `146`, Dev only.

## Changes

- Wallpaper transparency no longer removes the message-row avatar pseudo-element.
- Theme detection uses the webpage theme markers and background tokens, with an
  opaque-background fallback. The original page background is sampled before the
  wallpaper transparency override; arbitrary foreground text is not theme evidence.
- Native popup pages follow the detected theme without reconstructing their forms.
  Neutral backgrounds become black and neutral labels become white/silver. Accent
  and warning colors remain distinct. Theme changes last 220 ms, or apply immediately
  when system animations are disabled; the last theme persists for new windows.
- About is an inset dialog. Market, memory, SKILL, tools, information and export
  detail windows share its 92% width, 94% height, 32 dp corners and explicit X.
  Nested market pages retain Back as well as Close. Settings remains a small popup.
- Window styling runs after page content exists, including when Android recreates
  a detail Activity without first constructing the main settings menu.

## Validation

- Installed Chrome with a mobile-sized local fixture and actual bundled scripts:
  wallpaper on/off, both avatars and a custom avatar, dark/light round trip,
  CSS-only background detection, dark beauty settings, 320 px overflow, appended
  messages, reload persistence and draft preservation passed. This fixture is not
  the full pinned DeepSeek renderer.
- `layoutProbe`: 62 tests passed. Includes live intermediate theme color, light
  restoration, new content, nested roots, stable drawables, arrow tint, retained
  input, dialog geometry/corners/X, and opening a detail Activity directly.
  The arrow test checks drawn pixels, not only the stored ImageView tint.
- `localToolProbe`: 53 tests passed. Existing permission, tool, avatar, information
  and thinking-switch regressions remained green.
- The 160 MiB test JVM exhausted its heap during the combined native suite.
  Repeating with 320 MiB passed; no product assertion was removed or skipped.
- Full Dev variant build passed source invariants, Node/Java regressions, ZIP CRC,
  DEX checksums, required resources, 16 KiB alignment and original v2/v3 signature.
- MuMu Android 15: final APK installed with `adb install -r`, existing data retained.
  Opened settings, About and market; market loaded 8 items. Verified rounded
  corners, scrolling and X closing, root/nested market navigation, dark native
  surfaces and silver menu arrows. Final market frame was `[29,38][691,1241]`
  on a 720 x 1280 display: 4% horizontal and 3% vertical margins.
- Changed the actual webpage theme to dark and back to light; native menus
  followed. Restored the original light preference. Search input accepted focus;
  a visible software-keyboard layout was not verified on this emulator.
- App PID stayed alive throughout final UI checks. Crash-buffer entries were
  MuMu's `uiautomator` shutdown process, not the app. No model request was sent;
  wallpaper/avatar combinations were verified in Chrome, not a device chat.
- Browser/device snapshots and local logs are under `source/temp/theme-avatar-qa/`,
  `source/temp/theme-native-final2.log` and `source/temp/theme-avatar-build-final.log`.
  They are not included in the APK or committed as user data.

Browser runner: load `appearance-beauty.browser.cjs` in a Playwright REPL and call
`await qa.run(page, outputDirectory)`. Optional `SHELL_THEME_DEBUG` enables synthetic
debug events; the test does not require a debug server by default.

This work does not deploy or replace the website's published APK.

## Local artifact

- `Shell/build/.temp/DeepSeek-Shell-Free-v1.2.0-dev-4-v146.apk`
- Package: `com.nixer.deepseekshell.dev`; name: `DeepSeek Shell Free Dev`.
- Size: `176416915` bytes.
- SHA-256: `57d4d8e8d5da18b772051732659bd6f24af0da07c3b86447467771727c4c0ed5`.
- Certificate SHA-256: `11816dc9168bc42e9fe38811a3b9024c7e6908db86ee9801fd4122f29a52f707`.
