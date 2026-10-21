# Dev 4 / 145 local delivery

Latest visual adjustment: see [DEV4-145-LIGHT-UI.md](DEV4-145-LIGHT-UI.md).
Earlier avatar/message/icon repair: see [DEV4-145-UI-FIX.md](DEV4-145-UI-FIX.md).
That report supersedes the artifact identities and relevant UI evidence below.

## Current final delivery — information/settings revision

Completed on 2026-10-21 (Asia/Hong_Kong). This section supersedes the earlier artifact and test evidence below. Local Dev delivery only; no deployment, website handoff or Stable changes. The adjacent Qing-offline project was not modified.

- File: C:/Users/Administrator/特区/逆向/安卓/Shell/build/DeepSeek-Shell-Free-v1.2.0-dev-4-v145.apk
- Application/package: DeepSeek Shell Free Dev / com.nixer.deepseekshell.dev
- Version: 1.2.0-dev-4 / 145
- Size: 180726413 bytes
- SHA-256: B56B7A27590C6B0F30B0837349FB9D6881AD09F9E294D438F79ACBAF535407E0
- Existing certificate SHA-256: 11816dc9168bc42e9fe38811a3b9024c7e6908db86ee9801fd4122f29a52f707 (v2/v3 verified).

### Changes in this revision

- Beauty and Settings are sibling floating-menu entries. Beauty contains Chat Style and Information Settings; the redundant deep appearance entry was removed.
- Information Settings supports user/assistant names and local avatars, with rounded in-page previews and consistent white action cards. Official mode reads a suitable account avatar when available in the page DOM; API defaults to SVG. Local choices take precedence. Editor drafts survive Activity recreation without silently saving.
- Avatar conversion composites transparent pixels against white before JPEG encoding and downsamples to a maximum 512-pixel side. Latest-request tokens prevent late conversion from overwriting a newer choice or restored defaults. Completion does not update a destroyed/departing editor. Invalid input leaves stored avatars unchanged.
- User-persona editing shows the active market/custom source and a live character count, with top-aligned multiline content. Market selection refreshes source feedback immediately; downloaded catalogs are no longer reparsed on every keystroke. Typing drafts does not save or change the selected assistant persona.
- User persona shares the existing local catalog, market and card UI without changing the assistant persona. It is sent independently as shell-用户人设.md on the first turn and after changes. Successful completion consumes the snapshot; failure remains retryable. Clearing an already-sent persona sends a revocation snapshot; an empty new conversation receives no empty attachment.
- Local Tools displays one dynamically refreshed Shizuku/Root 有/无 line. Configuration expands inline instead of custom local-page dialogs; system permission screens remain required. Listener enablement checks real service authorization and connection.
- Settings Retention applies only to the multi-level Settings directory and supported child destinations. Explicit return from a child clears that destination; temporarily leaving the app retains it. Unrelated menus do not participate.
- Foreground and background confirmations support 本次会话内授权. It is memory-only and applies to enabled tools in the current conversation, not disabled tools or Android permissions. Context changes, stopping/cancellation, explicit revocation, leaving the page and module disable invalidate it. Tool runs wait for the native context acknowledgement.

### Current automated checks

- Full final build regression gates passed: JavaScript syntax, agent/stream/resume, memory/prompts, market interoperability, update policy and packaging checks.
- Native probes: promptProbe 64, layoutProbe 33, localToolProbe 43; 140 tests total. The final top-alignment change was followed by another passing 43-test localToolProbe. Added coverage for latest-avatar/reset races, transparent/large/invalid image inputs, preview drawing, actual picker source switching, unsaved drafts and Activity recreation, in addition to the earlier authorization and retention tests.
- Added information-settings.test.js; extended official-avatar fixtures for allowed hosts/owned-image exclusion, local override and missing-account fallback. Extended bridge-local-tools.test.js for context acknowledgement and cross-conversation rejection; updated menu, beauty assembly and embedded-extension coverage. APK checks explicitly require information-editor, retention and session-authorization runtime classes.
- Real browser offline fixtures exercised all six beauty modes, SVG defaults, native identity refresh and asynchronous avatar-cache restoration. WeChat visually inspected at 390px without horizontal overflow or page errors. Synthetic content only.
- Final APK: 618 ZIP-entry CRCs and two DEX checksums passed; required classes/assets, stored/aligned resource table and absence of signing/test residue checked. Existing v2/v3 certificate, zipalign and aapt2 identity passed.

### Current final MuMu verification

