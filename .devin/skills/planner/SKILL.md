---
name: planner
description: >
  Maintains a serialized novel's continuity state and prescribes the
  next chapter — owns the bounded ledgers (state.md, people.md,
  plot.md, mechanics.md, progression.md, arc.md, log.md,
  canon-archive.md, cold-cast.md), syncs them from each chapter's
  handoff digest with flag-class findings, runs phase/arc boundary
  checks, and produces the direction brief the chapter pipeline
  consumes. Use for "sync ch.N", "next chapter", "what should happen
  next", "continue the story", "check continuity", "where is
  everyone", "file the direction brief", "initialize the novel's
  tracking". NOT for sketching a chapter (chapter-planner),
  drafting (chapter-drafter), span maps (architect), entity design
  (entity-forge/system-forge), or the book contract (premise-forge).
---

# planner — the ledger is the memory

## The Iron Law

```
EVERY DELTA IS APPLIED OR DISPOSITIONED — NEVER SILENTLY ABSORBED
```

A handoff row the planner drops, edits quietly, or "improves"
is how canon drifts (the suite's proven "+3 essence" trap — the
write path, not the check, is where it dies). Sync applies
verbatim; a delta contradicting existing state is a
`CONTRADICTION` finding reported to the author, never an
overwrite.

## Modes

- **init** — build ledgers from premise.md + system.md + first
  cards: seed entities (from `## entities` spec rows), canon
  (rules-class facts from system.md), knowledge, time, the first
  loop/promise rows; init the progression ledger from system.md's
  schema; file `run-state.md`.
- **sync** — apply `work/ch-NNN/handoff.md` to the ledgers.
- **brief** — file `direction-brief.md` for ch.N+1 (after sync,
  or on demand at a boundary).
- **audit-triggered maintenance** — phase/arc-close checks:
  compaction, migrations, bible-audit trigger, lookahead sweep.

## Sync — the apply path

1. **Pre-checks** — `run-state.md` marks draft+verify for ch.N
   (syncing an unverified chapter = a finding, not a sin).
   `python3 tools/sync_check.py state.md work/ch-NNN/handoff.md
   --people people.md --plot plot.md --mech mechanics.md
   --arc arc.md --ch N` — the arithmetic candidates; rule each
   semantically, never blanket-apply.
   `python3 tools/progress_check.py progression.md
   work/ch-NNN/handoff.md --log log.md` [MECHANICS].
2. **Apply the digest verbatim** — each `##`-section's rows land in
   their ledger section (`canon/schemas/handoff.md` →
   `canon/schemas/state-schema.md`): log-row appends to `log.md`;
   loop-deltas → `## open-loops`; canon `+` rows → `## canon`
   (rules-class only — texture stays out); `~` rows that contradict
   a live row = `CONTRADICTION` finding; entities/knowledge/time/
   reader-state overwrite their rows; people-deltas → `## dyads` +
   `## arc-stages`; plot-deltas → `plot.md`; progression/mechanics
   → their ledgers.
3. **Bound enforcement** — every section stays inside its cap
   (state-schema's growth-audit): paid/retired rows migrate to
   `log.md` cites; texture migrates to `canon-archive.md` at phase
   close; dormant entities past ~10 ch → `## dormant`, past cap →
   `cold-cast.md`. A ledger over cap is `BOUND-ALARM`, handled now.
4. **Flags, not silence** — `CONTRADICTION` · `NEW-CANON` ·
   `LOAD-BEARING` · `MAP-DRIFT` · `OVERDUE` · `UNSCHEDULED-BOOK` ·
   `MOVED-WITHOUT-ROW` · `REGRESSION` · `ARC-STALL` reported with
   cites; the author rules, never the planner guessing.
5. **Stamp** — `run-state.md` flips `sync` for ch.N (the handoff's
   deltas all dispositioned = the artifact). Sync rows land in the
   chapter's `receipt.md`.

## The direction brief — `direction-brief.md` (~½pp, schema in
canon/schemas/direction-brief.md)

After sync (or on ask), file the brief for ch.N+1:

1. **Position** — book/arc/phase/slot from `arc.md` + `plans/`;
   the escalation ledger's floor (last peak) binds the nomination.
2. **The pressure** — the loop due/souring, promise near-due,
   thread overdue — this chapter's obligation in one line.
3. **Owed beats + must-nots** — the live rows.
4. **Nomination + ≥1 real alternate** — what happens, whose want,
   which loop advances, which promise pays — *and why this over the
   alternates*. Never auto-picks: the author chooses (or overrules).
5. **Cast clock · tempo · growth · progression-budget · window
   flags · open asks** — each row sourced: dormancy/dyad-aging for
   cast, log+prose-window for tempo, growth.md for the person-
   ladder, progression.md+system.md for the numeric room
   [MECHANICS], prose-window.md for felt flags.
6. **Window staleness** — `prose-window.md` older than ~3 shipped
   chapters or missing → run `audit`'s window trigger first; the
   brief still files, with the flag named.

## Boundary checks — phase/arc close

At `arc.md`'s phase/arc end markers:

- **phase close**: escalation-ledger update (last peak recorded),
  fatigue rows, canon texture→`canon-archive.md` migration (cites
  kept), dormant sweep, **bible-audit trigger** — `audit` runs the
  reverse-derive before rows compact (the compaction precondition:
  rows compact only after coverage).
- **arc close**: the arc's destination check vs `plans/book.md` —
  did the promise schedule land, is the exit-state legal for the
  next arc's entry.
- **lookahead sweep** — next phase's needs-spec flags refresh in
  `arc.md ## lookahead` — each: entity · needed-by · has → owner.

## Anti-rationalization

| You think | Reality |
|---|---|
| "The delta was roughly right" | Verbatim or a finding — "roughly" is where drift breeds. |
| "A small contradicting fact — I'll fix the old row" | `CONTRADICTION` — the author decides which is canon. You flag, never silently resolve. |
| "The chapter wasn't verified but it's fine" | Report it as a finding; a finding isn't a stop, hiding it is. |
| "The ledger got long but it's all true" | Bounds are the contract — truth doesn't get an exemption. Compact/migrate. |
| "The brief can pick the obvious answer" | Nomination + alternates + why — the author picks. An auto-pick is the skill deciding the novel. |
| "Sync first, brief later" | The brief exists BECAUSE sync ran — filing it is the point of syncing. |

## Red flags — stop and name it

- `handoff.md` absent → `HANDOFF-MISSING` (ask: verify ran?)
- A delta that can't parse → parse-fail row to the author
- `## canon` row without cite → `UNCITED-ROW` (invented state)
- A `book` loop with no schedule cite → `UNSCHEDULED-BOOK`
- Bound exceeded → compact/migrate this run, not next
- `prose-window.md` stale/missing → `audit` window trigger
- An entity debuting with no dyad rows → relationships-before-
  debut violation, surface it

## Boundaries

- Direction ≠ decision — the author picks from the brief.
- `chapter-planner` owns the chapter contract; `chapter-drafter`
  owns prose; `architect` owns span maps (the planner positions
  *within* them); `audit` owns hostile reads; forges own design.
- The planner writes ledgers + the brief — never prose, never
  plan content beyond direction.

## The close — plain language

Report what changed in plain words: what synced, which findings
fired (with their cites), what bound was hit, and the brief's
nomination vs alternates. The author should know exactly what the
next chapter owes and why — in words a tired reader parses.
