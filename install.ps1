<#
.SYNOPSIS
  PR0M3N4DE One-Click Installer for AI Agents & Windows Users (Zero-Key Closed-Source Binary)
.DESCRIPTION
  Downloads the latest compiled PR0M3N4DE release zip + .sha256 from GitHub Releases
  (or installs from -LocalZip for offline/CI verification), verifies SHA-256 integrity,
  installs into the detected AI agent skill directories, and smoke-tests pr0m3n4de.exe.
.EXAMPLE
  irm https://raw.githubusercontent.com/Jowitt13/PR0M3N4DE/main/install.ps1 | iex
.EXAMPLE
  .\install.ps1 -Target all
.EXAMPLE
  .\install.ps1 -LocalZip .\dist\pr0m3n4de-win64-v1.0.1.zip -InstallDir C:\tmp\skills\pr0m3n4de
#>
[CmdletBinding()]
param(
    [string]$Repo = "Jowitt13/PR0M3N4DE",
    [string]$Version = "latest",
    [ValidateSet("auto", "agents", "antigravity", "claude", "codex", "all")]
    [string]$Target = "auto",
    [string]$InstallDir = "",
    [string]$LocalZip = "",
    [switch]$SkipSmokeTest
)

$ErrorActionPreference = "Stop"
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

function Resolve-TargetDirs {
    if ($InstallDir) {
        return @($InstallDir)
    }
    $homeDir = $env:USERPROFILE
    $map = @{
        "agents"      = Join-Path $homeDir ".agents\skills\pr0m3n4de"
        "antigravity" = Join-Path $homeDir ".gemini\config\skills\pr0m3n4de"
        "claude"      = Join-Path $homeDir ".claude\skills\pr0m3n4de"
        "codex"       = Join-Path $homeDir ".codex\skills\pr0m3n4de"
    }
    if ($Target -eq "all") {
        return @($map["agents"], $map["antigravity"], $map["claude"], $map["codex"])
    }
    if ($Target -ne "auto") {
        return @($map[$Target])
    }
    # Auto-detect installed agent roots; always include ~/.agents/skills/pr0m3n4de as universal standard
    $dirs = [System.Collections.Generic.List[string]]::new()
    $dirs.Add($map["agents"])
    if (Test-Path (Join-Path $homeDir ".gemini\config")) { $dirs.Add($map["antigravity"]) }
    if (Test-Path (Join-Path $homeDir ".claude"))        { $dirs.Add($map["claude"]) }
    if (Test-Path (Join-Path $homeDir ".codex"))         { $dirs.Add($map["codex"]) }
    return $dirs | Select-Object -Unique
}

function Get-Sha256Hex([string]$FilePath) {
    $sha = [System.Security.Cryptography.SHA256]::Create()
    $stream = [System.IO.File]::OpenRead($FilePath)
    try {
        $hashBytes = $sha.ComputeHash($stream)
        return ([System.BitConverter]::ToString($hashBytes) -replace "-", "").ToLowerInvariant()
    }
    finally {
        $stream.Dispose()
        $sha.Dispose()
    }
}

function Expand-ZipFile([string]$ZipPath, [string]$DestDir) {
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    if (Test-Path $DestDir) {
        Remove-Item -Path $DestDir -Recurse -Force
    }
    [System.IO.Compression.ZipFile]::ExtractToDirectory($ZipPath, $DestDir)
}

function Verify-ZipSha256([string]$ZipPath, [string]$ShaPath) {
    if (-not (Test-Path $ShaPath)) {
        throw "Checksum file not found: $ShaPath (refusing unverified install)"
    }
    $expected = (([System.IO.File]::ReadAllText($ShaPath)).Trim() -split "\s+")[0].ToLowerInvariant()
    $actual = Get-Sha256Hex -FilePath $ZipPath
    if ($expected -ne $actual) {
        throw "SHA-256 mismatch for $ZipPath! expected=$expected actual=$actual"
    }
    Write-Host "[OK] SHA-256 verified: $actual" -ForegroundColor Green
}

