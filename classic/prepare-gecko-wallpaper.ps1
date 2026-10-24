param([Parameter(Mandatory=$true)][string]$SourceArchive,
      [Parameter(Mandatory=$true)][string]$OutputArchive)
$ErrorActionPreference='Stop'
# Keep the vendor archive intact. Only the generated APK copy enables the
# transparent browser canvas; Java configures its RGBA surface separately.
Copy-Item -LiteralPath $SourceArchive -Destination $OutputArchive -Force
Add-Type -AssemblyName System.IO.Compression.FileSystem
$archive=[IO.Compression.ZipFile]::Open($OutputArchive,'Update')
try {
    $path='chrome/geckoview/content/geckoview.js'
    $entry=$archive.GetEntry($path)
    if(-not $entry){throw 'Gecko browser entry missing'}
    $reader=[IO.StreamReader]::new($entry.Open())
    try {$code=$reader.ReadToEnd()} finally {$reader.Dispose()}
    $anchor='browser.setAttribute("type", "content");'
    if(([regex]::Matches($code,[regex]::Escape($anchor))).Count -ne 1){throw 'Gecko browser anchor changed'}
    $patched=$code.Replace($anchor,$anchor+"`n  browser.setAttribute(`"transparent`", `"true`");`n  document.documentElement.style.background = `"transparent`";`n  document.documentElement.setAttribute(`"transparent`", `"true`");")
    $timestamp=$entry.LastWriteTime
    $entry.Delete()
    $entry=$archive.CreateEntry($path)
    $entry.LastWriteTime=$timestamp
    $writer=[IO.StreamWriter]::new($entry.Open(),[Text.UTF8Encoding]::new($false))
    try {$writer.Write($patched)} finally {$writer.Dispose()}
} finally {$archive.Dispose()}
