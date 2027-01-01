param(
    [string]$SourceDir = "$PSScriptRoot\stable-src-1.1.9",
    [string]$OutputApk = "$PSScriptRoot\..\build\DeepSeek-Shell-Free-v1.2.0-dev-3-v144-restored.apk",
    [int]$VersionCode = 144,
    [string]$VersionName = '1.2.0-dev-3',
    [string]$AppLabel = 'DeepSeek Shell Free Dev',
    [switch]$StableLauncher,
    [switch]$IncludeLocalEmbedding,
    [string]$LocalEmbeddingDir
)

$ErrorActionPreference = "Stop"
$launcherEntry = 'res/drawable/icon_shell_new.png'
$launcherArtwork = if ($StableLauncher) { Join-Path $PSScriptRoot 'artwork\icon_shell_stable.png' } else { Join-Path $SourceDir $launcherEntry }
if (!(Test-Path -LiteralPath $launcherArtwork -PathType Leaf)) { throw "Missing launcher artwork: $launcherArtwork" }
$androidSdk = @($env:ANDROID_SDK_ROOT,$env:ANDROID_HOME,"J:\Android\sdk") |
    Where-Object { $_ -and (Test-Path -LiteralPath (Join-Path $_ "platforms\android-37.0\android.jar")) -and
        (Test-Path -LiteralPath (Join-Path $_ "build-tools\36.0.0\apksigner.bat")) } | Select-Object -First 1
if (!$androidSdk) { throw "Android SDK 37.0 and Build-Tools 36.0.0 are required. Set ANDROID_SDK_ROOT to their SDK directory." }
$androidJar = Join-Path $androidSdk "platforms\android-37.0\android.jar"
$buildTools = Join-Path $androidSdk "build-tools\36.0.0"
$apktoolDirectory = (Resolve-Path -LiteralPath "$PSScriptRoot\..\..\.tools").Path
$apktoolLink = "$env:TEMP\deepseek-shell-apktool-tools"
$apktool = "$apktoolLink\apktool_3.0.3.jar"
$keyStore = "$PSScriptRoot\..\build\DeepSeek-Shell-Offline.keystore"
$passwordFile = "$PSScriptRoot\..\build\.signing\DeepSeek-Shell-Offline.pass"
$moduleSource = "$PSScriptRoot\stable-module-src"
$moduleBuild = "$PSScriptRoot\stable-module-build"
$moduleLink = Get-Item -LiteralPath $moduleBuild -Force -ErrorAction SilentlyContinue
if ($moduleLink.LinkType -and ![IO.Directory]::Exists($moduleLink.Target)) {
    $moduleBuild = [IO.Path]::GetFullPath("$PSScriptRoot\..\build\.temp\stable-module-build")
}
$apktoolSource = "$env:TEMP\deepseek-shell-apktool-stable-src"

# The JavaScript regression tests use paths relative to classic/. Make the
# build independent of the caller's current directory.
Push-Location $PSScriptRoot

function Repair-DexChecksum([string]$Path) {
    $bytes = [IO.File]::ReadAllBytes($Path)
    if ($bytes.Length -lt 32 -or $bytes[0] -ne 0x64 -or $bytes[1] -ne 0x65 -or $bytes[2] -ne 0x78) { throw "Not a DEX file: $Path" }
    $sha = [Security.Cryptography.SHA1]::Create().ComputeHash($bytes, 32, $bytes.Length - 32)
    [Array]::Copy($sha, 0, $bytes, 12, $sha.Length)
    [uint32]$a = 1
    [uint32]$b = 0
    for ($i = 12; $i -lt $bytes.Length; $i++) {
        $a = ($a + $bytes[$i]) % 65521
        $b = ($b + $a) % 65521
    }
    [uint32]$adler = ($b -shl 16) -bor $a
    $bytes[8] = [byte]($adler -band 0xff)
    $bytes[9] = [byte](($adler -shr 8) -band 0xff)
    $bytes[10] = [byte](($adler -shr 16) -band 0xff)
    $bytes[11] = [byte](($adler -shr 24) -band 0xff)
    [IO.File]::WriteAllBytes($Path, $bytes)
}

