# Dev 4 / 145 source

The unmodified source baseline was preserved before the avatar crop, message
styling, composer compatibility, duplicate message and launcher icon repairs in
commit `94062aba9074708a4e9b1178a12b9dd44a531d59`. Subsequent commits contain
the repairs requested on 2026-10-21. Application: DeepSeek Shell Free Dev, package
`com.nixer.deepseekshell.dev`, version `1.2.0-dev-4`, versionCode `145`.

The APK is rebuilt from `classic/stable-src-1.1.9` (apktool resources/smali and
assets) plus Java sources in `classic/stable-module-src`. Tests live under
`classic/tests`; Shizuku dependencies are in `classic/vendor`.
Native libraries and Gecko's omni.ja are stored with Git LFS; clone with LFS.

The existing Windows build entry point is
`classic/build-1.2.0-variant.ps1 -Channel dev -VersionCode 145 -VersionName 1.2.0-dev-4`.
It currently uses the local Android SDK/build-tools, JDK, apktool and private
release keystore paths recorded in `classic/build-stable.ps1`. Configure those
paths on another machine. The signing private key/password are intentionally
absent: use your own local signing material to build a separate installable APK.
Tests also need Node.js; native UI tests use Gradle and Android/Robolectric.

Excluded: APKs, caches, generated build directories, private signing material,
credentials and on-device account/chat data. The repository's original README
and LICENSE are preserved.

See `classic/DEV4-145-SESSION-THINKING-FIX.md` for the latest session deletion,
thinking-switch and guide layout repairs, validation boundaries and artifact.
See `classic/DEV4-145-LIGHT-UI.md` for the earlier visual revision.
The earlier avatar/message/icon repair is documented in `classic/DEV4-145-UI-FIX.md`.

Reference pre-change APK SHA-256:
`B56B7A27590C6B0F30B0837349FB9D6881AD09F9E294D438F79ACBAF535407E0`.
