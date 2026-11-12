# v2.0 Architecture Design

**Date:** 2026-11-11 · **Basis:** `v2-audit.md` (Phase 1) — every number
below is cited to it or to the live tree. **Goals:** chapter production
under 30 minutes AND chapters readers want to read — both
non-negotiable. This is a design, not a build order; Phase 3 rebuilds
one skill at a time against it.

**The stance:** the audit proved the floor is load-bearing (281 ledger
FIXEDs / 10 chapters, ~6% FP) and that the easy kills already landed.
What remains is architectural: serialized verification, findings-volume
remediation, ~12–15 author interactions, and an engagement signal that
is *designed but never collected*. v2.0 keeps every layer that earns
its cost and restructures how they run — **overlap, batch, budget,
demote** — rather than cutting the protection that works.

---

## 1. The <30-minute budget — allocated

**Honest definition first:** `T-active` = time from "plan ch.N" to
"SHIPS" counting machine work + author decisions *while the session is
live*. A parked chapter (author away) resumes from its filed state —
wall-clock grows, T-active doesn't. v1's ~2–4.5h includes unmeasured
author gaps; the delta gets measured forward from ch-011+.

| # | Block | v1 measured | v2 budget | The mechanism (not aspiration) |
|---|---|---|---|---|
| 1 | Direction | ~10m | **0m in-window** | already async — director files the brief at the previous chapter's closeout; planning starts with it on disk |
| 2 | Planning | 54–151m | **~6m machine** | planner assembles ONE batched decision-table (§3.2) from brief + pins + slot + repeat-offenders; `plan-check.sh` runs mechanical classes in seconds; **the single hostile review round overlaps the author's pick** (§3.3) — human latency absorbs the cold-context cost |
| 3 | Plan verify | inside planning | **0–8m worst** | mechanical `plan-check --verify-fixes` (exists); a cold verify round fires ONLY on load-bearing fixes (constants/mechanics rows) |
| 4 | Draft | 24–200m | **~12m** | pins-first loads (~15–25 effective); single-pass scene-by-scene from engine cards; 4 same-context rereads stay (cheap — they caught ~10 writer-only faults in ch-007); `draft-check.sh` seconds |
| 5 | Gate | 30–104m | **~15m** | mechanical seconds + **3 parallel hostile contexts on a shared check-bundle** (§5.2) — wall-time = slowest context, not the sum; fix phase; **findings-proportional recheck** (§5.3) |
| 6 | Scorer | ~15m | **overlapped** | spawns at fix-clean, concurrent with the recheck's ±15-line re-hunt; verdict lands with the gate's; text-drift past fix-regions flags `score-basis: ±N lines` honesty row |
| 7 | Closeout (sync + director + summarizer) | 20–30m | **async** | runs while the author reads — needed before *next* planning, not this ship-decision |

**The honest total:** ~33m machine on a clean run (plan 6 + draft 12 +
gate 15) — **the budget is ~30m when findings are low, ~45m when
findings land in the normal band, ~90m on boundary chapters** (phase
close legitimately fires bible-audit + health + refiner + phase-scorer
— measured cost that earns). The master prompt says prove where it
can't fit: **the binding constraint is the 3-context checker floor**
(~15–20min/cold read, measured in the latency audit — parallelized but
not removable without killing the never-trust guarantee) **and
findings variance** (a >40-finding chapter needs a recheck round;
recheck ≈ +8–15m). Both are named, measured, and bounded — not wished
away.

**Why findings-volume is the load-bearing variable:** the gate's cost
is remediation, not verification — 679 FIXEDs/10 chapters means
first-passes arrive faulted. v2.0's speed depends on the trend already
proven (136→57 as mechanical pre-passes front-loaded). Every speed
mechanism below assumes the front-loading continues: pins +
conventions-lock + plan-check + draft-check **are** the speed design.

---

## 2. The pipeline — same four parts, redefined