& powershell -NoProfile -ExecutionPolicy Bypass -File "$PSScriptRoot\tests\source-invariants.ps1" -SourceDir $SourceDir -ModuleSource $moduleSource -VersionCode $VersionCode -VersionName $VersionName -AppLabel $AppLabel
if ($LASTEXITCODE -ne 0) { throw "Source invariant tests failed" }
node "$PSScriptRoot\tests\skill-runtime.test.js"
if ($LASTEXITCODE -ne 0) { throw "SKILL runtime tests failed" }
node "$PSScriptRoot\tests\api-seed-bootstrap.test.js"
if ($LASTEXITCODE -ne 0) { throw "API seed bootstrap test failed" }
node "$PSScriptRoot\tests\skill-remount.test.js"
if ($LASTEXITCODE -ne 0) { throw "SKILL remount test failed" }
$env:FORCE_OFFICIAL_MODE = "1"
try {
    node "$PSScriptRoot\tests\skill-remount.test.js"
    if ($LASTEXITCODE -ne 0) { throw "Official SKILL remount test failed" }
} finally { Remove-Item Env:FORCE_OFFICIAL_MODE -ErrorAction SilentlyContinue }
$env:FORCE_API_MODE = "1"
try {
    node "$PSScriptRoot\tests\skill-remount.test.js"
    if ($LASTEXITCODE -ne 0) { throw "API SKILL remount test failed" }
} finally { Remove-Item Env:FORCE_API_MODE -ErrorAction SilentlyContinue }
node "$PSScriptRoot\tests\protocol.test.js"
if ($LASTEXITCODE -ne 0) { throw "Protocol tests failed" }
node "$PSScriptRoot\tests\connection-migration.test.js"
if ($LASTEXITCODE -ne 0) { throw "Connection migration test failed" }
node "$PSScriptRoot\tests\api-session-delete.test.js"
if ($LASTEXITCODE -ne 0) { throw "API session deletion tests failed" }
node "$PSScriptRoot\tests\empty-store-regression.test.js"
if ($LASTEXITCODE -ne 0) { throw "Empty-store regression failed" }
node "$PSScriptRoot\tests\prompt-turn-runtime.test.js"
if ($LASTEXITCODE -ne 0) { throw "Prompt turn regression failed" }
node "$PSScriptRoot\tests\builtin-preset.test.js"
if ($LASTEXITCODE -ne 0) { throw "Builtin preset/JavaScript regression failed" }
node "$PSScriptRoot\tests\prompt-dialog-button.test.js"
if ($LASTEXITCODE -ne 0) { throw "Prompt dialog button regression failed" }
node "$PSScriptRoot\tests\api-resume-compat.test.js"
if ($LASTEXITCODE -ne 0) { throw "Stream resume compatibility regression failed" }
node "$PSScriptRoot\tests\official-resume.test.js"
if ($LASTEXITCODE -ne 0) { throw "Official stream resume regression failed" }
node "$PSScriptRoot\tests\official-fast-seed.test.js"
if ($LASTEXITCODE -ne 0) { throw "Official fast preinjection regression failed" }
node "$PSScriptRoot\tests\renderer-empty-store.test.js"
if ($LASTEXITCODE -ne 0) { throw "Renderer persistence regression failed" }
node "$PSScriptRoot\tests\reasoning-projection.test.js"
if ($LASTEXITCODE -ne 0) { throw "Reasoning projection regression failed" }
node "$PSScriptRoot\tests\agent-tools.test.js"
if ($LASTEXITCODE -ne 0) { throw "Agent tools regression failed" }
node "$PSScriptRoot\tests\tool-error-status.test.js"
if ($LASTEXITCODE -ne 0) { throw "Tool error status regression failed" }
node "$PSScriptRoot\tests\api-request-shape.test.js"
if ($LASTEXITCODE -ne 0) { throw "API request shape regression failed" }
node "$PSScriptRoot\tests\deepseek-tts.test.js"
if ($LASTEXITCODE -ne 0) { throw "DeepSeek TTS integration regression failed" }
node "$PSScriptRoot\tests\dev4-agent-rounds.test.js"
if ($LASTEXITCODE -ne 0) { throw "Dev4 multi-round regression failed" }
node "$PSScriptRoot\tests\tool-rounds-flow.test.js"
if ($LASTEXITCODE -ne 0) { throw "Tool rounds flow regression failed" }
node "$PSScriptRoot\tests\attachment-speed.test.js"
if ($LASTEXITCODE -ne 0) { throw "Attachment upload/retry regression failed" }
node "$PSScriptRoot\tests\agent-protocol-v2.test.js"
if ($LASTEXITCODE -ne 0) { throw "Tool protocol v2 regression failed" }
node "$PSScriptRoot\tests\dev4-beauty.test.js"
if ($LASTEXITCODE -ne 0) { throw "Dev4 beauty integration regression failed" }
node "$PSScriptRoot\tests\beauty-shared-state.test.js"
if ($LASTEXITCODE -ne 0) { throw "Beauty shared state regression failed" }
node "$PSScriptRoot\tests\information-settings.test.js"
if ($LASTEXITCODE -ne 0) { throw "Information settings/persona delivery regression failed" }
node "$PSScriptRoot\tests\local-tools.test.js"
if ($LASTEXITCODE -ne 0) { throw "Local tools regression failed" }
node "$PSScriptRoot\tests\bridge-local-tools.test.js"
if ($LASTEXITCODE -ne 0) { throw "Local tools bridge regression failed" }
node "$PSScriptRoot\tests\bridge-memory.test.js"
if ($LASTEXITCODE -ne 0) { throw "Memory bridge regression failed" }
node "$PSScriptRoot\tests\conversation-memory.test.js"
if ($LASTEXITCODE -ne 0) { throw "Conversation memory regression failed" }
node "$PSScriptRoot\tests\context-compaction.test.js"
if ($LASTEXITCODE -ne 0) { throw "Context compaction regression failed" }
node "$PSScriptRoot\tests\context-compression-bridge.test.js"
if ($LASTEXITCODE -ne 0) { throw "Context compression bridge regression failed" }
node "$PSScriptRoot\tests\preflight-isolation.test.js"
if ($LASTEXITCODE -ne 0) { throw "API preflight isolation regression failed" }
node "$PSScriptRoot\tests\api-incomplete-turn.test.js"
if ($LASTEXITCODE -ne 0) { throw "Incomplete API turn regression failed" }
node "$PSScriptRoot\tests\local-tool-state.test.js"
if ($LASTEXITCODE -ne 0) { throw "Local tools state/attachment regression failed" }
node "$PSScriptRoot\tests\tool-target.test.js"
if ($LASTEXITCODE -ne 0) { throw "Tool result target/continuation regression failed" }
node "$PSScriptRoot\tests\official-agent.test.js"
if ($LASTEXITCODE -ne 0) { throw "Official hidden-tool regression failed" }
node "$PSScriptRoot\tests\official-diagnostics.test.js"
if ($LASTEXITCODE -ne 0) { throw "Official diagnostics regression failed" }
node "$PSScriptRoot\tests\official-account-health.test.js"
if ($LASTEXITCODE -ne 0) { throw "Official account health regression failed" }
node "$PSScriptRoot\tests\model-flow-diagnostics.test.js"
if ($LASTEXITCODE -ne 0) { throw "Model flow diagnostics regression failed" }
node "$PSScriptRoot\tests\onboarding-gecko-login.test.js"
if ($LASTEXITCODE -ne 0) { throw "Gecko onboarding login regression failed" }
node "$PSScriptRoot\tests\continuation-context.test.js"
if ($LASTEXITCODE -ne 0) { throw "Continuation context regression failed" }
node "$PSScriptRoot\tests\official-local-continuation.test.js"
if ($LASTEXITCODE -ne 0) { throw "Official local continuation regression failed" }
node "$PSScriptRoot\tests\official-skill-attachment.test.js"
if ($LASTEXITCODE -ne 0) { throw "Official Skill attachment regression failed" }
node "$PSScriptRoot\tests\protocol-guard.test.js"
if ($LASTEXITCODE -ne 0) { throw "Protocol guard regression failed" }
node "$PSScriptRoot\tests\bridge-load.test.js"
if ($LASTEXITCODE -ne 0) { throw "Native bridge startup/reload regression failed" }
node "$PSScriptRoot\tests\api-web-search.test.js"
if ($LASTEXITCODE -ne 0) { throw "Official API web search regression failed" }
node "$PSScriptRoot\tests\bridge-web-search.test.js"
if ($LASTEXITCODE -ne 0) { throw "Native web search bridge regression failed" }
& powershell -NoProfile -ExecutionPolicy Bypass -File "$PSScriptRoot\tests\run-market-tests.ps1" -BuildDir $moduleBuild
if ($LASTEXITCODE -ne 0) { throw "Persona market regression tests failed" }
& powershell -NoProfile -ExecutionPolicy Bypass -File "$PSScriptRoot\tests\run-apk-update-tests.ps1" -BuildDir $moduleBuild
if ($LASTEXITCODE -ne 0) { throw "APK update regression tests failed" }

