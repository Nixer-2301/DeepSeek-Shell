param([switch]$FullDownload)
$ErrorActionPreference = 'Stop'
$shellRoot = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$release = Get-Content -Raw -LiteralPath (Join-Path $shellRoot 'build\dev-release-141.json') | ConvertFrom-Json
$baseline = Get-Content -Raw -LiteralPath (Join-Path $shellRoot 'build\dev-deploy-stable-before.json') | ConvertFrom-Json
$results = [Collections.Generic.List[object]]::new()
function Require([bool]$ok, [string]$message) { if (-not $ok) { throw $message } }
function Check-Url([string]$url) {
    try {
        $response = Invoke-WebRequest -Uri $url -MaximumRedirection 0 -TimeoutSec 20 -Headers @{'Cache-Control'='no-cache'}
        return @{url=$url; status=[int]$response.StatusCode; body=$response.Content}
    } catch {
        if ($_.Exception.Response) { return @{url=$url; status=[int]$_.Exception.Response.StatusCode; body=$null} }
        throw
    }
}
$devBase = 'https://shell.nixer.top/dev/api/v1/updates/check'
$query = '?channel=dev&packageName=com.nixer.deepseekshell.dev&versionName=1.2.0-dev-1&hotPatch=1&versionCode='
$low = Check-Url ($devBase + $query + '140')
Require ($low.status -eq 200) 'Dev update check did not return HTTP 200'
$data = $low.body | ConvertFrom-Json
Require ($data.ok -and $null -ne $data.update) 'Dev 140 must receive the 141 update'
$update = $data.update
foreach ($field in @('packageName','versionName','versionCode','channel','artifactType','sha256','sizeBytes')) {
    Require ($update.$field -eq $release.$field) "Dev field mismatch: $field"
}
$download = [Uri]$update.downloadUrl
Require ($download.Scheme -eq 'https' -and $download.Host -eq 'shell.nixer.top' -and $download.AbsolutePath -match '^/downloads/[A-Za-z0-9._-]+\.apk$' -and $download.Query -eq '' -and $download.Fragment -eq '') 'Download URL is not compatible with the APK client'
$results.Add(@{name='dev-140';status=$low.status;update=$update})
foreach ($code in @('141','142')) {
    $current = Check-Url ($devBase + $query + $code)
    Require ($current.status -eq 200) "Dev $code did not return HTTP 200"
    $body = $current.body | ConvertFrom-Json
    Require ($body.ok -and $null -eq $body.update) "Dev $code must not be offered another full APK"
    $results.Add(@{name="dev-$code";status=$current.status;update=$body.update})
}
$mismatches = @(
    ($devBase + '?channel=dev&packageName=com.local.deepseekshell.offline&versionCode=128&hotPatch=1'),
    ($devBase + '?channel=stable&packageName=com.nixer.deepseekshell.dev&versionCode=140&hotPatch=1'),
    'https://shell.nixer.top/api/v1/updates/check?channel=dev&packageName=com.nixer.deepseekshell.dev&versionCode=140&hotPatch=1'
)
foreach ($url in $mismatches) {
    $wrong = Check-Url $url
    $noUpdate = $false
    if ($wrong.status -eq 200) { $noUpdate = $null -eq ($wrong.body | ConvertFrom-Json).update }
    Require (($wrong.status -ge 400 -and $wrong.status -lt 500) -or $noUpdate) 'Cross-package or cross-channel request was offered an APK'
    $results.Add(@{name='channel-isolation';url=$url;status=$wrong.status})
}
foreach ($saved in $baseline.responses) {
    $stable = Check-Url $saved.url
    Require ($stable.status -eq $saved.status -and $stable.body -ceq $saved.body) "Stable baseline changed: $($saved.url)"
    $results.Add(@{name='stable-unchanged';url=$saved.url;status=$stable.status})
}
$stableRelease = $baseline.responses[0].body | ConvertFrom-Json
foreach ($artifact in @($update, $stableRelease)) {
    $head = Invoke-WebRequest -Method Head -Uri $artifact.downloadUrl -MaximumRedirection 0 -TimeoutSec 20
    Require ([int]$head.StatusCode -eq 200 -and [long]$head.Headers['Content-Length'][0] -eq [long]$artifact.sizeBytes) 'APK HEAD/size mismatch'
    $range = Invoke-WebRequest -Uri $artifact.downloadUrl -MaximumRedirection 0 -Headers @{Range='bytes=0-31'} -TimeoutSec 20
    Require ([int]$range.StatusCode -eq 206 -and $range.RawContentLength -eq 32 -and $range.Headers['Content-Range'][0] -eq "bytes 0-31/$($artifact.sizeBytes)") 'APK Range mismatch'
    $item = @{name='apk-download';url=$artifact.downloadUrl;head=200;range=206;sizeBytes=$artifact.sizeBytes}
    if ($FullDownload) {
        $handler = [Net.Http.HttpClientHandler]::new(); $handler.AllowAutoRedirect = $false
        $client = [Net.Http.HttpClient]::new($handler)
        $client.Timeout = [TimeSpan]::FromMinutes(5)
        $response = $null; $stream = $null; $hash = $null
        try {
            $response = $client.GetAsync($artifact.downloadUrl, [Net.Http.HttpCompletionOption]::ResponseHeadersRead).GetAwaiter().GetResult()
            $response.EnsureSuccessStatusCode() | Out-Null
            $stream = $response.Content.ReadAsStreamAsync().GetAwaiter().GetResult()
            $hash = [Security.Cryptography.SHA256]::Create()
            $actual = [BitConverter]::ToString($hash.ComputeHash($stream)).Replace('-','')
            Require ($actual -eq $artifact.sha256) 'Full remote APK SHA-256 mismatch'
            $item.sha256 = $actual
        } finally {
            if ($hash) { $hash.Dispose() }; if ($stream) { $stream.Dispose() }
            if ($response) { $response.Dispose() }; $client.Dispose()
        }
    }
    $results.Add($item)
}
@{verifiedAt=[DateTime]::UtcNow.ToString('o');fullDownload=[bool]$FullDownload;checks=$results} | ConvertTo-Json -Depth 15
