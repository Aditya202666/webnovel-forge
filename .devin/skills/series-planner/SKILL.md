---
name: series-planner
description: >
  Plan multi-volume webnovel series — the series-question engine, the stakes
  ladder, cast-freshness rotation, cross-volume payoff accounting, and fatigue
  management. Plans at volume resolution only; every entity it names delegates
  to its owning skill. Output locks through the span gate. Use for "series",
  "multi-volume", "book 2", "sequel", "series planning", "volume".
---

> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready. The doctrine shelves that bind this skill:
> `story-craft/arc-shapes.md`, `story-craft/cast-timing.md`,
> `story-craft/reader-promises.md`, `story-craft/thread-generators.md`,
> `story-craft/character-growth.md`, `story-craft/pacing-and-tempo.md`,
> `narrative/serial-craft.md`.

# Series Planner: the hundred-chapter horizon

> **Novel root:** all `story-bible/`, `work/`, and `exports/` paths are relative to the active novel in `novels/<slug>/` (pointer: `webnovel-forge/.active-novel`).
> **Load (canonical):** `.devin/skills/_shared/load-index.md` §`series-planner` — the index row binds.

The series layer is where a thousand-chapter book lives or dies — and
the layer where generic escalation kills it. This skill's job is not
"each volume is bigger"; it is keeping four engines fed for the entire
run: the **series-question** (what readers binge for), the **stakes
ladder** (what each volume genuinely re-prices), the **cast engine**
(who rotates, promotes, departs — freshness at volume scale), and the
**payoff ledger** (which promises land in which volume — reforwarded
capital accounted for, never just accumulated).

**Generation discipline (author-locked 2026-10-07):** series options vary on
the *escalation axes* — **stakes ladder** (what gets bigger per volume:
scope/scale/opponent-tier/personal-cost — typed deltas, never "same but
bigger"), **the series-question** (the
engine's promise that stays open across all volumes — the thing readers
binge for), **per-volume answer-shapes** (what each volume resolves vs
reforwards), **the cast-freshness plan** (who joins/leaves/promotes across
volumes). Every option carries the concrete volume-arc only that reading
produces. When options collapse to "more of the same but bigger," STOP
and ask.

**Choice advisory (author-locked 2026-10-16):** every wave presented to
the author carries an `ADVISORY:` block from a fresh-eyes subagent that
didn't generate the options (`_shared/choice-advisory.md`); the locked
`series-plan.md` records `advisory: followed / declined (<why>)` per
wave.

**Delegation rule (author-locked 2026-10-07):** series-planner plans at
volume resolution only — every entity it names (a new faction, region,
villain, system) gets handed to its owning skill mid-process (org-forge,
world-forge, antagonist-forge, arc-planner for per-volume breakdown).
A series plan that names an entity without delegating it is an orphan-
factory.

## Inputs (Step 0)

- **Current volume/arc** (where the story is now) — `chapter-pipeline.md`,
  `director-state.md`, the filed arc-compass
- **Director residue** — `story-bible/director-brief.md` arc-compass
  sections + `director-state.md` promise board: which promises
  outlive this volume become next-volume spine candidates
- **`arcs/growth-trajectory.md`** — the person-ladder: the series plan
  confirms which rung each volume owns (the growth engine is the real
  series spine; the volume list is its schedule)
- **`reveal-plan.md` + `foreshadowing.md`** — the cross-volume
  mysteries: which rows pay in which volume, which must *not* pay yet
- **`prose-window.md` + `director-notes.md`** — what the prose is
  actually doing (sameness flags at chapter scale become cast-freshness
  requirements at series scale)
- **Total planned volumes** + **series type** (or let the forge suggest
  based on the story)
- `index/INDEX.md` + `index/arcs.md` (the cross-arc registry)

## Wave 1: Series Structure + the Series-Question

Generate **3 series structure options**:

- **Escalating** — each volume raises the stakes (bigger threats, higher costs, wider scope)
- **Cyclical** — each volume follows a similar pattern (same structure, different content — common in progression fantasy)
- **Deepening** — each volume goes deeper into the same conflict (more layers, more complexity, more nuance)
- **Expanding** — each volume widens the scope (new locations, new characters, new factions)
- **Contracting** — each volume narrows the focus (from epic to personal, from world to character)
- **Transforming** — each volume fundamentally changes the story (genre shift, perspective shift, world shift)

