# Troubleshooting & pre-flight checklist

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
  `\renewcommand` them ([`layout.md`](layout.md) §6).
- **Year off by 543** → BE/CE confusion → BE = CE + 543 (2026 → 2569).
- **Curly quotes / dashes wrong** → ensure `Mapping=tex-text` on the main font.
- **TOC missing a starred chapter** → add `\addcontentsline{toc}{chapter}{...}` after the
  `\chapter*`.
- **Page 1 looks top-heavy / body starts too far down** → the in-line title/author/abstract
  header (profile C) is using titlepage-style elastic `\vspace*{...fil}` springs sized for a
  standalone page → switch to fixed, compact spacing per [`components.md`](components.md) §7.1b.
- **A section heading lands alone near the bottom of a page, or a reader would have to flip
  mid-thought to continue** → stranded section start → reflow the surrounding content or let
  the heading fall to the next page per [`writing-and-rhythm.md`](writing-and-rhythm.md) §4.4
  — don't force it with `\newpage`/`\vspace`.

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
  holds only 1–2 lines; if found, fix per [`writing-and-rhythm.md`](writing-and-rhythm.md) §4.3.
- [ ] **No stranded section starts** — for every section/chapter heading, check it isn't
  landing alone near a page bottom, separated from its opening content; picture handing the
  printed page to a reader — would they have to flip mid-thought? If so, fix per
  [`writing-and-rhythm.md`](writing-and-rhythm.md) §4.4.
- [ ] **Page-1 header isn't top-heavy** (journal/conference papers, profile C) — the
  title/author/abstract block should leave the body a fair share of page 1, not shove it
  down with title-page-style elastic spacing; see [`components.md`](components.md) §7.1b.
- [ ] **Every figure sits on the same page as its referring paragraph and its caption** —
  spot-check each `รูปที่ x.x`; relocate the float in the source if it has drifted
  ([`components.md`](components.md) §7.6).
- [ ] Build artifacts (`.aux`/`.log`/...) handled per the user's choice from the interview
  ([`profiles-and-interview.md`](profiles-and-interview.md) §9 Q11) — cleaned up by default,
  kept only if asked ([`cleanup.md`](cleanup.md)).
