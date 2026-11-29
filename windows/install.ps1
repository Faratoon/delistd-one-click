# Delistd one-click installer
#   powershell -ExecutionPolicy Bypass -File windows\install.ps1
# Copies the launcher into %LOCALAPPDATA%\Delistd, creates Desktop + Start Menu
# shortcuts, and installs ~/delistd-start.sh inside WSL.

param(
    [string]$Distro = "Ubuntu-24.04"
)

$ErrorActionPreference = "Stop"

$src = Split-Path -Parent $MyInvocation.MyCommand.Path
$root = Split-Path -Parent $src
$dst = Join-Path $env:LOCALAPPDATA "Delistd"

Write-Host "==> Delistd one-click installer" -ForegroundColor Cyan
Write-Host "    source : $root"
Write-Host "    target : $dst"
Write-Host "    distro : $Distro"

New-Item -ItemType Directory -Force -Path $dst | Out-Null

# --- 1. Windows files -------------------------------------------------------
Copy-Item (Join-Path $src "Delistd.bat")       $dst -Force
Copy-Item (Join-Path $src "Delistd.vbs")       $dst -Force
Copy-Item (Join-Path $src "Delistd-Stop.vbs")  $dst -Force
Copy-Item (Join-Path $src "Delistd-Stop.bat")  $dst -Force
Copy-Item (Join-Path $src "make-icon.ps1")     $dst -Force
Copy-Item (Join-Path $src "make-stop-icon.ps1") $dst -Force
Copy-Item (Join-Path $root "assets\delistd.ico")      $dst -Force
Copy-Item (Join-Path $root "assets\delistd-stop.ico") $dst -Force

# launcher exe: build it if the repo ships without the binary
$exe = Join-Path $dst "Delistd.exe"
$shipped = Join-Path $src "Delistd.exe"
if (Test-Path $shipped) {
    Copy-Item $shipped $exe -Force
} else {
    Write-Host "==> Delistd.exe ma jiro; waxaan ka dhisayaa source-ka (waxaa u baahan Go + WSL)" -ForegroundColor Yellow
    $built = Join-Path $env:TEMP "Delistd-build"
    New-Item -ItemType Directory -Force -Path $built | Out-Null
    Copy-Item (Join-Path $src "launcher\main.go") $built -Force
    $wslPath = (wsl.exe -d $Distro -e wslpath -a "$built").Trim()
    wsl.exe -d $Distro -e bash -lc "cd '$wslPath' && GOOS=windows GOARCH=amd64 go build -trimpath -ldflags '-H windowsgui -s -w' -o Delistd.exe ."
    if (Test-Path (Join-Path $built "Delistd.exe")) { Copy-Item (Join-Path $built "Delistd.exe") $exe -Force }
    if (-not (Test-Path $exe)) {
        Write-Host "!! Lama dhisan karin Delistd.exe. Isticmaal Delistd.bat fallback-ka." -ForegroundColor Red
    }
}

# --- 2. shortcuts -----------------------------------------------------------
$ws = New-Object -ComObject WScript.Shell
$desktop = [Environment]::GetFolderPath("Desktop")
$programs = [Environment]::GetFolderPath("Programs")

function New-Shortcut($path, $target, $arguments, $icon, $description) {
    $s = $ws.CreateShortcut($path)
    $s.TargetPath = $target
    if ($arguments) { $s.Arguments = $arguments }
    $s.WorkingDirectory = $dst
    $s.IconLocation = "$icon,0"
    $s.Description = $description
    $s.Save()
    Write-Host "    + $path"
}

$startTarget = if (Test-Path $exe) { $exe } else { Join-Path $dst "Delistd.vbs" }
$startArgs = if (Test-Path $exe) { "" } else { "" }
$wscript = "C:\Windows\System32\wscript.exe"
$stopArgs = '"' + (Join-Path $dst "Delistd-Stop.vbs") + '"'

Write-Host "==> Shortcuts"
foreach ($dir in @($desktop, $programs)) {
    New-Shortcut (Join-Path $dir "Delistd.lnk") $startTarget $startArgs (Join-Path $dst "delistd.ico") "Delistd - data broker removal (one click)"
    New-Shortcut (Join-Path $dir "Delistd Stop.lnk") $wscript $stopArgs (Join-Path $dst "delistd-stop.ico") "Delistd - jooji server-ka"
}

# --- 3. WSL start script ----------------------------------------------------
Write-Host "==> ~/delistd-start.sh (WSL: $Distro)"
$scriptPath = Join-Path $root "wsl\delistd-start.sh"
$b64 = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes((Get-Content $scriptPath -Raw)))
wsl.exe -d $Distro -e bash -c "echo $b64 | base64 -d > ~/delistd-start.sh && chmod +x ~/delistd-start.sh && echo '    + ~/delistd-start.sh'"

Write-Host ""
Write-Host "==> Waa diyaar. Riix 'Delistd' Desktop-ka." -ForegroundColor Green
