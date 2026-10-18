---
name: bible-audit
description: >-
  The reverse audit — verify the trackers against the shipped prose,
  not the prose against the trackers. A hostile fresh-eyes subagent
  reads a span of shipped chapters cold and re-derives what the living
  trackers should say, then diffs: every drifted row is a ledger fault
  corrected at the tracker (chapters are shipped canon — the bible is
  what's wrong). Mandatory at every phase close and before any tracker
  compacts to archive. Use for "audit the bible", "check the trackers",
  "is the bible stale", "bible audit", "ledger check".
---

# Bible Audit — does the record match the book?

> **Novel root:** all `story-bible/`, `work/`, and `exports/` paths are
> relative to the active novel in `novels/<slug>/` (pointer:
> `webnovel-forge/.active-novel`).
> **Load (canonical):** `.devin/skills/_shared/load-index.md`
> §`bible-audit` — the index row binds.

Every checker in the pipeline runs one direction: does the draft match
the bible? Nobody asks the other question — does the bible still match
the shipped book? A tracker row written wrong at ch.40 is canon at
ch.400, and compaction bakes it into archive. This skill runs the
reverse direction before the rot compounds.

## When it fires

1. **Phase close** — when the phase's last chapter ships, the
   chapter-gate spawns it as a conditional subagent (same trigger
   mechanism as the drift-gate: the gate reads the chapter→phase map
   in `chapter-pipeline.md`).
2. **Pre-compaction** — tracker rows may compact into
   `story-bible/archive/` ONLY after a bible-audit covering them has
   filed. Compaction without a covering audit bakes drift permanently.
3. **On demand** — "audit the bible", or when consistency-check keeps
   flagging the same tracker (three chapters blaming the same row
   means the row is wrong, not the chapters).

## The method

One hostile fresh-eyes subagent per audit. It reads **the shipped
chapter files cold** — `work/chapters/ch-*.txt` for the span, plus the
phase's `chapter-summaries/` as orientation (the chapters are
evidence; summaries are claims). No plan files, no notes, no prior
audit files — the audit re-derives, it doesn't inherit.

Then it diffs the derived truth against the living trackers:

| Tracker | Re-derived question |
|---|---|
| `state-board.md` | Where is each character NOW, in what condition, carrying what? The knowledge matrix — does every Knows row trace to an on-page learn? |
| `relationship-map.md` + `relationships/` | Edge values/deltas: does the prose's last 3 touch-points support the current number and palette? |
| `pending-ledger.md` | Open/paid statuses — paid items actually landed on-page; "open" items the prose already closed are stale rows |
| `established-facts.md` | Every row resolvable to a shipped line; rows the prose contradicts |
| `calendar.md` + `timeline.md` | The dated chronology vs. the prose's own clock statements; elapsed-time arithmetic |
| `narration-names.md` | Terms the POV used that never landed; terms landed but never used |
| `org-board.md` | Membership/resources/ops vs. what the prose showed happening |
| `mechanics-ledger.md` (MECHANICS) | Status flips — a mechanism the prose used-as-known still logged UNDISCOVERED (or reverse) |
| `growth-ledger.md` (GROWTH) | Growth rows with evidence cites that resolve; claimed growth the prose never showed |
| `progression-log.md` | Levels/abilities/resources vs. what the prose rendered |
| `chapter-pipeline.md` | Beat-status rows vs. what actually shipped |

**The sampling rule:** every row class gets sampled — but the audit
may *not* stop at sampling when it finds drift. One drifted row in a
tracker triggers a full re-derivation of that tracker's rows for the
span (drift clusters: the sync that dropped one row usually dropped
five).

## Findings + dispositions

`story-bible/health-reports/bible-audit-<phaseNN-or-date>.md`:

```markdown
# Bible Audit — <span> (run <date>, covers ch.X–Y)

## Load read (cold): <chapter files + span>

## Drift findings
| id | tracker | row | shipped text says | ledger says | severity |
|---|---|---|---|---|---|
| BA-1 | pending-ledger | F-14 "the trader's questions" | still open (ch.7's parley never touched it) | marked paid ch.5 | HIGH — reader-model break |

## Corrections applied (tracker-side only — prose is canon)
- <tracker>: <what the row now reads> [BA-N]

## Clean hunts
- <tracker>: <what was re-derived and held> — evidence <ch:line>
```

Disposition rules mirror the chapter-gate: every finding resolves —
`CORRECTED` (tracker row fixed to match the prose), `PROSE-FAULT`
(the prose, not the ledger, is wrong — routes to the director's
notes as a standing continuity wound the next chapters must honor,
never a retroactive chapter edit without author rule), or
`FALSE-POSITIVE` (evidence named). Chapters are never edited by this
skill — shipped prose is the canon the ledger serves.

## Rules

- **Cold read, hostile posture** — assume ≥1 drifted row exists; a
  clean audit names the re-derivations that failed to break it.
- **The audit file is the receipt** — findings, corrections, and
  clean hunts all land in the file; a chat claim is unaudited.
- **Compaction binds to it** — `archive/` rows must name the covering
  audit (`covered by bible-audit-<id>`); pipeline-integrity checks
  the cite when it next audits the tracker set.
- **Phase-close trigger is the gate's job** — nobody has to remember
  it; the chapter-gate fires it like the drift-gate.
