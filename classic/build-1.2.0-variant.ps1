param(
    [ValidateSet('dev','stable')]
    [string]$Channel = 'dev',
    [string]$OutputApk,
    [int]$VersionCode,
    [string]$VersionName
)

$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$source = Join-Path $root 'stable-src-1.1.9'
$manifestPath = Join-Path $source 'AndroidManifest.xml'
$originalBytes = [IO.File]::ReadAllBytes($manifestPath)
$original = [IO.File]::ReadAllText($manifestPath)

if ($Channel -eq 'dev') {
    if (-not $OutputApk) {
        $OutputApk = Join-Path $root '..\build\.temp\DeepSeek-Shell-Free-v1.2.0-dev-4-v146.apk'
        New-Item -ItemType Directory -Force -Path (Split-Path -Parent $OutputApk) | Out-Null
    }
    if (-not $VersionCode) { $VersionCode = 146 }
    if (-not $VersionName) { $VersionName = '1.2.0-dev-4' }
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
    [IO.File]::WriteAllText($manifestPath, $manifest, (New-Object Text.UTF8Encoding($false)))
    & powershell -NoProfile -ExecutionPolicy Bypass -File (Join-Path $root 'build-stable.ps1') `
        -SourceDir $source -OutputApk $OutputApk -VersionCode $VersionCode `
        -VersionName $VersionName -AppLabel $label
    if ($LASTEXITCODE -ne 0) { throw "variant build failed" }
} finally {
    [IO.File]::WriteAllBytes($manifestPath, $originalBytes)
}

Write-Output "Built $Channel package $package -> $OutputApk"
