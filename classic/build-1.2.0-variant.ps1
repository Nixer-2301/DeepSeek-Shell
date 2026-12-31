param(
    [ValidateSet('dev','stable','diagnostic')]
    [string]$Channel = 'dev',
    [string]$OutputApk,
    [int]$VersionCode,
    [string]$VersionName,
    [string]$LocalEmbeddingDir,
    [switch]$DssDebug
)

$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$source = Join-Path $root 'stable-src-1.1.9'
$manifestPath = Join-Path $source 'AndroidManifest.xml'
$originalBytes = [IO.File]::ReadAllBytes($manifestPath)
$original = [IO.File]::ReadAllText($manifestPath)
if ($DssDebug -and ($Channel -ne 'dev' -or -not $OutputApk)) {
    throw 'DSS Debug with the Dev identity requires an explicit output path'
}

if ($Channel -eq 'diagnostic') {
    if (-not $OutputApk) { throw 'Diagnostic builds require an explicit OutputApk' }
    $VersionCode = 1
    $VersionName = '1'
    $package = 'com.test.dss'
    $label = 'DSS DEBUG'
} elseif ($Channel -eq 'dev') {
    if (-not $OutputApk) {
        $OutputApk = Join-Path $root '..\build\.temp\DeepSeek-Shell-Free-v1.2.0-dev-6-v151.apk'
        New-Item -ItemType Directory -Force -Path (Split-Path -Parent $OutputApk) | Out-Null
    }
    if (-not $VersionCode) { $VersionCode = 151 }
    if (-not $VersionName) { $VersionName = '1.2.0-dev-6' }
    $package = 'com.nixer.deepseekshell.dev'
    $label = 'DeepSeek Shell Free Dev'
} else {
    if (-not $OutputApk) { $OutputApk = Join-Path $root '..\build\DeepSeek-Shell-Free-v1.2.0.apk' }
    if (-not $VersionCode) { $VersionCode = 141 }
    if (-not $VersionName) { $VersionName = '1.2.0' }
    $package = 'com.nixer.deepseekshell'
    $label = 'DeepSeek Shell Free'
}

try {
    # Keep one source tree while making the package identity explicit in the
    # final manifest and generated provider authorities for this variant.
    $manifest = $original
    $manifest = $manifest.Replace('com.nixer.deepseekshell.dev', $package)
    $manifest = [regex]::Replace($manifest, 'android:versionCode="[0-9]+"', 'android:versionCode="' + $VersionCode + '"', 1)
    $manifest = [regex]::Replace($manifest, 'android:versionName="[^"]+"', 'android:versionName="' + $VersionName + '"', 1)
    $manifest = [regex]::Replace($manifest, 'android:label="[^"]+"', 'android:label="' + $label + '"', 1)
    if ($DssDebug) {
        $manifest = $manifest.Replace('</application>', '<meta-data android:name="com.nixer.deepseekshell.DSS_DEBUG" android:value="true"/></application>')
    }
    [IO.File]::WriteAllText($manifestPath, $manifest, (New-Object Text.UTF8Encoding($false)))
    $buildArgs = @('-SourceDir', $source, '-OutputApk', $OutputApk, '-VersionCode', "$VersionCode", '-VersionName', $VersionName, '-AppLabel', $label)
    if ($Channel -eq 'dev') { $buildArgs += '-IncludeLocalEmbedding' }
    if ($Channel -eq 'stable') { $buildArgs += '-StableLauncher' }
    if ($LocalEmbeddingDir) { $buildArgs += @('-LocalEmbeddingDir', $LocalEmbeddingDir) }
    & powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $root 'build-stable.ps1') @buildArgs
    if ($LASTEXITCODE -ne 0) { throw "variant build failed" }
} finally {
    [IO.File]::WriteAllBytes($manifestPath, $originalBytes)
}

Write-Output "Built $Channel package $package -> $OutputApk"
