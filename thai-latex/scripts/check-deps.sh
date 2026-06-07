#!/usr/bin/env bash
# Reports whether the Thai LaTeX toolchain is ready. Read-only; installs nothing.
set -u
echo "== Thai LaTeX dependency check =="

if command -v xelatex >/dev/null 2>&1; then
  echo "[ok]   xelatex found: $(command -v xelatex)"
  xelatex --version | head -n1 | sed 's/^/       /'
else
  echo "[MISS] xelatex not on PATH. Install texlive-xetex / MacTeX (see reference/SETUP.md)."
  echo "       Debian/Ubuntu: sudo apt install texlive-xetex texlive-latex-extra fonts-thai-tlwg"
  echo "       macOS:         brew install --cask mactex-no-gui"
fi

if command -v latexmk >/dev/null 2>&1; then
  echo "[ok]   latexmk found (optional convenience)."
else
  echo "[info] latexmk not found (optional). Compile with: xelatex main.tex (twice)."
fi

needed=(TH-Sarabun-New-Regular.ttf TH-Sarabun-New-Bold.ttf \
        TH-Sarabun-New-Italic.ttf TH-Sarabun-New-BoldItalic.ttf)
if [ -d ./fonts ]; then
  missing=()
  for f in "${needed[@]}"; do [ -f "./fonts/$f" ] || missing+=("$f"); done
  if [ ${#missing[@]} -eq 0 ]; then
    echo "[ok]   All four TH Sarabun New TTFs present in ./fonts"
  else
    echo "[MISS] fonts/ is missing: ${missing[*]}"
    echo "       See the skill's assets/fonts/README.md for where to get them."
  fi
else
  echo "[info] No ./fonts dir here. Each project needs fonts/ next to its .tex."
fi
echo "== done =="
