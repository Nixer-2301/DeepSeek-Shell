# Dev 4 / 145 — avatar crop and message UI repair

Latest visual adjustment and artifact: see DEV4-145-LIGHT-UI.md.

This revision supersedes the artifact identity in DEV4-145-QA.md. It keeps
DeepSeek Shell Free Dev / com.nixer.deepseekshell.dev / 1.2.0-dev-4 / 145.
Only the Shell checkout was changed. No deployment or Stable release changes.

## Source backup

The unmodified pre-repair 145 source was pushed to the private repository
https://github.com/Nixer-2301/DeepSeek-Shell before editing.
Baseline commit: 94062aba9074708a4e9b1178a12b9dd44a531d59.
Original repository README/LICENSE were retained. Native libraries use Git LFS.
Signing keys, passwords, account data, APKs and caches are excluded.

## Repairs

- Information Settings opens a private avatar crop editor after image selection.
  Drag, zoom, rotate, reset, cancel and 512-square JPEG export are supported.
  The original image is not overwritten. Transparent pixels are composited on
  white; oversized input is rejected. A private cache copy avoids forwarding
  Android document URI grants between activities. Temporary source/output
  copies are removed after use/cancellation; cancellation leaves the avatar unchanged.
- Message styling was rebuilt from the supplied Douyin, WeChat and QQ references.
  It decorates the existing message DOM and preserves the original composer,
  message actions, thinking and tool controls. The old companion proxy renderer,
  linked textarea and pending-message clone are removed. Existing names/avatar
  settings and true custom bubble colours are retained.
- The old presentation had two textareas and its acknowledgement timing could
  display both a local pending message and its confirmed copy. An isolated
  timing fixture reproduced this. The replacement has one original textarea
  and no second message store; intentional identical sends remain distinct.
- Black icon corners were actual opaque pixels in the supplied artwork.
  Existing edge colours were extended to the full PNG; the original blue logo
  and Dev artwork remain. The launcher supplies the outer mask.
- Gecko extension version was incremented so same-version APK replacement
  refreshes the bundled UI assets.

## Validation

- Full build JavaScript/source/agent/stream/memory/prompt/market/update gates.
- Native localToolProbe: 48 passing tests, including crop pixel export, drag,
  zoom limits, rotation/state restoration, cancel, source-copy limits/path
  validation and selection-to-private-editor launch without URI regranting.
- Browser: real pinned API renderer with synthetic local responses. Six styles
  and default, continuous sends, two intentionally identical messages, refresh,
  320px layout, long code, enlarged text, colour reset and settings close.
  One original textarea throughout; no proxy messages or page errors.
- A 390x470 viewport with focused original editor remained visible and had no
  injected transform. This is a simulated keyboard viewport, not a live second
  message on a logged-in phone account.
- MuMu Android 15 / 127.0.0.1:16416: final APK installed with adb install -r.
  No uninstall or app-data clear. Information Settings > assistant avatar >
  system file picker > crop editor succeeded with a nonpersonal fixture.
  Zoom, drag, rotate, reset and cancellation returned to Information Settings.
  Screenshots: device-avatar-crop.png and device-avatar-crop-adjusted.png.
  No user avatar, name or prompt configuration was saved during this device pass.
  Persistence/conversion are covered by native tests, not a real personal photo save.
- Device original editor remained reachable/focusable. MuMu's hardware-input
  arrangement did not visibly render its software keyboard, even when the system
  reported it shown; a temporary show-with-hardware setting was restored to 0.
  Therefore this does not establish a real phone IME/second-turn pass.
- Final APK: all 618 ZIP CRCs, both DEX checksums, required crop class,
  stored/aligned resources, existing v2/v3 signature and aapt2 identity passed.
  Installed base.apk SHA-256 matched the local artifact exactly. Shell PID 26634
  remained running; its post-install log contained no matching fatal exception,
  VerifyError, uncaught JavaScript, SyntaxError, ReferenceError or URI SecurityException.
- Final icon: 1254-square PNG, zero dark outer-border pixels. Top-left FFFFFFFF;
  bottom-right FFFF5023. Only the exterior background was repaired.

Evidence is under build/device-qa/dev145-ui-fix and build/dev145-ui-fix-build.log.
The earlier browser diagnosis is in .debug/debug-dev145-beauty-composer-aed02c.log.

## Validation limits

No real model request or account login was performed. Continuous-message and
duplicate-send regression use synthetic browser responses. These checks do not
claim end-to-end verification of a live DeepSeek account or every phone/IME.

## Final artifact

- File: C:/Users/Administrator/特区/逆向/安卓/Shell/build/DeepSeek-Shell-Free-v1.2.0-dev-4-v145.apk
- Name: DeepSeek Shell Free Dev
- Package: com.nixer.deepseekshell.dev
- Version: 1.2.0-dev-4 / 145
- Size: 180537997 bytes
- SHA-256: F86396409AFC0672975722C59B68A6C4BADD36C864FA2C71872D2F47B119A8AB
- Certificate SHA-256: 11816dc9168bc42e9fe38811a3b9024c7e6908db86ee9801fd4122f29a52f707
- Native ABIs: arm64-v8a, armeabi-v7a
- Built and installed on 2026-10-21, approximately 22:16 +08:00.
