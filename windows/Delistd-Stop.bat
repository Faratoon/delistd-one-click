@echo off
title Delistd - jooji
wsl.exe -d Ubuntu-24.04 -e bash -lc "pkill -x delistd"
echo Delistd waa la joojiyay.
timeout /t 2 >nul
