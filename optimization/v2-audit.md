# v2.0 Phase 1 — Hostile Foundation Audit

**Date:** 2026-11-11 · **Scope:** every skill, tool, `_shared` file, and the
novel-side machinery layer of the live novel
(`everyone-cultivates-blind-i-have-a-system`, ch-001–010 shipped, ch-011
mid-plan). **Method:** re-derived numbers from the live novel + the engine
repo, cross-checked against the 2026-11-09/10 optimization corpus
(pipeline-latency, skill-scorecard, five family audits, writer-redesign,
AUDIT.md). Prior docs are cited as evidence, re-measured where cheap — never
trusted as verdicts.

**Honest limits:** mtime-derived wall-times are noisy beyond ~3 days
(chapter-cost.sh marks them); one novel, one author, ten chapters; token
costs unmetered (file-sizes stand in); the scorer's numbers are
self-referential by its own admission.

---

## 0. The measured baseline

### Wall-time (what we can actually prove)

| Source | Total | Planning | Drafting | Gate | Note |
|---|---|---|---|---|---|
| ch-009 latency audit (hand-rebuilt, mtimes) | ~2h15–2h30 | ~54m (3 cold rounds) | ~24m | ~30m+ | 60% verification / 10% drafting |
| ch-010 chapter-cost (mtimes) | ~4h40 span | 151m | 200m (draft+rereads) | 104m | recheck hit cap-3 → NOT-CLEAN → author escalation |
| ch-001..007 | mtime noise (retro-edits) | — | — | — | unusable |

Direction, sync, scorer/director closeout add the remaining serial time.
Author-pick latency sits *inside* the planning/gate spans unmeasured
(ch-009 showed a ~23min wave-pick gap).

### Artifact overhead

- ch-010 shipped: ~19 top-level artifacts + 13 audit ledgers ≈ **564KB meta
  vs 23KB prose (~24×)**. Across ch-001–010: ~4.4MB meta vs ~250KB prose.
- **Post-collapse trajectory (already landing):** ch-011's planning set is
  5 files (~94KB). The merged spec (plan+render+engines → chapter-spec),
  writer-runlog merge, and audit.md consolidation cut the artifact count
  ~34 → ~13 shipped files.
- **New outlier:** ch-011 `chapter-spec.md` = **56KB — 2.4× the chapter it
  specifies.** The writer's "highest-attention context" is bigger than the
  book.

### Findings (the load-bearing numbers)

- ~679 FIXED-disposition marks across 10 gated chapters (TALLY counts:
  45/6/91/113/89/136/50/6/86/57). Trend: ~136 → ~57 as mechanical
  pre-passes front-loaded classes.
- Per-checker ledger FIXEDs (all 10): **consistency 76 · nitpick 62 ·
  refiner 44 · pipeline-integrity 39 · emotion 28 · dialogue 22 ·
  story-health 10**.
- Fire census: refiner 8/10 chapters · story-health 5/10 · bible-audit
  1 (phase-01 close) · recheck rounds 1–4 per chapter.
- False-positive rate ~6% (prior corpus, consistent with TALLY KEEP/FP
  ratios).

### The engagement-signal ledger (the uncomfortable part)

| Signal | Status | Evidence |
|---|---|---|
| `AUTHOR-SCORE:` "the metric of record" | **never filled** | absent ch-001–007; unfilled placeholder ch-008/009/010 (checker-family F6's live catch, still true) |
| `reader-signal.md` | **empty schema** | created 2026-10-16, zero rows; `work/feedback/` has never contained a file |
| scorer /100 | self-referential | converges 82→96; its own skill files an honesty note ("a regression tripwire, not proof of quality") |
| `blind-pairs.md` | works but narrow | the only external anchor — measures register-fidelity vs corpus, not engagement; missing on all 8 pre-ch-009 chapters, unfaulted until F8 |
| `prose-window.md` | **works** | 11 verdict rows, line-cited felt-evidence; the best honest signal the system produces |
| plan-side pull machinery | works by construction | PITQ/pull-map/PACE/P+/hook-rotation designed into every spec — unverified by any external judge |

**Zero chapters have a non-self-generated quality measurement.**

### Context: the easy kills already landed

Two optimization sweeps (2026-11-09, 2026-11-10) already: merged
nitpick+dialogue+emotion → prose-integrity; split three god-files
(director 1235→784, writer 1220→738, planner 1038→789); killed the
renderer as a pipeline part; collapsed audit/ → audit.md; merged 22
tracker files → 5 ledgers; added pins-first loading; added
draft-check/plan-check mechanical pre-passes; demoted mechanical
advisories (0 FIXEDs); boundary-gated story-health and refiner's
always-on trigger. **Consequence: this audit finds few item-level kills —
the remaining cost is architectural, and that is the finding.**

---

## 1. Per-item audit — the per-chapter hot path (deep)

Format per item: **prevents** (the fault-class it exists to kill) ·
**last fired** (evidence) · **dies →** (what breaks) · **cost** ·
**E/C** (ENGAGEMENT-producing vs CONFORMANCE-only) · **verdict**.

### 1.1 `forge/SKILL.md` (771 lines — the router)

- **prevents:** unrouted/orphaned work; convention drift (it carries the
  system's core principles, novel-root rule, bible structure canon).
- **last fired:** every session (the entry point).
- **dies →** no canonical router; skills exist but nothing owns "what do
  you want to do → which skill".
- **cost:** 771 lines of concept-load at every invocation; routing table +
  conversation rules are the working surface.
- **E/C:** NEITHER (process). Its doctrine rows (options-in-waves,
  recommendations-marked) are engagement-adjacent process law.
- **Verdict: KEEP.** Recently dieted (2091→771, §4–12 dead bodies
  deleted). Residual: it still duplicates canon facts AGENTS.md owns
  (bible tree, tracker lifecycle) — a drift-seam worth one dedupe pass in
  Phase 3, not a redesign.

### 1.2 `story-director` (784 lines — the showrunner)

- **prevents:** directionless chapters — the planner waves on sand
  without a filed brief; also owns prose-window (the felt-evidence
  layer), cast clock, growth prescription, artifact/skill audits,
  creation directives.
- **last fired:** ch-010's gate → brief for ch-011 (director-brief.md,
  BRIEF_GATE-armed).
- **dies →** chapter-planner cannot start (brief is mandatory, never
  waivable); prose-window goes stale → planner Wave 0 blocks.
- **cost:** 784 lines + the heaviest declared load in the system
  (~25-file load incl. 9 story-craft files + all span cards at arc/phase
  tiers) + 1 cold subagent per run (prose-window) + per-chapter brief.
- **E/C:** ENGAGEMENT-bearing (direction Rx, tempo, growth lanes — this
  is the novel's editorial judgment) + a real conformance tail (H10
  provenance audits, gates on its own artifacts).
- **Verdict: KEEP.** The only layer that prescribes *what would be
  good*, not just *what would be legal*. Flag: its load-set is the
  single largest in the system — pins don't reach it yet (it's a SKIM
  stack, not a pin consumer). Phase-2 load-budget target.

