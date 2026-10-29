# Pipeline Latency Audit — ch-009 run (2026-11-09)

**Trigger:** >1h10m into the ch-009 pipeline, the run is still in
plan-verify round 2 — the chapter is not yet drafted.

## The reconstructed timeline (file mtimes)

| Time | Event | Elapsed |
|------|-------|---------|
| 16:41 | prose-window.md refreshed (director Step 0.5) | — |
| 16:48 | director-brief.md filed (ch.9) | ~7 min |
| ~17:11 | `work/chapters/ch-009/` created — planner waves begin | ~23 min gap (author wave-picks) |
| 17:41 | `plan-review-R1.md` filed (25.6KB — hostile review) | ~30 min planning + review |
| 17:58 | `plan-verify-R1.md` filed (18.9KB) | +17 min |
| 17:59 | `plan-self-audit.md` filed | +1 min — **out of order (after the hostile review)** |
| 18:00 | `plan.md` last updated (40.5KB — fixes applied) | +1 min |
| 18:13+ | verify-R2 in progress — no file yet | +13 min and counting |

**~1h02m elapsed; ~52min inside Planning; the chapter-gate hasn't
started.**

## What the plan-gate actually did (the work it bought)

R1 review: **6.5/10, 20 findings** — 1 CRITICAL (canon-mechanics:
guest-crossings booked a felt domain-sense swell + souls subtracted in
the exclusion — a canon fault that would have propagated through every
prose beat) + 4 MAJOR + 10 MINOR + 5 NIT, all dispositioned FIXED.
Verify-R1 re-derived all 20 fixes **and filed ~10 NEW findings**
(N-1..N-10 — fix-propagation + the independent whole-plan hunt).
Verify-R2 now runs against those.

That is the plan-gate working as designed — the CRITICAL fault at
plan-price is cheaper than the same fault at prose-price (a canon-mechanics
error in the draft = rewrite + re-gate, worse than this hour). The
question isn't whether the gate should run — it's whether its tail-cost
is bounded. It isn't.

## Phase-timing breakdown — ch-009, measured end-of-run
## (this table is the per-chapter tracking format; fill a row per chapter)

| Phase | Span | Cost | What ran |
|---|---|---|---|
| Direction (brief) | ~17:11→17:20 | ~10min | director-brief filed |
| **Planning** | ~17:20→18:14 | **~54min** | planner waves → §5.4 self-audit → §5.5 hostile review R1 (17:41) → fix → verify R1 (17:58) → fix → verify R2 (18:14) — **3 cold subagent rounds** |
| Render | 18:14→18:20 | ~6min | render-pack.md |
| **Drafting** | 18:20→18:44 | ~24min | prose + 4 rereads + sync — **the actual writing** |
| **Chapter-gate** | 18:44→~19:15 | ~30min+ | mechanical re-runs · pipeline-integrity (18:56) · prose-integrity nitpick+dialogue+emotion (19:02-03) · consistency-check (19:10) · receipts refresh (19:00-19:09) |
| Recheck + scorer + director | ~19:15→? | est. +20-30min | — |
| **Total (projected)** | 17:11→~19:45 | **~2h15-2h30** | ~60% verification, ~10% drafting |

**Reading it:** the plan-gate (~54min) is the single biggest block —
3 cold subagent rounds at ~15-18min each, each re-loading the full
~40-file set. The chapter-gate (~30min) is 4 checker contexts run
serially. Drafting (~24min) is a tenth of the total — the cost is
concentrated in hostile verification, by design; the lever is *fewer
findings reaching the gates* (front-loading via plan-check / NAMING /
conv checks), not faster gates.

**Compressible vs designed:**
- Compressible: verify-round count (better first-pass quality →
  fewer findings → cap-3 rarely hits); checker parallelism (the 4
  contexts write disjoint files / hold independent verdicts — could
  fan out); the mutable-plan problem (plan.md edited at 19:02 *during*
  the gate — needs a hash-pin at gate-start).
- Not compressible: a hostile fresh-eyes read is cold-context by
  definition (~15-20min floor per round) — the guarantee's price.

## The three real defects (distinct from designed cost)

### D1 — The verify loop's per-round cost (capped, not unbounded — corrected)

`review → fix → verify → new findings → fix → verify → …` IS capped —
§5.5 bounds the loop at 3 iterations with a cap-closure rule (trivial
residue applies without a fourth subagent), and R2+ verifies hunt the
*delta*, not the whole plan. **Correction:** the loop is bounded; the
cost is *per-round* — each round is a cold-context subagent
(~15–20min in this run: R1-review 17:41 → R1-verify 17:58 →
R2-verify 18:13), and a 4-round loop on one plan is ~60–80min of
subagent time before drafting starts.

### D2 — The R1-verify's spec'd full-load-set (R2+ already scoped)

§5.5's round-1 verify spec reads "the whole plan on the full
load-set" — ~40 files, by design as the review's backstop. R2+
verifies are already spec'd to hunt only the delta (fixed-row
verification + knock-on radius + regressions). The residual: the
R1-verify's full-set is the single largest per-round cost, and it's
spec'd — a plan-check pre-pass (below) shrinks what even that round
must re-derive.

### D3 — Low first-pass quality → the gate does remediation

A 6.5/10 plan with 20 findings means the planner's own output needed
substantial correction — the same shape as the writer's 82 prose
findings on ch-008. The gates catch everything, but first-passes
arrive faulted; **the gate's cost IS remediation cost**, not
verification overhead. If first-passes improved, the loop converges
in one round.

### Minor: self-audit order-inversion

