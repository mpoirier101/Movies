' movies-vlc-launcher.vbs
' Runs the PowerShell VLC handler through wscript.exe (a GUI host) so no
' console window flashes when a movie is launched from the browser.

Dim fso, shell, scriptDir, handler, url, cmd, q

If WScript.Arguments.Count < 1 Then
  WScript.Quit
End If

Set fso = CreateObject("Scripting.FileSystemObject")
Set shell = CreateObject("WScript.Shell")

scriptDir = fso.GetParentFolderName(WScript.ScriptFullName)
handler = fso.BuildPath(scriptDir, "movies-vlc-handler.ps1")
url = WScript.Arguments(0)

q = Chr(34)
cmd = "powershell.exe -NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File " & q & handler & q & " " & q & url & q
shell.Run cmd, 0, False
