---
description: Complete workflow for writing a new chapter from outline to published draft
---

# New Chapter Workflow

Run this sequence inside `/forge` — each step chains to the next automatically.

## Steps

1. **Plan the chapter** — `/forge` → "Chapter plan" — incremental waves in chat
   (anchor → beat chain → chapter dimensions), each wave offering options with a
   marked recommendation; the locked plan lands in `work/chapters/ch-NNN/plan.md`
   with its `**world-threads:**` declaration. (Skip only if you already know
   exactly what happens — the arc/phase plan + chapter-pipeline.md then serve as
   the outline.)

2. **Write the chapter** — `/forge` → "Chapter" — the declared pre-chapter load
   runs automatically (`PRE-LOAD:` file list + `SHAPE:` line), then the asset &
   mechanic lock, then the draft follows the locked plan. If a beat is a death,
   flashback, timeskip, or opening-hook chapter, the matching §Special Scene
   Module applies.

3. **Post-chapter sync** — automatic and mandatory: timeline + calendar date-row,
   state-board, relationship-map (+ relationships/ files), progression-log,
   org-board, maps, character-arcs, glossary, pov-map, emotional-map,
   reveal-plan, foreshadowing, b-plots, ledger, callbacks, chapter-pipeline,
   pending-ledger, established-facts, action-beats, lookahead, direction-ledger,
   chapter-shapes, and the chapter summary. Missing tracking files get created,
   not skipped.

4. **Gate chain** — automatic, all must report PASS before the chapter is done:
   - `work/tools/chapter-check.sh` — the mechanical gate (hard gates + measured
     counts per the novel's `checks.conf`)
   - **Consistency check** — facts vs the refreshed bible
   - **Dialogue check** — voice fingerprints, subtext, agendas, unsaid, knowledge
   - **Emotion check** — depth, three-axis alignment, glimpse, POV register
   - **Nitpicker** — micro-pass over the draft
   - **Refiner** — conditional: runs when any earlier gate found-and-fixed flags,
     on phase-boundary chapters, every 4th chapter, or on request
   - **Story health** — the holistic pass after the checkers go green

5. **Format for publishing** — `/forge` → "Publish" — output to `exports/`.

## Notes

- Steps 3-4 are automatic — the draft arrives already synced and gated.
- A FLAG anywhere in step 4 blocks the chapter the same way a consistency FAIL
  does — fix and re-check; do not annotate-and-move-on.
- Flags route through `/forge` → "Chapter (edit)" — never patched ad-hoc.
- The session log is written automatically after each step.
