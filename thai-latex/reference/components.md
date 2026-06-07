# Reusable component recipes

## 7.1 Bilingual title page
`\begin{titlepage}` + `\thispagestyle{empty}` + `\centering`. Logo via
`\includegraphics[width=3cm]{images/logo.png}`. A **double-ruled title box** is an `\fbox`
inside an `\fbox` with different `\fboxsep` (the inner, larger `\fboxsep` gives the padded
look). Stack a Thai title line (`\Large\bfseries`) over an English line. Use an elastic
vertical spring `\vspace*{0pt plus 3fil}` between blocks so the page balances regardless of
content height.

## 7.1b In-line paper header (journal/conference, profile C — not a separate page)
A journal/conference paper's title/author/affiliation/abstract block sits **at the top of
page 1, directly above the body text** — it is not a standalone `titlepage`. Treat it as
part of the first page's vertical budget, not a page of its own:
- **Don't reuse titlepage techniques here.** The elastic `\vspace*{0pt plus 3fil}` springs
  and `\Large`/`\LARGE` stacking from §7.1 are sized for a page that holds *only* the title
  block; on an in-line header they balloon and shove the abstract — and then the body —
  needlessly far down, leaving page 1 looking top-heavy and sparse.
- Keep the block **compact and fixed-height**: modest, deliberate sizes (e.g. title
  `\large\bfseries`, authors/affiliations in body size or smaller), small fixed `\vspace`
  between title → authors → abstract, and a `\par\vspace{1em}` (not a spring) before the
  body starts.
- **Two-column venues:** use `\twocolumn[...]` to typeset the title/author/abstract block
  spanning both columns, then let the body flow two-up immediately below it — this is the
  standard ECTI/NCIT pattern and keeps the header from eating a disproportionate share of
  page 1.
- After rendering, **check how much of page 1 the header consumes** before declaring done —
  if the body's first section barely starts before the page ends, the header is too tall;
  tighten its spacing rather than letting the body's first section get stranded (§4.4).

## 7.2 Aligned fill-in info lines (verbatim — reuse as-is)
Right-aligns a Thai+English label and leaves a left-aligned value slot, all centred:
```latex
\newcommand{\infoline}[2]{%
  \par\noindent\makebox[\textwidth][c]{%
    \makebox[0.40\textwidth][r]{#1}\hspace{0.4em}%
    \hbox to 0.42\textwidth{#2\hfil}}\vspace{10pt}}
% usage: \infoline{ชื่อ (Name)}{___________________}
```

## 7.3 Keep-together signature block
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

## 7.4 Parametrised repeating-section macro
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

## 7.5 Tables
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

## 7.6 Figures & image placeholders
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

## 7.7 Appendix
```latex
\appendix
\renewcommand{\chaptername}{ภาคผนวก}     % "ภาคผนวก A"
```
After `\appendix`, chapters default to A, B, C. For Thai letters (ก, ข, ค) redefine
`\thechapter` to a Thai-alphabet counter.
