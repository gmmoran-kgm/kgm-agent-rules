# Reports whether the deployed instruction file matches this repository.
# Exit 0 when they match, 1 when they do not.
$ErrorActionPreference = 'Stop'

$repoFile = Join-Path (Split-Path $PSScriptRoot -Parent) 'standing-instructions.md'
$liveFile = Join-Path $env:USERPROFILE '.claude\CLAUDE.md'

if (-not (Test-Path $repoFile)) {
    Write-Host "FAIL: no standing-instructions.md in this repository at $repoFile" -ForegroundColor Red
    exit 1
}
if (-not (Test-Path $liveFile)) {
    Write-Host "FAIL: nothing deployed at $liveFile" -ForegroundColor Red
    Write-Host "Run tools\deploy.ps1 to deploy this repository's copy."
    exit 1
}

$repoHash = (Get-FileHash $repoFile -Algorithm SHA256).Hash
$liveHash = (Get-FileHash $liveFile -Algorithm SHA256).Hash

if ($repoHash -ne $liveHash) {
    Write-Host ""
    Write-Host "FAIL: the deployed instruction file does not match this repository." -ForegroundColor Red
    Write-Host ""
    Write-Host "  repository : $repoFile"
    Write-Host "  SHA256     : $repoHash"
    Write-Host "  deployed   : $liveFile"
    Write-Host "  SHA256     : $liveHash"
    Write-Host ""
    Write-Host "If this repository holds the version to keep, run tools\deploy.ps1."
    Write-Host "If the deployed file holds an edit worth keeping, copy it into this"
    Write-Host "repository and commit it before deploying over it."
    Write-Host ""
    exit 1
}

Write-Host "OK: deployed file matches this repository." -ForegroundColor Green
Write-Host "  SHA256: $repoHash"
exit 0