# aapt2 on Windows can misdecode non-ASCII command-line paths. Build through a
# stable ASCII junction while keeping the editable source in its original path.
$sourceTarget = [IO.Path]::GetFullPath((Resolve-Path -LiteralPath $SourceDir).Path)
if (Test-Path -LiteralPath $apktoolSource) {
    $item = Get-Item -LiteralPath $apktoolSource -Force
    if ($item.LinkType -ne "Junction") { throw "Unexpected apktool staging path: $apktoolSource" }
    $stagingTarget = [IO.Path]::GetFullPath([string]$item.Target)
    if ($stagingTarget -ne $sourceTarget) {
        Write-Output "Refreshing stale apktool staging junction: $stagingTarget -> $sourceTarget"
        # Delete only the junction, never its source tree. Windows PowerShell's
        # Remove-Item can fail with NullReferenceException on directory links.
        [IO.Directory]::Delete($apktoolSource)
        New-Item -ItemType Junction -Path $apktoolSource -Target $sourceTarget | Out-Null
    }
} else {
    New-Item -ItemType Junction -Path $apktoolSource -Target $sourceTarget | Out-Null
}
if (Test-Path -LiteralPath $apktoolLink) {
    $item = Get-Item -LiteralPath $apktoolLink -Force
    if ($item.LinkType -ne "Junction") { throw "Unexpected apktool tool path: $apktoolLink" }
} else {
    New-Item -ItemType Junction -Path $apktoolLink -Target $apktoolDirectory | Out-Null
}

