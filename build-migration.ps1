param(
    [string]$OutputApk,
    [switch]$Sign,
    [string]$SigningKeyStore,
    [string]$SigningPasswordFile
)
$ErrorActionPreference='Stop'
$sdk=@($env:ANDROID_SDK_ROOT,$env:ANDROID_HOME,'J:\Android\sdk') | Where-Object { $_ -and (Test-Path -LiteralPath (Join-Path $_ 'platforms\android-37.0\android.jar')) } | Select-Object -First 1
if(-not $sdk){throw 'Android SDK 37 is required (set ANDROID_SDK_ROOT).'}
$tools=Join-Path $sdk 'build-tools\36.0.0'
$androidJar=Join-Path $sdk 'platforms\android-37.0\android.jar'
foreach($tool in @('aapt2.exe','d8.bat','zipalign.exe','apksigner.bat')){if(-not(Test-Path -LiteralPath (Join-Path $tools $tool))){throw "Missing Android build tool: $tool"}}
if($Sign -and (-not $SigningKeyStore -or -not $SigningPasswordFile)){throw 'Signing requires explicit SigningKeyStore and SigningPasswordFile arguments.'}
if($Sign -and (!(Test-Path -LiteralPath $SigningKeyStore) -or !(Test-Path -LiteralPath $SigningPasswordFile))){throw 'The requested signing inputs are not available.'}
$root=$PSScriptRoot
$outDir=Join-Path $root 'build'
New-Item -ItemType Directory -Force -Path $outDir | Out-Null
if(-not $OutputApk){$OutputApk=Join-Path $outDir $(if($Sign){'DeepSeek-Shell-Migration-v1.2.0-20001.apk'}else{'DeepSeek-Shell-Migration-v1.2.0-20001.unsigned.apk'})}
$OutputApk=[IO.Path]::GetFullPath($OutputApk)
$stage=Join-Path $outDir ('.migration-build-'+[guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Force -Path (Join-Path $stage 'classes'),(Join-Path $stage 'dex') | Out-Null
$module=Join-Path $root 'classic\stable-module-src\com\local\deepseekshell\MigrationArchiveWriter.java'
$activity=Join-Path $root 'migration-src\com\local\deepseekshell\MigrationExportActivity.java'
& javac -source 8 -target 8 -Xlint:-options -classpath $androidJar -d (Join-Path $stage 'classes') $module $activity
if($LASTEXITCODE -ne 0){throw 'Migration Java compilation failed.'}
$classesJar=Join-Path $stage 'migration-classes.jar'
Push-Location (Join-Path $stage 'classes')
try { & jar cf $classesJar .; if($LASTEXITCODE -ne 0){throw 'Could not stage compiled migration classes.'} }
finally { Pop-Location }
& (Join-Path $tools 'd8.bat') --min-api 23 --lib $androidJar --output (Join-Path $stage 'dex') $classesJar
if($LASTEXITCODE -ne 0){throw 'Migration dex generation failed.'}
$unsigned=Join-Path $stage 'migration-unsigned.apk'
$resources=Join-Path $stage 'resources.zip'
& (Join-Path $tools 'aapt2.exe') compile --dir (Join-Path $root 'migration-src\res') -o $resources
if($LASTEXITCODE -ne 0){throw 'Migration resource compilation failed.'}
& (Join-Path $tools 'aapt2.exe') link -o $unsigned -I $androidJar --manifest (Join-Path $root 'migration-src\AndroidManifest.xml') --min-sdk-version 23 --target-sdk-version 30 $resources
if($LASTEXITCODE -ne 0){throw 'Migration manifest/resource link failed.'}
Push-Location (Join-Path $stage 'dex')
try { & jar uf $unsigned classes.dex; if($LASTEXITCODE -ne 0){throw 'Could not add classes.dex to the APK.'} }
finally { Pop-Location }
$aligned=Join-Path $stage 'migration-aligned.apk'
& (Join-Path $tools 'zipalign.exe') -P 16 -f 4 $unsigned $aligned
if($LASTEXITCODE -ne 0){throw 'Migration APK alignment failed.'}
if($Sign){
    & (Join-Path $tools 'apksigner.bat') sign --ks $SigningKeyStore --ks-key-alias deepseek-shell-offline --ks-pass "file:$SigningPasswordFile" --v1-signing-enabled true --v2-signing-enabled true --v3-signing-enabled true --v4-signing-enabled false --out $OutputApk $aligned
    if($LASTEXITCODE -ne 0){throw 'Migration APK signing failed.'}
    & (Join-Path $tools 'apksigner.bat') verify --verbose $OutputApk
    if($LASTEXITCODE -ne 0){throw 'Signed APK verification failed.'}
}else{
    Copy-Item -LiteralPath $aligned -Destination $OutputApk -Force
}
$badging=& (Join-Path $tools 'aapt2.exe') dump badging $OutputApk
$packageLine=@($badging | Where-Object { $_.StartsWith('package:') } | Select-Object -First 1)
if($LASTEXITCODE -ne 0 -or $packageLine.Count -eq 0 -or !$packageLine[0].Contains("package: name='com.nixer.deepseekshell.dev' versionCode='20001'")){throw 'APK identity/version verification failed.'}
if(-not ($badging -match 'application-icon-.*icon_shell_new\.webp')){throw 'The original Dev launcher icon is missing.'}
$item=Get-Item -LiteralPath $OutputApk
Write-Output "Package identity, icon and version verified: com.nixer.deepseekshell.dev / 20001"
Write-Output "APK size: $($item.Length) bytes"
if(-not $Sign){Write-Output 'This APK is unsigned and cannot be installed until signed with the existing project key.'}
