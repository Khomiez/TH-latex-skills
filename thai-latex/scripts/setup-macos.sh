#!/usr/bin/env bash
# Installs the Thai LaTeX toolchain on macOS via Homebrew, then verifies. Gated.
set -euo pipefail

if command -v xelatex >/dev/null 2>&1; then
  echo "[ok] xelatex already installed: $(command -v xelatex)"; exit 0
fi
if ! command -v brew >/dev/null 2>&1; then
  echo "Homebrew not found. Install it from https://brew.sh, or get MacTeX from https://tug.org/mactex/"; exit 1
fi
echo "About to install MacTeX (no GUI) — this is a large download (~1GB+)."
read -r -p "Proceed? [y/N] " ans
case "$ans" in [Yy]*) ;; *) echo "Aborted."; exit 0;; esac
brew install --cask mactex-no-gui
echo "Done. Open a new terminal, then: xelatex --version  &&  bash scripts/check-deps.sh"
