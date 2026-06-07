# Document-type profiles & the interview

## 8. Document-type profiles (the preference matrix)

Each profile = **the shared Thai engine ([`engine.md`](engine.md),
[`writing-and-rhythm.md`](writing-and-rhythm.md)) + these overrides.** The engine never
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

## 9. Interview → decision rules

**Interview — two tiers. Tier A (typographic settings) is MANDATORY: always ask these
explicitly, even if a default would do — never silently pick a font, size, or style for the
user. Tier B is "ask only what changes the output, default the rest and state the defaults".
Echo the resolved spec before generating either way:**

**Tier A — always ask explicitly (do not default-and-skip):**
6. Font & base size? State the default (TH Sarabun New, 16pt; 13pt for dense reports) but
   make the user confirm or override it — don't assume.
7. Paragraph style: indented (traditional) | spaced (modern) | hybrid? Ask; don't pick one.

**Tier B — ask only what changes the output, default the rest and state the defaults:**
1. Document type? [internship report | thesis | journal/conference | official letter |
   book/handout | slides] → picks the profile.
2. Audience/formality? [course submission | grad school | journal venue | government].
3. If thesis/journal: which university/venue template? (match its margins/cover, don't invent).
4. Language: Thai-only or bilingual (Thai + English labels)?
5. Era & numerals: พ.ศ./ค.ศ. and Arabic/Thai digits?
8. Binding? (yes → widen left margin to 1.5in.)
9. Page-number position: top-right | top-centre | bottom-centre?
10. Assets: logo/letterhead image? bibliography needed (which style)?
11. After compiling, keep the build artifacts (`.aux`/`.log`/`.toc`/...) or clean up?
    → **default: clean up** (most users only want the PDF); keep them only if the user
    plans to debug compile warnings or run `latexmk`/incremental builds (see
    [`cleanup.md`](cleanup.md)).

**Decision rules (answer → LaTeX):**

| Answer | Effect |
|---|---|
| `type = thesis` | class `report`, `\setstretch{1.5}`, left margin 1.5in, Thai+Eng abstract, lists of figs/tables, references |
| `type = journal` | class `article`, `twocolumn`, `\setstretch{1.05}`, abstract+keywords; use venue `.cls` if given |
| `type = letter/government` | 16pt fixed, letterhead block, สารบรรณ layout |
| `bilingual = yes` | labels as `ไทย (English)`; rename caption names; keep Eng tokens spaced |
| `era = BE` | year = CE + 543 · `era = CE` → as-is |
| `paragraph = indented` | `parskip` = 0, `\parindent` = 1.5cm |
| `paragraph = spaced` | `parskip` default, `\parindent` = 0 |
| `paragraph = hybrid` | the [`writing-and-rhythm.md`](writing-and-rhythm.md) §4.2 combo |
| `binding = yes` | `geometry` `left=3.8cm` |
| **ALWAYS (every profile)** | xelatex; `fontspec` + `\setmainfont`; `\XeTeXlinebreaklocale "th"`; `\XeTeXlinebreakskip 0pt plus 0.1pt minus 0.1pt`; `setspace`; renamed Thai caption/chapter names; `\emergencystretch 2em` |

The **ALWAYS** row is the non-negotiable Thai engine — it must appear in every document.
