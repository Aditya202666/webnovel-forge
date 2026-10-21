# Skill Scorecard — v1 (2026-11-09)

The benchmark the forge never had. Mined from the live novel
(everyone-cultivates): 7 shipped chapters' `loads-used`, `audit/` ledgers,
18 live session-logs (+ ~54 archived), and template configs.

**Read it as evidence, not verdicts** — columns marked `~` are estimates;
re-mine after each phase close.

## Verifiers — FIXED-dispositions per 7 shipped chapters

The only hard number in the system: which hunts actually produced fixes.

| checker | FIXED | per-chapter | note |
|---------|-------|-------------|------|
| consistency-check | 35 | 5.0 | heaviest earner — canon re-derivation |
| nitpicker | 30 | 4.3 | close-prose hunts pay |
| refiner | 22 | ~7/run | trigger-only, second-highest per-run value |
| pipeline-integrity | 19 | 2.7 | earns its run — do NOT sample it down |
| emotion-check | 13 | 1.9 | smallest pair with dialogue |
| dialogue-check | 10 | 1.4 | smallest pair — overlaps nitpick's read |
| story-health | 5 | phase-boundary | holistic tail — belongs at phase close |
| mechanical advisories | 0 | — | 12 dispositions ch-007, all KEEP/FP → demoted 2026-11-09 |

## Producers — artifact consumption (from loads-used across 7 chapters)

Which produced files actually get *opened* downstream. A tracker written
but never loaded is ceremony; a loaded one earns.

- **Always loaded (7+/8 runs):** state-board, calendar, director-brief,
  lookahead, pending-ledger, established-facts, direction-ledger,
  mechanics-ledger, ledger, checker-config, reveal-plan, progression-log,
  chapter-shapes, habits-and-tells, narration-names, prose-window,
  relationship-map, emotional-map.
- **Loaded on demand:** character/location/creature/org/powers cards
  (surface by chapter content — correct behavior).
- **No never-loaded trackers found** — the write-only-tracker fear was
  not confirmed by data. Sync-set earns.

## Invocations (~18 live session-logs)

| skill | logs mentioning | verdict |
|-------|-----------------|---------|
| lookahead | 9 | runs every chapter — highest-frequency skill |
| refiner | 8 | high fix-rate at high frequency — earns |
| chapter-planner / writer | 8/6 | core pipeline |
| calendar | 5 | cheap, always loaded |
| story-director | 4 | brief consumed by planner Wave 0 |
| story-scorer | 3 | per-chapter + phase |
| story-health | 1 | matches phase-boundary usage |

## Surgery ranking (evidence-ordered) — status 2026-11-09

1. ~~nitpicker + dialogue-check + emotion-check → prose-integrity~~ —
   **done.** One close-reader, three ordered passes, three ledgers
   (fan-out 5→3 contexts; the standalone skills remain the hunt specs
   and stay standalone-callable).
2. ~~forge/SKILL.md god-file~~ — **done.** 2,091 → 1,286 lines: ~800
   lines of SUPERSEDED bodies deleted (§4–§12 were all dead), §3
   Character Forge extracted to `character-forge/SKILL.md` (289 lines),
   router repointed, `onboarding`/`character-planner` refs updated.
3. ~~story-health → phase-boundary only~~ — **done.** Boundary-gated:
   phase-close / halfway-drift / author-ask triggers only.
4. ~~session-logger fold~~ — **verdict reversed on inspection:** it's a
   141-line format spec, not a procedure. Folding it into forge would
   fatten the router by exactly its length. Keep.
5. ~~arc-completion stub~~ — **done** (deleted; router already bypassed).
6. ~~advisory audit family~~ — **done** (demoted to 0 in all templates;
   0 real FIXEDs in evidence).
7. **pipeline-integrity** — evidence says KEEP every-chapter (19 FIXEDs).
   Its mechanical checklist keeps migrating into gates instead.

## Re-mine command (repeat each phase close)

```bash
# per-checker FIXED counts:
for c in consistency dialogue emotion nitpick pipeline refiner health; do
  echo "$(cat work/chapters/ch-*/audit/$c.md 2>/dev/null | grep -cE FIXED) $c"
done | sort -rn
# consumption:
cat work/chapters/ch-*/loads-used | grep -oE 'story-bible/[a-z0-9_/-]+' | sort | uniq -c | sort -rn
```
