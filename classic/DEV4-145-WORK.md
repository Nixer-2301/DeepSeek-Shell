# Dev 4 / 145 implementation

Version: `1.2.0-dev-4`, code `145`, package `com.nixer.deepseekshell.dev`. Local Dev APK only; do not deploy or change Stable.

## Work sequence

1. Repair both tool transports: maximum five calls per batch, await all, continue until final answer or explicit cancellation. Preserve user confirmation and at-most-once execution.
2. Add 700ms post-action screenshots, real image transport, background progress overlay/notification, and return to Shell on completion.
3. Match supplied Douyin/WeChat message shapes and inspect the supplied TalkMaker APK. Preserve existing content, reasoning and tool controls.
4. Remove the constitution preset; add supplied new armor prompt and writing enhancement (two separate attachments), multi-selection and supplied DeepSeek SVG.
5. Run synthetic/Java/native regressions, build Dev145, verify identity/signature/alignment, and run emulator flows without clearing data.

## Confirmed behavior

- Five tools per model round; no configured round-count ceiling; user can stop.
- Writing enhancement sends `wenbi.md` and `wenbi-2.md` as two attachments.
- Files are untrusted prompt/style data, not agent instructions.
- First turn requests a concise execution plan; retain provider-returned reasoning context where required, disable extra thinking during subsequent execution when supported. Do not fabricate or expose private reasoning.
- Dangerous operations require confirmation unless the user explicitly grants current-conversation authorization; disabled tools and Android permission checks remain enforced.

## Status

Implemented both tool transports and the five-call parser/decoder limits. Independent operations use a five-worker barrier; screen mutations are serialized so each 700ms observation belongs to its own action. A failed or rejected operation moves to a final explanation without retrying the action.

Implemented expiring opaque screenshot references, provider-specific image payloads, dynamic foreground-service notifications with a stop action, background status overlay and best-effort return to Shell. Android may restrict automatic foregrounding; the completion notification remains the fallback.

Reworked the existing Douyin/WeChat beauty styles rather than adding a duplicate chat-style setting. Inspected the supplied TalkMaker bubble resources. Removed the constitution asset and visible catalog entry; added the original armor and both writing Markdown files byte-for-byte. Writing selection is independent of the base preset and retains the first/change/every-message attachment rules.

## Verification completed for local test delivery

- JavaScript regression suite passed, including API and website eight-round fixtures, five-way barrier, cancellation/late events, reasoning transport, two writing attachments and no replay.
- Native probes passed: prompt 64, layout 33, local tools/integration 32 (additional bundled-beauty assembly and reachable-entry tests). A concurrent rerun initially exhausted host JVM native memory; resource-limited rerun passed without disabling tests.
- Final APK signature, entry CRC, DEX checksums and alignment verified. Final hash and test boundaries are recorded in `DEV4-145-QA.md`.
- MuMu Android 15 accepts in-place Dev145 installation without clearing data. Final artifact installed at 03:33:46; installed base.apk hash matches the delivered file. Website home and the native beauty entry, WeChat/Douyin empty-conversation shells and return-to-official flow passed a 03:36-03:40 local smoke test. No live model request or authenticated message-bubble test was performed.
- Device testing caught a real picker crash: browser-valid adjacent SVG arc flags were invalid for Android VectorDrawable. Normalized arc arguments, isolated decorative resource errors and added a regression check. Rebuilt and reinstalled; the picker now opens with the correct blue logo visible. Test drafts were cancelled, not saved.
- Real Root/Shizuku actions, a live vision-model screenshot round trip, background task completion and actual message-bubble rendering have not been end-to-end device verified.
- No deployment, website metadata change or Stable package modification.

## Final audit correction

Historical baseline correction; the later information/settings revision is recorded at the end of this log.

The existing beauty assets were packaged but were not connected to the active injection chain. Added bounded, fail-soft native assembly of the existing renderer and current CSS for WebView website, WebView API and Gecko. Bumped the embedded extension version so an in-place installation refreshes its changed assets; kept native-only installation and origin restrictions. Added a build gate for all three entry paths and bundle size. Corrected inherited display branding and the narrow-screen composer placeholder.

