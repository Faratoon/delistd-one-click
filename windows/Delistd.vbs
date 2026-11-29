' Delistd - silent one-click launcher (WSL)
Option Explicit
Dim sh, rc
Set sh = CreateObject("WScript.Shell")
rc = sh.Run("wsl.exe -d Ubuntu-24.04 -e bash -lc ""~/delistd-start.sh""", 0, True)
If rc <> 0 Then
  MsgBox "Delistd server-ku ma soo bixin." & vbCrLf & "Fur: \wsl.localhostuntu-24.04\homearo1212\.delistd-serve.log", 16, "Delistd"
  WScript.Quit rc
End If
sh.Run "http://localhost:8080", 1, False
