# Pipeline Audit — ch-001 redo, 3 runs (2026-11-11)

**Trigger:** author asked for an audit of the ch.1 redo after the v2.0
system changes — time taken, bottlenecks, improvement areas.

**Scope:** the whole day's redo effort — run-1 (v2 pipeline first
shipment), run-2 (ATG restyle rewrite, died at author-read), run-3
(archive-reset fresh run, shipped). Sources: run-logs, file mtimes,
git history, audit.md TALLY, writer-runlog, phase-notes.

## Headline

**One chapter, three runs, ~9h20 of pipeline time across ~12h wall.**
The run-3 redo itself: **19:09 → 22:14 ≈ 3h05** — the same order as
run-1's ~3h00. The system changes did not make the pipeline faster;
they changed *what the gates hunt* (pull, cohesion, engagement).

## Timeline

| Run | Span | Elapsed | Outcome |
|---|---|---|---|
| Run-1 | 10:20→13:20 | ~3h00 | plan (32min) → draft → gate (62min, 93 flags → 49F/9K/4FP + iter-2) → score 89±4/92±4 → AUTHOR-SCORE 90 → shipped → **author re-scored 60: "no engagement from the very start"** |
| Run-2 | 15:40→~18:51 | ~3h11 | drafter-only rewrite (ATG restyle + pull-cards) → mechanical 0 FAILs → **author-read est 70–75: "not cohesive / jumping / lines not making sense"** → comprehension pass → cohesion pass armed (C-1..C-12, 18:42) + 8 fixes → never gated; author ordered full reset |
| Run-3 | 19:09→22:14 | ~3h05 | fresh direction+plan+draft+gate+score → **95/100, shipped-pending AUTHOR-SCORE** |

## Run-3 phase table (per-chapter format)

| Phase | Span | Cost | What ran |
|---|---|---|---|
| Direction | 19:09→19:34 | ~25min | archive-reset + fresh brief + advisory (locks-as-assembled; 3 warnings → hard constraints) |
| Planning | →19:52 lock (commit 20:15) | ~50min | decision-table · plan-check (3 KEEP + spec-bloat advisory) · hostile R1 6.5/10 — 3 MAJOR + ~28 MINOR, all FIXED (~30 edits) · cold verify 30/31 + 1 fix |
| Drafting | 20:05→20:59 | ~54min | 5.3k draft in ~26min · opening 3-candidate cold-probe · **register surgery** (em-dash 173→8, the-way 32→6, like-a 18→6) · reader-probe at draft price (7 fix-groups) · receipts |
| Chapter-gate | 21:18→~22:13 | ~55–80min | mechanical → 3 hostile fans (consistency ~76r, prose-integrity ~106r, pipeline-integrity 53r ≈ **230 rows / ~120 unique**) → fix-pass → real sync · scorer concurrent at fix-clean |
| Score + closeout | 22:05→22:14 | ~10min | 95/100 ±4 · DECISION-EDGE → blind 4/4 UP (contaminated — see F8) · audit consolidated · ch-2 brief filed |
| **Total** | 19:09→22:14 | **~3h05** | ~30% gate+verification · ~29% drafting · ~27% planning · asks-fired: 0 |

## Bottlenecks, ranked by cost

### B1 — The engagement-blind gate (the day's real cost, ~6h)

Run-1 passed every armed gate and shipped at 89/92. The author scored
60 — no checker hunted "is it engaging from line one." That single
unhunted class cost two more full runs. The v2.0 corrective (Pull
Pass in chapter-planner, pull-cards/loop-ledger in drafter,
reader-probe at draft price, CONTINUE/hook-type in scorer) shipped in
run-3 — and its first evidence is good: the probe's top-continuations
are exactly the chapter's held loops. But the metric of record —
run-3's AUTHOR-SCORE — isn't filed yet. **The gap measurement is
incomplete until it lands.**

### B2 — Gate finding volume: ~230 rows, ~120 unique (run-3)