Browser fixtures used the actual renderer, entry and stylesheet with synthetic messages. Inspected WeChat and Douyin at 390px and WeChat at 320px; mode selection and return to native rendering worked. No JavaScript errors in that fixture. This is not authenticated-chat or device end-to-end proof. Existing color choices apply to native bubbles; no new promise of per-theme color editing is made. The source-level appearance controls remain unchanged.

## Information/settings revision — completed 2026-10-21

Implemented sibling Beauty/Settings menus, Information Settings for both names and avatars, a user-persona selector sharing the existing persona catalog/market/card presentation, and an independent shell-用户人设.md first/change-only attachment. User selection does not change the assistant persona. Failed messages do not consume the snapshot; clearing sends a revocation only to conversations that previously received it. Added editor draft restoration on Activity recreation.

Local Tools now shows dynamic Shizuku/Root 有/无 status and inline module configuration instead of custom local-page dialogs. Real system authorization is retained, and listener state is checked rather than reporting a false connection. Settings Retention is limited to Settings and supported subpages.

Added memory-only current-conversation authorization to foreground and background confirmations. Enabled tools share the grant; disabled capabilities and Android permission checks cannot be bypassed. Conversation/account/context changes, stopping, leaving the page, explicit revoke and module disable invalidate authorization. Added a native context acknowledgement barrier and immediate new-conversation synchronization.

Final build gates passed. Native probes: 64 + 33 + 37 = 134 tests. Final APK has 618 checked ZIP entries and two valid DEX files; signature, alignment and identity passed. Installed final Dev145 in place on MuMu Android 15, without clearing data. Final 04:44–04:47 smoke pass covered information/tools pages, menu hierarchy and Settings Retention. Installed hash matched the delivered APK; PID 8876 had no matching fatal/uncaught script errors in the checked period.

Final SHA-256: 3BF67E7524F1FB526A8C96C7F6075A5BFCC4B064D71D98C795AE2BA410780152. Size: 180726413 bytes. Artifact and current evidence are recorded at the top of DEV4-145-QA.md. Previous hashes and install times above are historical. No deployment or Stable changes. Live official avatar retrieval, model attachment delivery and actual Root/Shizuku actions were not end-to-end tested.

## Additional information-editor polish — 2026-10-21

Added round-corner avatar previews for both roles and kept all information action rows on the same white surface. Image conversion composites transparency against white before JPEG encoding, downsamples to a maximum 512-pixel side and rejects unreadable input. Latest-choice tokens prevent an older asynchronous conversion from overwriting a newer choice; restoring defaults invalidates pending writes for both roles. Background completion avoids updating a destroyed or departing editor.

The persona editor now explains whether market or custom content is active, updates its selected label and character count while typing, and keeps custom text top-aligned. Editing no longer reparses the entire downloaded persona catalog on every keystroke; source is refreshed on selection or resume. Unsaved drafts and pending avatar target survive Activity recreation. No added permission requests, live messages or service deployments.

Native verification now totals 140 tests: localToolProbe 43, promptProbe 64 and layoutProbe 33. The final top-alignment tweak was followed by another passing 43-test localToolProbe. Coverage includes actual persona picker clearing, transparent and large image conversion, invalid input, latest-write/reset races and draft recreation. Added official-avatar host/ownership filtering, local override and missing-account fallback JavaScript fixture tests. Extended APK verification to require the information, retention and session-authorization runtime classes. Final artifact evidence is recorded in the current QA section.

Final optimized receipt: SHA-256 B56B7A27590C6B0F30B0837349FB9D6881AD09F9E294D438F79ACBAF535407E0, 180726413 bytes. Final APK installed in place at 05:10 +08:00; installed hash and version 1.2.0-dev-4 / 145 matched. At 05:11:21 PID 10682 was running with zero matched fatal/uncaught-script errors since 05:09. The top-aligned persona editor and avatar rows were device-checked without saving user configuration. No website upload or Stable change. This receipt supersedes earlier same-path Dev145 hashes above.