Every option must name its **series-question** and its **exhaustion
estimate**: "this question sustains ~N volumes before readers stop
needing the answer." A structure whose question dies at volume 2
fails Wave 1 no matter how good the shape is — the span gate hunts
it as a causality finding.

## Wave 2: Volume-Level Planning

For each volume, generate:

```markdown
## Volume [N]: [Title]

### The volume's delta (typed — never "bigger")
- Escalation type: <scope | opponent-tier | personal-cost | theme-depth |
  proximity-to-destination> — one primary, named
- What gets *worse*, not just bigger: <the cost that escalates>

### Arc Structure
- Arc type: [rising action / climax / resolution / transition / custom]
- Chapters: [N]
- Central conflict: [what this volume is about]
- Stakes: [what's at risk — should escalate from previous volume]

### Growth rung (confirms arcs/growth-trajectory.md)
- Entry lie → exit lie: <the traverse this volume owns — the ladder's
  rung, not a new invention>
- The person-change this volume renders: <what can't unhappen inside him>

### Payoff accounting (the reforward ledger)
- Pays: <which reveal-plan / foreshadowing / promise-board rows land
  this volume — by row>
- Reforwards: <which capital-promise rows carry out, and INTO what —
  a reforwarded promise must name the bigger thing it re-aims at>
- Opens: <new promises this volume is licensed to plant>

### Cast freshness (mandatory — the rotation engine)
- Joins: <new faces this volume needs — delegated to owning skills>
- Promotes: <background faces stepping up>
- Departs/rotates: <who leaves — death, departure, fade — and what the
  reader loses by it (a rotation that loses nothing isn't a rotation)>
- Risk: <which face the readers most need — flag if this volume leans
  on them past their arc's expiry>

### World Development
- New locations: [where the story goes]
- New factions: [who's introduced]
- World changes: [how the world evolves]
- Power progression: [how the power system advances]

### Theme Development
- How the central question evolves: [deeper, challenged, answered, complicated]
- New thematic threads: [what's added]
- Resolved thematic threads: [what's concluded]

### Reader Experience
- Emotional arc: [the volume's emotional journey]
- Peak moment: [the chapter/moment readers will remember]
- Cliffhanger: [how the volume ends — the hook into the next volume]
- Reader payoff: [what the reader gets for sticking with the series]
```

## Wave 3: Cross-Volume Continuity

