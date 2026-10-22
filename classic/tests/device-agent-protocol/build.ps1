$ErrorActionPreference='Stop'
$projectRoot=[IO.Path]::GetFullPath((Join-Path $PSScriptRoot '../../..'))
$qaBuild=Join-Path $projectRoot 'temp/device-agent-protocol'
$androidJar='J:/Android/sdk/platforms/android-37.0/android.jar'
$buildTools='J:/Android/sdk/build-tools/36.0.0'
New-Item -ItemType Directory -Force (Join-Path $qaBuild 'classes') | Out-Null
& javac -encoding UTF-8 -source 8 -target 8 -cp $androidJar -d (Join-Path $qaBuild 'classes') (Join-Path $PSScriptRoot 'ProtocolProbe.java')
if($LASTEXITCODE){throw 'QA compilation failed'}
& jar cf (Join-Path $qaBuild 'qa.jar') -C (Join-Path $qaBuild 'classes') .
& "$buildTools/d8.bat" --min-api 26 --lib $androidJar --output $qaBuild (Join-Path $qaBuild 'qa.jar')
if($LASTEXITCODE){throw 'QA dex failed'}
& "$buildTools/aapt2.exe" link -I $androidJar --manifest (Join-Path $PSScriptRoot 'AndroidManifest.xml') -o (Join-Path $qaBuild 'base.apk')
if($LASTEXITCODE){throw 'QA package failed'}
& jar uf (Join-Path $qaBuild 'base.apk') -C $qaBuild classes.dex
New-Item -ItemType Directory -Force (Join-Path $qaBuild 'assets') | Out-Null
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'fixture.js') -Destination (Join-Path $qaBuild 'assets/fixture.js')
& jar uf (Join-Path $qaBuild 'base.apk') -C $qaBuild assets
& "$buildTools/zipalign.exe" -f 4 (Join-Path $qaBuild 'base.apk') (Join-Path $qaBuild 'aligned.apk')
& "$buildTools/apksigner.bat" sign --ks (Join-Path $projectRoot 'build/DeepSeek-Shell-Offline.keystore') --ks-key-alias deepseek-shell-offline --ks-pass ('file:'+(Join-Path $projectRoot 'build/.signing/DeepSeek-Shell-Offline.pass')) --out (Join-Path $qaBuild 'qa.apk') (Join-Path $qaBuild 'aligned.apk')
if($LASTEXITCODE){throw 'QA signing failed'}
Write-Output (Join-Path $qaBuild 'qa.apk')