`plan-self-audit.md` filed at 17:59 — *after* `plan-review-R1.md`
(17:41). §5.4's self-conviction should precede §5.5's hostile review
(the review's own head-note says it audited "the plan + its
self-audit" — the content ran; the file landed late). Same class as
ch-008's substitution, milder — the hostile pass did run this time.

## By design vs by defect — where the hour went

| Cost | Designed? | Fixable? |
|------|-----------|----------|
| Hostile fresh-eyes (cold context, unbiased) | yes | no — it's the guarantee |
| Serial pipeline-parts (author picks between) | yes | partially — wave-picks are the human loop |
| Thorough hunts (~40-file load-set on R1 review) | yes | the REVIEW needs it |
| Verify loop unbounded | capped at 3 already | per-round cost is the real residual |
| R1-verify's full-load-set | **spec'd** | plan-check pre-pass shrinks its surface |
| 20+ findings on a lockable plan | **no** | first-pass quality (D3) + mechanical pre-clear |
| Mechanical classes hunted by subagent | **no** | `plan-check.sh` (built — ~10 of 22 classes) |

## Why 22 findings survived the planner's own checks (the user's question)

The §5.4 self-audit ran and honestly filed **"10/10 hunts clean"** —
then the hostile review filed 4 CRITICAL + 6 MAJOR + 11 MINOR + 1 NIT.
The hunts aren't broken; they're **scoped to internal consistency**
(the plan against itself — constants derive, names consistent,
constraints answered, template complete). The findings live in the
classes the hunts don't cover:

- **Canon-mechanics semantics** (C-01 — the deepest): the shared-pot
  scene contradicts canon emission-law, breaking the pinned
  arithmetic. "Does the number derive" ≠ "does the scene design
  satisfy the mechanism the number runs on."
- **Mechanical-registry classes** (~8-10 of the 22): `attunement-read`
  (bible-term leak — NAMING_GATE's class), carrier-pin semantics,
  namespace collisions, named-vs-numeric edges, PRE-LOAD completeness.
  **These shouldn't need a subagent — a `plan-check` mechanical
  pre-pass catches them deterministically.**
- **Self-load-set blindness**: the plan can't audit the loads it
  didn't think to take (PRE-LOAD gap, missing risk register).
- **Design-judgment pins**: receipts, address-walls, dilemma-legs —
  the semantic remainder the hostile review is actually for.

The same author-blindness bound as every self-check in the system:
self-audits verify what the author THOUGHT to check; hostile reviews
check what they didn't. The self-audit is a pre-conviction, not a
cheaper gate — the ~12 semantic findings are the subagent's real job;
the ~10 mechanical ones are a `plan-check` tool's.

## Recommendations (ranked by cost-benefit)

0. **A `plan-check` mechanical pre-pass — SHIPPED** (`tools/plan-check.sh`
   + chapter-planner §5.5 Step 0): before the hostile review spawns, a
   deterministic pass greps the plan for bible-terms
   (`narration-names.md` never-on-page rows), bare `#NN` refs outside
   ledger/file context, PRE-LOAD gaps vs the writer's canonical
   Step-0 list (load-index ALWAYS-FULL/SKIM rows), and a missing
   risk-register. Live-verified on the ch-009 plan: caught 4 real
   PRE-LOAD omissions (style.md — ALWAYS-FULL, TALLY.md, glossary.md,
   materials-ledger.md) + the `Constraint #2` namespace fault; the
   subagent now hunts semantics only.

1. ~~Bound the verify loop at R2~~ — **already capped at 3 with
   cap-closure** (§5.5 Step 4); the residual is per-round cost, not
   the cap. *No change.*
2. ~~Scope the verify's load-set~~ — **R2+ already hunts the delta
   per spec**; only the R1-verify carries the full-set (by design as
   the backstop). The plan-check pre-pass shrinks what R1-verify must
   re-derive. *No change.*
3. **Measure first-pass quality, not just gate findings** — the
   planner's §5.4 self-audit is supposed to catch the easy classes
   pre-review; 20 findings got through. If ch-009's planner had
   front-loaded more, the loop converges at R1. *This is the same
   problem the writer-rewrite addressed — the planner needs its own
   conventions-lock (a `plan-ok` receipt like conventions-ok —
   constants derived, carrier-map pinned, custody locked BEFORE the
   hostile review).*
4. **Self-audit before review — DONE** (§5.5 Step 1): the spec now
   requires `plan-self-audit.md` filed before the review spawns; a
   review citing a not-yet-filed audit is a flag. *(Spec rule —
   mtime checks would be brittle; the order is the planner's
   discipline, the review's cite is the evidence.)*

## The honest bottom line

The system is doing its job — the hour bought a CRITICAL canon fault
caught at plan-price instead of prose-price. **It is not broken; it
is unbounded.** The design trades latency for correctness at every
layer, and that trade is real — but three specific loops lack the
bounding the rest of the system has (round-caps, scoped verify-sets,
front-loaded receipts). Those are fixable without weakening the
guarantee: the fixes bound the *tail*, they don't cut the *work*.

The alternative framing the data also supports: if the author wants
sub-30min planning, the honest answer is fewer hostile passes — a
thinner gate, not a faster one. That trade exists and it is the
author's call; this audit recommends bounding the tail, not thinning
the gate.

## Not checked

- Whether verify-R2 finds yet more new findings (in progress at
  audit-time — the round-count's tail-risk is live)
- The token-cost per round (file-sizes measured; tokens not metered
  by the engine)
- Whether the planner's other novels show the same first-pass
  quality profile (one run's data)
