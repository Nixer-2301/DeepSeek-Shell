# Dev-5 / 151 Tool-Round Hardening

## Artifact

- Local APK: `Shell/build/.temp/DeepSeek-Shell-Free-v1.2.0-dev-5-v151.apk`
- Package: `com.nixer.deepseekshell.dev`
- Version: `1.2.0-dev-5` / `151`
- Size: `186985515` bytes
- SHA-256: `32027E71172B7C1017A38ECF59F3F14EE1738E7CAAE04D562ACEB004794A7D60`
- Signer certificate SHA-256: `11816dc9168bc42e9fe38811a3b9024c7e6908db86ee9801fd4122f29a52f707`

## Changes

- Official-mode `skill_read` participates in the same five-round limit as other tools; a Skill request after the cap is reported as unexecuted instead of opening an attachment action.
- Successful background tools leave the current foreground app undisturbed and publish the completion notification. Failures still notify and return to Shell when Android permits it.
- Parallel first-turn attachment uploads persist each successful file in its fixed slot. A failed sibling upload can be retried without uploading already completed files again.
- Added the tool-round and attachment retry regressions to the standard APK build gate.

## Validation

- `tool-rounds-flow.test.js`: passed, including a Skill request after round five.
- `attachment-speed.test.js`: passed, including partial failure and retry without re-uploading successful siblings.
- Robolectric `localToolProbe`: 59 tests passed, including background-success notification without foreground takeover.
- Full Dev variant build gate passed: source invariants, JavaScript/API/Agent/history/attachment regressions, market interoperability, APK update checks, DEX and packaging checks.
- Final package identity independently checked with `aapt2`; APK v2/v3 signatures, 16 KiB alignment, 625 ZIP-entry CRCs and two DEX checksums passed in the build gate.
- The unchanged ARM64 native embedding library was reused from Dev-5/150. Its SHA-256 matched the previous Dev-5/149 binary: `B213ECB5EB4901C3FF883604BCE4FB0FE832CE35A74A1DF107B29EEBD8F19558`. The pinned native build inputs were unavailable locally, so no replacement native library was compiled or downloaded.
- No ADB device was connected. No live DeepSeek account, official React page, or physical-device interaction was tested.
- This is a local Dev APK only. It was not uploaded or deployed.
