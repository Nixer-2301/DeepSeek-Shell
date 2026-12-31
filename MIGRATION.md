# 1.2.0 development-data migration package

The migration APK uses the development application ID
`com.nixer.deepseekshell.dev` and version code `20001`. Install it as an
in-place update over the development app, signed with the existing project
certificate. It keeps the app's private data and Android Keystore entry so the
exporter can decrypt the existing vault.

This revision uses the Dev launcher artwork (resized from
`classic/stable-src-1.1.9/res/drawable/icon_shell_new.png`). The foreground
screen displays elapsed time and five steps: reading files, merging API
history, collecting local data, compressing and verifying/saving. Counts
and percentages refer to the current step. Both ZIP passes count original
uncompressed bytes. Work without a known total uses an indeterminate bar.
Configuration changes reconnect to the in-process export. If the app is
backgrounded, navigation waits until it is foregrounded again.

The ZIP is written and read back for validation before the app opens
`https://shell.nixer.top/?stable_download=1` in the default browser. It
contains the stable importer's vault records, fully materialized paged API
sessions, API continuation archive, app preferences, local Skills and
memories, and local sticker images. API key fields are omitted from vault
configuration and preferences; other configuration fields are retained.

The DeepSeek browser login session is not copied. The stable app has a
different application ID and its browser profile is separate, so the user
needs to sign in again. A separately downloaded 396 MB local embedding model
is also left out; if it was installed, download it again in the stable app.
The source app and ZIP are left intact.

The stable importer source was updated to restore settings, continuations and
stickers and to preserve non-key configuration fields. The stable APK served
by the page must be built from this updated importer source for those additions
to be restored; older stable APKs only understand the earlier ZIP fields.

Unsigned local build:

```powershell
./build-migration.ps1
```

Signed build with the existing project key:

```powershell
./build-migration.ps1 -Sign -SigningKeyStore <keystore> -SigningPasswordFile <password-file>
```

For migration-only UI tests, add `-I "$PWD/migration-tests.gradle"` to the
native-ui Gradle command and run `test --tests '*MigrationProgressUiTest'
--tests '*MigrationArchiveWriterTest' --tests '*BackupMigrationTest'`.