if (Test-Path -LiteralPath "$moduleBuild\classes") {
    $classTarget = [IO.Path]::GetFullPath("$moduleBuild\classes")
    $expectedClassTargets = @("$PSScriptRoot\stable-module-build\classes","$PSScriptRoot\..\build\.temp\stable-module-build\classes") |
        ForEach-Object { [IO.Path]::GetFullPath($_) }
    if ($classTarget -notin $expectedClassTargets) { throw "Unexpected class build target" }
    Remove-Item -LiteralPath "$moduleBuild\classes" -Recurse -Force
}
New-Item -ItemType Directory -Force "$moduleBuild\classes" | Out-Null
$javaFiles = Get-ChildItem "$moduleSource\com\local\deepseekshell\*.java" | ForEach-Object FullName
$toolJars = @(Get-ChildItem "$PSScriptRoot\vendor\shizuku\*.jar" | ForEach-Object FullName)
$moduleClasspath = (@($androidJar) + $toolJars) -join ';'
javac -encoding UTF-8 -source 8 -target 8 -cp $moduleClasspath -d "$moduleBuild\classes" $javaFiles
if ($LASTEXITCODE -ne 0) { throw "SKILL Java compilation failed" }

New-Item -ItemType Directory -Force "$moduleBuild\test-classes" | Out-Null
javac -encoding UTF-8 -source 8 -target 8 -d "$moduleBuild\test-classes" "$moduleSource\com\local\deepseekshell\ApiModelEndpoint.java" "$PSScriptRoot\tests\ApiModelEndpointTest.java"
if ($LASTEXITCODE -ne 0) { throw "API model endpoint test compilation failed" }
java -cp "$moduleBuild\test-classes" com.local.deepseekshell.ApiModelEndpointTest
if ($LASTEXITCODE -ne 0) { throw "API model endpoint tests failed" }
javac -encoding UTF-8 -source 8 -target 8 -cp "$moduleBuild\classes" -d "$moduleBuild\test-classes" "$PSScriptRoot\tests\OnboardingLoginEligibilityTest.java"
if ($LASTEXITCODE -ne 0) { throw "Onboarding login eligibility test compilation failed" }
java -cp "$moduleBuild\classes;$moduleBuild\test-classes" com.local.deepseekshell.OnboardingLoginEligibilityTest
if ($LASTEXITCODE -ne 0) { throw "Onboarding login eligibility tests failed" }
$jsonFixture = "$moduleBuild\test-deps\json-20240303.jar"
javac -encoding UTF-8 -cp "$jsonFixture;$moduleBuild\classes;$androidJar" -d "$moduleBuild\test-classes" "$PSScriptRoot\tests\ApiProviderRequestTest.java"
if ($LASTEXITCODE -ne 0) { throw "API provider request test compilation failed" }
java -cp "$jsonFixture;$moduleBuild\classes;$moduleBuild\test-classes;$androidJar" com.local.deepseekshell.ApiProviderRequestTest
if ($LASTEXITCODE -ne 0) { throw "API provider request tests failed" }
javac -encoding UTF-8 -cp "$jsonFixture;$moduleBuild\classes" -d "$moduleBuild\test-classes" "$PSScriptRoot\tests\DeepSeekHistoryImportTest.java"
if ($LASTEXITCODE -ne 0) { throw "DeepSeek history import test compilation failed" }
java -cp "$jsonFixture;$moduleBuild\classes;$moduleBuild\test-classes" com.local.deepseekshell.DeepSeekHistoryImportTest
if ($LASTEXITCODE -ne 0) { throw "DeepSeek history import tests failed" }
javac -encoding UTF-8 -cp "$jsonFixture;$moduleBuild\classes;$androidJar" -d "$moduleBuild\test-classes" "$PSScriptRoot\tests\OfficialAccountsTest.java"
if ($LASTEXITCODE -ne 0) { throw "Official accounts test compilation failed" }
java -cp "$jsonFixture;$moduleBuild\classes;$moduleBuild\test-classes;$androidJar" com.local.deepseekshell.OfficialAccountsTest
if ($LASTEXITCODE -ne 0) { throw "Official accounts tests failed" }
javac -encoding UTF-8 -cp "$jsonFixture;$moduleBuild\classes" -d "$moduleBuild\test-classes" "$PSScriptRoot\tests\AccountHealthStateTest.java"
if ($LASTEXITCODE -ne 0) { throw "Account health state test compilation failed" }
java -cp "$jsonFixture;$moduleBuild\classes;$moduleBuild\test-classes" com.local.deepseekshell.AccountHealthStateTest
if ($LASTEXITCODE -ne 0) { throw "Account health state tests failed" }
javac -encoding UTF-8 -source 8 -target 8 -cp "$androidJar;$moduleBuild\classes" -d "$moduleBuild\test-classes" "$PSScriptRoot\tests\com\local\deepseekshell\SkillStoreJvmTest.java"
if ($LASTEXITCODE -ne 0) { throw "SKILL JVM test compilation failed" }
java -cp "$androidJar;$moduleBuild\classes;$moduleBuild\test-classes" com.local.deepseekshell.SkillStoreJvmTest
if ($LASTEXITCODE -ne 0) { throw "SKILL JVM tests failed" }
javac -encoding UTF-8 -source 8 -target 8 -cp "$moduleBuild\classes" -d "$moduleBuild\test-classes" "$PSScriptRoot\tests\com\local\deepseekshell\ChooserFallbackJvmTest.java"
if ($LASTEXITCODE -ne 0) { throw "Chooser fallback JVM test compilation failed" }
java -cp "$moduleBuild\classes;$moduleBuild\test-classes" com.local.deepseekshell.ChooserFallbackJvmTest
if ($LASTEXITCODE -ne 0) { throw "Chooser fallback JVM test failed" }

