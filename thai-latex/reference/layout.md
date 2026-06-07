# Page geometry, headings, headers & TOC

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
