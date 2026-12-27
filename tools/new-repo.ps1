<#
    Creates a new repository folder from the templates in this repository.
    Does not commit, because the templates are filled in first.

    Usage:  powershell -ExecutionPolicy Bypass -File tools\new-repo.ps1 -Name hover-something
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [string]$Name,
    [string]$Root = 'C:\github'
)

$ErrorActionPreference = 'Stop'

$rulesRoot      = Split-Path $PSScriptRoot -Parent
$agentsTemplate = Join-Path $rulesRoot 'templates\AGENTS.md.template'
$claudeTemplate = Join-Path $rulesRoot 'templates\CLAUDE.md.template'

foreach ($f in @($agentsTemplate, $claudeTemplate)) {
    if (-not (Test-Path $f)) {
        Write-Host "FAIL: template not found at $f" -ForegroundColor Red
        exit 1
    }
}

$target = Join-Path $Root $Name
if (Test-Path $target) {
    Write-Host "FAIL: $target already exists.  Nothing was changed." -ForegroundColor Red
    exit 1
}

# The author identity comes from this repository, so it is configured in one place.
$userName  = (git -C $rulesRoot config --local user.name)
$userEmail = (git -C $rulesRoot config --local user.email)
if ([string]::IsNullOrWhiteSpace($userEmail)) {
    Write-Host "FAIL: no user.email configured in $rulesRoot" -ForegroundColor Red
    exit 1
}

New-Item -ItemType Directory -Path $target | Out-Null
Push-Location $target
try {
    git init -b main -q
    git config --local user.name  $userName
    git config --local user.email $userEmail
    Copy-Item $agentsTemplate (Join-Path $target 'AGENTS.md')
    Copy-Item $claudeTemplate (Join-Path $target 'CLAUDE.md')
}
finally {
    Pop-Location
}

Write-Host ""
Write-Host "Created $target" -ForegroundColor Green
Write-Host "  branch main, author $userName <$userEmail>"
Write-Host "  AGENTS.md and CLAUDE.md copied from the templates"
Write-Host ""
Write-Host "Nothing is committed.  Fill in both files first, then run:"
Write-Host ""
Write-Host "  cd $target"
Write-Host "  git add -- AGENTS.md CLAUDE.md"
Write-Host "  git commit -m ""Initial commit: ground rules from the kgm-agent-rules template"""
Write-Host ""
Write-Host "Then create the private repository gmmoran-kgm/$Name on GitHub, with every"
Write-Host "initialization option left unchecked, and run:"
Write-Host ""
Write-Host "  git remote add origin https://github.com/gmmoran-kgm/$Name.git"
Write-Host "  git push -u origin main"
Write-Host ""
Write-Host "While filling in AGENTS.md:"
Write-Host "  - Write nothing that standing-instructions.md already says."
Write-Host "  - Fill in the Push policy section explicitly, even when it is the default."
Write-Host "  - Leave 'Things that are easy to get wrong' nearly empty until something"
Write-Host "    actually goes wrong.  That section is written from experience."
Write-Host ""
