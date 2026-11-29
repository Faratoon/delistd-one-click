$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.Drawing
$dir     = "C:\Users\Farat\AppData\Local\Delistd"
$icoPath = Join-Path $dir "delistd-stop.ico"

$S = 256
$bmp = New-Object System.Drawing.Bitmap($S, $S)
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$g.Clear([System.Drawing.Color]::Transparent)

$r = 56; $d = 2 * $r
$bg = New-Object System.Drawing.Drawing2D.GraphicsPath
$bg.AddArc(0, 0, $d, $d, 180, 90)
$bg.AddArc($S - $d, 0, $d, $d, 270, 90)
$bg.AddArc($S - $d, $S - $d, $d, $d, 0, 90)
$bg.AddArc(0, $S - $d, $d, $d, 90, 90)
$bg.CloseFigure()
$g.FillPath((New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 220, 38, 38))), $bg)

# white rounded "stop" square
$pad = 74
$sq = New-Object System.Drawing.Drawing2D.GraphicsPath
$rr = 26
$sd = 2 * $rr
$x0 = $pad; $y0 = $pad; $x1 = $S - $pad; $y1 = $S - $pad
$sq.AddArc($x0, $y0, $sd, $sd, 180, 90)
$sq.AddArc($x1 - $sd, $y0, $sd, $sd, 270, 90)
$sq.AddArc($x1 - $sd, $y1 - $sd, $sd, $sd, 0, 90)
$sq.AddArc($x0, $y1 - $sd, $sd, $sd, 90, 90)
$sq.CloseFigure()
$g.FillPath((New-Object System.Drawing.SolidBrush([System.Drawing.Color]::White)), $sq)
$g.Dispose()

$ms = New-Object System.IO.MemoryStream
$bmp.Save($ms, [System.Drawing.Imaging.ImageFormat]::Png)
$png = $ms.ToArray(); $bmp.Dispose(); $ms.Dispose()

$ico = New-Object System.IO.MemoryStream
$bw = New-Object System.IO.BinaryWriter($ico)
$bw.Write([UInt16]0); $bw.Write([UInt16]1); $bw.Write([UInt16]1)
$bw.Write([Byte]0); $bw.Write([Byte]0); $bw.Write([Byte]0); $bw.Write([Byte]0)
$bw.Write([UInt16]1); $bw.Write([UInt16]32)
$bw.Write([UInt32]$png.Length); $bw.Write([UInt32]22)
$bw.Write($png); $bw.Flush()
[System.IO.File]::WriteAllBytes($icoPath, $ico.ToArray())
$bw.Dispose(); $ico.Dispose()
Write-Host "stop icon: $icoPath ($((Get-Item $icoPath).Length) bytes)"
