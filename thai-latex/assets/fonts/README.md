# Fonts — TH Sarabun New (bundle these with every project)

The skill's engine references the font with `Path=fonts/`, so every document you generate
needs a `fonts/` directory **next to the `.tex` file** containing these four TrueType files:

```
fonts/
├── TH-Sarabun-New-Regular.ttf
├── TH-Sarabun-New-Bold.ttf
├── TH-Sarabun-New-Italic.ttf
└── TH-Sarabun-New-BoldItalic.ttf
```

Bundling the TTFs makes the project **portable** — it compiles on a machine that never
installed the font, and on Overleaf.

## Where to get them

TH Sarabun New is released by Thailand's DIP/SIPA as a **free national font**. Common sources:

- The official Thai government "13 national fonts" / ฟอนต์มาตรฐานราชการไทย package.
- The `fonts-thai-tlwg` / `fonts-tlwg-*` packages on Linux (often under a `sarabun` name).
- Many university LaTeX templates ship the four TTFs — reuse those.

> These TTFs are **not committed to this skill repo** (licensing/redistribution hygiene and
> repo size). Drop your copies here, or copy them into each project's `fonts/` folder.
> The exact filenames must match the `*-Regular/-Bold/-Italic/-BoldItalic` stems above so the
> `\setmainfont{TH-Sarabun-New}[...]` line resolves them.

If you prefer a font that ships a proper Thai OpenType script (so polyglossia works), the
knowledge base notes **Noto Serif Thai** and **Sarabun (Google Fonts)** as alternatives —
see `reference/profiles-and-interview.md` §8 cross-cutting knobs.
