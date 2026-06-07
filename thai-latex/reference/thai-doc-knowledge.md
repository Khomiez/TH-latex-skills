# Thai LaTeX Document Knowledge — XeLaTeX + TH Sarabun New

> Self-contained reference for generating well-typeset Thai-language LaTeX documents
> (academic reports, theses, journal/conference papers, official letters, books, slides).
> No external files are needed to understand it — every recipe is inline and copy-paste ready.
>
> Intended use: source material for a `skill.md` that interviews a user and assembles a
> compiling Thai `.tex` document.

---

## 0. Prime directive

Thai typesetting rests on ONE non-negotiable foundation — **the Thai engine** (§2).
Everything else is per-document preference. Always **compile with `xelatex`, run twice**
(so the TOC and cross-references resolve). If Thai text overflows the right margin or
shows blank boxes (tofu), the engine is missing or the wrong compiler was used.

---

## 1. Why Thai breaks plain LaTeX (three facts)

1. **No spaces between words.** Thai runs words together — `ผมไปโรงเรียน` is three words.
   LaTeX wraps lines only at spaces, so a Thai paragraph becomes one giant "word" that
   overflows the margin. → needs a dictionary that infers legal break points (§3).
2. **Stacked vertical marks.** A Thai "line" has up to four stacked levels — lower vowel,
   base consonant, upper vowel, tone mark (e.g. `ตึ๊`). Latin-tuned leading lets marks of
   adjacent lines collide. → needs increased leading (§4).
3. **Unicode + OpenType shaping.** Thai needs mark-to-base glyph positioning; the 8-bit
   pdfLaTeX pipeline can't do it. → needs a Unicode engine: XeLaTeX (§2).

Every Thai-specific line in a good preamble answers one of these three facts.

---

## 2. THE THAI ENGINE (non-negotiable — identical in EVERY Thai document)

```latex
%!TEX TS-program = xelatex          % MUST be xelatex (not pdflatex); run TWICE
\documentclass[a4paper,12pt]{report}
\usepackage[fontsize=16pt]{fontsize}   % report class allows only 10/11/12pt; this
                                       % overrides to ANY size AND recomputes leading

% --- font: Unicode + OpenType via fontspec ---
\usepackage{fontspec}
\setmainfont{TH-Sarabun-New}[
    Path           = fonts/,           % bundle the 4 TTFs with the project -> portable
    Extension      = .ttf,
    UprightFont    = *-Regular,
    BoldFont       = *-Bold,
    ItalicFont     = *-Italic,         % Thai has no true italic (synthesised slant)
    BoldItalicFont = *-BoldItalic,
    Mapping        = tex-text]         % --/--- -> en/em dash; straight -> curly quotes

% --- word-break: the single most important Thai feature ---
\XeTeXlinebreaklocale "th"                       % ICU Thai dictionary -> legal break points
\XeTeXlinebreakskip = 0pt plus 0.1pt minus 0.1pt % hairline glue at each break point

% --- leading for stacked marks ---
\usepackage{setspace}
\setstretch{1.3}                       % floor for TH Sarabun New body; theses 1.5/double

% --- absorb long unbreakable Latin runs (URLs, emails) ---
\setlength{\emergencystretch}{2em}
\tolerance=2000

% --- Thai names (LaTeX class defaults are English) ---
\renewcommand{\figurename}{รูปที่}
\renewcommand{\tablename}{ตารางที่}
\renewcommand{\contentsname}{สารบัญ}
% add as needed: \chaptername, \appendixname{ภาคผนวก}, \bibname / \refname
```

**Why each line exists:**

- **`xelatex`** is a Unicode engine: reads the `.tex` as UTF-8, hands codepoints to the
  font, lets the font shape glyphs. It alone provides `\XeTeXlinebreaklocale`.
