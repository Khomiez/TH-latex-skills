# The Thai engine — why it's mandatory, what each line does

> The engine block itself lives in [`SKILL.md`](../SKILL.md) (always-loaded) and
> [`assets/preamble-minimal.tex`](../assets/preamble-minimal.tex) (copy-paste starting
> point). This file explains *why* — read it when you need to justify a line, debug why one
> is missing, or decide whether a caveat (LuaLaTeX? polyglossia?) applies.

---

## 0. Prime directive

Thai typesetting rests on ONE non-negotiable foundation — **the Thai engine** (below).
Everything else is per-document preference. Always **compile with `xelatex`, run twice**
(so the TOC and cross-references resolve). If Thai text overflows the right margin or
shows blank boxes (tofu), the engine is missing or the wrong compiler was used.

---

## 1. Why Thai breaks plain LaTeX (three facts)

1. **No spaces between words.** Thai runs words together — `ผมไปโรงเรียน` is three words.
   LaTeX wraps lines only at spaces, so a Thai paragraph becomes one giant "word" that
   overflows the margin. → needs a dictionary that infers legal break points.
2. **Stacked vertical marks.** A Thai "line" has up to four stacked levels — lower vowel,
   base consonant, upper vowel, tone mark (e.g. `ตึ๊`). Latin-tuned leading lets marks of
   adjacent lines collide. → needs increased leading.
3. **Unicode + OpenType shaping.** Thai needs mark-to-base glyph positioning; the 8-bit
   pdfLaTeX pipeline can't do it. → needs a Unicode engine: XeLaTeX.

Every Thai-specific line in a good preamble answers one of these three facts.

---

## 2. Why each engine line exists

(Code: see [`SKILL.md`](../SKILL.md) "The non-negotiable engine" or
[`assets/preamble-minimal.tex`](../assets/preamble-minimal.tex).)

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

## Asset checklist for anyone installing this

- `fonts/` with the four TH Sarabun New TTFs (`-Regular`, `-Bold`, `-Italic`, `-BoldItalic`)
  — bundle them for portability, or have the user point `Path=` at an installed copy. See
  [`assets/fonts/README.md`](../assets/fonts/README.md).
- A XeLaTeX toolchain (TeX Live / MiKTeX) with `fontspec`, `fontsize`, `setspace`,
  `geometry`, `titlesec`, `fancyhdr`, `tocloft`, `float`, `array`, `booktabs`, `longtable`,
  `tabularx` available.
- Optional: `images/logo.png` (title page / letterhead).
