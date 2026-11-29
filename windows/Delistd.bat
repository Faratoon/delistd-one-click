@echo off
setlocal
title Delistd - bilow
echo.
echo  Delistd: server-ka WSL ayaa la kicinayaa, sug...
echo.
wsl.exe -d Ubuntu-24.04 -e bash -lc "~/delistd-start.sh"
if errorlevel 1 (
  echo.
  echo  Cilad: server-ku ma soo bixin. Eeg log-ga:
  echo  \\wsl.localhost\Ubuntu-24.04\home\faro1212\.delistd-serve.log
  pause
  exit /b 1
)
start "" http://localhost:8080
exit /b 0