### Continuity Threads (generate 3-5)
- **Character threads** — arcs that span multiple volumes (a character's growth across the series)
- **Relationship threads** — dynamics that evolve across volumes (a relationship that deepens or fractures)
- **Mystery threads** — questions that span multiple volumes (the big mystery that drives the series)
- **World threads** — changes that accumulate across volumes (how the world transforms)
- **Theme threads** — ideas that develop across volumes (the central question evolving)

Every cross-volume thread lands as a `reveal-plan.md` or
`world-threads.md` row at plan-lock — a thread that exists only in
the series plan is a thread the trackers can't defend.

### Escalation Plan (generate 3 options)
- **Stakes escalation** — how each volume raises what's at risk
- **Power escalation** — how each volume raises the power level (for progression stories)
- **Scope escalation** — how each volume widens the story's scope
- **Emotional escalation** — how each volume deepens the emotional stakes
- **Complexity escalation** — how each volume adds layers to the conflict

### Reader Retention (generate 3 strategies)
- **Volume-end hooks** — how each volume ends to keep readers coming back
- **Cross-volume mysteries** — questions that span volumes to maintain curiosity
- **Character investment** — how to keep readers invested in characters across volumes
- **Payoff schedule** — when to deliver payoffs to maintain satisfaction —
  audited per volume: a volume paying zero armed promises is a retention
  finding, not a quiet stretch
- **Fatigue management** — how to prevent reader burnout across hundreds of
  chapters (register rotation at volume scale, rest-volume cadence, the
  prose-window's sameness flags read as series-scale evidence)

## Wave 4: Series-Level Checks (the self-audit — receipted)

Runs as a written self-audit (`story-bible/series-plan.md ## Self-audit`,
one row per check, evidence named — the span gate's Step 1):

- [ ] **Stakes escalation** — does each volume raise the stakes? (not just repeat them)
- [ ] **Character growth** — does the protagonist change across volumes? (not just get stronger — the trajectory's rungs confirm)
- [ ] **World evolution** — does the world change across volumes? (not just stay the same)
- [ ] **Theme development** — does the central question evolve? (not just repeat)
- [ ] **Continuity** — are cross-volume threads maintained AND ledgered? (a thread with no tracker row is dropped by definition)
- [ ] **Pacing** — is the series pacing sustainable? (not too fast, not too slow)
- [ ] **Reader retention** — does each volume end with a reason to continue? (not just a cliffhanger — a reason to care)
- [ ] **Destination** — does the series plan name where the book ends, and does every volume's delta move toward it?
- [ ] **Premise fit** — does the plan still serve the design-gate's verdict (a series drifting off its locked premise = the plan or the premise is wrong; say which)
- [ ] **Mechanical rows (added 2026-11-09 — deterministic; a grep
  convicts these before the span gate does):** every Pays/Reforwards
  cite resolves to a real `reveal-plan.md` / `foreshadowing.md` /
  promise-board row · every named entity resolves through `index/` or
  carries a delegation line · volume `Chapters:` ranges don't overlap
  · no bare `#NN` refs (cite `vol-NN` / `arc-NN` / `ledger-#NN`).

## Step 5: The Span Gate (mandatory — author-locked 2026-10-16)

The assembled series plan locks only through `_shared/span-gate.md`
(series tier): a hostile fresh-eyes subagent hunts causality,
material-check, contract accounting, person-change, irreversibility,
sibling fit — plus the series-tier list: series-question longevity,
cast-freshness engine, typed escalation deltas, destination. Findings
disposition FIXED/KEEP/FP; the plan carries
`SPAN-GATE: clean after N round(s)` in its header. A series plan
without the line is advisory texture, not a locked plan.

## Series Plan Template — `story-bible/series-plan.md`

```markdown
# Series Plan: [Series Title]
SPAN-GATE: <clean after N rounds / escalated> · advisory dispositions on file

## Overview
- Total volumes: [N]
- Series type: [escalating / cyclical / deepening / expanding / contracting / transforming]
- **Series-question:** [the binge engine] — exhaustion estimate: ~N volumes
- **Destination:** [where this ends — the shape of done]
- Series arc: [the overarching story]

## Volume Breakdown
[For each volume, use the Wave-2 template above — delta, growth rung,
 payoff accounting, cast freshness mandatory]

## Continuity Threads → tracker rows landed
| Thread | Type | Spans volumes | Tracker row | Status |
|--------|------|--------------|-------------|--------|

## Escalation Plan (typed deltas per volume)
## Reader Retention (incl. payoff audit per volume)
## Self-audit receipt
## Changelog
```

Register the artifact: `index/trackers.md` row + `INDEX.md` amendment.

## Chaining

After series planning, suggest:
- (a) "Plan the next volume's arc?" → arc-planner (its compass reads the
  volume's delta + rung as inputs, not inventions)
- (b) "Create a character for the next volume?" → character-planner
- (c) "Create a location for the next volume?" → location-forge
- (d) "Check the current arc's completion?" → arc-planner §5 (the closure gate)
- (e) Volume-boundary runs trigger **design-gate** at volume scope — the
  new volume's premise-shape gets the same hostile pass the foundation got

## Rules

- Each volume must escalate — if the stakes don't rise, the series stalls
  — and the escalation must be **typed**: a volume whose delta is
  "the same conflict, stronger" is reforwarded, not escalated
- The protagonist must grow across volumes — the growth-trajectory's
  rungs are the schedule; a volume owning no rung is treadmill
- The world must evolve across volumes — not just stay the same backdrop
- Cross-volume threads must be tracked — a thread dropped is a reader lost
- Each volume must end with a reason to continue — not just a cliffhanger, but a reason to care
- The series must have a destination — even if it's far away, the reader must feel it's going somewhere
- Don't plan too far ahead — webnovels are serialized; leave room for reader feedback and inspiration
