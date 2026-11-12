# Dev-5 Debug / 152: Official Tool Diagnostics

## Local APK

- Path: `Shell/build/.temp/DeepSeek-Shell-Free-v1.2.0-dev-5-debug-v152.apk`
- Package: `com.nixer.deepseekshell.dev`
- Version: `1.2.0-dev-5-debug` / `152`
- Size: `186993707` bytes
- SHA-256: `D5430736ED4E9774F3845076A06CC88DC749FE325DA8DB6DACF9DCC32999DDF4`
- Signer SHA-256: `11816dc9168bc42e9fe38811a3b9024c7e6908db86ee9801fd4122f29a52f707`

## Reproduction and Export

1. Install this APK over the existing Dev app. It uses the same package and signing certificate; the version code is higher.
2. Sign in and reproduce the problem in official website mode by asking the model to make a tool call and then answer after receiving the result.
3. Open Floating Settings -> Settings -> About -> `导出官网工具诊断日志`.
4. Save the `.jsonl` file and attach it to the support conversation. Review it before sharing.

The diagnostic activity is enabled only when the installed version name ends in `-debug`. The ordinary `1.2.0-dev-5` package does not expose it and does not persist these events.

## Privacy Boundary

The log contains timestamps, random trace IDs, protocol-tag classifications, tool names/counts, message/parent IDs, HTTP status/content type, stream completion state and error class. It does not store message text, reasoning, prompts, tool arguments/results, search queries, cookies, authorization headers, or API keys. Storage is app-private, bounded to 1 MiB, and exported only when the user selects a destination. Use `清除并重新开始` before a clean reproduction.

## Validation

- Node regression: official fetch/XHR tool flows, multi-round tools, `<final_answer>` vs `<final answer>` classification, privacy redaction, and protocol-v2 tests passed.
- Robolectric `layoutProbe`: 73 tests passed, including single-conversation import and diagnostics behavior.
- APK: full build gate passed; package identity, v2/v3 signing, 16 KiB alignment, ZIP CRC, DEX/resource checks passed.
- No ADB device was installed or tested. No live account reproduction was performed. The APK was not uploaded or deployed.