jar cf "$moduleBuild\skill-module.jar" -C "$moduleBuild\classes" .
& "$buildTools\d8.bat" --min-api 26 --lib $androidJar --output $moduleBuild "$moduleBuild\skill-module.jar" @toolJars
if ($LASTEXITCODE -ne 0) { throw "SKILL dex compilation failed" }

$onboardingVendor = Join-Path $PSScriptRoot "vendor\onboarding"
$onboardingDexDir = Join-Path $moduleBuild "onboarding-dex-$([guid]::NewGuid().ToString('N'))"
New-Item -ItemType Directory -Path $onboardingDexDir | Out-Null
try {
    $coreSource = Join-Path $onboardingDexDir "core-source"
    $coreFiltered = Join-Path $onboardingDexDir "core-filtered"
    New-Item -ItemType Directory -Path $coreSource,$coreFiltered | Out-Null
    Push-Location $coreSource
    try {
        & jar xf "$onboardingVendor\androidx-core-1.19.1.jar"
        if ($LASTEXITCODE -ne 0) { throw "AndroidX Core extraction failed" }
    } finally { Pop-Location }
    $duplicateCoreClasses = @(
        "androidx/core/app/CoreComponentFactory",
        "androidx/core/app/RemoteActionCompat",
        "androidx/core/app/RemoteActionCompatParcelizer",
        "androidx/core/graphics/drawable/IconCompat",
        "androidx/core/graphics/drawable/IconCompatParcelizer",
        "androidx/core/view/insets/ProtectionLayout",
        "androidx/core/widget/ContentLoadingProgressBar",
        "androidx/core/widget/NestedScrollView",
        "android/support/v4/app/RemoteActionCompatParcelizer",
        "android/support/v4/graphics/drawable/IconCompatParcelizer"
    )
    foreach ($file in Get-ChildItem -LiteralPath $coreSource -Recurse -File) {
        $relative = $file.FullName.Substring($coreSource.Length).TrimStart('\').Replace('\','/')
        $className = $relative -replace '\.class$',''
        if ($duplicateCoreClasses | Where-Object { $className -eq $_ -or $className.StartsWith($_ + '$') }) { continue }
        $target = Join-Path $coreFiltered $relative
        New-Item -ItemType Directory -Force -Path (Split-Path -Parent $target) | Out-Null
        Copy-Item -LiteralPath $file.FullName -Destination $target
    }
    $coreJar = Join-Path $onboardingDexDir "androidx-core-filtered.jar"
    & jar cf $coreJar -C $coreFiltered .
    if ($LASTEXITCODE -ne 0) { throw "AndroidX Core filtered jar creation failed" }
    $coreRSourceDir = Join-Path $onboardingDexDir "core-r-source"
    $coreRPackageDir = Join-Path $coreRSourceDir "androidx\core"
    $coreRClassesDir = Join-Path $onboardingDexDir "core-r-classes"
    New-Item -ItemType Directory -Force -Path $coreRPackageDir,$coreRClassesDir | Out-Null
    $resourceXml = [xml](Get-Content -Raw (Join-Path $SourceDir "res\values\public.xml"))
    $coreRSource = [System.Text.StringBuilder]::new()
    [void]$coreRSource.AppendLine("package androidx.core;")
    [void]$coreRSource.AppendLine("public final class R { public static final class id {")
    foreach ($resource in $resourceXml.resources.public) {
        if ($resource.type -ne "id" -or $resource.name -notmatch '^[A-Za-z_$][A-Za-z0-9_$]*$') { continue }
        [void]$coreRSource.AppendLine("public static int $($resource.name) = $($resource.id);")
    }
    [void]$coreRSource.AppendLine("} }")
    $coreRJava = Join-Path $coreRPackageDir "R.java"
    [IO.File]::WriteAllText($coreRJava, $coreRSource.ToString(), [Text.UTF8Encoding]::new($false))
    & javac -encoding UTF-8 -source 8 -target 8 -d $coreRClassesDir $coreRJava
    if ($LASTEXITCODE -ne 0) { throw "AndroidX Core R$id compatibility class compilation failed" }
    $coreRJar = Join-Path $onboardingDexDir "androidx-core-r.jar"
    & jar cf $coreRJar -C $coreRClassesDir .
    if ($LASTEXITCODE -ne 0) { throw "AndroidX Core R$id compatibility jar creation failed" }
    $onboardingInputs = @(
        "$onboardingVendor\Temp-shell-v5-classes.jar",
        "$onboardingVendor\onboarding-R.jar",
        $coreJar,
        $coreRJar,
        "$onboardingVendor\kotlinx-coroutines-core-1.9.0.dex",
        "$onboardingVendor\kotlinx-coroutines-android-1.9.0.dex"
    )
    foreach ($input in $onboardingInputs) {
        if (-not (Test-Path -LiteralPath $input -PathType Leaf)) { throw "Onboarding dependency missing: $input" }
    }
    & "$buildTools\d8.bat" -JXmx768M -JXss512k -JXX:+UseSerialGC --min-api 26 --lib $androidJar --output $onboardingDexDir @onboardingInputs
    if ($LASTEXITCODE -ne 0) { throw "Onboarding library DEX compilation failed" }
    $onboardingDexFiles = @(Get-ChildItem -LiteralPath $onboardingDexDir -Filter "classes*.dex" -File | Sort-Object Name)
    if ($onboardingDexFiles.Count -ne 1) { throw "Expected one onboarding DEX, found $($onboardingDexFiles.Count)" }
    $onboardingDexName = "classes3.dex"
    Copy-Item -LiteralPath $onboardingDexFiles[0].FullName -Destination (Join-Path $moduleBuild $onboardingDexName) -Force
} finally {
    if (Test-Path -LiteralPath $onboardingDexDir) { Remove-Item -LiteralPath $onboardingDexDir -Force -Recurse }
}

if ($IncludeLocalEmbedding) {
    if ($LocalEmbeddingDir) {
        $localEmbedding = [IO.Path]::GetFullPath($LocalEmbeddingDir)
        if (-not $localEmbedding.StartsWith([IO.Path]::GetFullPath($moduleBuild) + [IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase)) { throw 'Local embedding input must stay inside the selected module build directory' }
        if (-not (Test-Path -LiteralPath (Join-Path $localEmbedding 'arm64-v8a\libshell_embedding.so') -PathType Leaf) -or -not (Test-Path -LiteralPath (Join-Path $localEmbedding 'llama.cpp-LICENSE.txt') -PathType Leaf)) { throw "Local embedding input is incomplete: $localEmbedding" }
    } else {
        $localEmbedding = Join-Path $moduleBuild "local-embedding-$VersionCode"
        if (Test-Path -LiteralPath $localEmbedding) { throw "Refusing to overwrite existing local embedding output: $localEmbedding" }
        & powershell -NoProfile -ExecutionPolicy Bypass -File "$PSScriptRoot\build-local-embedding.ps1" `
            -OutputDir $localEmbedding -Abi arm64-v8a
        if ($LASTEXITCODE -ne 0) { throw "Local embedding native build failed" }
    }
}

# This workspace is memory constrained; apktool's default parallel smaling can
# exhaust native memory on the 260 MB source APK.
& java -Xms32m -Xmx384m -Xss512k -XX:+UseSerialGC -jar $apktool b -j 1 $apktoolSource -o "$moduleBuild\base.apk"
if ($LASTEXITCODE -ne 0) { throw "APK rebuild failed" }

Copy-Item -LiteralPath "$moduleBuild\classes.dex" -Destination "$moduleBuild\classes2.dex" -Force
& jar uf "$moduleBuild\base.apk" -C $moduleBuild classes2.dex
if ($LASTEXITCODE -ne 0) { throw "DEX insertion failed" }
if ((& jar tf "$moduleBuild\base.apk") -contains "classes3.dex") { throw "APK already contains classes3.dex before onboarding insertion" }
& jar uf "$moduleBuild\base.apk" -C $moduleBuild classes3.dex
if ($LASTEXITCODE -ne 0) { throw "Onboarding DEX insertion failed" }
# The emulator-only x86_64 Gecko libraries account for ~84 MB compressed.
# Repack through a temporary directory instead of ZipArchive Update: the latter
# can leave stale CRC/size records in APKs produced by apktool on Windows.
$repack = Join-Path $env:TEMP "deepseek-shell-repack-$([guid]::NewGuid().ToString('N'))"
New-Item -ItemType Directory -Force $repack | Out-Null
try {
    Push-Location $repack
    & jar xf "$moduleBuild\base.apk"
    if ($LASTEXITCODE -ne 0) { throw "APK staging extraction failed" }
    # Replace only the staged PNG. The resource ID and shared Dev source stay unchanged.
    if ($StableLauncher) {
        $launcherTarget = Join-Path $repack $launcherEntry
        if (!(Test-Path -LiteralPath $launcherTarget -PathType Leaf)) { throw 'Launcher resource missing from APK' }
        Copy-Item -LiteralPath $launcherArtwork -Destination $launcherTarget -Force
    }
    & powershell -NoProfile -ExecutionPolicy Bypass -File "$PSScriptRoot\prepare-gecko-wallpaper.ps1" `
        -SourceArchive "$SourceDir\assets\omni.ja" -OutputArchive (Join-Path $repack "assets\omni.ja")
    if ($LASTEXITCODE -ne 0) { throw "Gecko wallpaper canvas preparation failed" }
    foreach ($dex in Get-ChildItem -LiteralPath $repack -Filter "classes*.dex" -File) {
        Repair-DexChecksum $dex.FullName
    }
    # R8 removed these PQC algorithms but left their lookup tables. Refuse to
    # trim them if a future DEX reintroduces an algorithm or resource reference.
    java "$PSScriptRoot\tests\ApkDevReleaseCheck.java" --pqc-precheck $repack
    if ($LASTEXITCODE -ne 0) { throw "PQC resource removal precheck failed" }
    $unusedPqcFiles = @(
        "org/bouncycastle/pqc/crypto/picnic/lowmc.properties",
        "org/bouncycastle/pqc/crypto/sike/p434.properties",
        "org/bouncycastle/pqc/crypto/sike/p503.properties",
        "org/bouncycastle/pqc/crypto/sike/p610.properties",
        "org/bouncycastle/pqc/crypto/sike/p751.properties"
    )
    foreach ($path in $unusedPqcFiles) {
        $file = Join-Path $repack $path
        if (Test-Path -LiteralPath $file) { Remove-Item -LiteralPath $file -Force }
    }
    Write-Output "Removed five unreferenced PQC lookup-table paths from staged APK"
    $emulatorFiles = @(Get-ChildItem -LiteralPath (Join-Path $repack "lib\x86_64") -File -Recurse -ErrorAction SilentlyContinue)
    foreach ($file in $emulatorFiles) { Remove-Item -LiteralPath $file.FullName -Force }
    if (Test-Path -LiteralPath (Join-Path $repack "lib\x86_64")) { Remove-Item -LiteralPath (Join-Path $repack "lib\x86_64") -Force -Recurse }
    if ($IncludeLocalEmbedding) {
        $nativeLibrary = Join-Path $localEmbedding "arm64-v8a\libshell_embedding.so"
        $nativeDirectory = Join-Path $repack "lib\arm64-v8a"
        if (-not (Test-Path -LiteralPath $nativeLibrary -PathType Leaf)) { throw "Local embedding library missing: $nativeLibrary" }
        New-Item -ItemType Directory -Force -Path $nativeDirectory | Out-Null
        Copy-Item -LiteralPath $nativeLibrary -Destination (Join-Path $nativeDirectory "libshell_embedding.so") -Force
        $licenseDirectory = Join-Path $repack "assets\licenses"
        New-Item -ItemType Directory -Force -Path $licenseDirectory | Out-Null
        Copy-Item -LiteralPath (Join-Path $localEmbedding "llama.cpp-LICENSE.txt") -Destination (Join-Path $licenseDirectory "llama.cpp-LICENSE.txt") -Force
    }
    & jar cf "$moduleBuild\base-no-x86_64.apk" -C $repack .
    if ($LASTEXITCODE -ne 0) { throw "APK staging repack failed" }
    # Android 11+ refuses compressed resources.arsc when targetSdk >= 30.
    # jar cf compresses it, so replace that entry with a stored ZIP entry.
    & jar u0f "$moduleBuild\base-no-x86_64.apk" -C $repack resources.arsc
    if ($LASTEXITCODE -ne 0) { throw "APK resource table storage failed" }
    Move-Item -LiteralPath "$moduleBuild\base-no-x86_64.apk" -Destination "$moduleBuild\base.apk" -Force
    Write-Output "Removed $($emulatorFiles.Count) x86_64 emulator libraries from staged APK"
} finally {
    Pop-Location
    if (Test-Path -LiteralPath $repack) { Remove-Item -LiteralPath $repack -Force -Recurse }
}
$badging = & "$buildTools\aapt2.exe" dump badging "$moduleBuild\base.apk"
if ($LASTEXITCODE -ne 0) { throw "APK ZIP integrity failed before alignment" }
$isStablePackage = [bool]($badging -match "^package: name='com\.nixer\.deepseekshell'")
if ($isStablePackage -ne [bool]$StableLauncher) { throw 'Launcher channel does not match APK package' }
$icons = @($badging -match '^application-icon-')
if (!$icons.Count -or ($icons -notmatch (":'" + [regex]::Escape($launcherEntry) + "'$"))) {
    throw 'Unexpected launcher resource in APK badging'
}

& "$buildTools\zipalign.exe" -P 16 -f 4 "$moduleBuild\base.apk" "$moduleBuild\aligned.apk"
if ($LASTEXITCODE -ne 0) { throw "zipalign failed" }
& "$buildTools\apksigner.bat" sign --ks $keyStore --ks-key-alias deepseek-shell-offline --ks-pass "file:$passwordFile" --v1-signing-enabled false --v2-signing-enabled true --v3-signing-enabled true --v4-signing-enabled false --out $OutputApk "$moduleBuild\aligned.apk"
if ($LASTEXITCODE -ne 0) { throw "APK signing failed" }
& "$buildTools\zipalign.exe" -c -P 16 4 $OutputApk
if ($LASTEXITCODE -ne 0) { throw "Final APK alignment failed" }
java "$PSScriptRoot\tests\ApkPackagingCheck.java" $OutputApk
if ($LASTEXITCODE -ne 0) { throw "Final APK resource table is compressed or missing" }
java "$PSScriptRoot\tests\ApkDevReleaseCheck.java" $OutputApk $launcherArtwork
if ($LASTEXITCODE -ne 0) { throw "Final APK release/resource verification failed" }
& "$buildTools\apksigner.bat" verify --verbose --print-certs $OutputApk
if ($LASTEXITCODE -ne 0) { throw "APK signature verification failed" }
& "$buildTools\aapt2.exe" dump badging $OutputApk | Out-Null
if ($LASTEXITCODE -ne 0) { throw "Final APK ZIP integrity failed" }

$apkEntries = & jar tf $OutputApk
if ($LASTEXITCODE -ne 0) { throw "APK entry verification failed" }
$forbiddenProfiles = @($apkEntries | Where-Object { $_ -match '(?i)(baseline\.profm?$|\.dm$)' })
if ($forbiddenProfiles.Count -ne 0) { throw "APK contains stale runtime profiles: $($forbiddenProfiles -join ', ')" }
$requiredEntries = @("classes.dex", "classes2.dex", "classes3.dex", "assets/skill-runtime.js", "assets/builtin_skill_system.txt", "assets/adapter.js", "assets/official.js", "assets/protocol-guard.js", "assets/builtin_prompt_armor.md", "assets/builtin_prompt_roleplay.txt", "assets/builtin_prompt_cold.txt", "assets/builtin_prompt_quality.txt", "assets/builtin_skills/writing.md", "assets/builtin_skills/mored.md", "assets/prompt-deepseek.svg")
if ($IncludeLocalEmbedding) { $requiredEntries += @("lib/arm64-v8a/libshell_embedding.so", "assets/licenses/llama.cpp-LICENSE.txt") }
foreach ($requiredEntry in $requiredEntries) {
    if ($apkEntries -notcontains $requiredEntry) { throw "APK is missing required entry: $requiredEntry" }
}
Write-Output "APK entry verification passed"
foreach ($removedPrompt in @("assets/builtin_prompt_constitution.md", "assets/builtin_prompt_writing.md", "assets/builtin_prompt_writing_2.md", "assets/builtin_prompt_clarity_once.txt")) {
    if ($apkEntries -contains $removedPrompt) { throw "Removed prompt preset is still packaged: $removedPrompt" }
}
Pop-Location