- Android 15, ADB 127.0.0.1:16416. Final APK installed with adb install -r; no uninstall or app-data clear.
- Final optimized APK installed at 05:10 +08:00. Beauty > Information Settings opened; avatar rows and the persona editor/count were reachable. The top-aligned editor was visually reviewed, and the page was closed without saving. An immediately preceding intermediate build exercised avatar-chooser cancellation back to the editor without selecting a file. The earlier 04:44–04:47 same-revision smoke pass covered Settings > Local Tools and Settings Retention, with Shizuku/Root showing 无; those unchanged paths were not repeated on the final avatar-only adjustment.
- Current screenshots: temp/dev4-information-polish-145.png (intermediate avatar-preview layout, unchanged in final) and temp/dev4-persona-polish-final-145.png (final top-aligned editor). Earlier settings/tools captures remain historical evidence.
- At 05:11:21, Shell PID 10682 was running. Its log since 05:09 contained zero matching FATAL EXCEPTION, AndroidRuntime, VerifyError, Uncaught, SyntaxError or ReferenceError lines.
- Installed base.apk SHA-256 exactly matched the final artifact above; installed version was 1.2.0-dev-4 / 145.
- No live model message, SMS, login, avatar/configuration save or new Root/Shizuku authorization performed on the emulator. Actual official-account avatar retrieval, live persona attachment delivery and real privileged tools remain unverified end to end. Image conversion/selection persistence and session authorization are covered by native/bridge fixtures, not real privileged actions or a saved personal device image.

## Historical Dev145 baseline — superseded artifact

The remaining sections describe earlier builds and earlier test passes, not the final artifact identity or final installation above.

Verified on 2026-10-21 (Asia/Hong_Kong). No deployment or website handoff was performed. Stable and the adjacent Qing-offline project were not modified.

## Artifact

- File: `C:/Users/Administrator/特区/逆向/安卓/Shell/build/DeepSeek-Shell-Free-v1.2.0-dev-4-v145.apk`
- Application: `DeepSeek Shell Free Dev`
- Package: `com.nixer.deepseekshell.dev`
- Version: `1.2.0-dev-4`, code `145`
- Size: `180714051` bytes
- SHA-256: `C420CA29B892A8857401384BAB416B44E6DE94925BA356E3C8472833AE7CC687`
- APK certificate SHA-256: `11816dc9168bc42e9fe38811a3b9024c7e6908db86ee9801fd4122f29a52f707` (existing certificate, v2/v3 verified)
- Native ABIs: `arm64-v8a`, `armeabi-v7a`

## Delivered changes

1. API native tools and official-site tag transport continue through multiple model rounds. Each round accepts at most five tools and waits for all results. No configured round-count ceiling; explicit stop/cancellation remains available. Failed or rejected operations are not automatically retried. Screen-changing operations are serialized to avoid screenshots from a different action.
2. Successful phone/app actions wait 700ms before capturing an observation. Images are referenced with expiring opaque IDs in history and materialized only for the outgoing provider payload. Supports Chat Completions, Responses and Anthropic image formats; the configured model must actually support vision.
3. Preserve provider-returned reasoning context without fabricating it; first-turn planning instruction and reduced/disabled additional execution thinking where the provider supports it.
4. Added cancellable foreground-service progress notification and a compact background status overlay. Attempt to return to Shell after background execution; Android may restrict this, so the completion notification is a fallback. These are application overlays, not windows above Android security UI. Notification and overlay permission are requested separately when needed.
5. Updated the existing Douyin/WeChat beauty message styles and inspected supplied TalkMaker bubble resources. Fixed missing beauty loading for WebView website, WebView API and Gecko. Added a reachable Chat Beauty entry under Appearance & Background. Native assembly passes latest CSS as data and fails softly if decorative resources are missing; embedded extension version incremented for in-place refresh. Did not copy personal sample content or avatars.
6. Removed the constitution asset and active preset entry. Added original new-armor Markdown and independent writing-enhancement selection. `wenbi.md` and `wenbi-2.md` remain two separate attachments; base-preset selection is independent. Preserved first/change/every-message rules and cancel-without-save behavior. Supplied three Markdown assets match source SHA-256 byte-for-byte.
7. Supplied DeepSeek SVG appears beside the multi-select label. Device validation found and fixed SVG arc syntax incompatible with Android VectorDrawable, which had caused a picker crash in an intermediate build. Added syntax regression coverage and guarded decorative loading.
8. Kept the user's existing `update.txt` copy rather than replacing it with lengthy generated release notes.

## Automated verification

