param(
    [string]$PromptFile,
    [string]$RegistryFile,
    [Parameter(Mandatory=$true)][string]$OutputPayload
)
$ErrorActionPreference='Stop'
$utf8=[Text.UTF8Encoding]::new($false,$true)
if([bool]$PromptFile -eq [bool]$RegistryFile){throw 'Choose exactly one of PromptFile and RegistryFile'}
if($PromptFile){
    $text=[IO.File]::ReadAllText((Resolve-Path -LiteralPath $PromptFile).Path,$utf8)
    if([string]::IsNullOrWhiteSpace($text) -or $text.Length -gt 200000){throw 'Prompt must contain 1..200000 characters'}
    $presetTitle=([char[]]@(0x6807,0x51c6,0x5927,0x6a21,0x578b,0x5baa,0x6cd5)) -join ''
    $registry=@{schema=2;presets=@(@{id='7f1d4b4e-3d5a-4b9c-8f21-6c2d9a7e5b15';title=$presetTitle;content=$text})}
}else{
    $registry=[IO.File]::ReadAllText((Resolve-Path -LiteralPath $RegistryFile).Path,$utf8) | ConvertFrom-Json
}
if($registry.schema -ne 2 -or $registry.presets -isnot [array] -or $registry.presets.Count -gt 64){throw 'Expected schema=2 and presets array (max 64)'}
$ids=[Collections.Generic.HashSet[string]]::new()
foreach($item in $registry.presets){
    if($item.id -isnot [string] -or $item.id -cnotmatch '^[a-f0-9]{8}(-[a-f0-9]{4}){3}-[a-f0-9]{12}$' -or -not $ids.Add($item.id)){throw 'Invalid or duplicate preset ID'}
    if($item.id -eq '7f1d4b4e-3d5a-4b9c-8f21-6c2d9a7e5b13'){throw 'The user custom prompt entry is protected'}
    if($null -ne $item.deleted -and $item.deleted -isnot [bool]){throw 'deleted must be boolean'}
    if($item.deleted){continue}
    if($item.title -isnot [string] -or [string]::IsNullOrWhiteSpace($item.title) -or $item.title.Length -gt 80){throw 'Invalid title'}
    if($item.content -isnot [string] -or [string]::IsNullOrWhiteSpace($item.content) -or $item.content.Length -gt 200000){throw 'Invalid preset content'}
}
$document=$registry | ConvertTo-Json -Depth 6 -Compress
$encoded=[Convert]::ToBase64String($utf8.GetBytes($document))
$payload='/*SHELL_BUILTIN_PROMPTS_V1:'+$encoded+'*/'+[Environment]::NewLine+';'+[Environment]::NewLine
if($payload.Length -gt 2000000){throw 'Payload exceeds the resource envelope limit'}
$output=[IO.Path]::GetFullPath($OutputPayload)
if(Test-Path -LiteralPath $output){throw 'Output already exists; choose a new payload path'}
[IO.File]::WriteAllText($output,$payload,[Text.ASCIIEncoding]::new())
Get-FileHash -LiteralPath $output -Algorithm SHA256
Write-Output 'Unsigned payload generated. Use the existing production patch signing workflow before distribution.'
