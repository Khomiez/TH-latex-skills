#!/usr/bin/env bash
# Installs the Thai LaTeX toolchain on Linux, then verifies. Gated. Detects apt/dnf/pacman.
set -euo pipefail

if command -v xelatex >/dev/null 2>&1; then
  echo "[ok] xelatex already installed: $(command -v xelatex)"; exit 0
fi

if   command -v apt    >/dev/null 2>&1; then
  CMD="sudo apt update && sudo apt install -y texlive-xetex texlive-latex-extra fonts-thai-tlwg"
elif command -v dnf    >/dev/null 2>&1; then
  CMD="sudo dnf install -y texlive-xetex texlive-collection-latexextra"
elif command -v pacman >/dev/null 2>&1; then
  CMD="sudo pacman -S --needed texlive-xetex texlive-latexextra thai-fonts"
else
  echo "No supported package manager found. Install TeX Live with xetex manually."; exit 1
fi

echo "Will run: $CMD"
read -r -p "Proceed? [y/N] " ans
case "$ans" in [Yy]*) ;; *) echo "Aborted."; exit 0;; esac
eval "$CMD"
echo "Done. Verify: xelatex --version  &&  bash scripts/check-deps.sh"
