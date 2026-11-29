# Delistd One-Click

![license](https://img.shields.io/badge/license-MIT-blue)
![platform](https://img.shields.io/badge/platform-Windows%2010%2F11%20%2B%20WSL2-0078D6)
![launcher](https://img.shields.io/badge/launcher-Go%20%C2%B7%201.8%20MB-00ADD8)

Kici **[Delistd](https://github.com/drumandbytes/delistd)** hal click oo kaliya — shortcut Desktop ama Start Menu, console la'aan, browser-ku si toos ah ayuu u furmaa.

> Hal click → server-ka WSL wuu soo baxaa → `http://localhost:8080`

![Dashboard](assets/gif/01-dashboard.gif)

## Features

- **Hal click** — `Delistd.exe` wuxuu kiciyaa server-ka, wuxuu sugaa ilaa uu jawaabo, kadib wuxuu furaa browser-ka
- **Console la'aan** — `-H windowsgui`, ma arkeysid sanduuq madow
- **Idempotent** — haddii server-ku horey u socdo, lama abuurayo laba
- **Jooji hal click** — `Delistd Stop` (silent)
- **Icon gaar ah** — shield 🟣 start, stop 🔴 (la sameeyay SVG-kii Delistd)
- **Installer** — `install.ps1` wuxuu koobiyaa faylasha, sameeyaa shortcuts, galiyaa script-ka WSL

## Quick start

```powershell
git clone https://github.com/Faratoon/delistd-one-click.git
cd delistd-one-click
powershell -ExecutionPolicy Bypass -File windows\install.ps1
```

Installer-ku wuxuu:
1. koobiyaa faylasha → `%LOCALAPPDATA%\Delistd`
2. sameeyaa shortcuts **Desktop** + **Start Menu**
3. galiyaa `~/delistd-start.sh` gudaha WSL (`chmod +x`)

Kadib: laba-click **Delistd** → sug 2–10s → browser-ku wuu furmaa.

## Sida ay u shaqeyso

```
Delistd.lnk
   └─ Delistd.exe              Windows, console la'aan
        ├─ wsl.exe -d Ubuntu-24.04 -e bash -lc ~/delistd-start.sh
        │     └─ delistd serve --listen 0.0.0.0 --port 8080
        └─ rundll32 url.dll,FileProtocolHandler http://localhost:8080
```

`delistd-start.sh` wuxuu hubiyaa haddii server-ku socdo (ma kiciyo laba), haddii kale wuu kiciyaa oo wuxuu `curl` ku sugaa ilaa uu jawaabo — sidaas darteed browser-ku ma furmo bog aan diyaar ahayn.

## Brokers — 722 broker, filters, status

![Brokers](assets/gif/02-brokers.gif)

## History — codsi kasta oo la diray

![History](assets/gif/03-history.gif)

## Shortcuts

| Shortcut | Icon | Shaqo |
|---|---|---|
| **Delistd** | 🟣 shield | Kici server + fur browser |
| **Delistd Stop** | 🔴 stop | Jooji server |

Labaduba waxay ku yaalliin **Desktop** iyo **Start Menu**.

## Faylasha

```
windows/
  launcher/main.go        launcher-ka Go (Delistd.exe)
  install.ps1             installer
  Delistd.bat / .vbs      fallback (console leh / silent)
  Delistd-Stop.bat / .vbs jooji
  make-icon.ps1           icon-ka start (GDI+ → .ico)
  make-stop-icon.ps1      icon-ka stop
  build.sh                dhis Delistd.exe
wsl/
  delistd-start.sh        kici + health-check
assets/
  gif/                    demo GIF-yada (README)
  *.png, *.ico            sawiro iyo icons
```

## Shuruudaha

- Windows 10/11 + **WSL2**
- Distro `Ubuntu-24.04` (haddii kale beddel `Ubuntu-24.04` saddex meelood: `windows/launcher/main.go`, `windows/Delistd*.vbs`, `windows/install.ps1`)
- Delistd oo la dhisay: `~/.local/bin/delistd`
- `curl` gudaha WSL

## Dhis exe-ga

```bash
./windows/build.sh
# ama
cd windows/launcher
GOOS=windows GOARCH=amd64 go build -trimpath -ldflags "-H windowsgui -s -w" -o Delistd.exe .
```

## Xallinta dhibaatooyinka

| Calaamad | Xal |
|---|---|
| Bog cad / "can't be reached" | `pgrep -ax delistd`; log: `~/.delistd-serve.log` |
| Shortcut waxba ma sameeyo | `wsl.exe -d Ubuntu-24.04 -e bash -lc "~/delistd-start.sh"` si toos ah u socodsii |
| Port 8080 mashquul | Beddel `PORT` gudaha `~/delistd-start.sh` iyo URL-ka `main.go` |
| Server ma soo baxo | Hubi `~/.local/bin/delistd` iyo `~/.eraser/config.yaml` |
| Windows Defender | Isticmaal `Delistd.bat` fallback-ka |

## Privacy

- Server-ku wuxuu ku socdaa WSL2 gudaha; Windows ayaa `localhost` ku gaaraa. Ha furin port-ka network-kaaga (web UI-ga login ma leh, mail credentials ayuu hayaa).
- Screenshots-ka README-ga waxay ka yimaadeen app dhab ah.

## English

A tiny one-click launcher for [Delistd](https://github.com/drumandbytes/delistd) on Windows + WSL2: starts the Go server, waits for it to answer, then opens the browser — no terminal window. Desktop/Start Menu shortcuts with custom icons, plus a silent stop shortcut and an installer.

```powershell
powershell -ExecutionPolicy Bypass -File windows\install.ps1
```

## License

MIT — see [LICENSE](LICENSE). Delistd itself is MIT and © its authors.
