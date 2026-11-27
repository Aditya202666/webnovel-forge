---
name: run-chapter
description: >
  Routes the next step in a serialized novel's pipeline — reads the
  novel's run-state ledger (direction → plan → draft → verify → sync
  → shipped per chapter), reports where the story stands, and names
  which skill to invoke next. Stamps each completed stage so the
  ledger is always right — marks flip only on artifact existence.
  Use for "run ch.N", "continue the novel", "where are we", "what's
  next", "resume the pipeline". NOT for doing the work itself — it
  routes to planner / chapter-planner / chapter-drafter / audit /
  architect / entity-forge; it never writes prose, plans, or state.
---

# run-chapter — the ledger decides, not the memory

## The Iron Law

```
A STAGE MARK EXISTS ONLY WHEN THE ARTIFACT EXISTS
```

A stamp without its file is the SYNC_GATE class — the proven v1
fault (11 `stamped` claims, 0 writes). `tools/check.sh` verifies
marks against disk; the runner's job is to never create the
condition where it fires.

## The run

1. **Locate the novel.** `novels/<slug>/` (or the dir the user
   names). Missing root files → `tools/novel-init.sh` (mechanics
   when `meta.md` says so) or the onboarding path (`premise-forge`
   → `system-forge` → `architect` → `planner` — see
   `references/onboarding.md`).
2. **Read `run-state.md`** — the pipeline ledger
   (`canon/schemas/run-state.md`).
3. **Report position.** Chapter · stage · the open cell. Plus:
   - `## flags` — overdue `needs-spec` rows surface here, BEFORE
     the next draft (a spec due next chapter announced at next
     chapter is the REGRESSION class).
   - Boundary signals — phase/arc close in `arc.md` → the
     planner's boundary checks own them; the runner routes, the
     planner rules.
4. **Route one next invocation** — name the skill + the call:

   | open stage | route |
   |---|---|
   | direction | `planner` — "file the direction brief for ch.N" |
   | plan | `chapter-planner` — "plan ch.N" |
   | draft | `chapter-drafter` — "write ch.N" |
   | verify | `chapter-drafter` — "verify ch.N" (battery + 2 probes) |
   | sync | `planner` — "sync ch.N" |
   | shipped | done — brief for ch.N+1 on ask |

   Route-don't-do: the runner never drafts, plans, or syncs. A
   runner that starts writing is out of lane.

5. **Stamp** — only when the artifact exists on disk, per the
   stage→artifact map in the schema. Non-pipeline sessions
   (forge runs, audits) stamp `## flags` as incident rows, not
   pipeline cells.

## Anti-rationalization

| You think | Reality |
|---|---|
| "The draft exists somewhere" | The ledger marks artifacts, not intentions — find the file or the stage is open. |
| "I'll just write the missing piece" | Out of lane. Route it; a runner doing work is how state and prose drift. |
| "A quick partial sync counts" | A delta un-dispositioned is a flag, not a stamp. |
| "The user knows where we are" | Report the ledger's truth — memory lies, the ledger doesn't (that's the whole point of it). |

## Red flags — stop and fix the ledger, not the prose

- A pipeline cell marked with no artifact → `SYNC_GATE` —
  unmark it and name it in the report.
- `needs-spec` past deadline → escalate in the report before
  routing draft.
- Missing ledger → init it (`novel-init.sh`); a missing tracker
  is a gap, not an exemption.
- The novel dir's `meta.md` absent → ask which novel.

## Boundaries

- Routing only — `planner` owns state+direction, `chapter-planner`
  owns specs, `chapter-drafter` owns prose+verify, `audit` owns
  hostile reads, `architect` owns spans, the forges own design.
- run-state writes are stamps + flags rows — ledger edits beyond
  that are the planner's lane.

## The close — plain language

Report in plain words: where the story is, what's open, which
skill runs next with what call. No jargon the user has to decode —
"ch.6 is drafted and verified; next step is `planner` — 'sync
ch.6'" is the whole message.
