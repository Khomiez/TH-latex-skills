# Toolchain setup — per-OS install paths

> The "what's required vs optional" summary (XeLaTeX is bundled in MiKTeX/TeX Live, fonts
> ship in `fonts/`, packages auto-install, Perl is optional) already lives in `SKILL.md`'s
> *Setup* section — this file picks up where that leaves off: the actual per-OS commands,
> the install-path choices, and how to verify the result.

## Can the skill install it automatically?

Partly — and deliberately *gated*. The skill runs inside an agent with shell access, so the
`scripts/setup-*` files **can** run the package-manager command for you. But a TeX
distribution is large (hundreds of MB to several GB), needs network, and sometimes admin
rights, so the skill **detects → reports → offers**, and only installs after you confirm. It
never installs silently.

## Pick a path (lightest first)

### 0. Zero install — Overleaf (best for non-technical users)
1. Create a project, upload the generated `.tex` **and** the `fonts/` folder.
2. *Menu → Settings → Compiler → **XeLaTeX***.
3. Recompile. Done — nothing installed locally.

### 1. One command — Windows 11 (winget, built in)
```powershell
winget install MiKTeX.MiKTeX        # XeLaTeX is included
# optional, only if you want latexmk automation:
winget install StrawberryPerl.StrawberryPerl
```
Then verify: `xelatex --version`. First compile of a real document will pull any missing
LaTeX packages automatically (accept the MiKTeX prompt, or set it to "always install").

Or just run the bundled script, which checks, installs if missing, and re-verifies:
```powershell
pwsh -File scripts/setup-windows.ps1      # or: powershell -ExecutionPolicy Bypass -File scripts/setup-windows.ps1
```

### 1b. One command — macOS / Linux
```bash
# macOS (Homebrew):
brew install --cask mactex-no-gui         # or basictex for a smaller footprint
# Debian/Ubuntu:
sudo apt update && sudo apt install -y texlive-xetex texlive-latex-extra fonts-thai-tlwg
# Fedora:
sudo dnf install -y texlive-xetex texlive-collection-latexextra
```
Or: `bash scripts/setup-macos.sh` / `bash scripts/setup-linux.sh`.

### 2. Manual installer
Download MiKTeX (https://miktex.org/download) or TeX Live (https://tug.org/texlive/) and run
the installer. Choose "install missing packages on the fly = Yes" for MiKTeX.

## Verify the toolchain
```powershell
pwsh -File scripts/check-deps.ps1     # Windows
bash  scripts/check-deps.sh           # macOS / Linux
```
A healthy result: `xelatex` found, and the four TH Sarabun New TTFs present in `fonts/`.

## Compiling a document
```bash
xelatex main.tex
xelatex main.tex        # run TWICE so the TOC and cross-references resolve
```
(Or `latexmk -xelatex main.tex` if you installed Perl/latexmk.)
