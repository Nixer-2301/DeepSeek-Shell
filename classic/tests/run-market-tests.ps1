param([string]$BuildDir)
$ErrorActionPreference='Stop'
$root=Split-Path -Parent $PSScriptRoot
$build=if($BuildDir){$BuildDir}else{Join-Path $root 'stable-module-build'}
$json=Join-Path $build 'test-deps\json-20240303.jar'
if(-not(Test-Path -LiteralPath $json)){
    New-Item -ItemType Directory -Force (Split-Path -Parent $json)|Out-Null
    Invoke-WebRequest 'https://repo.maven.apache.org/maven2/org/json/json/20240303/json-20240303.jar' -OutFile $json
}
New-Item -ItemType Directory -Force (Join-Path $build 'market-test-classes')|Out-Null
$sources=@('MarketApi','MarketCookies','MarketChallenge','MarketRefreshGate','MarketVerification','PersonaData')|ForEach-Object{Join-Path $root "stable-module-src\com\local\deepseekshell\$_.java"}
javac -encoding UTF-8 -cp $json -d (Join-Path $build 'market-test-classes') $sources (Join-Path $PSScriptRoot 'com\local\deepseekshell\MarketJvmTest.java')
if($LASTEXITCODE -ne 0){throw 'Market test compilation failed'}
$php='C:\tools\php82\php.exe'
$phpArgs=@()
if(Test-Path -LiteralPath $php){ $phpArgs=@("-Dshell.php=$php","-Dshell.php.verifier=$(Join-Path $PSScriptRoot 'market-verification.test.php')") }
java @phpArgs -cp "$json;$(Join-Path $build 'market-test-classes')" com.local.deepseekshell.MarketJvmTest
if($LASTEXITCODE -ne 0){throw 'Market HTTP/storage tests failed'}
node (Join-Path $PSScriptRoot 'persona-delivery.test.js')
if($LASTEXITCODE -ne 0){throw 'Persona delivery tests failed'}
