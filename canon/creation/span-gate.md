# The Span Gate — shared protocol (author-locked 2026-10-16)

The chapter-planner's plan-gate (§5.5: hostile fresh-eyes review →
disposition → verify, capped at 3 iterations) generalized to **every
planning artifact above chapter scale** — series plans, arc outlines +
compasses, phase docs. A span artifact that locks unreviewed ships
its faults into every chapter downstream of it; the upstream plan is
where a defect is cheapest and most dangerous.

## Why this exists

The pipeline gates prose hard and plans lightly: chapter-planner's
plan-gate is mandatory; the phases, arcs, and volumes that decide
*what* gets planned had no equivalent. A wrong spine at arc scale is
a hundred correctly-executed wrong chapters.

## The procedure

Runs identically at every tier — only the load list and the artifact
change:

1. **Self-audit first** — the producing skill convicts its own
   artifact before the hostile pass (the planner's own hunts written
   to a receipt file — `plan-notes.md` at chapter scale; the
   span equivalent lives beside the artifact). **The deterministic
   pre-pass runs first (added 2026-11-09):** where the tier's
   mechanical check exists (`tools/plan-check.sh` at chapter scale —
   bible-terms, bare `#NN` refs, PRE-LOAD completeness, risk-register
   presence), it runs before the prose hunts — a fault a grep can
   convict never costs a subagent round (~10 of ch-009's 22 review
   findings were mechanical classes; a span-tier analog is owed).
2. **Hostile review subagent** — fresh eyes, cold context, no shared
   memory with the producer. Standing mandate: assume ≥1 fault exists;
   a clean pass must name the hunts that failed to break it. The
   reviewer gets the artifact + the load set the producer declared +
   the trackers the artifact cites — and NOT the producer's own
   self-assessment beyond the receipt file's existence. **The review
   file names the receipt file it audited (added 2026-11-09):** a
   review filed before the self-audit receipt exists is a flag —
   self-audit-first is checkable by file timestamps, not posture
   (ch-009's receipt landed after its R1 review).
3. **Findings + dispositions** — every row resolves to FIXED /
   KEEP-with-reason / FALSE-POSITIVE-with-evidence. Nothing flag-only;
   "minor" is not a disposition. Findings write to a review file
   beside the artifact (`arc-gate-review.md`, `phase-gate-review.md`,
   `series-gate-review.md`).
4. **Recheck** — a different agent than the fixer re-verifies each
   row; fixes get re-hunted for adjacency faults (a span fix that
   contradicts a locked sibling phase is the adjacency fault at this
   tier).
5. **Cap 3 iterations** — unresolved after three loops escalates to
   the author with the surviving rows + a `canon/creation/choice-advisory.md`
   block on the contested picks.

## What the span tiers hunt (the shared list + tier adds)

Every tier: **causality** (each unit earns its place — and-then joints
at span scale are phases that could swap order without loss) ·
**material check** (can the owed threads/beats supply the declared
capacity — the PACE-THIN test generalized: a span whose spine can't
fill its chapters fails upstream) · **contract accounting** (which
contract rows the span pays, starves, or defers — zero-payment spans
fail) · **person-change** (what the MC's traverse owes the span —
a span with no rung-evidence is treadmill) · **irreversibility**
(name the delta that can't unhappen — a span that ends where it
started is a stall at scale) · **sibling fit** (against the locked
artifacts above and below it — a phase contradicting its arc-outline
row, an arc contradicting the trajectory's exit-lie, fails).

Tier-specific:

- **Series plan** — the series-question survives N volumes (name the
  volume it exhausts); cast-freshness engine runs (who rotates, when);
  escalation isn't "same but bigger" (each volume's delta is typed:
  scope/opponent-tier/personal-cost/theme-depth); destination exists.
- **Arc outline/compass** — spine threads are load-bearing (each one
  re-derives at phase scale); the arc's promise-loop declared (little-p
  promise, pay point, re-aimed capital-P); grafts named and priced.
- **Phase doc** — the phase's job is one sentence and it isn't the
  arc's whole job restated; the halfway drift-check is schedulable;
  cast/entity needs cascade to lookahead rows with deadlines.

## Receipts

The locked span artifact carries its gate line:
`SPAN-GATE: clean after N round(s) — review: <file>` or
`SPAN-GATE: escalated <date> (N rows open)`. An artifact without the
line shipped ungated — a pipeline-integrity finding at the next
chapter gate, same class as a missing plan-gate.