```
DIRECTION (async, filed at prior closeout)
  → PLAN (assemble → ONE decision-table → pick ‖ hostile review)
  → DRAFT (pins-first → single-pass → rereads → draft-check)
  → GATE (mech ‖ 3 contexts → fix → proportional recheck ‖ scorer)
  → ship-decision (author) → CLOSEOUT async (sync, scorer second if
    DECISION-EDGE, director brief, summarizer, session log)
```

The part-boundaries stay — they're the author's control surface (audit
A4: boundaries aren't the bloat; verification depth inside parts is).
What changes is how much work sits between them and how many times the
author gets asked.

## 3. Planning — the collapsed wave machine

### 3.1 What planning produces (unchanged in kind)

`chapter-spec.md` (beats + engines + surfaces + constants + **PULL
manifest**, §7.2) + `canon-pins.md` + `plan-notes.md` folded into the
review file. The spec remains the writer's contract and the checkers'
diff-source.

### 3.2 ONE batched decision-table (replaces ~9 sequential spine waves)

The two bundled passes (2026-11-10) already proved dimension-batching:
~15–18 waves → 2 tables with zero dropped decisions. v2.0 extends the
same mechanism to the spine: the planner composes the chapter
end-to-end (its job — it has the brief, pins, slot-map, prose-window
flags, repeat-offenders) and presents ONE option-table:

| Row | Decision | Options | Rec |
|---|---|---|---|
| Shape | macro-form (shape-legal) | 3–4 | ★ |
| Anchor | who/where opens | 3–4 | ★ |
| Beat chain | the whole chain as one pick — or beat-level override | assembled ± 2 alt spines | ★ |
| [P+] delta | the irreversible change | 3 | ★ |
| Ending/hook | hook-type (rotation-legal) | 3 | ★ |
| Texture rows | glimpse/soft/callback/b-plot touches | bundled | ★ |

The author picks the recommended spine, edits rows, or rebuilds beats —
one interaction instead of ~9. **The craft stays**: every row carries
PITQ/pace-class/pull-fields; the planner's recommendations are
beat-level argued, just presented batched. A row the author wants
unbundled unbundles on demand — batching is the default, never the
wall.

**What this preserves vs what it risks:** wave-picks are where creative
authorship happens (audit A4) — but the *decisions* are what matter,
not the serialization. Risk: an assembled table invites
pick-the-recommendation-everything rubber-stamping. Counter: the
hostile review now arrives *with* the table (§3.3) — the author picks
with the red team already in hand, which is strictly better informed
than today's pick-then-review.

### 3.3 The plan-gate — bounded, overlapped, never skipped

- `plan-check.sh` (mechanical) runs on every spec — seconds.
- **One hostile review round** — the fresh-eyes subagent that caught
  ch-009's CRITICAL canon-mechanics fault. It spawns **at
  decision-table presentation** and returns while the author picks:
  ~15min of cold-context hidden inside human latency → ~0 marginal
  T-active on a responsive author, and the review's findings
  disposition into the locked spec.
- **Verify = mechanical.** `plan-check --verify-fixes` (exists);
  a cold second round fires ONLY when a fix touches Constants/mechanics
  rows (the class where fix-propagation breeds new canon faults —
  ch-009's N-1..N-10 were exactly this).
- **No silent skipping.** Boundary chapters, new-mechanic specs, and
  DECISION-risk flags keep full scrutiny. The review's file is one
  `plan-review.md` (review + verify sections), not R1/verify-R1/R2
  sprawl.

### 3.4 Spec-size budget (the new outlier)

ch-011's spec = 56KB vs 23KB prose. Rules: **spec ≤ ~35KB advisory
budget**; Constants compress to derived tables (rates × timestamps,
not prose derivations); surface rows cap per scene; the "closed set"
rule stays. The gate gets a `SPEC_SIZE` advisory — count-over → the
planner declares the excess's justification, same discipline as
conventions-ok's honest bands.

## 4. Drafting — single-pass on the pin layer

- **Loads:** the pins-first contract stands (~10 FULL + SKIM-rows +
  RESOLVE trackers). v2.0 adds **load budgets** (§6) — the writer's
  effective set targets ~15–25 files.
- **Receipts stay, folded:** loads-used/conventions/rereads/claims/
  notes → `writer-runlog.md` sections (already merged; loads-used
  folds in too).
- **Rereads stay at 4** — same-context, minutes not rounds, proven
  catches (ch-007's ~10 writer-only-class faults). Not the cost.
- **draft-check.sh + plan-check residuals** post-draft — seconds.

## 5. The gate — same guarantee, bounded tail

### 5.1 What never changes

Mechanical floor (chapter-check + draft-check) · 3 parallel hostile
contexts (consistency / prose-integrity / pipeline-integrity) ·
disposition discipline (FIXED/KEEP/FP, no "minor") · fix-region
re-hunt (ch-010's R2 "my own fix" regression is the standing proof) ·
gate-diff config memory · audit.md consolidation.

### 5.2 The check-bundle (the contexts' load fix)

Today each checker re-loads the bible. v2.0: the gate-runner emits
`check-bundle/` once — spec + pins + draft + armed conf + the tracker
sections the spec cites + prior audit tail. Checkers **resolve pins +
resolve-on-cite** (same RESOLVE discipline as the writer's trackers);
the full ledgers are opened only on a thin pin, cited. Mechanism:
`TRACKER_MAP`/`resolve_tracker` already exists — the bundle manifest is
a file-list, not new machinery.

### 5.3 Findings-proportional recheck (the tail bound)

- Findings ≤ ~15 AND all mechanical-enumerable → **recheck = mechanical
  re-sweep only** (chapter-check + draft-check re-run, seconds) — the
  ±15-line fix-region re-hunt still runs for every FIXED row (regression
  risk is proven; the re-hunt is scoped and cheap).
- Findings > ~15 or semantic-heavy → one cold recheck round (the
  existing rule, bounded at 3 with **a severity floor**: residual
  rows all ≤ minor → escalate-as-clean with the rows logged, instead
  of ch-010's NOT-CLEAN-at-cap-3 on micros — the author still sees
  them, the loop stops).
- New canon from fixes still lands in trackers in-pass.

### 5.4 Conditional checkers (unchanged gating)

refiner (phase-close/4th/author), story-health (boundary/halfway/ask),
bible-audit (phase-close, compaction precondition). Evidence-backed
already (refiner ~5.5 FIXED/run — highest per-fire value).

## 6. Load model — budgets + the generalized demotion rule

The chapter-gate's demotion rule (zero-fires-3-chapters → demote)
becomes the system's uniform accretion-valve:

| Layer | Rule |
|---|---|
| Loads | every ALWAYS-FULL/SKIM row carries its fire-evidence; a row with zero `used-at` content for 3 consecutive runs demotes FULL→SKIM→RESOLVE. Re-arm on a miss. |
| Library mandates | the least-audited load (planner ≥4, writer ≥5, director ≥9 every run). Same rule: a library file uncited in 3 consecutive runlogs demotes to RESOLVE. |
| Gate rows | (existing) zero-findings-3 → draft-check |
| Artifacts | a produced file with zero downstream consumers for 3 chapters → producer's spec row demotes to on-demand |
| Author-asks | an ask whose answer is "recommended" >90% of the time → candidate for default-with-override |

**Per-role budgets:** writer ~15–25 files · checkers = bundle +
resolve-on-cite · director gets a SKIM-budget (~12 rows/files —
its ~25-file stack is the last unaudited load). The load-index stays
canonical; budgets live there.

## 6.5 The per-chapter artifact set (~11 files)

| File | Producer → consumer | Note |
|---|---|---|
| `chapter-spec.md` | planner → writer/checkers/scorer | merged spec incl. PULL manifest + Constants; ≤~35KB advisory |
| `canon-pins.md` | planner → writer/checkers | the fact-layer |
| `check-bundle.md` | gate-runner → checkers | the pinned load manifest (v2.0) |
| `plan-review-R*.md` (+`plan-verify-R*.md`) | plan-gate → writer (pins) | per-round evidence files (naming kept) |
| `writer-runlog.md` | writer → gate | the receipt file |
| `loads-used` | writer → LOADS/DECL/DOMAIN/WAIVER gates + pipeline-integrity | **stays flat** — folding it into the runlog costs ~6 consumer refactors for one file; churn-negative |
| `register-diff.md` | writer → checkers | corpus novels only |
| `blind-pairs.md` | gate-runner → scorer | corpus novels only |
| `sync.md` | writer → SYNC gate | tracker stamps |
| `audit.md` | gate → next chapter's REPEAT-OFFENDERS | consolidated ledger |
| `score.md` (+`score-second.md` cond.) | scorer → director | tripwire doc + calibration tail |
| `ch-NNN.txt` | the product | — |
| `first-pass-log.md` row | scorer → scores/ | append-only ledger row |

Retired by the mergers (already landed or folded above): plan.md,
render-pack.md, engines.md, claims-ok, beats-ok, rereads.md, notes.md,
bible-updates.md, conventions-ok, loads-used, audit/* scratch,
plan-self-audit, plan-verify-R*.

## 6.6 Author-interaction model — 3 checkpoints

| Checkpoint | When | Shape |
|---|---|---|
| **Direction** | prior closeout ("Plan the chapter?") | pick from brief's options |
| **Plan** | decision-table presentation | ONE batched table; hostile review arrives with it |
| **Ship** | gate+score verdict in chat | SHIPS / ruling / revise |

Everything else collapses: mid-wave "ask-first" stays only for genuine
unpinned canon (never a fake option); confirm-the-assembly dies (the
table IS the confirmation); per-part handoff asks fold into the three
checkpoints. **Pre-authorization is a documented opt-in** — "run
ch.N through" executes plan→draft→gate unattended and stops at the
ship checkpoint with the state filed; cost stated before accepted (a
plan the author never picked). Same waiver discipline as `PLAN: none`
— the ask moves the *when*, never the *whether*.

## 7. Engagement architecture — designed, verified, measured

The audit's core finding: engagement is **designed** (real machinery)
and **measured by nothing honest**. v2.0 closes the loop without
faking a gate.

### 7.1 Where engagement is DESIGNED (unchanged jurisdiction)

- **chapter-planner** — pull-design: PITQ/beat, pull-map, PACE
  [P+]/[P]/[T], payoff density, withhold map, hook rotation, sag-zone/
  payment-curve hunts. The novel's page-turn machinery.
- **chapter-writer** — line-level pull: engine QUESTION fields, craft
  rules, scene modules, register discipline.
- **story-director** — strategic: direction Rx, tempo, cast clock,
  growth lanes, prose-window mandate.
- **voice/personality/backstory-forge** — people-depth.
- **blurb-forge / publish-prep** — packaging promise.
- **style.md + corpus** — the register itself.

### 7.2 Where engagement is VERIFIED — the honest tripwire (new)

**`PULL:` manifest in the spec.** The plan already declares what it
believes will pull the reader (QUESTION fields, payoff beats, withhold
rows, the [P+] delta, the hook). v2.0 names the manifest explicitly —
the chapter's pull-ledger: each open-question raised, each payment
promised, the hook owed. **The gate diffs declared-vs-rendered** —
same mechanism as CE-engine-fidelity/PAYS (proven pattern): a pull
row declared-but-not-landed is a finding; "landed" is judged by the
prose-integrity reader inside its existing pass (semantic, one more
hunt — not a new context).

**Honest scope:** this is *conformance to the pull-plan* — verifiable,
enumerable, gate-able. It answers "did the chapter attempt its declared
pulls," not "did they work." Felt-success stays where felt-judgment
honestly lives (below). A gate that claimed to score engagement would
be exactly the fake instrument the master prompt forbids — the design
refuses it.

### 7.3 Where engagement is MEASURED — the smallest real signal

| Signal | Owner | Change |
|---|---|---|
| **AUTHOR-SCORE** | author | **enforced.** The metric of record goes from never-filled to chain-verified: ship-closeout requires a filled score or an explicit `author-deferred` stamp with a return-by chapter — like every other closeout artifact (CHAIN_GATE already checks presence; extend to non-placeholder/deadline). It's the only non-self-generated judgment in the system and it costs the author one number. |
| **prose-window** | director (fresh-eyes) | **promoted to the engagement time-series.** Its `## History` already logs verdict+flag per read — the trend line exists; director-brief's State read must cite the trend (2+ verdicts), and a STALLING/DRIFTING streak ≥2 is a named escalation to the author, not just Wave-0 evidence. |
| **scorer /100** | story-scorer | **demoted in writing to tripwire.** Keeps: weakest-3 feed, dim vocabulary, blind-pairs anchor, regression detection (±4 band, DECISION-EDGE). Loses: any claim to measure quality; score-trend ≠ evidence of reader-value; the <88 floor stays as a *revision trigger* (its real function) not a quality proof. |
| **PULL-delivery conformance** | gate (new, §7.2) | did the chapter attempt its declared pulls — binary per row, auditable. |
| **reader-signal.md** | feedback-analyzer | the post-launch lane — stays dormant until `work/feedback/` has content; the file contract is the designed home, unfaked. |

**What counts as evidence a chapter worked (the honest list):**
AUTHOR-SCORE (human judgment) · prose-window trend (hostile
felt-evidence) · pull-delivery conformance (attempt audit) · scorer
tripwire (regression alarm). Real-reader signal joins at launch.
Everything else is self-assessment and labeled as such.

## 8. Jurisdiction table — craft vs machinery

| Owns craft (engagement-bearing) | Owns machinery (conformance) |
|---|---|
| chapter-planner (pull/pacing/hooks) | chapter-gate (orchestration) |
| chapter-writer (prose/engines/register) | consistency-check, prose-integrity, pipeline-integrity, refiner |
| story-director (direction/growth/tempo/prose-window) | tools: chapter-check, draft-check, plan-check, gate-diff |
| voice/personality/backstory-forge (people) | trackers/ledgers/index/sync, bible-audit |
| blurb-forge, publish-prep (packaging) | session-logger, receipts, waivers, audit ledgers |
| style.md + corpus + reference-library | checks.conf + conf files, TRACKER_MAP |
| story-health §2d (holistic lens) | — |
| story-scorer (diagnostic vocabulary + tripwire) | — |

## 9. What dies / demotes / merges (audit verdicts → design)

| Action | Items | Evidence basis |
|---|---|---|
| **MERGE** | **deferred 2026-11-11** — tracker skills ×5, character quintet, macro-design + spatial trios: none are on the per-chapter hot path (tracker specs resolve at sync-write only); the physical merge (5 ledgers) already landed. ~830+1,251 doctrine lines saved vs a real compression-risk on domain rules — revisit when a hot-path skill consumes them | shared skeletons, but low run-rate = low prize |
| **DEMOTE** | feedback-analyzer → dormant-until-published (landed: SKILL header marks it; re-arms on first `work/feedback/` content) | no signal exists to analyze |
| **KEEP (audit DEMOTE reversed)** | bible-merge.sh — selftest-covered, never on the hot path, future novels need it; deleting a working tool costs more than it saves | fixture-bearing, zero run-cost |
| **KEEP** | forge-optimizer — produced the 11-09 corpus; the v2 loop may absorb its job but its telemetry consumer (session-logger) is already cheap | — |
| **RESTRUCTURE** | wave serialization → one decision-table (§3.2); plan-verify loop → mechanical (§3.3); checker loads → bundle (§5.2); recheck → proportional (§5.3); scorer → concurrent (§1 row 6); closeout → async (§1 row 7) | §1 budget |
| **KILL** | nothing item-level (audit §10) — all removals here are structural | the two prior sweeps burned the dead wood |
| **ADD** | `PULL:` manifest rows + delivery-diff (§7.2); AUTHOR-SCORE enforcement row; load budgets + generalized demotion (§6); spec-size advisory (§3.4) | §7, §6 |

## 10. The canon-safety floor (the never-cut list)

The design removes **time and serialization**, never protection:

mechanical gates · pins · 3 parallel hostile contexts ·
pipeline-integrity (fabricated-receipt class is proven-real) ·
fix-region re-hunt · disposition discipline · gate-diff · sync ·
bible-audit cadence · the plan hostile-review round (overlapped, not
removed) · selftest.

If a <30m run ever means one of these didn't fire, the run is
invalid — that's stated in the design because it's the temptation the
budget creates.

## 11. Risk register

| Risk | Likelihood | Mitigation |
|---|---|---|
| Batched table → rubber-stamp picks | med | hostile review arrives with the table; alternates carry argued trade-offs; choice-advisory stays on the locked spec |
| Overlapped review returns late (author picks before it lands) | med | findings disposition on arrival; load-bearing faults re-open the spec before drafting (existing stale-plan rule) |
| Proportional recheck misses fix-collateral | low-med | fix-region ±15-line re-hunt is unconditional; mechanical re-sweep always runs; the >15-finding path keeps cold recheck |
| Concurrent scorer reads text that recheck edits | low | fix-region-only edits post-fix-clean; drift past regions → `score-basis` honesty row; >30% changed → re-score (existing rule) |
| Check-bundle starves a checker's context | med | resolve-on-cite is the escape — thin pin → open the section, logged; a starving-bundle pattern is itself a finding |
| Spec-size budget gamed | low | advisory not hard-cap; justification declared like honest bands |
| Async closeout drifts (brief stale by next plan) | med | brief must land before next planning — BRIEF_GATE already enforces target-currency |

## 12. Migration + Phase-3 order + measurement

**Order (highest-cost first, strictly sequential, commit each):**
1. `chapter-planner` — batched decision-table + bounded plan-gate +
   spec budget (biggest single block: 54–151m)
2. `chapter-gate` — check-bundle + proportional recheck + scorer
   concurrency
3. `chapter-writer` — load budget + loads-used fold + residual receipts
   (**landed as no-op 2026-11-11:** the writer already conforms —
   pins-first loads, single-pass, 4 in-context rereads, receipts merged
   11-10. loads-used stays a flat file: ~6 consumers grep it
   (LOADS/DECL/DOMAIN/WAIVER gates + pipeline-integrity); the fold's
   blast radius exceeded its saving. Load budgets land via load-index
   step 6, not the writer skill.)
4. `story-scorer`/`story-director` — concurrent spawn, tripwire docs,
   AUTHOR-SCORE closeout row, window-trend cite
5. `tracker-spec` merge + dormant demotions (bible-merge archive,
   feedback-analyzer dormancy, forge-optimizer decision)
6. `_shared/load-index` — budgets + demotion rules written in

**Migration:** ch-011 is mid-plan — v2 changes land between chapters
on the live novel (ch-011 ships on v1.x; first v2 run is ch-012) or on
untitled-novel first if its state allows. Every change: replan →
smallest diff → selftest green → measure delta → commit.

**Measured per change (the delta ledger):** T-active per phase
(chapter-cost.sh) · loads-used count · findings count · spec KB ·
AUTHOR-SCORE fill-rate · pull-delivery conformance · score-file trend.
Re-mine skill-scorecard at each phase close. The goal-state proof:
a routine chapter gated clean inside ~30m T-active with AUTHOR-SCORE
filled and a PULL manifest fully dispositioned.

## 13. Failure-modes check

- **Rubber-stamp:** the design deletes serialization and overlap-hides
  verification — it removes no gate that has fired. Every retained
  layer cites its FIXED evidence; every removed structure cites
  zero-fire/dup evidence.
- **Burn-down:** the never-cut list (§10) is explicit; the checker's
  cold-context guarantee survives intact — subagents stay for the
  semantic residue (audit A2's lean, followed).
- **Conformance-capture:** §7 is the honest answer — pull-delivery is
  conformance-to-declared-intent (gateable), felt-judgment stays with
  the human (AUTHOR-SCORE, enforced) and the hostile reader
  (prose-window, promoted). No fake engagement gate exists anywhere
  in this design; the "smallest real signal" is collected, not
  invented.
