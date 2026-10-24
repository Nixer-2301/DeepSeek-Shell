# Dev-4 / 146 background and text input repair

Date: 2026-10-24. Local Dev APK only; no website or Stable changes.

## Changes

- Gecko TextureView is nonopaque, compositor clear is transparent, and the runtime requests maximum screen depth. The packaging step enables the internal browser canvas transparency in a generated omni.ja copy; the original vendor archive remains unchanged.
- Legacy appearance user colors no longer override a decorated user message bubble. Actual phone evidence showed `rgba(238,242,255,0)` overriding the blue skin. The bottom composer changes made while investigating the wrong element were removed.
- With wallpaper enabled, reasoning headers use 18px corners and the existing translucent reading palette; thought content corners are 14px. Three-state behavior is unchanged.
- The existing `device_input_text` tool now uses a temporary InputMethodService for Unicode text. Root/Shizuku selects it for an authorized operation; the original keyboard is restored. It inserts text without submitting, retains the existing confirmation gate and post-operation observation. Pending text is only in memory and cannot be delivered after cancellation or timeout.
- About text follows the user's updated update.txt.

## Validation

- Full variant build: Node/Java gates, APK CRC/DEX/resource checks, alignment and original signing certificate passed. Log: `temp/wallpaper-phone-qa/final-delivery-build.log`.
- Native Robolectric regression: 54 tests passed, including exact Unicode/newline/emoji/percent/shell-symbol insertion, at-most-once commit and cancellation. Log: `temp/wallpaper-phone-qa/input-native-test.log`.
- Browser wallpaper/beauty regression passed, including legacy 0% user colors, avatars, theme round trip, draft preservation, reload/remount and narrow viewport.
- Browser reasoning regression passed at widths 320/390/768, including preview/expanded/completed, automatic tail following, user scrolling, history/regeneration, preserved content, neutral text, translucent rounded headers in both themes.
- Actual connected phone V2417A: background visible after page load; avatars retained; blue user bubble restored after clean APK installation. Screenshots stay local under `temp/wallpaper-phone-qa/` because they include user content.
- Final reasoning-corner adjustment is browser-tested; ADB disconnected before this last APK could be installed. The phone has the preceding clean build with the verified wallpaper and user-bubble repairs.
- Device text-input verification did not complete. Shizuku/instrumentation authorization and later device disconnection prevented a successful end-to-end run. Do not describe Root/Shizuku Unicode execution or post-input screenshot as device-verified.
- No authenticated model requests were sent by this QA. No uninstall or application-data clearing was used. Diagnostic code is absent from the deliverable APK. A separate local QA instrumentation package was installed during testing; device disconnection prevented removing that package, which is not part of the delivered APK.

## Artifact

`build/.temp/DeepSeek-Shell-Free-v1.2.0-dev-4-v146.apk`

- Application ID: `com.nixer.deepseekshell.dev`
- Version: `1.2.0-dev-4` / `146`
- Size: `176416989` bytes
- SHA-256: `caad4db2d73a1e565ae14918c097f082caefcd82186c19d01e4a80128730cfa7`
- Certificate SHA-256: `11816dc9168bc42e9fe38811a3b9024c7e6908db86ee9801fd4122f29a52f707`
