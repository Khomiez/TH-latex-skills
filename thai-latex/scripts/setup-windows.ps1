#requires -Version 5.1
# Installs the Thai LaTeX toolchain on Windows via winget, then verifies.
# Gated: it asks before installing anything large. Re-run check-deps.ps1 afterwards.
param([switch]$WithPerl)   # add -WithPerl only if you want latexmk automation

$ErrorActionPreference = 'Stop'

function Have($cmd) { [bool](Get-Command $cmd -ErrorAction SilentlyContinue) }

if (Have 'xelatex') {
    Write-Host "[ok] xelatex already installed:" (Get-Command xelatex).Source -ForegroundColor Green
} else {
    if (-not (Have 'winget')) {
        Write-Host "winget not found. Install MiKTeX manually from https://miktex.org/download" -ForegroundColor Yellow
        exit 1
    }
    Write-Host "About to install MiKTeX (includes XeLaTeX). This downloads several hundred MB." -ForegroundColor Cyan
    $ans = Read-Host "Proceed? [y/N]"
    if ($ans -notmatch '^[Yy]') { Write-Host "Aborted."; exit 0 }
    winget install --id MiKTeX.MiKTeX --accept-source-agreements --accept-package-agreements
    Write-Host "MiKTeX installed. You may need to open a NEW terminal so PATH refreshes." -ForegroundColor Green
}

if ($WithPerl) {
    if (Have 'perl') {
        Write-Host "[ok] perl already present." -ForegroundColor Green
    } else {
        Write-Host "Installing Strawberry Perl (for latexmk)..." -ForegroundColor Cyan
        winget install --id StrawberryPerl.StrawberryPerl --accept-source-agreements --accept-package-agreements
    }
}

Write-Host "`nVerify in a fresh terminal:  xelatex --version" -ForegroundColor Cyan
Write-Host "Then:  pwsh -File scripts/check-deps.ps1"
