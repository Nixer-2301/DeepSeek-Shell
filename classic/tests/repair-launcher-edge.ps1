param([string]$Icon = "$PSScriptRoot/../stable-src-1.1.9/res/drawable/icon_shell_new.png")
$ErrorActionPreference='Stop'
Add-Type -AssemblyName System.Drawing
$source=[Drawing.Bitmap]::new([IO.Path]::GetFullPath($Icon))
$output=[Drawing.Bitmap]::new($source.Width,$source.Height,[Drawing.Imaging.PixelFormat]::Format32bppArgb)
try {
    # The supplied artwork is opaque, including its black outer corners. Extend
    # the existing edge colours so Android alone provides the launcher mask.
    for($y=0;$y -lt $source.Height;$y++) {
        $first=-1; $last=-1
        for($x=0;$x -lt $source.Width;$x++) {
            $pixel=$source.GetPixel($x,$y)
            if([Math]::Max($pixel.R,[Math]::Max($pixel.G,$pixel.B)) -ge 245) { if($first -lt 0){$first=$x}; $last=$x }
        }
        if($first -lt 0) {
            $fill=if($y -lt $source.Height/2){[Drawing.Color]::White}else{[Drawing.Color]::FromArgb(255,255,80,35)}
            for($x=0;$x -lt $source.Width;$x++){$output.SetPixel($x,$y,$fill)}
            continue
        }
        $left=$source.GetPixel([Math]::Min($last,$first+4),$y)
        $right=$source.GetPixel([Math]::Max($first,$last-4),$y)
        for($x=0;$x -lt $source.Width;$x++) {
            $pixel=if($x -le $first){$left}elseif($x -ge $last){$right}else{$source.GetPixel($x,$y)}
            if([Math]::Max($pixel.R,[Math]::Max($pixel.G,$pixel.B)) -lt 245){$pixel=if($y -lt $source.Height*.72){[Drawing.Color]::White}else{[Drawing.Color]::FromArgb(255,255,80,35)}}
            $output.SetPixel($x,$y,$pixel)
        }
    }
    $destination=[IO.Path]::GetFullPath($Icon)+'.edge-fixed.png'
    $output.Save($destination,[Drawing.Imaging.ImageFormat]::Png)
} finally {$source.Dispose();$output.Dispose()}
Move-Item -LiteralPath $destination -Destination ([IO.Path]::GetFullPath($Icon)) -Force
Write-Output 'Launcher supplied artwork preserved; opaque black exterior replaced by existing edge colours.'
