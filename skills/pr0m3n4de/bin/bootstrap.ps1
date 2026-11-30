<#
.SYNOPSIS
  Auto-bootstrap native pr0m3n4de.exe when installed via `npx skills add` stub (zero source in Git).
#>
[CmdletBinding()]
param(
    [string]$Repo = "Jowitt13/PR0M3N4DE",
    [string]$Version = "latest"
)
$ErrorActionPreference = "Stop"
$binDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$skillDir = Split-Path -Parent $binDir
$exePath = Join-Path $binDir "pr0m3n4de.exe"

if (Test-Path $exePath) {
    Write-Host "[PR0M3N4DE] Native binary already present: $exePath"
    exit 0
}

$installerUrl = "https://raw.githubusercontent.com/$Repo/main/install.ps1"
$tmpScript = Join-Path ([System.IO.Path]::GetTempPath()) ("pr0m3n4de-bootstrap-" + [Guid]::NewGuid().ToString("N") + ".ps1")
try {
    Invoke-WebRequest -Uri $installerUrl -OutFile $tmpScript -UseBasicParsing
    & powershell -ExecutionPolicy Bypass -File $tmpScript -Repo $Repo -Version $Version -InstallDir $skillDir
}
finally {
    Remove-Item -Path $tmpScript -Force -ErrorAction SilentlyContinue
}