The ~80min gate is the largest single-phase cost. Composition:

- **~20+ stale/phantom cites** — artifact hygiene, not prose faults.
  Register surgery mutated lines that writer-runlog/register-diff/
  claims had already quoted. Nothing re-derives cites post-surgery.
- **Card conflicts ×14** — draft contradicted cards on physical
  detail (boards/light/orientation/niche/door-count/livery/wear/
  freckles). canon-pins exists to prevent exactly this; scene-level
  physical detail drifted anyway.
- **Corruptions ×4 + ",and"-splice family** — *introduced by the
  register surgery itself*. DUP_WORD_AUDIT wasn't armed — a cap-blind
  escape class.
- **Sync-stamp overclaims** — sync.md stamped members whose tracker
  writes hadn't happened; pipeline-integrity caught it, fix-pass had
  to write the real sync. Stamp-before-write ordering fault.

Same signature as the 11-09 audit's D3: **the gate's cost is
remediation cost, not verification overhead.** Findings arriving at
gate-price that should have been caught at draft-price or prevented
at spec-price.

### B3 — Register retrofit instead of native register

The draft was written ~170 em-dashes out-of-register, then
mechanically repaired. Surgery → splice corruptions (B2) +
invalidated receipts (B2) + over-cap transients. The corpus *was*
loaded at generation-time (loads-used) — the register still wasn't
held. Retrofit register is a defect-multiplier across every later
stage.

### B4 — Mutable artifact during the gate (repeat defect)

The draft was live-edited *while the consistency subagent read it*
(mtime 21:19:33) — introduced CON-02, pushed em-dash over cap,
invalidated the mechanical baseline. The 11-09 audit flagged this
exact defect for plans ("needs a hash-pin at gate-start"); it's now
proven on the draft side. Still unfixed.

### B5 — Planning-layer calibration debt (ATG ≠ PTO)

- Length: 5,754w final vs locked band 3,000–3,800 (+51%) — the pin
  was calibrated to the old register's economics. AUTHOR RULING owed.
- Dialogue share: ~8% vs spec CAP ≥15% — CAP inherited from corpus
  action-chapters; a wake-day chapter is narration-native. Ruling owed.
