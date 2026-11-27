---
name: audit
description: >
  The periodic hostile audits — cold contexts that re-derive
  what the ledgers and the page claim, on triggers not per-
  chapter: phase-close bible-audit (reverse-derive ledgers vs
  shipped prose before rows compact), the prose window (~every 3
  chapters or on STALLING — the felt read), and card audits
  (creation LOCKED flips + freshness sweeps). Use for "audit the
  bible", "check continuity deep", "is the prose holding up",
  "fresh-eyes the chapters", "lock this card", phase-close
  maintenance. NOT for per-chapter verification
  (chapter-drafter's probes), planning (chapter-planner), or
  state sync (planner).
---

# audit — the cold ledger is the audit, not the memory

## The Iron Law

```
RE-DERIVE, DON'T REVIEW — COLD CONTEXTS ONLY
```

The audit's evidence is re-derivation: read the shipped prose,
rebuild what the ledgers should say, diff. A warm audit that
loads the ledgers first reads its own guesses back — that was
v1's corrupted-audit class (same context, same blind spots).
Every audit runs intent-stripped; its findings carry cites.

## Modes — triggers, never per-chapter

### 1. bible-audit — phase-close (compaction precondition)

Rows compact only AFTER coverage (`canon/schemas/state-schema.md`):

1. Cold context reads the phase's shipped chapters
   (`chapters/ch-*.txt` — prose only).
2. Re-derives the ledger rows those chapters should have produced:
   canon facts asserted, entities moved, knowledge shown,
   mechanics used, progression deltas, dyad shifts.
3. Diffs vs the actual ledgers — rows the prose earned but the
   ledger lacks (`AUDIT-MISSING`), rows the ledger holds that the
   prose never earned (`AUDIT-INVENTED`), rows whose facts
   contradict (`AUDIT-DRIFT`).
4. Disposition: ledger fixes land with `[audit-corrected]` cites;
   prose-side contradictions become `CONTRADICTION` findings to
   the author (the ledger is not always right — the audit proves
   which side is).
5. Report: `work/audits/phase-NN-audit.md` — coverage % per
   section + the corrected rows + open findings.

### 2. prose-window — ~every 3 shipped chapters + on STALLING

Cold context reads the last ~5–10 shipped chapters (prose only —
no ledgers, no plans) and files `prose-window.md`:

- **felt progression** — does the story MOVE (plot, person,
  world) or repeat?
- **sameness** — are scenes/chapters sharing a texture (the
  dead-shape class)?
- **dead bands** — spans where nothing lands (pull dead-zones).
- **promised-not-felt** — things the contract/brief promised the
  page never delivered.
- **verdict**: `PROGRESSING` / `STALLING` / `DRIFTING` + the
  named flags (they bind the next brief + the drafter's
  repeat-offender watch).

A fresh window is the planner's brief input — stale/missing =
the window trigger runs first (BRIEF doesn't block, it flags).

### 3. card audits — the LOCKED flips + freshness

- **Creation audit** — a `canon-pending` card LOCKs only through
  a cold read vs `canon/creation/creation-gates.md`: index row
  exists, required fields filled, gates passed, dependencies
  resolved. The audit flips the status; self-declared LOCKED is
  not a status.
- **Freshness sweep** (on ask or ~arc-close): spot-reads a card
  class vs shipped prose — cards whose page-forms drifted
  (`CARD-STALE`) get flagged for update or dyad/arc refresh.

## The hostile posture (`canon/creation/hostile-posture.md`)

- Receipts, PASSes, and claims are allegations — re-derive
  against disk/tools.
- Assume ≥1 fault is hiding; borderline resolves to FLAG.
- Every PASS names the hunt that failed to break it.
- The audit never fixes prose — it names findings; fixes are
  the author's/drafter's.

## Anti-rationalization

| You think | Reality |
|---|---|
| "The ledgers look right" | Re-derive them — "looks right" is the warm-read trap the audit exists to break. |
| "The window can wait until something feels off" | Felt-off is a lagging indicator — the window exists to catch it early; STALLING triggers it anyway. |
| "A card can be LOCKED by inspection" | canon-pending flips only through the cold read — a card's truth is its audit. |
| "The audit found nothing" | Then say which hunts ran — a PASS without its hunt named is an unchecked box. |

## Red flags — stop and name it

- Rows compacted without coverage → audit trigger fires
- `AUDIT-INVENTED` rows → the sync wrote canon the prose never
  earned — the fabrication class, escalate
- A `STALLING` verdict → the brief's next nomination must answer it
- `CARD-STALE` → card refresh owed, flagged not silently patched

## Boundaries

- `chapter-drafter`'s probes own per-chapter verification; this
  skill owns the periodic/deep reads.
- `planner` applies audit-corrected rows through sync; the audit
  reports, never writes ledgers directly.

## The close — plain language

Report in plain words: which audit ran, its coverage numbers,
the findings with cites, which rows got `[audit-corrected]`,
what escalates. The author should know whether the story's
memory matches the story's pages — and where it doesn't.