- **`fontsize` package** — Thai is read larger than Latin (denser glyphs + stacked marks).
  14–16pt is common; Thai government correspondence (ระเบียบงานสารบรรณ) mandates
  **TH Sarabun New at 16pt**; 13pt is a deliberate density choice for long reports.
- **TH Sarabun New** is the de-facto national font (DIP/SIPA) for Thai academic/government
  work. It covers Thai **and** Latin in one family, so `บอร์ด ESP32` renders in one face —
  no separate Latin font needed. `Path=`/`Extension=` bundle the TTFs so the project
  compiles on a machine that never installed the font. **Always ship the fonts.**
- **`*` is the family stem**: `*-Bold` → `TH-Sarabun-New-Bold.ttf`, etc. Use **bold** for
  emphasis (real weight); italic is synthesised — use sparingly.
- **`\XeTeXlinebreaklocale "th"`** activates ICU's Thai dictionary inside XeTeX so it finds
  legal word boundaries in the unbroken run and breaks only there. **Without it Thai cannot
  wrap.** Mental model: *English breaks at spaces you typed; Thai breaks at boundaries ICU
  infers.*
- **`\XeTeXlinebreakskip = 0pt plus 0.1pt minus 0.1pt`** puts a hairline of stretch/shrink
  at each legal break so the justifier works without visible word-gaps. Larger → ugly gaps;
  rigid `0pt` → more overfull lines. This value is the sweet spot.
- **`\emergencystretch` + `\tolerance`** are the safety net for lines holding an unbreakable
  Latin token (URL, `name@host.com`). Raise them if you see `Overfull \hbox`.

**Engine caveats:**

- **LuaLaTeX is NOT a drop-in swap.** `\XeTeXlinebreaklocale` is XeTeX-only; LuaLaTeX
  ignores it and Thai overflows again. LuaLaTeX *can* do Thai via different machinery
  (`luatexja`, a Lua line-break callback, or `babel` thai) — treat it as a separate setup.
  For this stack: **XeLaTeX, full stop.**
- **Skip `polyglossia` / `babel` with TH Sarabun New.** `\setmainlanguage{thai}` requires
  the font to declare an OpenType "Thai" script, but the DIP/SIPA build tags its marks under
  the Latin script (via the `ccmp` feature), so polyglossia refuses it. Drive Thai directly
  with `fontspec` + the ICU locale + manual caption names. Only reach for polyglossia if you
  switch to a font shipping a proper Thai OT script (e.g. **Noto Serif Thai**) — and even
  then, test line breaking.

---

## 3. Writing Thai text correctly (rules for every Thai string you emit)

- **No spaces inside Thai words.** Type characters continuously; the engine inserts the
  *breaks*.
  - GOOD: `นักศึกษาได้รับมอบหมายให้ปฏิบัติงาน`
  - WRONG: `นักศึกษา ได้รับ มอบหมาย ให้ ปฏิบัติงาน` (looks broken to Thai readers)
- **A literal space is punctuation, not a word separator** — a soft comma / "reader breathes
  here". Use a space:
  - between sentences (Thai traditionally has **no full stop `.`**),
  - at major clause boundaries,
  - around embedded Latin tokens and numbers,
  - before an opening Thai parenthesis that introduces an English gloss.
- **One space on each side of embedded English / acronyms / numbers** — for readability and
  to give the line-breaker a safe break point around the non-breakable Latin run.
  - GOOD: `ใช้บอร์ด ESP32 ที่มี Wi-Fi ในตัว` · `ความละเอียด 24 บิต`
  - WRONG: `ใช้บอร์ดESP32ที่มีWi-Fiในตัว`
- **Tie a value to its unit with `~` (non-breaking space)** so they never split:
  `ระหว่างวันที่:~#2`.
- **Numerals:** Arabic (`2569`) is standard in modern academic Thai. Thai digits (`๒๕๖๙`)
  are reserved for very formal/ceremonial documents.
- **Era — the classic off-by-543 bug:** years are Buddhist Era (พ.ศ.) = **CE + 543**
  (2026 CE = 2569 BE). Always confirm CE vs BE before emitting a year.
