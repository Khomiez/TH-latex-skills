# 13. After rendering: build artifacts & cleanup

A `xelatex` run leaves behind `.aux/.log/.toc/.lof/.lot/.out/.synctex.gz` (and
`.fls/.fdb_latexmk` under `latexmk`) — cross-reference data, compile transcripts, and
editor-sync caches. **All of them regenerate automatically on the next compile**, so
deleting them after a successful render loses nothing.

**Default: remove them, keep only `.tex` and `.pdf`.** Exceptions — ask first, don't assume:
- Mid-troubleshooting a warning/error → keep `.log` (it's the only record of *why* a failed
  compile failed — never delete before confirming the render succeeded).
- Repeated compiles during editing (IDE/`latexmk` workflow) → keep `.synctex.gz`/`.fls` so
  tooling stays fast.
- User explicitly says "leave the build files" → keep everything.

```powershell
# Windows / PowerShell — keep .tex and .pdf, remove the rest
Remove-Item *.aux,*.log,*.toc,*.lof,*.lot,*.out,*.synctex.gz -ErrorAction SilentlyContinue
```
```bash
# macOS / Linux
rm -f *.aux *.log *.toc *.lof *.lot *.out *.synctex.gz
```

If unsure, **ask once** ("I'll remove the `.aux`/`.log`/... build files now that the PDF
compiled cleanly — keep them instead?") rather than silently deleting or leaving clutter.
