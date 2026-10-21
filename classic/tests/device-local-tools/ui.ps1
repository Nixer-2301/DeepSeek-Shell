param([string]$Action='snapshot',[string]$Text,[string]$Tag='current')
$ErrorActionPreference='Stop'
$adb='J:/MuMuPlayer/nx_main/adb.exe'
$serial='127.0.0.1:16416'
$out=[IO.Path]::GetFullPath((Join-Path $PSScriptRoot '../../../temp/local-tools-device-qa/evidence'))
New-Item -ItemType Directory -Force $out | Out-Null
$dump=(& $adb -s $serial exec-out uiautomator dump /dev/tty 2>&1 | Out-String)
$xml=[regex]::Match($dump,'(?s)<hierarchy.*</hierarchy>').Value
if(-not $xml){throw 'No usable UI tree returned'}
[IO.File]::WriteAllText((Join-Path $out ($Tag+'.xml')),$xml,[Text.Encoding]::UTF8)
[xml]$tree=$xml
$nodes=@($tree.SelectNodes('//node'))
if($Action -eq 'tap'){
    $matches=@($nodes | Where-Object { $_.text -eq $Text -or $_.'content-desc' -eq $Text })
    if($matches.Count -ne 1){throw "Expected exactly one node for $Text; found $($matches.Count)"}
    $m=[regex]::Match($matches[0].bounds,'\[(\d+),(\d+)\]\[(\d+),(\d+)\]')
    if(-not $m.Success){throw 'Invalid node bounds'}
    $x=[int](($m.Groups[1].Value-as[int])+($m.Groups[3].Value-as[int]))/2
    $y=[int](($m.Groups[2].Value-as[int])+($m.Groups[4].Value-as[int]))/2
    & $adb -s $serial shell input tap ([int]$x) ([int]$y)
    Write-Output "Tapped observed UI node: $Text"
} else {
    $nodes | Where-Object {$_.text -or $_.'content-desc'} | ForEach-Object {"$($_.text) | $($_.'content-desc') | $($_.bounds)"}
}
