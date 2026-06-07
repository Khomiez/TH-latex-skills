---
name: thai-latex
description: Generates correctly typeset Thai-language LaTeX documents (internship/co-op reports, theses, journal & conference papers, government letters, books, beamer slides) using the XeLaTeX + TH Sarabun New engine. Use when the user wants to create, fix, or format a Thai .tex document, mentions Thai LaTeX, TH Sarabun New, XeLaTeX Thai word-breaking (\XeTeXlinebreaklocale), tofu/blank Thai glyphs, Thai text overflowing the margin, or Thai academic/government document layout (สารบัญ, รูปที่, วิทยานิพนธ์, หนังสือราชการ).
---

# Thai LaTeX — XeLaTeX + TH Sarabun New

This skill produces Thai `.tex` documents that actually compile and wrap correctly.
The hard part of Thai LaTeX is not styling — it is the **engine** (Unicode + an ICU word-break
locale + stacked-mark leading). Get that right and everything else is preference.

## How to use this skill

1. **Check the toolchain FIRST** (see *Setup* below). A correct `.tex` is useless if the
   user cannot compile it. Detect what is installed before writing anything.
2. **Run the interview** to resolve the document profile and the cross-cutting knobs. The
   full script and decision table are in
   [`reference/profiles-and-interview.md`](reference/profiles-and-interview.md) §9. **Always
   explicitly ask about font & base size and paragraph style** — state the defaults but make
   the user confirm or override them, never pick silently. For everything else, ask only
   what changes the output; default the rest and state the defaults.
3. **Generate** from the engine preamble (`assets/preamble-minimal.tex`) plus the profile
   overrides in [`reference/profiles-and-interview.md`](reference/profiles-and-interview.md)
   §8, the layout recipes in [`reference/layout.md`](reference/layout.md), and the component
   recipes in [`reference/components.md`](reference/components.md) as needed.
4. **Run the pre-flight checklist**
   ([`reference/troubleshooting-preflight.md`](reference/troubleshooting-preflight.md) §11)
   before declaring the document done — it covers orphan/widow pages, figure-caption
   co-location, and artifact cleanup.
5. **After a successful render**, clean up `.aux`/`.log`/`.toc`/... by default (the user
   only asked for a PDF) — but ask first if they're mid-debugging or use an IDE/`latexmk`
   workflow that benefits from keeping them. See [`reference/cleanup.md`](reference/cleanup.md)
   for what each file is, the default cleanup commands, and when to keep them instead.

## The non-negotiable engine (every Thai document, identical)

```latex
%!TEX TS-program = xelatex          % MUST be xelatex; compile TWICE (TOC/refs)
\usepackage{fontspec}
\setmainfont{TH-Sarabun-New}[Path=fonts/, Extension=.ttf,
    UprightFont=*-Regular, BoldFont=*-Bold,
    ItalicFont=*-Italic, BoldItalicFont=*-BoldItalic, Mapping=tex-text]
\XeTeXlinebreaklocale "th"                        % ICU Thai dictionary -> legal breaks
\XeTeXlinebreakskip = 0pt plus 0.1pt minus 0.1pt  % hairline glue at each break
\usepackage{setspace}\setstretch{1.3}             % leading for stacked marks
\setlength{\emergencystretch}{2em}\tolerance=2000 % absorb long Latin runs (URLs)
\renewcommand{\figurename}{รูปที่}\renewcommand{\tablename}{ตารางที่}
\renewcommand{\contentsname}{สารบัญ}              % Thai caption names
```

Three facts make this mandatory: Thai has **no spaces between words** (needs the ICU locale
to find breaks), **stacked vertical marks** (needs increased leading), and requires
**OpenType shaping** (needs a Unicode engine — XeLaTeX). Caveats: **LuaLaTeX is not a
drop-in** (`\XeTeXlinebreaklocale` is XeTeX-only); **skip polyglossia/babel** with TH
Sarabun New (the DIP/SIPA build tags marks under Latin script). Why each line above exists,
plus the caveats in full: [`reference/engine.md`](reference/engine.md).

## Writing Thai text correctly

- No spaces *inside* Thai words; one space *around* embedded English/numbers/acronyms.
- Era is the classic bug: Buddhist Era (พ.ศ.) = **CE + 543** (2026 CE = 2569 BE). Confirm.
- Full rules: [`reference/writing-and-rhythm.md`](reference/writing-and-rhythm.md) §3.

