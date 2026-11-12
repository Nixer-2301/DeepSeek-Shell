param(
    [Parameter(Mandatory = $true)]
    [string]$OutputDir,
    [ValidateSet('arm64-v8a','armeabi-v7a')]
    [string[]]$Abi = @('arm64-v8a')
)

$ErrorActionPreference = 'Stop'
$commit = '6cb3e672e8d10fd4feab1a048bf2967c40623133'
$llamaSha256 = '7ffe71a0f20b6005804b7fd1750b86571e4e657dd48c675347ae4b85aadaac05'
$ninjaSha256 = '26a40fa8595694dec2fad4911e62d29e10525d2133c9a4230b66397774ae25bf'
$ndk = 'J:\Android\sdk\ndk\28.2.13676358'
$cmake = 'C:\Program Files\CMake\bin\cmake.exe'
$toolBin = Join-Path $ndk 'toolchains\llvm\prebuilt\windows-x86_64\bin'
$readelf = Join-Path $toolBin 'llvm-readelf.exe'
$nm = Join-Path $toolBin 'llvm-nm.exe'
$strip = Join-Path $toolBin 'llvm-strip.exe'
$outputFull = [IO.Path]::GetFullPath($OutputDir)
$moduleBuild = [IO.Path]::GetFullPath((Join-Path $PSScriptRoot 'stable-module-build'))
if (-not $outputFull.StartsWith($moduleBuild + [IO.Path]::DirectorySeparatorChar, [StringComparison]::OrdinalIgnoreCase)) {
    throw 'Native output must stay inside classic/stable-module-build'
}
foreach ($tool in @($cmake,$readelf,$nm,$strip)) { if (-not (Test-Path -LiteralPath $tool -PathType Leaf)) { throw "Native build tool not found: $tool" } }
if (-not (Test-Path -LiteralPath (Join-Path $ndk 'build\cmake\android.toolchain.cmake') -PathType Leaf)) { throw "Android NDK not found: $ndk" }

$cacheRoot = Join-Path $env:TEMP "shell-llama-cache-$commit"
New-Item -ItemType Directory -Force -Path $cacheRoot | Out-Null
$llamaZip = Join-Path $cacheRoot 'llama.cpp.zip'
$ninjaZip = Join-Path $cacheRoot 'ninja-win.zip'
if (-not (Test-Path -LiteralPath $llamaZip -PathType Leaf)) { Invoke-WebRequest -Uri "https://codeload.github.com/ggml-org/llama.cpp/zip/$commit" -OutFile $llamaZip }
$actual = (Get-FileHash -LiteralPath $llamaZip -Algorithm SHA256).Hash.ToLowerInvariant()
if ($actual -ne $llamaSha256) { throw "llama.cpp archive SHA-256 mismatch: $actual" }
if (-not (Test-Path -LiteralPath $ninjaZip -PathType Leaf)) { Invoke-WebRequest -Uri 'https://github.com/ninja-build/ninja/releases/download/v1.13.1/ninja-win.zip' -OutFile $ninjaZip }
$actual = (Get-FileHash -LiteralPath $ninjaZip -Algorithm SHA256).Hash.ToLowerInvariant()
if ($actual -ne $ninjaSha256) { throw "Ninja archive SHA-256 mismatch: $actual" }

