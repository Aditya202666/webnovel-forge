---
name: design-gate
description: >-
  Hostile gate on the premise/design layer — the one decision that sets
  the novel's ceiling. Fresh-eyes subagents audit the premise as a unit
  (promise, MC engine, conflict economics, differentiation vs the corpus,
  register longevity, series destination) before canon commits and again
  at each volume boundary. Sibling to foundation-audit (which audits
  design *elements*); this gates the premise *as a design*. Use for
  "gate the design", "premise check", "is this book worth it",
  "design gate", "foundation gate".
---

# Design Gate — the premise verdict

> **Novel root:** all `story-bible/`, `work/`, and `exports/` paths are
> relative to the active novel in `novels/<slug>/` (pointer:
> `webnovel-forge/.active-novel`).
> **Load (canonical):** `.devin/skills/_shared/load-index.md`
> §`design-gate` — the index row binds.

The pipeline gates prose hard and premise never: a chapter gets six
hostile subagents; the decision that determines whether the book is
worth a thousand chapters gets "generate 3 options, pick one." This
skill is the correction — the design's day in hostile court, run by
agents with no stake in having designed it.

**vs. foundation-audit:** the foundation audit (story-director's tier)
judges design *elements* — cards, mechanics, entities — one verdict
each, filed by the prescribing layer. This gate judges the **premise
as a unit** — the thing the elements are for — by subagents that never
touched its creation. Both exist; neither covers the other's ground.

## When it fires

1. **Foundation lock** — after the design forges complete (blurb,
   theme, world, MC, antagonist, power system, style, arc-1 shape)
   and before the arc-1 outline commits. The first arc is the
   premise's first big spend; gating after it locks means gating the
   spend, not the premise.
2. **Volume boundary** — when the series plan adds or opens a volume,
   that volume's premise-shape runs the gate at volume scope.
3. **On demand** — "gate the design", "premise check", or when a
   director review keeps rediscovering the same structural complaint
   at chapter scale (three chapters whose weakest-3 trace to premise
   is a premise finding, not three chapter findings).

## Step 0 — Arm + load

Read the arming set: `meta.md` (promise + target reader) ·
`blurb.md` (the packaged promise) · `contract.md` (tags + reader
contract) · `themes.md` · `world/overview.md` · `characters/<mc>.md`
(the wound→want→need engine) · `arcs/growth-trajectory.md` (the
person-ladder) · `arcs/trajectory.md` (scale bands) · arc-1's
`arc-outline.md` if locked · `style.md` + `checker-config.md` (the
register pick) · the stocked corpus promise-lines (the INDEX rows +
blurb-equivalents of the corpus novels — `CORPUS`).

## Step 1 — Fan-out (hostile subagents, independent)

One subagent per axis. Each gets the load set, the hostile mandate
("assume the premise fails your axis; a PASS names the hunt that
failed to break it"), and **not** the other axes' findings:

| Axis | Hunts |
|---|---|
| **Conflict economics** | Does the premise *generate* recurring conflict for free, or must every chapter manufacture it? Name the engine: what structurally opposes the MC forever, what it costs him to engage, why it can't be solved once. A premise whose opposition is a queue of invented antagonists = THIN. |
| **MC engine longevity** | Does lie→want→need sustain ~100 arcs? Walk the growth-trajectory: which rung exhausts first, and does the ladder reach the destination or stall mid-way? A wound that heals by arc 3 with no successor = a book that ends early. |
| **Promise differentiation** | Set the blurb + premise beside each stocked corpus novel's promise. What does this book promise that the corpus doesn't already deliver? GENERIC verdicts name the mediocre default they're wearing (Excellence Bar applies at premise scale). |
| **Register longevity** | Can the pinned register survive ~1M words? The prose-window's "one chord" failure applied at design time: does the register have ≥3 honest chords (dread/tenderness/comedy/etc.) or one voice wearing hats? Does the POV's lexicon ceiling leave room to grow? |
| **Series destination** | Is there a bingeable series-question with a *destination* (not "more levels")? Name the chapter-range the question dies unanswered if pacing fails. A premise whose only pull is progression-numbers = treadmill. |
| **Premortem** | Write the three ways THIS specific book dies — at ch.50, ch.300, ch.800 — as concrete failure narratives (not generic risks). A premise whose three deaths are all "readers get bored" hasn't been thought about. |

## Step 2 — Tally + dispositions

Merge findings into the gate file. Every row resolves FIXED (the
owning forge re-runs to a spec — CARD-SPEC-style orders allowed) /
KEEP-with-reason (deliberate trade-off, argued) / FALSE-POSITIVE
(named evidence). Then the verdict:

- **LOCKS** — every axis PASS/KEEP; canon commits.
- **MEND-FIRST** — THIN rows exist: named prescriptions route to the
  owning forge; the gate re-runs on the delta (the span-gate recheck
  rule — `_shared/span-gate.md` — applies: ≤3 iterations then escalate
  with a choice-advisory block).
- **RETHINK** — any WRONG verdict or a premise that can't name its
  conflict engine: the design returns to the author with the evidence
  and the alternatives the audit surfaced.

## Output

`story-bible/design-gate.md`:

```markdown
# Design Gate — <novel> (run <date>, scope: foundation|volume-N)

Verdict: LOCKS / MEND-FIRST / RETHINK

## Per-axis
| Axis | Verdict | Worst finding | Prescription/route |
|---|---|---|---|
| conflict economics | PASS | — | — |
| MC engine | THIN | wound exhausts at arc-3; no successor-lie | personality-forge: add arc-4+ need |
| …

## Premortem (the three deaths)
- ch.50 dies by: …
- ch.300 dies by: …
- ch.800 dies by: …

## Fix-orders (routed to owning forges)
- <order> → <skill> · acceptance: <what re-audit checks>
```

At first run also land the `index/trackers.md` row for
`design-gate.md` (bible-root file convention — every root file
carries an index row).

## Rules

- **Author rule binds** — the gate argues; the author rules. A
  MEND-FIRST the author overrides locks with a `warrant:` line (their
  words) and a `waivers.md` row — the record survives even when the
  caution doesn't prevail.
- **Never self-grade** — the subagents are independent of each other
  AND of whoever produced the design artifacts; a gate run inside the
  context that designed the premise is void, not discounted.
- **The corpus is the calibration** — differentiation claims are
  argued against actual stocked novels, not the genre in the
  abstract. If no corpus is stocked for the novel's shelf, the
  differentiation axis reports `unanchored` — a documented gap,
  never a pretend verdict.
- **One file, forever** — `design-gate.md` is append-history: re-runs
  add dated sections; the verdict chain is the record of what the
  premise survived.
