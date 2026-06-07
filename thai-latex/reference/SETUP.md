# Toolchain setup — what Thai LaTeX actually needs

This answers the most common question: *"What do I have to install before this works, and can
the skill do it for me?"*

## What is and isn't required

| Thing | Required? | Notes |
|---|---|---|
| **A XeLaTeX engine** | **Yes** | Ships *inside* MiKTeX or TeX Live — `xelatex` is **not** a separate download. |
| **TH Sarabun New TTFs** | **Yes** | Bundled in each project's `fonts/` dir → no system font install. See `assets/fonts/`. |
| LaTeX packages (fontspec, geometry, titlesec, fancyhdr, tocloft, …) | Auto | MiKTeX **auto-installs on first compile**; TeX Live *full* already has them. Do **not** pre-install. |
| **Strawberry Perl** | **Optional** | Only needed for `latexmk` automation **on MiKTeX**. Compiling `xelatex` directly **twice** needs no Perl. TeX Live on Windows bundles its own Perl. |
| polyglossia / babel | No | Skipped on purpose with TH Sarabun New — the engine drives Thai via `fontspec` + ICU locale. |

**Bottom line:** the only hard requirement is *a XeLaTeX engine* + *the bundled fonts*.
Everything else is automatic or optional.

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