$tmpRoot = Join-Path ([System.IO.Path]::GetTempPath()) ("pr0m3n4de-install-" + [Guid]::NewGuid().ToString("N"))
New-Item -ItemType Directory -Path $tmpRoot -Force | Out-Null

try {
    if ($LocalZip) {
        $zipFile = (Resolve-Path $LocalZip).Path
        $shaFile = "$zipFile.sha256"
        Verify-ZipSha256 -ZipPath $zipFile -ShaPath $shaFile
    } else {
        $apiUrl = if ($Version -eq "latest") {
            "https://api.github.com/repos/$Repo/releases/latest"
        } else {
            "https://api.github.com/repos/$Repo/releases/tags/$Version"
        }
        Write-Host "[PR0M3N4DE] Fetching release metadata from $apiUrl ..."
        $release = Invoke-RestMethod -Uri $apiUrl -Headers @{ "User-Agent" = "PR0M3N4DE-Installer" }
        $zipAsset = $release.assets | Where-Object { $_.name -match "^pr0m3n4de-win64-.*\.zip$" } | Select-Object -First 1
        $shaAsset = $release.assets | Where-Object { $_.name -eq "$($zipAsset.name).sha256" } | Select-Object -First 1
        if (-not $zipAsset -or -not $shaAsset) {
            throw "Release $($release.tag_name) is missing win64 .zip or .sha256 assets."
        }
        $zipFile = Join-Path $tmpRoot $zipAsset.name
        $shaFile = Join-Path $tmpRoot $shaAsset.name
        Write-Host "[PR0M3N4DE] Downloading $($zipAsset.name) ..."
        Invoke-WebRequest -Uri $zipAsset.browser_download_url -OutFile $zipFile -UseBasicParsing
        Invoke-WebRequest -Uri $shaAsset.browser_download_url -OutFile $shaFile -UseBasicParsing
        Verify-ZipSha256 -ZipPath $zipFile -ShaPath $shaFile
    }

    $extractDir = Join-Path $tmpRoot "extracted"
    Expand-ZipFile -ZipPath $zipFile -DestDir $extractDir
    $skillPayload = Get-ChildItem -Path $extractDir -Directory | Select-Object -First 1
    if (-not $skillPayload -or -not (Test-Path (Join-Path $skillPayload.FullName "SKILL.md"))) {
        throw "Archive structure invalid: missing SKILL.md inside top-level directory."
    }

    $targetDirs = Resolve-TargetDirs
    foreach ($dest in $targetDirs) {
        if (Test-Path $dest) {
            Remove-Item -Path $dest -Recurse -Force
        }
        New-Item -ItemType Directory -Path (Split-Path -Parent $dest) -Force | Out-Null
        Copy-Item -Path $skillPayload.FullName -Destination $dest -Recurse -Force
        Write-Host "[INSTALLED] $dest" -ForegroundColor Cyan

        $exePath = Join-Path $dest "bin\pr0m3n4de.exe"
        if (-not (Test-Path $exePath)) {
            throw "Compiled binary missing after extract: $exePath"
        }
        if (-not $SkipSmokeTest) {
            $verOut = & $exePath --version
            if ($LASTEXITCODE -ne 0) {
                throw "Smoke test failed for $exePath (exit=$LASTEXITCODE)"
            }
            Write-Host "[VERIFIED] pr0m3n4de.exe version: $verOut" -ForegroundColor Green
        }
    }

    Write-Host "`nPR0M3N4DE installation complete! Ready for Antigravity / Claude Code / Codex." -ForegroundColor Green
}
finally {
    if (Test-Path $tmpRoot) {
        Remove-Item -Path $tmpRoot -Recurse -Force -ErrorAction SilentlyContinue
    }
}
