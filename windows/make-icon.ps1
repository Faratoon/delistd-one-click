$ErrorActionPreference = "Stop"
Add-Type -AssemblyName System.Drawing

$dir     = "C:\Users\Farat\AppData\Local\Delistd"
$icoPath = Join-Path $dir "delistd.ico"
$lnkPath = "C:\Users\Farat\Desktop\Delistd.lnk"

$S = 256
$bmp = New-Object System.Drawing.Bitmap($S, $S)
$g = [System.Drawing.Graphics]::FromImage($bmp)
$g.SmoothingMode = [System.Drawing.Drawing2D.SmoothingMode]::AntiAlias
$g.Clear([System.Drawing.Color]::Transparent)

# rounded square background (#4f46e5)
$r = 56; $d = 2 * $r
$bg = New-Object System.Drawing.Drawing2D.GraphicsPath
$bg.AddArc(0, 0, $d, $d, 180, 90)
$bg.AddArc($S - $d, 0, $d, $d, 270, 90)
$bg.AddArc($S - $d, $S - $d, $d, $d, 0, 90)
$bg.AddArc(0, $S - $d, $d, $d, 90, 90)
$bg.CloseFigure()
$brush = New-Object System.Drawing.SolidBrush([System.Drawing.Color]::FromArgb(255, 79, 70, 229))
$g.FillPath($brush, $bg)

# shield outline (scaled from the 64px favicon)
$k = 4
$shield = New-Object System.Drawing.Drawing2D.GraphicsPath
$shield.AddLine(32*$k, 12*$k, 16*$k, 18*$k)
$shield.AddLine(16*$k, 18*$k, 16*$k, 31*$k)
$shield.AddBezier([float](16*$k), [float](31*$k), [float](16*$k), [float](41*$k), [float](23*$k), [float](48*$k), [float](32*$k), [float](52*$k))
$shield.AddBezier([float](32*$k), [float](52*$k), [float](41*$k), [float](48*$k), [float](48*$k), [float](41*$k), [float](48*$k), [float](31*$k))
$shield.AddLine(48*$k, 31*$k, 48*$k, 18*$k)
$shield.CloseFigure()
$pen = New-Object System.Drawing.Pen([System.Drawing.Color]::White, (4.5 * $k))
$pen.LineJoin = [System.Drawing.Drawing2D.LineJoin]::Round
$g.DrawPath($pen, $shield)

# check mark
$pen2 = New-Object System.Drawing.Pen([System.Drawing.Color]::White, (4.5 * $k))
$pen2.StartCap = [System.Drawing.Drawing2D.LineCap]::Round
$pen2.EndCap = [System.Drawing.Drawing2D.LineCap]::Round
$pts = @(
  (New-Object System.Drawing.PointF((24.5*$k), (32*$k))),
  (New-Object System.Drawing.PointF((30*$k),   (37.5*$k))),
  (New-Object System.Drawing.PointF((40*$k),   (26.5*$k)))
)
$g.DrawLines($pen2, $pts)
$g.Dispose()

$ms = New-Object System.IO.MemoryStream
$bmp.Save($ms, [System.Drawing.Imaging.ImageFormat]::Png)
$png = $ms.ToArray()
$bmp.Dispose(); $ms.Dispose()

# wrap the PNG in an ICO container (Vista+ PNG-in-ICO)
$ico = New-Object System.IO.MemoryStream
$bw = New-Object System.IO.BinaryWriter($ico)
$bw.Write([UInt16]0); $bw.Write([UInt16]1); $bw.Write([UInt16]1)
$bw.Write([Byte]0); $bw.Write([Byte]0); $bw.Write([Byte]0); $bw.Write([Byte]0)
$bw.Write([UInt16]1); $bw.Write([UInt16]32)
$bw.Write([UInt32]$png.Length); $bw.Write([UInt32]22)
$bw.Write($png); $bw.Flush()
[System.IO.File]::WriteAllBytes($icoPath, $ico.ToArray())
$bw.Dispose(); $ico.Dispose()
Write-Host "icon: $icoPath ($((Get-Item $icoPath).Length) bytes)"

# Desktop shortcut -> wscript.exe Delistd.vbs (no console window)
$ws = New-Object -ComObject WScript.Shell
$sc = $ws.CreateShortcut($lnkPath)
$sc.TargetPath       = "C:\Windows\System32\wscript.exe"
$sc.Arguments        = '"' + (Join-Path $dir "Delistd.vbs") + '"'
$sc.WorkingDirectory = $dir
$sc.IconLocation     = "$icoPath,0"
$sc.Description      = "Delistd - data broker removal (one click)"
$sc.WindowStyle      = 1
$sc.Save()
Write-Host "shortcut: $lnkPath"