- **End every logical paragraph with `\par`** (parskip + Thai can blur paragraph
  boundaries). Use `\par\vspace{0.5em}` to set off a labelled sub-block (e.g. a bold
  `สรุปสิ่งที่ได้เรียนรู้` lead-in).

---

## 4. Vertical rhythm & paragraphs

**4.1 Leading.** `\usepackage{setspace}` + `\setstretch{1.3}`. Thai's stacked marks need
more room between baselines or tone marks touch the next line's lower vowels. 1.3 is the
floor for TH Sarabun New body; theses often mandate 1.5 or double. Set a generous *global*
stretch, then override *locally* where you want it tight — e.g. a signature block drops to
`\begin{spacing}{1.0}` because those are short isolated lines.

**4.2 Paragraph style — pick one (the third is a deliberate hybrid):**

| Style | Setup | When |
|---|---|---|
| **Indented (traditional)** | `\setlength{\parindent}{1.5cm}`, `parskip` = 0 | strict Thai academic |
| **Spaced (modern)** | `\parindent` = 0, blank line between paras (`parskip` package) | web/modern |
| **Hybrid** | `\usepackage{parskip}` then RE-enable `\setlength{\parindent}{1.5cm}` + small `\setlength{\parskip}{0.4em plus 0.1em minus 0.1em}` | a clear Thai indent *plus* a little breathing room (non-standard but works) |

`parskip` by itself imposes the modern style (zero indent + vertical space); the hybrid
re-adds the 1.5cm indent on top of a small parskip. Expose this as a user choice.

**4.3 Widows, orphans & short trailing pages.** A page (or chapter) that ends with just
1–2 lines reads as a layout defect to most Thai-report readers — always check for these
before declaring a document done, and fix the *cause*, not just the symptom:
- Set `\widowpenalty=10000` and `\clubpenalty=10000` in the preamble so LaTeX refuses to
  strand a paragraph's first/last line alone at a page boundary — it reflows instead.
- `\raggedbottom` lets pages end at their natural content height instead of stretching
  glue to fill — often the real fix for a near-empty trailing page.
- If a chapter/section ends with a stray line or two, the fix is usually content-level:
  tighten a paragraph, merge a short closing paragraph into the one before it, or use
  `\enlargethispage{\baselineskip}` / `\pagebreak[0..4]` to nudge the break — never force
  it with raw `\vspace` hacks that crumble when content changes.
- Re-render and re-check after every fix — moving one paragraph can cascade and create a
  new orphan two pages later.

---

## 5. Page geometry & numbering

```latex
\usepackage[a4paper,top=2.0cm,bottom=2.54cm,left=2.54cm,right=2.54cm,
            headsep=0.5cm,footskip=1.25cm]{geometry}
```

