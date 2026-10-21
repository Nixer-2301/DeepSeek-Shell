param([string]$Tag='motion-final')
$ErrorActionPreference='Stop'
$adb='J:/MuMuPlayer/nx_main/adb.exe'
$serial='127.0.0.1:16416'
$out=[IO.Path]::GetFullPath((Join-Path $PSScriptRoot '../../../temp/local-tools-device-qa/evidence'))
function Snapshot([string]$name){
    $dump=(& $adb -s $serial exec-out uiautomator dump /dev/tty 2>&1 | Out-String)
    $xml=[regex]::Match($dump,'(?s)<hierarchy.*</hierarchy>').Value
    if(-not $xml){throw 'No usable UI tree'}
    [IO.File]::WriteAllText((Join-Path $out ($name+'.xml')),$xml,[Text.Encoding]::UTF8)
    return [xml]$xml
}
function Point($tree,[string]$description){
    $nodes=@($tree.SelectNodes('//node') | Where-Object {$_.'content-desc' -eq $description})
    if($nodes.Count -ne 1){throw "Expected one $description"}
    $m=[regex]::Match($nodes[0].bounds,'\[(\d+),(\d+)\]\[(\d+),(\d+)\]')
    return @([int](([int]$m.Groups[1].Value+[int]$m.Groups[3].Value)/2),[int](([int]$m.Groups[2].Value+[int]$m.Groups[4].Value)/2))
}
function Screenshot([string]$name){
    & $adb -s $serial shell screencap -p ('/data/local/tmp/'+$name+'.png')
    & $adb -s $serial pull ('/data/local/tmp/'+$name+'.png') (Join-Path $out ($name+'.png'))
}
$before=Snapshot ($Tag+'-initial')
$first=Point $before '放大或还原记忆空间'
$recorder=Start-Process -FilePath $adb -ArgumentList @('-s',$serial,'shell','screenrecord','--time-limit','20',('/data/local/tmp/'+$Tag+'.mp4')) -WindowStyle Hidden -PassThru
# Allow the recorder to finish initialization before the short system-scaled transition.
[Threading.Thread]::Sleep(1500)
& $adb -s $serial shell input tap $first[0] $first[1]
[Threading.Thread]::Sleep(350)
$expanded=Snapshot ($Tag+'-expanded')
Screenshot ($Tag+'-expanded')
$second=Point $expanded '放大或还原记忆空间'
& $adb -s $serial shell input tap $second[0] $second[1]
[Threading.Thread]::Sleep(350)
$restored=Snapshot ($Tag+'-restored')
Screenshot ($Tag+'-restored')
$recorder.WaitForExit()
& $adb -s $serial pull ('/data/local/tmp/'+$Tag+'.mp4') (Join-Path $out ($Tag+'.mp4'))
foreach($entry in @(@('expanded',$expanded),@('restored',$restored))){
    $root=$entry[1].SelectNodes('//node') | Where-Object {$_.'content-desc' -eq '放大或还原记忆空间'}
    Write-Output ($entry[0]+' expand-control bounds: '+$root.bounds)
}
