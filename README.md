# thai-latex — a Claude/Agent Skill for Thai LaTeX documents

Generate **correctly typeset Thai-language LaTeX** — internship/co-op reports, theses
(วิทยานิพนธ์), journal & conference papers, government letters (หนังสือราชการ), books, and
beamer slides — built on the **XeLaTeX + TH Sarabun New** engine.

The hard part of Thai in LaTeX isn't styling, it's the *engine*: Thai has no spaces between
words (so lines won't wrap without an ICU dictionary), stacks up to four vertical marks per
line (so leading must be opened up), and needs OpenType shaping (so you must use a Unicode
engine). This skill encodes that engine plus six document-type profiles, component recipes,
an interview flow, and a troubleshooting guide.

---

## Install

This is a standard **Agent Skill** (`SKILL.md` + bundled `reference/`, `assets/`, `scripts/`).
It works with Claude Code/Desktop and any agent that reads the Skills format.

### Option A — via openskills (recommended)

[openskills](https://github.com/numman-ali/openskills) installs skills from a GitHub repo into
`.claude/skills/` (or `~/.claude/skills` with `--global`).

```bash
# project-local (./.claude/skills):
npx openskills install khomiez/TH-latex-skills

# or available everywhere:
npx openskills install khomiez/TH-latex-skills --global

npx openskills list        # confirm it registered
```

Update later with `npx openskills update thai-latex`.

### Option B — manual install

Copy the inner `thai-latex/` skill directory into your skills folder. The directory name
**must** stay `thai-latex` (it has to match the `name:` in `SKILL.md`).

```bash
# Claude Code / Desktop — personal skills:
#   Windows: %USERPROFILE%\.claude\skills\
#   macOS/Linux: ~/.claude/skills/

git clone https://github.com/khomiez/TH-latex-skills.git
cp -r TH-latex-skills/thai-latex ~/.claude/skills/thai-latex      # macOS/Linux
# Windows (PowerShell):
#   Copy-Item -Recurse TH-latex-skills\thai-latex "$env:USERPROFILE\.claude\skills\thai-latex"
```

For a **project-scoped** skill instead, copy it to `./.claude/skills/thai-latex` inside your
repo. Restart/--continue your agent so it re-scans skills.

### Verify it loaded

Ask your agent something like *"create a Thai internship report in LaTeX"* — it should pick up
the `thai-latex` skill (the `description` is what triggers discovery).

---

## Do I need to install MiKTeX / XeLaTeX / Strawberry Perl first?

Short answer: **you need a XeLaTeX engine and the fonts. That's the whole hard requirement.**
Everything else is optional or automatic. The skill **detects** your toolchain and offers to
install it — it does not silently install gigabytes of software.


| Thing                                  | Required?    | Why                                                                        |
| -------------------------------------- | ------------ | -------------------------------------------------------------------------- |
| **XeLaTeX engine**                     | **Yes**      | Ships *inside* MiKTeX/TeX Live — `xelatex` is **not** a separate download. |
| **TH Sarabun New fonts**               | **Yes**      | Bundled per-project in `fonts/`, so there's no system font install.        |
| LaTeX packages (fontspec, geometry, …) | Auto         | MiKTeX auto-installs them on first compile; TeX Live *full* has them.      |
| **Strawberry Perl**                    | **Optional** | Only for `latexmk` on MiKTeX. `xelatex` run twice needs no Perl.           |


**Easiest setup, pick one:**

- **Zero install → Overleaf.** Upload your `.tex` + `fonts/`, set *Compiler → XeLaTeX*. Best
for non-technical users; nothing local.
- **One command → Windows 11:** `winget install MiKTeX.MiKTeX` (XeLaTeX included). Or run the
bundled `thai-latex/scripts/setup-windows.ps1` (it checks, asks, installs, re-verifies).
- **One command → macOS/Linux:** `brew install --cask mactex-no-gui` /
`sudo apt install texlive-xetex texlive-latex-extra fonts-thai-tlwg`.

Full decision tree and per-OS commands: `[thai-latex/reference/SETUP.md](thai-latex/reference/SETUP.md)`.
Check what you have: `pwsh -File thai-latex/scripts/check-deps.ps1` (Windows) or
`bash thai-latex/scripts/check-deps.sh` (macOS/Linux).

> **The skill can't make a one-time global TeX install disappear** — that's an OS-level package
> the agent installs *once*, with your confirmation. After that, every document just works. The
> skill removes the *other* friction: it bundles fonts, relies on MiKTeX's on-the-fly package
> install, and skips Perl unless you ask for latexmk.

---

## Repository layout

```
thai-latex/                         repo root (this README, LICENSE)
└── thai-latex/                     the skill (dir name == SKILL.md `name`)
    ├── SKILL.md                    concise instructions + frontmatter (discovery)
    ├── reference/
    │   ├── thai-doc-knowledge.md   full knowledge base (§1–§12) — loaded on demand
    │   └── SETUP.md                toolchain install for every OS + Overleaf
    ├── assets/
    │   ├── preamble-minimal.tex    the distilled Thai engine; start here
    │   └── fonts/README.md         where to get the four TH Sarabun New TTFs
    └── scripts/
        ├── check-deps.ps1 / .sh    detect xelatex + bundled fonts (read-only)
        └── setup-windows.ps1 / setup-macos.sh / setup-linux.sh   gated installers
```

The skill follows **progressive disclosure**: `SKILL.md` stays lean and points into
`reference/` so the agent only loads the heavy detail when a task needs it.

> The font TTFs are intentionally **not** committed (licensing/redistribution + repo size).
> See `thai-latex/assets/fonts/README.md`.

## Publishing your own copy

```bash
cd thai-latex
git init && git add . && git commit -m "Thai LaTeX skill"
gh repo create TH-latex-skills --public --source=. --push   # needs the gh CLI, authenticated
# or create an empty repo on github.com and: git remote add origin <url> && git push -u origin main
```

## License

MIT — see [LICENSE](LICENSE). TH Sarabun New is a separate, freely-licensed national font from
Thailand's DIP/SIPA and is not redistributed here.

## Credits

Knowledge base distilled into `reference/thai-doc-knowledge.md`. Engine: XeLaTeX +
`fontspec` + ICU Thai line-break locale + TH Sarabun New.