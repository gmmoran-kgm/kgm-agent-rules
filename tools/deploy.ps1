# Overwrites the deployed instruction file from this repository, then verifies.
$ErrorActionPreference = 'Stop'

$repoFile = Join-Path (Split-Path $PSScriptRoot -Parent) 'standing-instructions.md'
$liveDir  = Join-Path $env:USERPROFILE '.claude'
$liveFile = Join-Path $liveDir 'CLAUDE.md'

if (-not (Test-Path $repoFile)) {
    Write-Host "FAIL: no standing-instructions.md in this repository at $repoFile" -ForegroundColor Red
    exit 1
}
if (-not (Test-Path $liveDir)) {
    Write-Host "FAIL: no .claude directory at $liveDir" -ForegroundColor Red
    exit 1
}

if (Test-Path $liveFile) {
    $stamp = Get-Date -Format 'yyyyMMdd_HHmmss'
    $backup = Join-Path $liveDir "CLAUDE.md.$stamp.bak"
    Copy-Item $liveFile $backup
    Write-Host "Previous deployed file saved as $backup"
}

Copy-Item $repoFile $liveFile -Force
Write-Host "Deployed."
Write-Host ""

& (Join-Path $PSScriptRoot 'check-sync.ps1')
$code = $LASTEXITCODE

Write-Host ""
Write-Host "The file is read at session start, so start a new Claude Code session"
Write-Host "for this to take effect."

exit $code