### 1.3 `chapter-planner` (800 lines — engagement design)

- **prevents:** planless drifting — the 2026-10-05 plan-gate exists
  because unverified plans shipped canon faults at prose price (ch-009
  R1's CRITICAL canon-mechanics fault is the live proof it pays).
- **last fired:** ch-011 plan-gate (plan-review-R1 + verify-R1 on disk).
- **dies →** no pinned constants, no engine manifest, no pull-map —
  the waiver path exists and its cost is documented (`PLAN: none`).
- **cost:** the **single biggest wall-time block** — ~54m (ch-009) to
  ~151m (ch-010); 800 lines + ~15-file planning load + ~9–11 author
  wave/bundle picks + plan-gate's 1–3 cold subagent rounds.
- **E/C:** **ENGAGEMENT-bearing — the primary engagement layer in the
  system.** PITQ per beat, pull-map, PACE/[P+]/[T] classes, payoff
  density, withhold map, hook rotation, sag-zone + payment-curve hunts,
  engine QUESTION fields. It also carries the conformance machinery
  (plan-check pre-pass, hostile review, verify loop).
- **Verdict: KEEP.** The skill earns its cost as design; the *plan-gate's
  per-round cost* (~15–20m/cold round × up to 3) is the Phase-2 target —
  evidence says the loop converges in 1 round when first-pass quality is
  high (ch-011: exactly 1 review + 1 verify on disk so far vs ch-010's
  R1+2 verifies).

### 1.4 `chapter-writer` (735 lines — the product)

- **prevents:** canon drift at draft time (Step 0 loads, Step 0.5 locks,
  Step 0.9 engines) + the proven failure mode of writing-then-checking
  (rereads moved residual hunts to the gate where fresh eyes win).
- **last fired:** ch-010 draft + 4 receipted rereads; ch-011 pending.
- **dies →** no pipeline.
- **cost:** ~24–200m drafting+rereads; declared loads peaked at **116
  LOADED rows (ch-007)** under the old contract — the pins-first
  contract (load-index:116-123) just moved 8 trackers to RESOLVE;
  ~10 FULL + ~16 row-level SKIMs + conditional resolves is the current
  contract.
- **E/C:** **ENGAGEMENT-bearing** — it writes the prose; Step 0.75's
  craft rules and the engine-declaration discipline are the line-level
  pull machinery. Its conformance tail (receipts, conventions lock,
  sync) is heavy but each row is escape-evidenced (writer-redesign's
  82-finding decomposition is the receipt).
- **Verdict: KEEP.** Watch-item only: measure ch-011's loads-used to
  confirm the pins-first contract actually drops the LOADED count —
  if not, the load model still isn't fixed.

### 1.5 `chapter-gate` (332 lines — the orchestrator)

- **prevents:** self-certified chapters — the documented failure mode is
  ~50 real faults shipping when the writing context also checks it
  (§"Why this exists", 21-25).
- **last fired:** every chapter; ch-010 recheck hit cap-3 → NOT-CLEAN →
  author escalation on residual micros.
- **dies →** every checker hunts without tally, disposition, recheck, or
  arbitration; nothing is flag-only collapses into flags-everywhere.
- **cost:** ~30–104m/chapter: mechanical gate + 3 parallel hostile
  subagents + conditionals (refiner/health/bible-audit) + fix phase +
  recheck loop (cap 3) + consolidation.
- **E/C:** CONFORMANCE — all of it. Its demotion rule (119-125:
  zero-findings-3-chapters demotes a gate-row into draft-check) is the
  only self-shrinking mechanism in the system — **this rule is the model
  Phase 2 should generalize**.
- **Verdict: KEEP.** Flags: (a) the recheck tail — ch-010's R3
  NOT-CLEAN-on-micros shows the loop lacks a *severity floor* for what
  must block vs escalate; (b) mechanical→subagent migration is the
  proven cost-trend, continue it; (c) the fan-out is already parallel —
  the residual serial cost is the fix→recheck loop, driven by
  findings-volume, not context count.

### 1.6 `consistency-check` (340 lines — the canon hunter)

- **prevents:** bible/tracker/page divergence — dates, quantities,
  knowledge limits, registry-name leaks, engine-fidelity.
- **last fired:** every chapter; 76 FIXEDs = **top earner**.
- **dies →** the canon-protection the whole system exists for evaporates.
- **cost:** one cold subagent + full bible-side load-set per chapter.
- **E/C:** CONFORMANCE (canon truth); its register-drift tail is
  craft-flavored but the hunt is conformance.
- **Verdict: KEEP.** The checker-family audit already scoped its
  mechanical classes down to the gates; the residual hunts are the
  semantic core — exactly what a subagent is for.

### 1.7 `prose-integrity` + `nitpicker` + `dialogue-check` + `emotion-check`

- **prevents:** line-level faults, voice drift, flat emotion — the
  prose-quality floor.
- **last fired:** every chapter as one merged context; 62+22+28 = **112
  combined FIXEDs / 10 chapters**.
- **dies →** the close-prose layer collapses to mechanical proxies, which
  flag but can't judge.
- **cost:** one subagent context (three ordered passes) + unioned loads;
  the merge (2026-11-09) already cut 3 contexts → 1.
- **E/C:** **MIXED** — the hunts police *craft* rules (line-energy,
  voice spec, emotion depth) which is conformance-to-craft, i.e.
  engagement-adjacent enforcement, not engagement design.
- **Verdict: KEEP.** nitpicker's standalone "three rounds minimum, until
  clean" loop is **unbounded by design** (skill text) — same class as
  the scorer's re-score loop; flag for a cap decision.

### 1.8 `pipeline-integrity` (282 lines — the process auditor)

- **prevents:** fabricated process — the writer-redesign's evidence
  artifacts (phantom stamps, certified-false claims) are real faults
  this skill exists to catch.
- **last fired:** every chapter; 39 FIXEDs — including ch-010's
  retro-filed receipts caught.
- **dies →** every receipt becomes an honor-system claim; the entire
  receipted layer loses its meaning.
- **cost:** one cold subagent; its mechanical classes keep migrating to
  gates (F-series fixes) — the residual is content-truth.
- **E/C:** CONFORMANCE, pure.
- **Verdict: KEEP** — evidence-backed (scorecard's "do NOT sample it
  down" stands).

### 1.9 `refiner` (344 lines — trigger-gated deep pass)

- **prevents:** the writer's own blind spots surviving the gate —
  second-pass claim re-verification.
- **last fired:** 8/10 chapters; **44 FIXEDs / 8 runs = ~5.5 per run —
  highest per-fire value in the system.**
- **dies →** loses the only full re-read that isn't the writer or a
  scoped checker.
- **cost:** full cold context per fire — expensive, hence boundary-gated
  (phase-close + every-4th + author-ask; ch-008's missed trigger is the
  counter-evidence that trigger bookkeeping needed mechanizing — now
  F7-armed).
- **E/C:** CONFORMANCE.
- **Verdict: KEEP** — earns its fire-rate.

### 1.10 `story-scorer` (558 lines — the judge)

- **prevents:** unmeasured quality drift — the 100-pt rubric + blind
  sit-test + calibration tail + first-pass-log.
- **last fired:** every chapter; phase mode at phase-01 close;
  second-scorer spawned on 3 DECISION-EDGEs (ch-006/007/009).
- **dies →** no weakest-3 feed to the director's brief; the 88-floor
  ship-rule loses its instrument.
- **cost:** 1 scorer subagent + conditional second scorer + ~15-file
  calibration tail; **unbounded re-score loop on <90** (checker-family
  §loops flag stands — no round cap).
- **E/C:** claims ENGAGEMENT-measurement; **honestly it's MIXED** —
  several dims are engagement-relevant (B1 gap economy, B4 tension, B5
  peak-end, E2 contract payment), but the whole instrument is
  self-referential: same system writes, gates, and scores. Its own
  honesty note (AGENTS.md 2026-11-09) already says so.
- **Verdict: KEEP — with a status fix, not a surgery.** The scorer is a
  tripwire (regression detector, weakest-3 feed) and should be
  *documented and consumed as one*. The engagement-measurement gap it
  appears to fill is filled by nothing else — but it isn't actually
  filled by the scorer either. Blind-pairs is its one honest anchor;
  keep it armed. Flag: unbounded re-score loop needs a cap decision.

### 1.11 `lookahead` (135 lines)

- **prevents:** unseeded payoffs — the far-horizon radar.
- **last fired:** every chapter (9/18 session-logs; pre+post mandatory).
- **dies →** nothing plants for later; look-ahead debt silently accrues.
- **cost:** trivial; always-loaded file.
- **E/C:** weak ENGAGEMENT-bearing (seed-debt is future pull) —
  mostly conformance bookkeeping.
- **Verdict: KEEP** — cheap, loaded, used.

### 1.12 The five tracker skills (state 147 · progression 170 ·
  relationship 211 · org 140 · character-arc 162 = ~830 lines)

- **prevents:** continuity rot — position/knowledge/power/feelings/org
  drift across chapters.
- **last fired:** their ledgers update every post-chapter sync; the
  *skills* are format specs, not procedures — the sync machinery and
  TRACKER_MAP do the work since the 11-10 merge.
- **dies →** the merged ledgers lose their format contract + the domain
  rules embedded in each (knowledge-matrix discipline, satisfaction
  curve, six arc stages).
- **cost:** ~830 lines of spec; ledgers now live inside
  state/people/plot/canon.md.
- **E/C:** CONFORMANCE (canon truth); progression's pacing rules are
  engagement-flavored doctrine.
- **Verdict: MERGE-flag for Phase 2** — five spec files duplicating the
  same "format + update-process + query-modes + integration" skeleton;
  the update-process sections now duplicate sync discipline owned by
  load-index/AGENTS. A single tracker-spec doc (~300 lines) would carry
  the five formats + shared rules. Not urgent — they're cheap — but it
  is exactly the accretion-shape the master prompt describes.

### 1.13 `calendar-forge` (121 lines)

- **prevents:** time drift — the in-world clock every age/deadline
  derives from.
- **last fired:** calendar rows stamped every chapter (maintenance is in
  post-chapter sync); the forge proper ran at world-build.
- **E/C:** CONFORMANCE (date truth).
- **Verdict: KEEP** — small, and the date discipline is hard-gated.

### 1.14 `chapter-summarizer` (129 lines)

- **prevents:** context collapse at range — director/planner read the
  last ~4–5 summaries for variety + state.
- **last fired:** every chapter (10 summaries on disk).
- **E/C:** CONFORMANCE-ish (continuity aids) — its variety-check feeds
  shape-rotation (weak engagement).
- **Verdict: KEEP** — cheap, consumed (SKIM rows every run).

### 1.15 `session-logger` (141 lines — telemetry)

- **prevents:** unmeasured system — the optimizer's data feed.
- **last fired:** 2026-11-09 (67 logs total incl. archive).
- **dies →** forge-optimizer goes blind; this audit loses its future
  re-mine source.
- **E/C:** NEITHER (meta-telemetry).
- **Verdict: KEEP** — it's a 141-line format spec, near-zero runtime
  cost, and it produced the evidence this audit stands on.

### 1.16 `bible-audit` (110 lines — the reverse audit)

- **prevents:** ledger rot — trackers drifting from shipped canon
  (invisible to forward checkers; the compaction precondition).
- **last fired:** phase-01 close (bible-audit-phase01.md).
- **dies →** tracker drift bakes into archive compactions undetected.
- **cost:** one cold subagent per phase — cheap at its cadence.
- **E/C:** CONFORMANCE.
- **Verdict: KEEP** — the only mechanism protecting the ledger layer's
  truth over time.

### 1.17 `story-health` (321 lines — the holistic lens)

- **prevents:** aggregate-level illness invisible to line-hunts —
  pacing health, thread health, engagement health, structural health.
- **last fired:** 5/10 chapters (boundary-gated 2026-11-09); 10 FIXEDs.
- **dies →** the only top-down engagement-adjacent assessment inside the
  gate disappears; reader-engagement-health (§2d) has no other owner.
- **cost:** full-context holistic read per fire — expensive, hence
  boundary-gated; at trigger cadence it earns.
- **E/C:** **MIXED** — §2d Reader Engagement Health is one of the few
  named engagement lenses anywhere; the rest is conformance.
- **Verdict: KEEP** — correctly gated already; it's also the natural
  home for any Phase-2 honest-engagement assessment that isn't a
  gate-row.

---

## 2. Planning tier (verdict rows)

| Skill | Lines | Last fired | E/C | Verdict |
|---|---|---|---|---|
| arc-planner | 539 | arc-1 outline exists (arcs/ 10 files) | ENGAGEMENT (macro design) | KEEP — director-gated, fires per arc |
| phase-planner | 477 | phase-01 doc + slot-map | ENGAGEMENT | KEEP — same |
| series-planner | 263 | dormant (vol-1) | ENGAGEMENT | KEEP — idle ≠ bloat; fires at volume boundary |
| design-gate | 135 | design-gate.md filed | MIXED (premise = the engagement ceiling) | KEEP — the only gate on the one decision that caps everything |

The director-gated ladder (compass → arc-planner, review →
phase-planner, brief → chapter-planner) is sound architecture: every
planner plans on a prescription, never on sand.

## 3. Creation forges (verdict rows — idle ≠ bloat standard)

| Skill | Lines | Fired? (evidence) | Verdict |
|---|---|---|---|
| character-forge | 370 | yes (26 cards) | KEEP |
| character-planner | 294 | yes (baselines) | KEEP — **MERGE-review** with character-forge (below) |
| personality-forge | 181 | yes (Personality Specs) | KEEP — same MERGE-review |
| voice-forge | 239 | yes (Voice Specs; VOICE_SPECS_AUDIT armed) | KEEP — same MERGE-review |
| backstory-forge | 167 | yes | KEEP — same MERGE-review |
| relationship-forge | 174 | yes (19 rel files) | KEEP |
| antagonist-forge | 331 | partial (dissenter etc.) | KEEP — specialization earns when used |
| ability-forge | 360 | yes (9 ability files + war-arsenal log) | KEEP |
| power-system-forge | 228 | yes (17 powers files) | KEEP |
| creature-forge | 617 | yes (7 creatures + garden-hive) | KEEP |
| org-forge | 297 | yes (4 orgs + craft-shelf log) | KEEP |
| item-forge | 286 | yes (items/) | KEEP |
| location-forge | 189 | yes (5 locations) | KEEP |
| world-forge | 141 | yes (world/ 3 files) | KEEP — **MERGE-review** with tech-forge |
| tech-forge | 170 | yes (world/tech files) | KEEP — same MERGE-review |
| city-planner | 229 | not this novel (village-scale) | KEEP-dormant |
| map-forge | 245 | yes (maps/ 2 files) | KEEP |
| theme-forge | 149 | yes (themes.md) | KEEP |
| blurb-forge | 217 | yes (blurb.md — the promise north-star) | KEEP — ENGAGEMENT (packaging) |
| action-forge | 238 | not evidenced | KEEP-dormant |

**MERGE-reviews flagged for Phase 2** (jurisdiction overlap, not
dormancy):
1. **Character quintet** — character-forge + character-planner +
   personality-forge + voice-forge + backstory-forge = **1,251 lines**
   for one user-facing job ("make a person"). The pipeline order exists
   (planner→personality→voice→forge) but the seams mean five load
   boundaries, five wave-sets, five lock-contracts. Evidence for review:
   shared wave-machinery, overlapping dimension coverage.
2. **Macro-design trio** — world-forge + tech-forge +
   power-system-forge overlap at the world/system boundary.
3. **Spatial trio** — city-planner + location-forge + map-forge
   (663 lines) divide by scale; the scale-seam is defensible but the
   shared wave/option/lock skeleton isn't.

These are Phase-2 merge candidates, not kills: each produces real
artifacts with real downstream consumers.

## 4. Setup / meta tier (verdict rows)

| Skill | Lines | Evidence | Verdict |
|---|---|---|---|
| bible-init | 628 | ran at novel setup | KEEP — once-per-novel; large but one-shot |
| novel-import | 181 | dormant (this novel was wave-built) | KEEP-dormant |
| onboarding | 220 | fires once per author | KEEP-dormant |
| style-builder | 267 | style.md exists, load-bearing | KEEP |
| chapter-editor | 320 | gate fix-phase invokes its rules | KEEP |
| publish-prep | 176 | dormant (not publishing yet) | KEEP-dormant — ENGAGEMENT-adjacent (platform packaging) |
| feedback-analyzer | 208 | **reader-signal.md created 10-16, zero rows ever** | **DEMOTE-flag** — it cannot fire (no feedback exists); its artifact is the designed home for the only real engagement signal. Keep the file contract; mark the skill dormant-until-published. The finding isn't the skill — it's that the signal never arrived |
| forge-optimizer | 532 | produced the 11-09 audit corpus | KEEP — but flag: its ad-hoc optimization loop is now superseded by this v2 effort; revisit at Phase 2 whether the meta-loop folds into the redesign |

## 5. Tools (verdict rows)

| Tool | Lines | Evidence | Verdict |
|---|---|---|---|
| chapter-check.sh | 2,029 | ~57 conf keys; runs every chapter; the deterministic floor | **KEEP** — cheapest correctness in the system. **Accretion-watch:** 1,407 → 2,029 lines (+44%) since the 11-09 repo audit; the gate's own demotion rule (zero-fires-3-chapters → demote to draft-check) is the counter-pressure — it's new and unproven; Phase 3 should verify it actually demotes |
| draft-check.sh | 266 | verbatim-echo/derivation/tic pre-pass; catches at draft price | KEEP |
| plan-check.sh | 183 | live-caught ch-009's 4 PRE-LOAD gaps + namespace fault | KEEP |
| gate-diff.sh | 124 | config-drift memory; armed every gate | KEEP |
| chapter-cost.sh | 90 | produced this audit's wall-time data | KEEP |
| bible-merge.sh | 96 | **one-shot migration — ran, both novels migrated** | **DEMOTE → archive** — it did its job; keep in repo history, not on the live tool list |
| novel-git-init.sh | 19 | novel repos exist | KEEP |
| _forge-lib.sh | 81 | shared parse lib (chnum/TRACKER_MAP resolution) used by every tool | KEEP |
| selftest/run.sh | 657 | 87/87 green; every change verified | KEEP — the deletion-proof net |

## 6. `_shared/` doctrine (verdict rows)

| File | Lines | Role | Verdict |
|---|---|---|---|
| load-index.md | 585 | canonical role→files map; every skill's loads resolve here | KEEP — the single source; its size is the system's surface-area made legible, not bloat |
| draft-rules.md | 243 | writer↔checker shared draft rules | KEEP (extraction fixed restatement) |
| author-directives.md | 167 | the author's pinned directives | KEEP |
| creation-gates.md | 156 | the creation bars (Blueprint/Excellence/Ladder/Freshness) | KEEP |
| spec-schema.md | 149 | chapter-spec contract | KEEP |
| choice-advisory.md | 96 | lock-review protocol | KEEP (fresh-eyes on locked artifacts — earns cheaply at batched cadence) |
| span-gate.md | 89 | span-artifact lock gate | KEEP |
| plan-review.md | 80 | the 10 self-audit hunts shared by planner/reviewer/integrity | KEEP (extraction) |
| image-test.md | 70 | the image bar | KEEP — author-locked hard bar |
| emotion-bank.md | 31 | shared emotion spec | KEEP |
| hostile-posture.md | 24 | the never-trust mandate | KEEP |

The `_shared` layer is the *fix* for the restatement fault-class
(doctrine inlined N-ways drifts N-ways) — recent evidence, correct
direction.

## 7. Novel-side machinery

### 7.1 The per-chapter artifact set (post-collapse, ch-011-era)

| Artifact | Producer → consumer | Verdict |
|---|---|---|
| `chapter-spec.md` | planner → writer(FULL)/checkers/scorer | KEEP — **but flag the size: 56KB vs 23KB prose (2.4×).** The spec is the writer's top-attention context and every checker's diff-source; its growth is a real cost-driver. Phase-2 target: spec budget or a surface-row compaction |
| `canon-pins.md` (14.6KB) | planner(at lock) → writer/checkers as RESOLVE triggers | KEEP — the load-model fix; the fact-layer in one file |
| `plan-notes.md` | planner self-audit → gate/pipeline-integrity | KEEP (receipt) |
| `plan-review-R1` / `plan-verify-R1` | plan-gate subagents → writer (pins) | KEEP — per-round cost is the Phase-2 question, not existence |
| `loads-used` | writer → LOADS gates/pipeline-integrity | KEEP (receipt) |
| `writer-runlog.md` | writer → gate (merged rereads/claims/beats/notes/conventions) | KEEP |
| `register-diff.md` | writer → REGDIFF gate + checkers | KEEP (corpus novels) |
| `blind-pairs.md` | gate-runner → scorer blind-anchor | KEEP — the only external quality anchor; now F1/F8-armed |
| `sync.md` | writer → SYNC gate | KEEP |
| `audit.md` | gate consolidation → next chapter's REPEAT-OFFENDERS | KEEP (was 8–13 scratch files) |
| `score.md` (+`score-second.md` on DECISION-EDGE) | scorer → director brief/next chapter | KEEP (with §1.10's status fix) |
| `ch-NNN.txt` | the product | — |
| `first-pass-log.md` | scorer → calibration ledger | KEEP — cheap, and it's the honest first-pass-quality dataset |

**Retired since the master prompt's ~34-file census:** plan.md,
render-pack.md, engines.md, claims-ok, beats-ok, rereads.md, notes.md,
bible-updates.md, conventions-ok, audit/* — merged or folded. The
overhead ratio is falling in *file count*, but ch-011's planning set
alone is already ~4× the prose KB before drafting starts — **the count
shrank, the KB didn't; spec size is the new outlier**.

### 7.2 The ledger/tracker layer

| Layer | Evidence | Verdict |
|---|---|---|
| 5 merged ledgers (time 168 · state 1,527 · people 985 · plot 1,557 · canon 1,271 lines ≈ 470KB) | merged 2026-11-10; TRACKER_MAP resolves logical names | KEEP — already the compacted form; watch compaction discipline + bible-audit cadence as the rot-counter |
| TRACKER_MAP indirection | resolves `calendar.md`→`time.md` etc. | KEEP — decouples doctrine names from physical layout |
| `story-bible/index/` (17 files) | card registry; every "all cards X" resolves through it; INDEX-DEAD-ROW/UNROWED armed | KEEP |
| `.gate-baseline/` (5 files) | gate-diff frozen configs | KEEP |
| `session-logs/` (67) | optimizer feed | KEEP — compact at phase end per rules |
| contract.md · checker-config.md · style.md · meta.md · blurb.md | the novel's constitution | KEEP |
| `prose-window.md` | §0 signal table — the best felt-evidence | KEEP |
| `director-state.md` · `director-notes.md` | tempo/cast/promise + private playbook | KEEP |
| `waivers.md` | W-row ledger, WAIVER_GATE-armed | KEEP |
| `health-reports/` · `scores/` | fired artifacts | KEEP |

### 7.3 The doctrine/config layers

| Layer | Cost | Verdict |
|---|---|---|
| `AGENTS.md` (365 lines) | loaded **every session** — the always-on tax is per-session, not per-chapter | KEEP — the constitution; accretion-watch (every author-lock lands here; it grew by locks, not by design) |
| `checks.conf` (83 keys template + 9 local) | arming table | KEEP — config-owns-scope is correct architecture |
| `vocab-banned.txt` · `tics.conf` · `speaker-names.txt` · `domains.conf` · `echo-ok.conf` | mechanical lists | KEEP |
| reference-library (246 files, 7.8MB) | the craft doctrine bank | KEEP — but flag the **mandated every-run loads**: planner ≥4 files, writer ≥5, director 9 story-craft + design/editorial-diagnosis. The library is cheap as a bank, expensive as a mandate — Phase-2 load-budget item |
| corpus dirs (`against the gods` 636KB · `praise the orc` 520KB · `rise of plants` 376KB) | register corpora | KEEP — the engagement reference itself (register IS corpus fidelity); loaded as REGISTER LOAD slices |

---

## 8. The engagement-vs-conformance ledger

Classification of every hot-path layer (judgment calls marked):

**ENGAGEMENT-bearing (~40% of hot-path lines):** chapter-planner's pull
machinery (PITQ/pull-map/PACE/payoff/withhold/hook — the *design* of
page-turn pressure) · chapter-writer's craft rules + engine discipline ·
story-director's prescriptions + prose-window mandate · story-scorer's
dims (engagement-relevant, self-referential) · story-health §2d ·
prose-window.md itself · style.md + register corpus · the people-forges
(personality/voice/backstory — depth that pays on-page) · blurb-forge's
promise line · lookahead's seed-debt (weak).

**CONFORMANCE (~55–60%):** chapter-gate orchestration · all ~57
mechanical gate keys + draft-check + plan-check + gate-diff ·
consistency-check · pipeline-integrity · refiner · prose-integrity's
three passes (craft-*policing*, not craft-*design*) · bible-audit · all
trackers/ledgers/index/sync machinery · receipts/waivers/audit ledgers
· selftest.

**NEITHER (process):** forge router · session-logger/forge-optimizer ·
setup skills.

**The honest finding:** the system is ~55–60% conformance machinery by
line-count — and its engagement *measurement* is the weak axis, not its
engagement *design*. The planner genuinely designs pull (the doctrine
is real: PITQ, promise-ledger math, pace classes, hook rotation — this
is not ceremony). What's missing is any honest instrument that tells
the system whether the designed pull *landed*: the scorer is
self-referential, AUTHOR-SCORE is dark, reader-signal is empty, and the
only working felt-instrument (prose-window) feeds forward into
prescription, never back into measurement. **The system can design
engagement and cannot measure it.** That is the conformance-capture
failure mode the master prompt warned about, measured.

## 9. Axiom interrogation (evidence + lean — Phase-2 input, not designs)

**A1 — Do trackers need to be files?**
Evidence: already merged 22→5 ledgers (5,508 lines / ~470KB); TRACKER_MAP
decouples names from layout; canon-pins.md now distills the read-side;
the trackers moved to RESOLVE/sync-write depth. The measured cost was
never file-count — it was *load-breadth* (which pins just fixed) and
*sync-breadth* (every member dispositioned every chapter).
**Lean:** keep files — they're the human-legible canon and the audit
trail. The real question is whether the merged ledgers actually get
read between syncs; if not, the pins become the primary interface and
the ledgers become write-mostly journals. Measure via ch-011+ RESOLVE
rows.

**A2 — Do checkers need to be subagents?**
Evidence: the cold-context guarantee is the documented fix for
self-certification (~50 faults when the writer checks itself); ~15–20min
floor per cold round; 281 ledger FIXEDs prove the hunts pay; mechanical
classes already migrated to tools (the correct trend — findings trend
136→57 as pre-passes front-loaded).
**Lean:** YES for the semantic residue — that's what a subagent *is
for*. The cost-driver isn't subagent-count (already parallel) or
cold-context per se — it's **findings-volume**: the gate is a
remediation engine, and its cost is proportional to how faulted
first-passes arrive. The lever is upstream quality (pins, conventions
lock, pre-passes, first-pass-log tracking), not thinner checks.

**A3 — Does the writer need ~94 loads?**
Evidence: LOADED counts 30→116 (peak ch-007) → 94 (ch-010, pre-pins).
The pins-first contract (load-index:116–123) is days old: ~10 FULL +
~16 row-level SKIMs + RESOLVE trackers + conditional resolves.
**Lean:** the honest answer is the writer needs *the fact-layer
(pins) + the craft rows + the touched cards* — call it ~15–25 effective
loads, not 94 files. The receipt counted every SKIM row. Residual
targets: SKIM-breadth (16 files at row-depth) and mandated library
loads (writer ≥5, director ≥9 — the library's every-run mandates are
the least-audited load in the system). Measure ch-011's loads-used as
the first post-pins datapoint.

**A4 — Is the part-boundary itself the bloat?**
Evidence: ~12–15 author interactions/chapter (4 part-asks + ~9–11
wave/bundle picks); ch-009 showed a 23m author-pick gap inside a 54m
planning block. The asks are *serialization points*, not compute cost.
**Lean:** NO — the boundary is the author's control surface and the
wave-picks are where creative authorship actually happens (that's the
product, not overhead). The bloat is *verification depth inside the
parts*, not the boundaries between them. Compression candidate: the
spine waves are still one-at-a-time by rule — the two bundled passes
proved dimension-batching works; whether the beat-chain can batch
without losing the author-picks that make it good is a real Phase-2
question (probably: keep beat waves — they're the creative core — and
kill *mechanical* asks like confirm-the-assembly).

**A5 — Which layers manufacture engagement vs police conformance?**
§8 — ~40/60. The asymmetry that matters: conformance is *verified*
(gates + hostile checkers + dispositions), engagement is *designed but
unverified* (plan pull-map → prose-window forward → nothing backward).
**Lean:** the gap isn't "add engagement machinery" — it's "close the
loop": something must verify the designed pull landed. Today that's
nobody's job.

**A6 — What SHOULD carry the engagement signal?**
Evidence: scorer 82→96 self-referentially; AUTHOR-SCORE never filled in
10 chapters (the metric of record is dark — and it *is* the only
human-in-the-loop judgment the system designed); reader-signal.md
empty since creation; blind-pairs measures register-fidelity only;
prose-window produces the best honest felt-evidence and it already
exists.
**Lean:** the honest stack already exists, it's just not treated as
the signal: (a) **AUTHOR-SCORE discipline** — it's designed, it's
free, it's never filled: make it a chain-verified row like the other
closeout artifacts (it's the only non-self-generated judgment);
(b) **prose-window as leading indicator** — already working, already
line-cited, already consumed forward; promote its verdict history to
the engagement time-series; (c) **scorer demoted honestly to
tripwire** in docs (it already self-labels) — keep for weakest-3 +
regression detection, stop letting it stand in as the quality measure;
(d) **reader-signal stays the post-launch lane** — real readers are
the only real gradient, and the file contract already exists.
A dedicated "reader-model pass" = one more ~15min hostile subagent
producing *still self-assessed* signal — weak ROI vs making the
human's own score land. Phase-2 should decide whether ch-011+ gets an
AUTHOR-SCORE-enforcement row before inventing anything new.

---

## 10. Verdict summary

| Verdict | Items |
|---|---|
| KEEP | everything in §1–§7 not otherwise marked (~55 items — the system was just swept twice; the floor is load-bearing) |
| MERGE-review (Phase 2) | tracker skills ×5 → one tracker-spec; character quintet (1,251 ln); macro-design trio; spatial trio |
| DEMOTE | bible-merge.sh → archive (migration done); feedback-analyzer → dormant-until-published (no signal exists to analyze — keep the file contract); forge-optimizer → re-evaluate vs the v2 loop |
| KILL | **nothing item-level survives the evidence bar** — the two prior sweeps already removed the dead weight; the honest report is that item-level kills are exhausted and the remaining cost is architectural |

**Unbounded-loop flags (not kills — cap decisions):** scorer
re-score-until-≥90 (no round cap); nitpicker standalone
rounds-until-clean; plan-verify residue loops (now 1+delta-capped);
recheck severity-floor absence (ch-010 escalated at cap-3 on
micros — the loop had no "these don't block" tier).

---

## 11. Failure-modes check

- **Rubber-stamp:** guarded — every headline number re-derived from the
  live tree (679 FIXEDs, ~24×, 94 loads, AUTHOR-SCORE-dark), not quoted
  from prior docs. But honesty requires the counterpart: the short
  KILL-list is *not* evidence the system is lean — it's evidence the
  11-09/11-10 sweeps already burned the dead wood. The remaining cost
  is structural: cold-context verification rounds, findings-volume
  remediation, serialized author-asks, load breadth.
- **Burn-down:** guarded — every layer's fire-evidence is cited
  (FIXEDs, last-fired artifacts, session-logs); nothing was verdicted
  on "feels heavy"; dormant skills judged by cost-when-invoked.
- **Conformance-capture:** **the finding.** §8's ~55/60 conformance
  share + §0's signal table (AUTHOR-SCORE dark, reader-signal empty,
  scorer self-referential) = the system is excellent at shipping
  canon-correct chapters and has no instrument that knows if anyone
  wants to read them. Phase 2's engagement layer cannot be "the
  scorer" — the honest instruments are listed in A6.

---

## 12. What Phase 2 must solve (inputs, not designs)

1. **Wall-time budget:** the three serial blocks are planning-with-gate
   (~54–151m), gate+recheck (~30–104m), drafting+rereads+sync
   (~24–200m). <30m requires restructuring, not trimming — OR an honest
   budget definition (does author-pick latency count? can contexts run
   concurrent with drafting?). Allocate minutes per phase with a stated
   mechanism per saving.
2. **Findings-volume is the cost-driver** (57–136/chapter): the gate's
   price IS remediation. The working lever is first-pass quality
   (pins, conventions-ok, draft-check, plan-check — trend already
   proven). Push it; don't thin the gate.
3. **Load model:** pins-first just landed — measure ch-011. Residual:
   SKIM-breadth + mandated library loads + the director's ~25-file
   stack (pins don't reach it).
4. **Artifact model:** count collapsed ~34→13; the spec (56KB) is the
   new outlier — a spec-budget or surface-compaction rule belongs in
   the design.
5. **Engagement signal:** the A6 stack (AUTHOR-SCORE enforcement +
   prose-window series + scorer-as-tripwire + reader-signal lane).
   Nothing new needs inventing before the designed-but-never-collected
   signal gets collected.
6. **Tail costs:** recheck severity floor; scorer re-score cap;
   nitpicker standalone cap; second-scorer trigger review
   (DECISION-EDGE fired 3×).
7. **The demotion-rule model** (chapter-gate:119–125) is the system's
   only self-shrinking mechanism — generalize it: every new
   check/artifact/load should carry its own retirement criterion.
   Phase 2 should apply the same discipline to loads and artifacts,
   not just gate rows.
