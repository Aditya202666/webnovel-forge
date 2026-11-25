---
name: run-chapter
description: Run one chapter through the pipeline — the right phase, the
  right stops, with a per-novel state tracker that always knows what is
  next. Use for "run ch.N", "run the chapter", "next phase", "continue
  the chapter", "run through", "chapter run".
---

# run-chapter

Runs a chapter through the pipeline without you re-naming the chapter or
phase each time. Two switches decide how it runs; a tracker file decides
which phase is next.

## The two switches

**Authority — who makes the chapter's choices:**

- `normal` (default) — the decision-table presents and waits for the
  author to pick; part-boundary asks wait too.
- `auto` — take each decision-table row's **marked recommendation**;
  part-boundary asks are answered yes. A row with no marked
  recommendation, or one whose recommendation contradicts the brief or
  canon → **STOP and report that row. Never guess.**

**Length — how much to do:**

- `next` (default) — run only the phase the tracker says is next, then
  stop and report.
- `complete` — run every remaining phase; the run still ends at the
  ship checkpoint.

Bare `run-chapter` = `normal + next` on the open chapter.

## The tracker — `work/pipeline-state.md`

One row per chapter; stages: `planned → drafted → gated → shipped`.
The skill owns this file — creates it if missing, updates it at every
phase boundary:

```
| ch     | stage   | note                              | updated           |
| ch-001 | drafted | sync clean, 0 conventions flags   | 2026-11-11 10:42 |
```

The tracker is a hint — **the disk is truth.** If a row disagrees with
the artifacts (row says `drafted` but `ch-NNN.txt` is missing), trust
the disk, correct the row, report the drift.

## Step 0 — Preflight (every run)

1. **Novel:** the one the user named, else `.active-novel`. Ambiguous or
   missing → ask.
2. **Chapter:** the open row in `work/pipeline-state.md` (last row not
   `shipped`). No open row → ask which chapter (default offer: the
   director-brief's next chapter).
3. **Brief:** `story-bible/director-brief.md` must exist for this
   chapter — missing → run story-director first or stop.
4. **Pre-v2 spec check:** a locked `chapter-spec.md` with no `STATUS:`/
   `PULL` rows is a pre-v2 artifact → report and ask re-plan or proceed.
5. Report where the run resumes, then go.

## Phase A — Planning (→ `planned`)

Follow `.devin/skills/chapter-planner/SKILL.md` in full — its waves,
engine-cards, plan-gate, and hostile review are the procedure.

Mode rules: `normal` → the decision-table presents and waits; `auto` →
pick the marked recommendation per row (the never-guess rule above).

**Done when all exist:** `chapter-spec.md` (`STATUS: locked` + PULL
manifest + scene-card PAINT rows) · `canon-pins.md` · `plan-notes.md` ·
`plan-review-R*.md` (+ verify file if a verify round fired) · run-log
rows + `## phase-note — planning`. → tracker `planned`.

## Phase B — Drafting (→ `drafted`)

Follow `.devin/skills/chapter-drafter/SKILL.md` in full.
No safety-stop is waived in any mode.

**Done when all exist:** `ch-NNN.txt` · `loads-used` ·
`writer-runlog.md` (with `## conventions` + `## pulls` + `## skeletons`) ·
`register-diff.md` · `reader-probe.md` · `sync.md` ·
run-log rows + `## phase-note — drafting`. → tracker `drafted`.

## Phase C — Closeout (→ `gated`)

Follow `.devin/skills/chapter-gate/SKILL.md` in full: mechanical →
check-bundle → hostile checkers → fixes → findings-proportional
recheck → scorer → director.

**Done when all exist:** `check-bundle.md` · `audit.md` (with `## TALLY`)
· `score.md` · updated `director-brief.md` · run-log rows +
`## phase-note — gate`.
→ tracker `gated`, then present the ship checkpoint (below).

## The ship checkpoint

Present: gate verdict · score · the `AUTHOR-SCORE:` ask. **Always stops
here** — only the author ships a chapter; the agent never fills
`AUTHOR-SCORE:` itself. (The ship/score protocol is being defined
separately — until then this is the end of every run.)

## Rules that never bend

1. Safety-stops apply in every mode: canon conflict, missing brief,
   undefined mechanism, image-test silent-waiver → STOP and report.
2. A phase is not done until every artifact on its list exists on disk.
3. `run-log.md` gets a timestamped row at every transition, plus
   `RUN: <authority>+<length>` and `asks-fired: N` — and one
   `## phase-note — <planning|drafting|gate>` block per boundary
   (the five-row friction report; RUNLOG_GATE advises its absence).
4. In `normal`, any answer that is not "yes" = stop, report state, give
   the resume line.
5. A failed gate → stop and report. No mode ships a failed gate.

## Stop/report format

```
DONE: <phase> — ch-NNN (<authority>+<length>)
Files: <the artifacts that landed>
State: <one line — what is true now>
Next: run-chapter <…> / (at gated: the ship checkpoint block)
```