## Setup — checking and installing the toolchain

Do this before generating. Run the dependency check, then guide the user to the lightest
path that fits them. **Never silently install a multi-GB TeX distribution** — detect, then
offer.

- **Detect:** run `scripts/check-deps.ps1` (Windows) or `scripts/check-deps.sh` (macOS/Linux).
  It reports whether `xelatex` is on PATH and whether the bundled fonts exist.
- **If `xelatex` is missing,** offer the user a choice (do not assume):
  - **Zero install — Overleaf:** upload the `.tex` + `fonts/`, set *Menu → Compiler → XeLaTeX*.
    Best for non-technical users; nothing to install locally.
  - **One command — local:** Windows 11 has `winget` built in:
    `winget install MiKTeX.MiKTeX` (XeLaTeX ships inside MiKTeX — it is **not** a separate
    install). macOS: `brew install --cask mactex-no-gui`. Linux: `sudo apt install texlive-xetex`.
    The `scripts/setup-*` files automate this and re-verify.
- **Fonts:** the four TH Sarabun New TTFs are bundled in the project's `fonts/` dir, so there
  is **no font-install step**. Always ship them ([`reference/engine.md`](reference/engine.md)).
- **Missing LaTeX packages** (fontspec, geometry, titlesec, …): MiKTeX **auto-installs on
  first compile**; TeX Live full already has them. So they do not need pre-installing.
- **Strawberry Perl is optional, not required.** It is only needed if the user wants
  `latexmk` automation on MiKTeX. Compiling `xelatex` directly **twice** needs no Perl.

See `reference/SETUP.md` for the full decision tree, per-OS commands, and verification.

## Reference map (load only the file you need — true progressive disclosure)

Each file below is small and single-topic; read the one relevant to the step you're on
rather than a combined knowledge base.

- [`reference/engine.md`](reference/engine.md) — why the engine is mandatory, why each
  preamble line exists, LuaLaTeX/polyglossia caveats, the asset checklist.
- [`reference/writing-and-rhythm.md`](reference/writing-and-rhythm.md) — §3 text rules
  (spacing, era, numerals), §4 leading, paragraph styles, widow/orphan fixes.
- [`reference/layout.md`](reference/layout.md) — §5 page geometry & numbering, §6
  headings/headers/TOC with Thai labels.
- [`reference/components.md`](reference/components.md) — §7 recipes: title page, info
  lines, signature block, repeating sections, tables, figures, appendix.
- [`reference/profiles-and-interview.md`](reference/profiles-and-interview.md) — §8 the
  six document-type profiles, §9 interview script + decision table.
- [`reference/troubleshooting-preflight.md`](reference/troubleshooting-preflight.md) —
  §10 symptom→cause→fix, §11 the pre-flight checklist.
- [`reference/cleanup.md`](reference/cleanup.md) — §13 build artifacts: what they are,
  default cleanup commands, when to keep them.
- [`reference/SETUP.md`](reference/SETUP.md) — toolchain install for every OS + Overleaf.
- [`assets/preamble-minimal.tex`](assets/preamble-minimal.tex) — the distilled engine; start
  a new document here, then add profile overrides. (This is the canonical copy-paste
  preamble — don't re-derive it from prose elsewhere.)
- `assets/fonts/README.md` — where to get the four TH Sarabun New TTFs and how to bundle them.

## Troubleshooting (top symptoms — full list in troubleshooting-preflight.md §10)

- Thai runs off the right margin / no wrapping → missing `\XeTeXlinebreaklocale "th"` or
  compiled with pdflatex → use xelatex, ensure the locale line is present.
- Tofu boxes / blank Thai glyphs → font not found or not a Unicode engine → check `Path=fonts/`,
  the TTFs exist, compile with xelatex.
- Year off by 543 → BE/CE confusion → BE = CE + 543.
- A page/chapter ends with just 1–2 stray lines, or a figure lands on a different page
  than the paragraph that introduces it → see writing-and-rhythm.md §4.3 / components.md §7.6
  — fix the cause (reflow text, relocate the float, `\widowpenalty`/`\raggedbottom`), don't
  paper over it with raw `\vspace`.
