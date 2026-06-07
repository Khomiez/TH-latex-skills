#requires -Version 5.1
# Reports whether the Thai LaTeX toolchain is ready. Read-only; installs nothing.
$ErrorActionPreference = 'SilentlyContinue'

Write-Host "== Thai LaTeX dependency check ==" -ForegroundColor Cyan

# 1. XeLaTeX engine
$xelatex = (Get-Command xelatex).Source
if ($xelatex) {
    $ver = (& xelatex --version | Select-Object -First 1)
    Write-Host "[ok]   xelatex found: $xelatex" -ForegroundColor Green
    Write-Host "       $ver"
} else {
    Write-Host "[MISS] xelatex not on PATH. Install MiKTeX or TeX Live (see reference/SETUP.md)." -ForegroundColor Yellow
    Write-Host "       Quickest: winget install MiKTeX.MiKTeX" -ForegroundColor Yellow
}

# 2. Optional: latexmk + Perl
if ((Get-Command latexmk).Source) {
    Write-Host "[ok]   latexmk found (optional convenience)." -ForegroundColor Green
} else {
    Write-Host "[info] latexmk not found (optional). Compile with: xelatex main.tex (twice)." -ForegroundColor DarkGray
}

# 3. Bundled fonts — check ./fonts relative to where you run this from
$needed = @('TH-Sarabun-New-Regular.ttf','TH-Sarabun-New-Bold.ttf',
            'TH-Sarabun-New-Italic.ttf','TH-Sarabun-New-BoldItalic.ttf')
$fontDir = Join-Path (Get-Location) 'fonts'
if (Test-Path $fontDir) {
    $missing = $needed | Where-Object { -not (Test-Path (Join-Path $fontDir $_)) }
    if ($missing.Count -eq 0) {
        Write-Host "[ok]   All four TH Sarabun New TTFs present in $fontDir" -ForegroundColor Green
    } else {
        Write-Host "[MISS] fonts/ is missing: $($missing -join ', ')" -ForegroundColor Yellow
        Write-Host "       See the skill's assets/fonts/README.md for where to get them." -ForegroundColor Yellow
    }
} else {
    Write-Host "[info] No ./fonts dir here. Each project needs fonts/ next to its .tex (assets/fonts/README.md)." -ForegroundColor DarkGray
}

Write-Host "== done ==" -ForegroundColor Cyan
