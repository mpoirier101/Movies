$installDir = Join-Path $env:LOCALAPPDATA 'MoviesVlcHandler'
New-Item -ItemType Directory -Force -Path $installDir | Out-Null
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'movies-vlc-handler.ps1') -Destination $installDir -Force
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'movies-vlc-launcher.vbs') -Destination $installDir -Force

$protocolKey = 'HKCU:\Software\Classes\movies-vlc'
New-Item -Force -Path $protocolKey | Out-Null
Set-ItemProperty -Path $protocolKey -Name '(Default)' -Value 'Movies VLC protocol'
Set-ItemProperty -Path $protocolKey -Name 'URL Protocol' -Value ''
New-Item -Force -Path "$protocolKey\shell\open\command" | Out-Null

# Launch through wscript.exe (a GUI host) so no console window ever flashes.
$launcherPath = Join-Path $installDir 'movies-vlc-launcher.vbs'
$wscript = Join-Path $env:WINDIR 'System32\wscript.exe'
Set-ItemProperty -Path "$protocolKey\shell\open\command" -Name '(Default)' -Value ('"{0}" "{1}" "%1"' -f $wscript, $launcherPath)

Write-Host 'Movies VLC handler installed for this Windows user.'