- Full build regression suite passed: JavaScript syntax, protocol/stream/resume, API and official agent projection/history, tools, memory, prompts, market Java/PHP interoperability, update policy and chooser/store gates.
- `dev4-agent-rounds.test.js`: API eight-round fixture and website eight-round fixture; five-way barrier waits for the fifth result; sixth tool rejected; cancellation and late events; provider reasoning context; independent writing attachments, first/change/every-message and failure-not-consumed ticket behavior; Android SVG arc parameter groups. These are synthetic fixtures, not live account requests.
- Native probes: `promptProbe` 64 tests, `layoutProbe` 33 tests, `localToolProbe` 32 tests. Re-ran the 32-test probe after beauty assembly and entry fixes. Total 129 tests.
- Added dev4-beauty.test.js build gate: all three native entry paths, latest CSS, idempotence, disabled capture/injection defaults, bounded native-only Gecko channel and extension version.
- Actual renderer/entry/CSS browser fixtures: WeChat and Douyin at 390px; WeChat at 320px; mode selection and return to native content, avatar/bubble geometry and narrow composer. No fixture JavaScript errors. Screenshots: temp/dev4-beauty-douyin-390.png, temp/dev4-beauty-wechat-390.png, temp/dev4-beauty-wechat-320.png. Synthetic messages, not authenticated chat. Palette controls retain their pre-existing native-bubble behavior.
- One concurrent native rerun exhausted Windows/JVM native memory; retried with 256MiB probes and two active processors, passed without skipping assertions.
- Final APK: 617 ZIP-entry CRCs, two DEX checksums, stored/aligned resource table, required classes/assets and absence of signing/test residue checked by `ApkDevReleaseCheck.java`.
- `zipalign -c -P 16 4` passed. `apksigner` v2/v3 verification passed. `aapt2` identity matches the artifact section.

## MuMu device verification

- Device: Android 15, ADB `127.0.0.1:16416`.
- Final corrected APK installed in place with `adb install -r`: success, 180714051 bytes. No uninstall or app-data clear. Installed version name/code verified.
- Launched activity and local floating settings/prompt picker. Picker screenshot: `temp/dev4-icon-fix-picker-open.png`; tree: `temp/dev4-icon-fix-picker-open.xml`.
- Correct blue DeepSeek logo visible; new armor and writing presets visible; constitution absent. Picker and outer settings drafts cancelled; no changes saved to the user's prompt configuration.
- Local tools/notification explanation UI was exercised earlier in this run; no extra permission was granted for the user.
- Intermediate picker crash at 02:42:51 was fixed. The latest artifact was reinstalled at 03:33:46. During the final 03:36-03:40 smoke pass, Shell process 6150 remained alive; its log contained no FATAL EXCEPTION, AndroidRuntime, uncaught JavaScript error, SyntaxError or ReferenceError. Crash-buffer SIGSEGV entries were identified as the separate MuMu uiautomator shutdown process, not Shell.
- Final website page loaded normally after startup; the earlier sparse accessibility tree was not a persistent blank page. Screenshot: `temp/dev4-final-ui.png`. Home-page visibility does not establish whether the account is logged in. No message was sent.
- Exercised the actual native path Settings > Appearance & Background > Chat Beauty. The native appearance draft dismissed without Save, and the webpage beauty panel opened. Switched to WeChat and Douyin and inspected their empty-conversation shells, then used Return to official page to restore beauty-off state. Screenshots: `temp/dev4-final-beauty.png`, `temp/dev4-final-wechat-visible.png`, `temp/dev4-final-douyin.png`; restored tree: `temp/dev4-final-restored.xml`. Message bubbles themselves remain covered by offline browser fixtures, not a live authenticated device conversation.
- Device base.apk SHA-256 matched the local final artifact exactly: `c420ca29b892a8857401384bab416b44e6de94925ba356e3c8472833ae7cc687`. Device version name/code remained `1.2.0-dev-4` / `145`.

## Explicit validation limits

- The official channel showed a login screen earlier and later loaded its normal home page. Login status was not established; did not log in or submit messages on the user's behalf. No live API model request was made.
- Real Root/Shizuku device actions, the live vision-model screenshot round trip, live infinite-round behavior and actual background execution/return were not end-to-end tested. Android foreground-service/notification/overlay policy can still affect background operation.
- Beauty rendering was inspected in a real browser with offline synthetic fixtures, not live authenticated chat. No claim of pixel-perfect reproduction. Exploratory long-message fixtures are not signed off as an end-to-end live-chat test.
- A text-only model cannot understand screenshot images; provider compatibility must be verified with the user's chosen vision-capable connection.
- Local test delivery only. No upload, release publication or Stable update endpoint change.
