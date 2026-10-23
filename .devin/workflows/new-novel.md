---
description: Complete setup workflow for starting a new webnovel from scratch
---

# New Novel Workflow

Run this sequence inside `/forge` — each step chains to the next automatically.

## Steps

1. **Initialize the story bible** — `/forge` → "New novel" — directory structure,
   meta.md, and the mechanical gate (`work/tools/chapter-check.sh` +
   `checks.conf` + `story-bible/checker-config.md` — conventions start at
   defaults and tighten as you lock rules).

2. **Build the style profile** — `/forge` → "Style profile" — define your writing
   style (Mode B for new authors). Update `checks.conf` + `checker-config.md`
   with whatever the profile pins (dialogue marks, interiority marks, tense,
   register, vocabulary ceiling).

3. **Build the world** — `/forge` → "World Element" — create the world concept, history, factions, economics.

4. **Create key locations** — `/forge` → "Location" — create 2-3 starting locations.

5. **Define the power system** — `/forge` → "Power System" — magic/progression mechanics (if applicable).

6. **Create the protagonist** — `/forge` → "Character plan" first to lock the baseline
   (face, body, skills, habits — the snapshot growth is measured against), then
   "Character" fills the full card around it.

7. **Create the antagonist** — same pattern: "Character plan" for the baseline, then
   "Antagonist" for motivation, methods, reasonable point.

8. **Define the theme** — `/forge` → "Theme" — central question and thematic threads.

9. **Plan the first arc** — `/forge` → "Arc" — then "Phases" to lock sequential
   phases; write `lookahead.md` rows for the first two phases (entities, canon
   locks, decisions — never discovered at drafting time).

10. **Write the first chapter** — `/forge` → "Chapter plan" → "Chapter" — the
    draft runs the full gate chain (chapter-check.sh + consistency +
    prose-integrity + pipeline-integrity) before delivery.

## Notes

- Steps 3-8 can be done in any order, but world before characters is recommended.
- The style profile can be refined later — start with reasonable defaults.
- The first arc plan doesn't need to be perfect — it's a roadmap, not a contract.
