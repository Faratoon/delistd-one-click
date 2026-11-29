# Delistd One-Click (Windows + WSL)

Kici **Delistd** hal click oo kaliya — shortcut Desktop ama Start Menu, console la'aan, browser-ku si toos ah ayuu u furmaa.

> Hal click → server-ka WSL wuu soo baxaa → browser-ku wuu furmaa `http://localhost:8080`.

![Demo](assets/demo.gif)

## Waxa ku jira

| Shortcut | Icon | Shaqo |
|---|---|---|
| **Delistd** | 🟣 shield | Kici server-ka + fur browser-ka |
| **Delistd Stop** | 🔴 stop | Jooji server-ka |

Faylasha:

```
windows/
  launcher/main.go        launcher-ka Go (Delistd.exe)
  Delistd.bat             fallback (console leh)
  Delistd.vbs             fallback (silent)
  Delistd-Stop.vbs        jooji (silent)
  make-icon.ps1           samee icon-ka start (.ico)
  make-stop-icon.ps1      samee icon-ka stop (.ico)
  install.ps1             installer: koobi + samee shortcuts
wsl/
  delistd-start.sh        kici server-ka, sug ilaa uu diyaar yahay
assets/                   sawiro, icon, GIF
```

## Shuruudaha

- Windows 10/11 leh **WSL2**
- Distro `Ubuntu-24.04` (haddii kale, beddel `distro` gudaha `windows/launcher/main.go` iyo `Delistd*.vbs`)
- Delistd oo la dhisay gudaha WSL: `~/.local/bin/delistd`
- `curl` gudaha WSL

## Rakib

```powershell
# PowerShell (gudaha folder-ka repo-ga)
powershell -ExecutionPolicy Bypass -File windows\install.ps1
```

Installer-ku wuxuu:
1. koobiyaa faylasha → `%LOCALAPPDATA%\Delistd`
2. sameeyaa shortcuts Desktop + Start Menu (icon leh)
3. galiyaa `~/delistd-start.sh` gudaha WSL oo `chmod +x` ku sameeyaa

## Isticmaal

1. Laba-click **Delistd** (Desktop ama Start Menu)
2. Sug 2–10 ilbiriqsi (kii ugu horreeyay ee WSL kiciyo ayaa dheeran)
3. Browser: `http://localhost:8080`

Jooji: laba-click **Delistd Stop**.

## Sida ay u shaqeyso

```
Delistd.lnk
   └─ Delistd.exe            (Windows, console la'aan)
        ├─ wsl.exe -d Ubuntu-24.04 -e bash -lc ~/delistd-start.sh
        │     └─ delistd serve --listen 0.0.0.0 --port 8080
        └─ rundll32 url.dll,FileProtocolHandler http://localhost:8080
```

`delistd-start.sh` wuxuu hubiyaa haddii server-ku horey u socdo (ma abuuro laba), haddii kale wuu kiciyaa oo sugayaa ilaa `curl` ka jawaabo — sidaas darteed browser-ku waligiis ma furmo bog aan diyaar ahayn.

## Sawiro

| Dashboard | Brokers |
|---|---|
| ![Dashboard](assets/dashboard.png) | ![Brokers](assets/brokers.png) |

## Dhis exe-ga adiga ahaantaa

```bash
cd windows/launcher
GOOS=windows GOARCH=amd64 go build -trimpath -ldflags "-H windowsgui -s -w" -o Delistd.exe .
```

## Xallinta dhibaatooyinka

| Calaamad | Xal |
|---|---|
| Bog cad / "can't be reached" | Hubi server-ka: `pgrep -ax delistd`; log: `~/.delistd-serve.log` |
| Shortcut-ku waxba ma sameeyo | `wsl.exe -d Ubuntu-24.04 -e bash -lc "~/delistd-start.sh"` si toos ah u socodsii |
| Distro magac kale | Beddel `Ubuntu-24.04` (3 meelood: `main.go`, `Delistd*.vbs`, `install.ps1`) |
| Port 8080 mashquul | Beddel `PORT` gudaha `~/delistd-start.sh` iyo URL-ka `main.go` |

## One-click launcher (English)

A tiny Windows launcher for [Delistd](https://github.com/drumandbytes/delistd) running inside WSL2. It starts the Go server, waits until it answers, then opens the browser — no terminal window. Includes Desktop/Start Menu shortcuts with custom icons and a silent stop shortcut.

## License

MIT — see [LICENSE](LICENSE).
