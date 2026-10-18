# Optimization Data

Engine-level data for the forge-optimizer. Skill changes are global across all novels,
so the analysis lives here — not inside any single novel.

```
optimization/
  optimization-log.md   — changes applied/proposed/rejected + verification status
  gap-log.md            — missing dimensions, weak options, missing genre templates
  patterns.md           — selection patterns, chain patterns, reader-experience-by-genre
```

Session logs stay per-novel (`novels/<slug>/story-bible/session-logs/`). The optimizer
reads session logs from all novels and writes its analysis here.

Created on first optimizer run — files are initialized as needed.
