# Dev 4 / 146 source

Application: DeepSeek Shell Free Dev, package `com.nixer.deepseekshell.dev`,
version `1.2.0-dev-4`, versionCode `146`.

This release retains the session deletion, DeepSeek thinking-switch and thinking
guide repairs from commit `716968b33280779bdc49b1ffe389e0607c1c9604`.
The published release changed the Dev build default/internal version and the
user-provided release notes. Subsequent local source changes fix wallpaper avatars,
synchronize native surfaces with the webpage theme, and use inset rounded windows
for About and native detail pages. The settings directory remains a floating panel.

Build with:

```powershell
./classic/build-1.2.0-variant.ps1 -Channel dev -VersionCode 146 -VersionName 1.2.0-dev-4
```

Local test output: `build/.temp/DeepSeek-Shell-Free-v1.2.0-dev-4-v146.apk`.
The approved published APK and its evidence are archived locally under
`build/release/1.2.0-dev-4-v146/`. Test builds do not replace that artifact.
See `SOURCE-145.md` for repository layout and local build prerequisites.
APK signing material is not part of this repository.

Publication is limited to the Dev website download and Dev update API. Stable
artifacts, package identity, metadata and routes must remain unchanged.
