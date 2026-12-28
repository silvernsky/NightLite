<#
.SYNOPSIS
    Creates a NightLite shortcut that points to the script in this folder.
.PARAMETER Destination
    Folder for the shortcut. Defaults to the desktop.
#>
param([string]$Destination = [Environment]::GetFolderPath('Desktop'))

$ErrorActionPreference = 'Stop'

$script = Join-Path $PSScriptRoot 'NightLite.ps1'
$icon   = Join-Path $PSScriptRoot 'nightlite.ico'
$link   = Join-Path $Destination 'NightLite.lnk'

if (-not (Test-Path -LiteralPath $script)) { throw "NightLite.ps1 was not found next to this installer." }
if (Test-Path -LiteralPath $link) { throw "A NightLite shortcut already exists: $link. Delete it first to reinstall." }

$shortcut = (New-Object -ComObject WScript.Shell).CreateShortcut($link)
$shortcut.TargetPath   = Join-Path $env:SystemRoot 'System32\WindowsPowerShell\v1.0\powershell.exe'
$shortcut.Arguments    = "-NoProfile -WindowStyle Hidden -ExecutionPolicy Bypass -File `"$script`""
$shortcut.Description  = 'Turn the display off, keep the PC running'
$shortcut.WindowStyle  = 7   # start minimized
if (Test-Path -LiteralPath $icon) { $shortcut.IconLocation = "$icon,0" }
$shortcut.Save()

Write-Host "Shortcut created: $link"
