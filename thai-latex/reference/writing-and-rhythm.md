# Writing Thai text & vertical rhythm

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

**4.4 Section starts — think like the printed page.** Before emitting `\section`/`\chapter`,
judge how it will land, not just whether it compiles:
- Estimate how much space is left on the current page versus how much the section's
  *opening* needs (heading + first paragraph, or heading + first figure). A heading stranded
  alone on the last 2–3 lines of a page — orphaned from the content it introduces — is as
  much a defect as a 1-line trailing paragraph (§4.3); `\clubpenalty=10000` discourages it,
  but verify in the render rather than trusting the penalty alone.
- The test: **if this were printed and handed to someone, would they have to flip the page
  mid-sentence or mid-thought just to keep reading?** If yes, fix the *content flow* — tighten
  or extend a paragraph in the section above so the break lands at a natural sentence/clause
  boundary, or let the heading fall cleanly to the top of the next page — never paper over it
  with raw `\vspace` or a blanket `\newpage` before every heading (that wastes space and reads
  as mechanical in print; reserve forced breaks for genuinely awkward landings).
- Re-render and re-check after each fix — like widows/orphans, moving one section's break
  point can cascade into the next.