$llamaSource = Join-Path $cacheRoot "llama.cpp-$commit"
if (-not (Test-Path -LiteralPath (Join-Path $llamaSource 'CMakeLists.txt') -PathType Leaf)) {
    $extract = Join-Path $cacheRoot ('extract-' + [guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Path $extract | Out-Null
    Expand-Archive -LiteralPath $llamaZip -DestinationPath $extract
    Move-Item -LiteralPath (Join-Path $extract "llama.cpp-$commit") -Destination $llamaSource
}
$ninjaDir = Join-Path $cacheRoot 'ninja'
$ninjaExe = Join-Path $ninjaDir 'ninja.exe'
if (-not (Test-Path -LiteralPath $ninjaExe -PathType Leaf)) {
    $ninjaExtract = Join-Path $cacheRoot ('ninja-extract-' + [guid]::NewGuid().ToString('N'))
    New-Item -ItemType Directory -Path $ninjaExtract | Out-Null
    New-Item -ItemType Directory -Force -Path $ninjaDir | Out-Null
    Expand-Archive -LiteralPath $ninjaZip -DestinationPath $ninjaExtract
    Move-Item -LiteralPath (Join-Path $ninjaExtract 'ninja.exe') -Destination $ninjaExe
}
if (-not (Test-Path -LiteralPath (Join-Path $llamaSource 'CMakeLists.txt') -PathType Leaf) -or
    -not (Test-Path -LiteralPath $ninjaExe -PathType Leaf)) { throw 'Pinned native build inputs are incomplete' }

foreach ($targetAbi in $Abi) {
    $build = Join-Path $cacheRoot "build-$targetAbi"
    $toolchain = Join-Path $ndk 'build\cmake\android.toolchain.cmake'
    & $cmake -S (Join-Path $PSScriptRoot 'native-embedding') -B $build -G Ninja `
        "-DCMAKE_MAKE_PROGRAM=$ninjaExe" `
        "-DCMAKE_TOOLCHAIN_FILE=$toolchain" `
        "-DANDROID_ABI=$targetAbi" -DANDROID_PLATFORM=android-26 `
        "-DLLAMA_SOURCE_DIR=$llamaSource" -DCMAKE_BUILD_TYPE=Release `
        -DGGML_NATIVE=OFF -DGGML_OPENMP=OFF -DGGML_LLAMAFILE=OFF -DLLAMA_OPENSSL=OFF `
        -DLLAMA_BUILD_TESTS=OFF -DLLAMA_BUILD_EXAMPLES=OFF -DLLAMA_BUILD_SERVER=OFF -DGGML_CCACHE=OFF
    if ($LASTEXITCODE -ne 0) { throw "llama.cpp CMake configure failed for $targetAbi" }
    & $cmake --build $build --target shell_embedding --config Release --parallel 1
    if ($LASTEXITCODE -ne 0) { throw "llama.cpp native build failed for $targetAbi" }
    $library = Join-Path $build 'libshell_embedding.so'
    if (-not (Test-Path -LiteralPath $library -PathType Leaf)) { throw "Native library missing for $targetAbi" }
    & $strip --strip-debug $library
    if ($LASTEXITCODE -ne 0) { throw "Native debug-symbol stripping failed for $targetAbi" }
    $header = (& $readelf -h $library | Out-String)
    $expectedMachine = if ($targetAbi -eq 'arm64-v8a') { 'AArch64' } else { 'ARM' }
    if ($header -notmatch ('Machine:\s+' + $expectedMachine)) { throw "Unexpected ELF machine for $targetAbi" }
    $programs = (& $readelf -l $library | Out-String)
    if ($targetAbi -eq 'arm64-v8a') {
        $loadLines = @($programs -split "`r?`n" | Where-Object { $_ -match '^\s*LOAD\s' })
        if ($loadLines.Count -lt 2) { throw 'Native ELF has too few LOAD segments' }
        foreach ($line in $loadLines) {
            $alignment = ($line -split '\s+')[-1]
            if (-not $alignment.StartsWith('0x') -or [Convert]::ToInt64($alignment.Substring(2),16) -lt 16384) { throw "Native LOAD segment is not 16 KB aligned: $line" }
        }
    }
    $symbols = (& $nm -D $library | Out-String)
    foreach ($symbol in @('nativeOpen','nativeEmbed','nativeCancel','nativeClose')) {
        if ($symbols -notmatch ('Java_com_local_deepseekshell_LocalEmbeddingEngine_' + $symbol)) { throw "Native JNI entry missing: $symbol" }
    }
    $dynamic = (& $readelf -d $library | Out-String)
    if ($dynamic -match 'libc\+\+_shared\.so') { throw 'Native runtime unexpectedly requires libc++_shared.so' }
    $destination = Join-Path $outputFull $targetAbi
    New-Item -ItemType Directory -Force -Path $destination | Out-Null
    Copy-Item -LiteralPath $library -Destination (Join-Path $destination 'libshell_embedding.so') -Force
}
Copy-Item -LiteralPath (Join-Path $llamaSource 'LICENSE') -Destination (Join-Path $outputFull 'llama.cpp-LICENSE.txt') -Force
Write-Output "Built llama.cpp $commit for $($Abi -join ', ')"
