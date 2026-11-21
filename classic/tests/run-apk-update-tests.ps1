param([string]$BuildDir)
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$build = if ($BuildDir) { $BuildDir } else { Join-Path $root 'stable-module-build' }
$json = Join-Path $build 'test-deps\json-20240303.jar'
if (-not (Test-Path -LiteralPath $json)) { throw 'Run market tests first to prepare the JSON test dependency.' }
$classes = Join-Path $build 'apk-update-test-classes'
New-Item -ItemType Directory -Force $classes | Out-Null
javac -encoding UTF-8 -cp $json -d $classes (Join-Path $root 'stable-module-src\com\local\deepseekshell\ApkUpdatePolicy.java') (Join-Path $PSScriptRoot 'com\local\deepseekshell\ApkUpdateJvmTest.java')
if ($LASTEXITCODE -ne 0) { throw 'APK update test compilation failed' }
java -cp "$json;$classes" com.local.deepseekshell.ApkUpdateJvmTest
if ($LASTEXITCODE -ne 0) { throw 'APK update tests failed' }
