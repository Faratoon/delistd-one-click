' Delistd - silent stop (WSL)
Option Explicit
CreateObject("WScript.Shell").Run "wsl.exe -d Ubuntu-24.04 -e bash -lc ""pkill -x delistd""", 0, True