- Connector floor ~2.5/1k vs 3/1k advisory — ruling owed.
- Spec bloat: 39KB > 35KB (R1's demanded pins grew it) — KEEP'd, but
  the budget will recur.
- narration-names registry was in a format the gate can't parse —
  converted mid-plan. A bible-level format pin prevents recurrence.

All five are constants-that-no-longer-fit discovered at gate price.
The Deviations table caught them honestly; the constants themselves
need re-pinning.

### B6 — Cohesion as an author-detected class (run-2's ~1h)

The C-1..C-12 faults reached the *author* before any checker existed
("not cohesive / jumping"). The cohesion pass was armed in response
(18:42) and is now part of prose-integrity Pass D — immune response
worked, but each new checker class still costs one author-visible
failure to discover. There is no faster mechanism currently; note it
as a standing cost of checker acquisition.

### B7 — Scorer methodology (minor, real)

- **Blind contaminated:** `<!-- KEY -->` footer surfaced in the
  scorer's read output pre-verdict; corpus passages self-identify via
  ATG proper nouns (structural — can't strip identity without
  stripping prose). The 4/4 stands; the blindness doesn't.
- **Score filed pre-recheck:** `score-basis: ±0 lines` with recheck
  pending. The re-stamp rule exists but is a manual dependency —
  concurrent scoring (v2.0) makes pre-recheck filing the *default*,
  so make re-stamp automatic.
- **DECISION-EDGE fired at 95 vs bar 90** (within-5 rule) — a clean
  pass routed through edge machinery. Trigger arguably miscalibrated.
- **HALO-SUSPECT:** all 17 dims in {4,5} — justified, but the
  instrument's discrimination on engineered chapters is thin.

## What worked (the system's own receipts say so)

- **Pull machinery:** probe top-continuations = the held loops — the
  run-2 fault this run existed to fix, fixed.
- **Hostile plan-review:** 3 MAJOR + ~28 MINOR at plan-price (~30
  row-edits) — cheaper than the same faults at prose-price.
- **Reader-probe at draft price:** 7 fix-groups (unpriced stakes ×4,
  empty-ledger stretch, name-resolution, closed-chord ending) —
  caught pre-gate, pre-author.
- **Pipeline-integrity caught sync-stamp overclaims** — the artifact
  auditor paying rent.
- **Run-log + phase-notes:** this audit exists *because* the receipts
  do — timestamps at every transition, friction self-reported.
- **asks-fired: 0** — true unattended run-through to ship checkpoint.
- **The honesty note did its job:** 89/92-vs-60 is filed as measured
  data, not smoothed over.

## By design vs by defect

| Cost | Designed? | Fixable? |
|---|---|---|
| Hostile cold-context reads (~15–25min each) | yes | no — the guarantee's price |
| Plan-gate + chapter-gate fan-outs | yes | findings-volume is the lever, not speed |
| 230 gate findings | **no** | B2: cite re-derivation, card-pin drift, splice audits, sync ordering |
| Register surgery post-draft | **no** | B3: draft in-register |
| Mid-audit draft edits | **no** | B4: hash-pin at fan-out |
| PTO-calibrated constants under ATG register | **no** | B5: re-pin bands |
| Author catching faults no gate hunts | no | B1/B6: new checker classes — the pull layer is the current bet |

## Recommendations (ranked by cost-benefit)

1. **Arm DUP_WORD_AUDIT + splice-family for this register** — already
   recommended in audit.md TALLY; proven twice (surgery corruptions).
2. **Hash-pin the draft at gate fan-out** — no edits between fan-out
   and last-ledger; fixes land only inside fix-pass. (Extends the
   11-09 plan rule to the draft side.)
3. **Receipt cites re-derived post-surgery, pre-stamp** — any
   mechanical mutation pass must re-derive quoted lines in
   writer-runlog / register-diff / claims before the receipts file.
   Line-number cites are the fragile part; quote-cites survive.
4. **Sync writes before stamping** — make stamp-last the drafter
   contract's explicit ordering; pipeline-integrity keeps the audit.
5. **Draft in-register** — move register caps into the per-scene
   draft-check (violations at scene price, not chapter-surgery
   price). 173→8 em-dash retrofit is the measured failure.
6. **Re-pin ATG constants now** — length band, dialogue-share floor,
   connector floor: recalibrate from run-3 actuals (5.7k / ~8% /
   ~2.5/1k) instead of leaving 3 rulings pending every chapter.
7. **Scorer hygiene** — suppress KEY footer in read output; auto
   re-stamp score-basis after recheck edits; recalibrate the
   DECISION-EDGE within-5 trigger so 95-vs-90 isn't an edge.
8. **File run-3's AUTHOR-SCORE on read** — it's the only number that
   answers whether the pull layer closed the conformance-vs-
   engagement gap. Everything else is instrumentation.

## Not checked

- Token/cost per subagent round (file sizes measured; tokens unmetered)
- Whether run-3's AUTHOR-SCORE closes the gap (pending — B1's verdict)
- Whether ch-002 reproduces the same profile (one run's data)
- Whether the gate's ~120-unique finding rate trends down now that
  DUP_WORD_AUDIT + cohesion are armed (needs ch-002's gate)

## The honest bottom line

The pipeline did not get faster — it got *honest about a different
fault class*. Run-1's three hours produced a conforming chapter the
author scored 60. Run-3's three hours produced a chapter whose pull
machinery measured itself working (probe continuations = held loops)
before the author ever saw it. If the AUTHOR-SCORE lands near 90,
the day bought the engagement layer at roughly the same per-run cost.
The latency lever is unchanged since 11-09: fewer findings reaching
the gates, not faster gates — B2–B5 are where the next hour is hiding.