- **A4 is mandatory** for Thai institutional documents — never US Letter.
- Equal **2.54cm (1") margins** give a balanced block. **Exception:** a **bound thesis**
  needs a wider left/binding margin (e.g. `left=3.8cm` / 1.5in) so text isn't swallowed by
  the binding. Stapled/clipped reports don't.
- **Front-matter vs body page numbering split** (standard academic practice):
  ```latex
  \pagenumbering{roman}    % i, ii, iii ... for preface + TOC
  \pagenumbering{arabic}   % 1, 2, 3 ... from Chapter 1
  ```

---

## 6. Headings, headers, TOC (with Thai labels)

- **Rename every English auto-label** the class emits, to Thai. Usual suspects:
  `\figurename`→`รูปที่`, `\tablename`→`ตารางที่`, `\contentsname`→`สารบัญ`,
  `\appendixname`→`ภาคผนวก`, plus `\chaptername`, `\bibname`/`\refname` as needed.
  Repurpose `\chaptername` per document: a weekly logbook sets it to `สัปดาห์`
  ("Chapter 1" → "สัปดาห์ 1"); an appendix sets it to `ภาคผนวก`.
- **`titlesec`** restyles chapter/section/subsection compactly (hang style, bold, tight
  spacing) — cosmetic, not Thai-specific.
- **`fancyhdr` header/footer** — page-number position is a per-document preference:
  ```latex
  \fancyhead[R]{\thepage}   % top-RIGHT (typical report)
  \fancyhead[C]{\thepage}   % top-CENTRE (typical logbook)
  ```
  Also redefine the `plain` page style (used on chapter-opening pages) so the number stays
  in the *same* place on every page — otherwise chapter openers jump it to bottom-centre.
- **`tocloft` TOC.** Rename with `\renewcommand{\contentsname}{สารบัญ}`. Wrap
  `\tableofcontents` in a group that zeroes `parskip` and tightens `\cftbeforechapskip` to
  keep the TOC compact. **Starred chapters (`\chapter*`) are not auto-listed** — add them
  by hand: `\addcontentsline{toc}{chapter}{คำนำ}` (use for preface, org chart, weekly
  reports, etc.).

---

## 7. Reusable component recipes

### 7.1 Bilingual title page
`\begin{titlepage}` + `\thispagestyle{empty}` + `\centering`. Logo via
`\includegraphics[width=3cm]{images/logo.png}`. A **double-ruled title box** is an `\fbox`
inside an `\fbox` with different `\fboxsep` (the inner, larger `\fboxsep` gives the padded
look). Stack a Thai title line (`\Large\bfseries`) over an English line. Use an elastic
vertical spring `\vspace*{0pt plus 3fil}` between blocks so the page balances regardless of
content height.

### 7.2 Aligned fill-in info lines (verbatim — reuse as-is)
Right-aligns a Thai+English label and leaves a left-aligned value slot, all centred:
```latex
\newcommand{\infoline}[2]{%
  \par\noindent\makebox[\textwidth][c]{%
    \makebox[0.40\textwidth][r]{#1}\hspace{0.4em}%
    \hbox to 0.42\textwidth{#2\hfil}}\vspace{10pt}}
% usage: \infoline{ชื่อ (Name)}{___________________}
```

### 7.3 Keep-together signature block
Wrap in a `minipage` so the lines (signature rule, name in parens, role, date) never split
across a page break. Use `\dotfill` for the dotted "sign here" rule and a local
`\begin{spacing}{1.0}`. Skeleton (fill the body to taste):
```latex
\newcommand{\sigblock}[2][\dots\ /\ \dots\ /\ \dots]{%   % [#1]=date slot, #2=name
  \begin{minipage}{\linewidth}\begin{spacing}{1.0}
    \centering
    (ลงชื่อ)~\dotfill\par
    (#2)\par
    วันที่ #1\par
  \end{spacing}\end{minipage}}
% solid-rule variant for hand-signed forms:
\newcommand{\sigline}{\leavevmode\hrulefill}
```
Use a `minipage` for ANY block that must stay intact (figure+caption, sign-off).

### 7.4 Parametrised repeating-section macro
For any document with a repeating unit (weekly log, lab session, chapter boilerplate),
define the structure **once** and call it per unit — don't copy-paste. Skeleton:
```latex
\newcommand{\weeklyreport}[4]{%   % #1 week no.  #2 date range  #3 body  #4 sign-off date
  \chapter{สัปดาห์ที่ #1}
  \textbf{ระหว่างวันที่:}~#2\par\vspace{0.5em}
  #3\par\vspace{1em}
  \sigblock[#4]{อาจารย์ที่ปรึกษา}}
% call: \weeklyreport{1}{1--5 ม.ค. 2569}{...body...}{7 ม.ค. 2569}
```

### 7.5 Tables
- **Grid table that may span pages** — use `longtable` (not `tabular`); `p{width}` columns
  let Thai wrap inside the cell via the ICU locale; `\newline` forces a manual break:
  ```latex
  \begin{longtable}{|p{2.8cm}|p{12.0cm}|}  % e.g. day / activity
  \hline ... \\ \hline
  \end{longtable}
  ```
- **Auto-distributed widths** — `tabularx` with `X` columns: `\begin{tabularx}{\textwidth}{|X|X|}`
  (e.g. two-up signature forms).
- **Row height** — `\renewcommand{\arraystretch}{1.3}` before a dense table, reset to `1.0`
  after; `\extrarowheight` via the `array` package.
- **Computed column width** — `p{\dimexpr\textwidth-5.8cm\relax}` keeps a value column flush
  to the text width.
- **Rule-only (journal) style** — `booktabs` `\toprule`/`\midrule`/`\bottomrule`, no vertical
  lines.

### 7.6 Figures & image placeholders
- Pin figures in place with `[H]` (from the `float` package) — Thai reports rarely want
  floats drifting across pages.
- Use a grey **placeholder box** so layout is reviewable before photos exist; swap in
  `\includegraphics` later:
  ```latex
  \newcommand{\imgplaceholder}[1][\textwidth]{%
    \fcolorbox{gray}{gray!20}{\makebox[#1][c]{\rule{0pt}{4cm}[ พื้นที่สำหรับใส่รูปภาพ ]}}}
  ```
- **Side-by-side images:** two `\begin{minipage}[t]{0.46\linewidth}` separated by `\hfill`,
  each with its own sub-caption. The caption label is Thai via `\figurename` → "รูปที่ 5".
- **Image and caption must render on the same page — always.** A `figure` is already an
  atomic float, so `\includegraphics` + `\caption{...}` inside one `\begin{figure}[H]...
  \end{figure}` will never split *by themselves*. The split most readers actually hit is
  the **paragraph that introduces the figure getting separated from it** (text on page N,
  figure alone on page N+1). After every render, check each figure against the paragraph
  that refers to it (`รูปที่ x.x แสดง...`); if they've drifted apart, move the `figure`
  block to immediately follow the referring sentence (Thai reports rarely want floats to
  drift far from their citation — `[H]` keeps it literal, so placement in the source *is*
  placement on the page).

### 7.7 Appendix
```latex
\appendix
\renewcommand{\chaptername}{ภาคผนวก}     % "ภาคผนวก A"
```
After `\appendix`, chapters default to A, B, C. For Thai letters (ก, ข, ค) redefine
`\thechapter` to a Thai-alphabet counter.

---

## 8. Document-type profiles (the preference matrix)

Each profile = **the shared Thai engine (§2–§4) + these overrides.** The engine never
changes; only these knobs do.

- **A — Internship / Co-op report.** class `report`; TH Sarabun New 13–16pt; `\setstretch{1.3}`;
  hybrid indent 1.5cm + small parskip; equal 2.54cm margins; structure: cover, preface
  (คำนำ), TOC, org info, weekly chapters, conclusion, appendices; roman→arabic numbering;
  page no. top-right or top-centre.
- **B — Thesis / dissertation (วิทยานิพนธ์).** class `report` (or `book`); 16pt; spacing 1.5
  or double; **wide left/binding margin** (`left=3.8cm`/1.5in); structure: Thai + English
  abstract, acknowledgements, TOC + list of figures + list of tables, chapters, references,
  appendices, biography; strict reference style (APA / IEEE / the university's). **Each
  university's bound-format manual overrides everything — ask "which university template?"**
- **C — Journal / conference paper (ECTI, NCIT, national conf).** class `article`, often
  **two-column**; smaller (~14pt or the venue font); single spacing (1.0–1.1); venue-template
  margins; structure: title, authors + affiliations, abstract + keywords (often Thai &
  English), body, references. **The venue usually ships its own `.cls`/`.docx` — adapt to it
  rather than invent margins.** Two-column Thai still needs `\XeTeXlinebreaklocale`.
- **D — Official letter / government doc (หนังสือราชการ).** class `article` (custom); **16pt
  is regulation, not preference**; spacing ~1.0 with specific indents per ระเบียบงานสารบรรณ;
  margins per regulation; structure: ครุฑ/letterhead, ที่ (ref no.), date, เรื่อง, เรียน,
  body, ขอแสดงความนับถือ, signature block, ผู้รับผิดชอบ footer. Formality is fixed by law —
  mostly templated, few free choices.
- **E — Book / handout / courseware.** class `book`; 14–16pt; spacing 1.3–1.5; parts/chapters,
  looser layout, many figures; running chapter title + page no.
- **F — Slides (beamer).** class `beamer`; still `fontspec` + `\setmainfont{TH-Sarabun-New}` +
  `\XeTeXlinebreaklocale "th"`; larger sizes, short lines (less break-tuning needed); compile
  with xelatex.

**Cross-cutting knobs — ask regardless of profile:**
- Thai-only vs bilingual (Thai + English labels everywhere)?
- Era: พ.ศ. (BE) vs ค.ศ. (CE)?  Numerals: Arabic vs Thai (๐–๙)?
- Font: TH Sarabun New (default) vs Noto Serif Thai vs Sarabun (Google)?
- Bundle fonts in `fonts/` (portable) vs assume system install?
- Logo / letterhead image available? Bibliography needed (which style)?

---

## 9. Interview → decision rules (for the eventual skill)

**Interview — ask only what changes the output, default the rest and state the defaults,
then echo the resolved spec before generating:**

1. Document type? [internship report | thesis | journal/conference | official letter |
   book/handout | slides] → picks the profile.
2. Audience/formality? [course submission | grad school | journal venue | government].
3. If thesis/journal: which university/venue template? (match its margins/cover, don't invent).
4. Language: Thai-only or bilingual (Thai + English labels)?
5. Era & numerals: พ.ศ./ค.ศ. and Arabic/Thai digits?
6. Font & base size? (default: TH Sarabun New 16pt; 13pt for dense reports.)
7. Paragraph style: indented (traditional) | spaced (modern) | hybrid?
8. Binding? (yes → widen left margin to 1.5in.)
9. Page-number position: top-right | top-centre | bottom-centre?
10. Assets: logo/letterhead image? bibliography needed (which style)?
11. After compiling, keep the build artifacts (`.aux`/`.log`/`.toc`/...) or clean up?
    → **default: clean up** (most users only want the PDF); keep them only if the user
    plans to debug compile warnings or run `latexmk`/incremental builds (see §13).

**Decision rules (answer → LaTeX):**

| Answer | Effect |
|---|---|
| `type = thesis` | class `report`, `\setstretch{1.5}`, left margin 1.5in, Thai+Eng abstract, lists of figs/tables, references |
| `type = journal` | class `article`, `twocolumn`, `\setstretch{1.05}`, abstract+keywords; use venue `.cls` if given |
| `type = letter/government` | 16pt fixed, letterhead block, สารบรรณ layout |
| `bilingual = yes` | labels as `ไทย (English)`; rename caption names; keep Eng tokens spaced (§3) |
| `era = BE` | year = CE + 543 · `era = CE` → as-is |
| `paragraph = indented` | `parskip` = 0, `\parindent` = 1.5cm |
| `paragraph = spaced` | `parskip` default, `\parindent` = 0 |
| `paragraph = hybrid` | the §4.2 combo |
| `binding = yes` | `geometry` `left=3.8cm` |
| **ALWAYS (every profile)** | xelatex; `fontspec` + `\setmainfont`; `\XeTeXlinebreaklocale "th"`; `\XeTeXlinebreakskip 0pt plus 0.1pt minus 0.1pt`; `setspace`; renamed Thai caption/chapter names; `\emergencystretch 2em` |

The **ALWAYS** row is the non-negotiable Thai engine — it must appear in every document.

---

## 10. Troubleshooting (symptom → cause → fix)

- **Thai runs off the right margin / no line wraps** → missing/ineffective
  `\XeTeXlinebreaklocale`, or compiled with pdflatex → compile with xelatex; ensure the
  locale line is present.
- **Tofu boxes / blank glyphs instead of Thai** → font not found or not a Unicode engine →
  check `Path=fonts/` and that the TTFs exist; compile with xelatex.
- **Upper marks of one line touch lower vowels of the next** → leading too tight → raise
  `\setstretch` (1.3 → 1.5).
- **Visible gaps between Thai words** → `\XeTeXlinebreakskip` too large → use
  `0pt plus 0.1pt minus 0.1pt`.
- **`Overfull \hbox` on lines with URLs/emails** → long unbreakable Latin run → raise
  `\emergencystretch` / `\tolerance`, or add `\allowbreak` / `\seqsplit` points.
- **Headings/captions say "Chapter/Figure/Table" in English** → name macros not renamed →
  `\renewcommand` them (§6).
- **Year off by 543** → BE/CE confusion → BE = CE + 543 (2026 → 2569).
- **Curly quotes / dashes wrong** → ensure `Mapping=tex-text` on the main font.
- **TOC missing a starred chapter** → add `\addcontentsline{toc}{chapter}{...}` after the
  `\chapter*`.

---

## 11. Pre-flight checklist (run before declaring a Thai doc "done")

- [ ] `%!TEX TS-program = xelatex` present; compiled with xelatex **twice**.
- [ ] `fonts/` contains the four TTFs; `\setmainfont` `Path` matches.
- [ ] `\XeTeXlinebreaklocale "th"` present and skip glue set.
- [ ] `\setstretch >= 1.3`; no mark collisions on a dense page (e.g. ที่ ตึ๊ ปั๊).
- [ ] No spaces inside Thai words; one space around English tokens.
- [ ] Years in the correct era; numerals in the chosen system.
- [ ] All caption/chapter/contents names are Thai.
- [ ] No `Overfull \hbox` warnings on body pages.
- [ ] Front matter roman, body arabic (for report/thesis).
- [ ] Every `\chapter*` that belongs in the TOC has `\addcontentsline`.
- [ ] Figures use `[H]`; missing images use a placeholder box so it still compiles.
- [ ] **No orphan pages** — skim the rendered PDF for any page (or chapter ending) that
  holds only 1–2 lines; if found, fix per §4.3 (don't leave it).
- [ ] **Every figure sits on the same page as its referring paragraph and its caption** —
  spot-check each `รูปที่ x.x`; relocate the float in the source if it has drifted (§7.6).
- [ ] Build artifacts (`.aux`/`.log`/...) handled per the user's choice from §9 Q11 —
  cleaned up by default, kept only if asked (§13).

---

## 12. Minimal copy-paste preamble (the engine, distilled)

The smallest preamble that typesets Thai correctly. Start here for a new document, then add
profile overrides from §8.

```latex
%!TEX TS-program = xelatex
\documentclass[a4paper,12pt]{report}
\usepackage[fontsize=16pt]{fontsize}          % 16pt = Thai standard

% --- Thai engine: font + Unicode + word-break ---
\usepackage{fontspec}
\setmainfont{TH-Sarabun-New}[
    Path=fonts/, Extension=.ttf,
    UprightFont=*-Regular, BoldFont=*-Bold,
    ItalicFont=*-Italic, BoldItalicFont=*-BoldItalic,
    Mapping=tex-text]
\XeTeXlinebreaklocale "th"
\XeTeXlinebreakskip = 0pt plus 0.1pt minus 0.1pt

% --- Thai names (LaTeX defaults are English) ---
\renewcommand{\figurename}{รูปที่}
\renewcommand{\tablename}{ตารางที่}
\renewcommand{\contentsname}{สารบัญ}

% --- spacing & geometry ---
\usepackage{setspace}\setstretch{1.3}
\usepackage[a4paper,margin=2.54cm]{geometry}
\setlength{\parindent}{1.5cm}                 % traditional Thai indent
\setlength{\emergencystretch}{2em}\tolerance=2000
\widowpenalty=10000\clubpenalty=10000         % no 1-2 line orphans at page breaks (§4.3)
\raggedbottom                                 % let pages end at natural height

\begin{document}
นี่คือเอกสารภาษาไทยที่จัดหน้าอย่างถูกต้อง โดยข้อความภาษาไทยจะตัดบรรทัดตาม
ขอบเขตของคำโดยอัตโนมัติ และเว้นวรรคเฉพาะที่จุดจบประโยคหรือก่อนคำภาษาอังกฤษ
อย่างคำว่า LaTeX และ Thai ได้อย่างเหมาะสม
\end{document}
```

---

### Asset checklist for anyone installing this

- `fonts/` with the four TH Sarabun New TTFs (`-Regular`, `-Bold`, `-Italic`, `-BoldItalic`)
  — bundle them for portability, or have the user point `Path=` at an installed copy.
- A XeLaTeX toolchain (TeX Live / MiKTeX) with `fontspec`, `fontsize`, `setspace`,
  `geometry`, `titlesec`, `fancyhdr`, `tocloft`, `float`, `array`, `booktabs`, `longtable`,
  `tabularx` available.
- Optional: `images/logo.png` (title page / letterhead).

---

## 13. After rendering: build artifacts & cleanup

Every `xelatex` run leaves files behind that most users never need to see. Know what they
are so you can explain them in one sentence rather than alarm the user with a folder full
of unfamiliar extensions:

| File | What it is | Safe to delete after a successful PDF? |
|---|---|---|
| `.aux` | Cross-reference data (labels, citations, TOC entries) — read back on the *next* compile | Yes — regenerated every run |
| `.log` | The full compile transcript (warnings, overfull boxes, font loads) | Yes, unless you're about to debug a warning |
| `.toc` / `.lof` / `.lot` | Table of contents / list of figures / list of tables source data | Yes — regenerated every run |
| `.out` | PDF bookmark/hyperref data | Yes — regenerated |
| `.synctex.gz` | Editor↔PDF jump-to-source sync (TeXstudio/VS Code) | Keep only if the user edits in an IDE that uses SyncTeX |
| `.fls` / `.fdb_latexmk` | `latexmk` dependency cache | Keep only if doing repeated `latexmk` builds (speeds up incremental compiles) |

**Default behavior: remove these after a successful render, keep only the `.tex` source
and the `.pdf` output.** Reasoning: a normal user (writing a report, not debugging LaTeX)
has no use for them, and they regenerate automatically on the next compile — deleting them
loses nothing. **Exceptions — ask first, don't assume:**
- The user is mid-troubleshooting a warning/error → keep `.log` until it's resolved.
- The user compiles repeatedly during editing (an IDE workflow) → keep `.synctex.gz` /
  `.fls` so tooling stays fast; deleting them just forces a slower rebuild next time.
- The user explicitly says "leave the build files" → keep everything, no judgment needed.

**How to clean up** (after confirming the PDF compiled — never delete before verifying
the render succeeded, since `.log` is the only record of *why* a failed compile failed):
```powershell
# Windows / PowerShell — keep .tex and .pdf, remove the rest
Remove-Item *.aux,*.log,*.toc,*.lof,*.lot,*.out,*.synctex.gz -ErrorAction SilentlyContinue
```
```bash
# macOS / Linux
rm -f *.aux *.log *.toc *.lof *.lot *.out *.synctex.gz
```
If unsure whether the user wants this, **ask once** ("I'll remove the `.aux`/`.log`/...
build files now that the PDF compiled cleanly — keep them instead?") rather than silently
deleting or silently leaving clutter — both are easy to get wrong on a first guess.
