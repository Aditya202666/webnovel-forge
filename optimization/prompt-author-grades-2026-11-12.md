You are modifying a markdown-driven fiction engine. Read this whole brief
before touching anything; it names every file that must change.

REPO: `~/aditya/Projects/webnovel-forge` — skills in `.devin/skills/<name>/SKILL.md`,
shared doctrine in `.devin/skills/_shared/`, always-on rules in `AGENTS.md`.
Novels live in `~/aditya/Projects/novels/<slug>/`.

# THE CHANGE (author-locked — these are the new laws)

The author is a beginner. They cannot — and should not have to — score
chapters. Three rules replace the scoring layer:

1. **SHIPPED BY DEFAULT.** A chapter is shipped the moment its gate
   verdict lands (SHIPS / SHIPS-WITH-RESIDUE per the gate's existing
   rules). There is NO ship checkpoint, NO approval step, NO
   "AUTHOR-SCORE" ask, no pending state a run can park in waiting on a
   rating. The Closeout part ends at the filed director brief + a
   report. `run ch.N through` runs plan→draft→gate→director and stops at
   the shipped report.

2. **KILL THE AI SCORER ENTIRELY.** `story-scorer` is removed from the
   pipeline — AI-assigned quality numbers are biased self-assessment and
   the engine must produce none: no /100, no 1–10, no ±4 intervals, no
   EDGE stamps, no 88-floor, no ≥90 redo loop, no `first-pass-log.md`,
   no phase scores. Archive the skill, don't delete:
   `archive/2026-11-12-scorer-removal/` at repo root gets the
   `story-scorer/` skill dir, `reference-library/design/scoring-instrument.md`,
   and the novel's existing `work/chapters/*/score.md` +
   `story-bible/scores/` (engine convention: archive, never delete;
   git history keeps the rest).

3. **GRADES REPLACE SCORES — author-issued, optional forever.** The only
   quality mark a chapter can carry is a letter grade the author gives:
   the ladder is **F < D < C < B < A < S < SS < SSS**. The engine NEVER
   assigns a grade, NEVER asks for one, NEVER blocks on one. "Not
   necessary that the author grades every chapter — or even one at all."
   Storage: `story-bible/grades.md`, an append-only ledger the author
   writes through chat (`"grade ch.7 A"` → the agent appends a row and
   confirms — that's the entire interaction):

   ```markdown
   # Grades — author-issued only
   # Ladder (low→high): F · D · C · B · A · S · SS · SSS
   # The engine never grades, never asks, never requires a row.
   # Pre-2026-11-12 chapters: ungraded (author-est. band: C–B).
   | ch | grade | date | note |
   |----|-------|------|------|
   ```

   Grade vocabulary may be used aspirationally ("this plan aims at
   A-class") but no artifact may emit a graded verdict on a chapter.

# WHAT FILLS THE VACUUM

The scorer fed real signals. Route them to surviving layers — cheaply:

- **story-director** loses its score input. Its State read now uses:
  last chapter's `audit.md` TALLY + `prose-window.md` + `grades.md`
  (when rows exist). The brief's "score line" becomes a **grade line**:
  `last author grade: B (ch.6)` or `ungraded`.
- **director-notes.md** keeps existing — trends track author grades +
  prose-window verdicts (PROGRESSING/STALLING/DRIFTING), not dim scores.
- **The sub-90 protocol / 88 floor dies with the scorer.** Replace
  `story-director/modes/score-response.md` with a thin grade-response:
  when the author files a grade, the director acknowledges it in the
  next brief's provenance; a grade ≤ C or a ≥2-letter drop earns one
  honest "why it landed there" note in director-notes. **No grade ever
  triggers rework, re-gates, or redo loops** — the author rules their
  own book.
- **Tempo/PACE verification** that cited the scorer's `PACE:` pin now
  sources from `prose-window.md` (dead bands, sameness) — the
  planner's `**PACE:**` field stays as *declaration*, but nothing
  measures it numerically post-hoc.
- **`reader-signal.md`** (real reader comments) was the scorer's only
  outside voice — the director reads it now (when populated).
- **Drafter/planner pre-loads** that pulled "last chapter's
  `audit.md` + `score.md` weakest-3" now pull `audit.md` TALLY +
  `prose-window.md` flags + the grades ledger (when it has rows).
- **reader-probe** stays — it's a detector (what does a reader hold),
  never a grader. **story-health** stays — author-invoked diagnostic,
  sits outside the pipeline and never gates anything.

# WORKLIST — every file that references the dying machinery

Sweep for `scorer`, `score.md`, `AUTHOR-SCORE`, `first-pass`, `ship
checkpoint`, `/100`, `88`, `≥90`, `EDGE`, `author-deferred` and fix
each hit per below:

**`AGENTS.md`** — rewrite: pre-load line (audit.md + score.md → audit.md
+ grades/window); the whole "story-scorer → story-director / 88 floor /
≥90" paragraph → "gate → director; chapter ships on gate verdict;
AUTHOR-GRADE is the only quality mark, optional forever"; pipeline
parts §4 Closeout (remove scorer); pre-authorization (stop at shipped
report, not ship checkpoint); run-log spec (`score: landed` row out,
`ship-checkpoint:` → `shipped: HH:MM (gate <verdict>)`); honesty note →
"there is no engine-side quality score; AUTHOR-GRADE (when given) and
reader signal are the only truth"; the score.md mentions at the
contract-table and chain-artifacts rows.

**`.devin/skills/run-chapter/SKILL.md`** — tracker stages collapse:
`planned → drafted → shipped` (`gated` may remain as a transitional
state but nothing parks there — gate PASS marks `shipped`); Phase C
"Done when" drops `score.md`; delete the whole "ship checkpoint"
section; the run's terminal output is the shipped report: gate verdict
+ brief filed + "grade it any time: `grade ch.N <F…SSS>`" as one
passive line (not an ask).

**`.devin/skills/chapter-gate/SKILL.md`** — delete the scorer-
concurrency block (~L239-245); Step 7 handoff drops the scorer item,
the `first-pass-log` append, the score.md chain-completion verification,
and the entire "author's own read / AUTHOR-SCORE ask" block (~L354-363).
Step 7 becomes: clean recheck → story-director files the brief →
chapter counts as shipped on the gate verdict.

**`.devin/skills/forge/SKILL.md`** — remove the story-scorer routing row
(~L200); pipeline-parts paragraph (~L596-610): Closeout = gate →
director; pre-auth ends at shipped report; chain-map row (~L639):
`chapter-gate | story-director | auto — closeout ends at the filed
brief; chapter is shipped on the gate verdict`. Add a routing row for
grading: `grade ch.N <letter>` → append `grades.md` row, confirm.

**`.devin/skills/story-director/SKILL.md` + `modes/score-response.md`** —
State read (~L191): latest score.md → audit TALLY + prose-window +
grades.md; the score line in the brief (~L512) → grade line;
scorer-concordance/SCORER-pin/SCORER-units references (~L328, 340, 350,
579) → prose-window/measured-mix equivalents or drop; rewrite
score-response.md per the "vacuum" section above (title it
grade-response).

**`.devin/skills/_shared/load-index.md`** — remove the `story-scorer`
verdict-load section (~L341+); every load list carrying `score.md`
(~L139, 237, 254, 274) → audit.md TALLY + prose-window.md + grades.md.

**`.devin/skills/_shared/spec-schema.md`** — L17 and L32 (`score.md`
weakest-3; "the scorer measures delivery") and L135 ("scorer/window/
author") → re-point to prose-window/grades; PACE field stays as
declaration, drop "the scorer measures" phrasing.

**`.devin/skills/_shared/plan-review.md` + `chapter-planner/plan-gate.md`
+ `chapter-planner/SKILL.md`** — L60, L92-95 ("priced in scorer-dims"),
and the ~5 planner citations of "the scorer filed/priced X": keep the
*defect evidence* (it stays true — ch-N really shipped flat), rewrite
only where text describes live machinery ("the scorer keeps filing" →
"the recurring flat band").

**`.devin/skills/chapter-drafter/`** — `SKILL.md` L313 ("metric of
record stays AUTHOR-SCORE" → AUTHOR-GRADE, optional); `self-verify.md`
L110-112 + L143: the mandated writer self-score existed to feed the
scorer's calibration tail — delete the requirement (optional private
note may stay); `writer-contract.md` L101/139/147/322: `score.md` in
load lists → the vacuum list; "declared render so the scorer" → drop
the consumer phrase; `post-draft.md` L86 ("scorer + probe +
AUTHOR-SCORE") → probe + author-grade-when-given.

**`.devin/skills/pipeline-integrity/SKILL.md`** — ~L163/235/247-255:
score.md audit rows, the <88-redo expectation, the
"unfilled AUTHOR-SCORE placeholder fails chain-completion" rule — all
removed; add one row: `grades.md` exists (it always may be empty —
**a missing grade is never a finding**).

**`.devin/skills/forge-optimizer/SKILL.md`** — L40 instruments list
(drop story-scorer, keep prose-window/reader-signal/AUTHOR-GRADE);
C8 → "AUTHOR-GRADE status: filled/blank (blank is legal, not a fault)";
latency-ledger `AUTH-SCORE` column → `GRADE`.

**`.devin/skills/bible-init/SKILL.md`** — `scores/` dir → `grades.md`
scaffold (the ledger above); remove the story-scorer table row (~L246)
and "the scorer reads" phrasing (~L128, 230).

**`.devin/skills/feedback-analyzer/SKILL.md`** — L184: reader-signal's
consumer was the scorer → now the director/prose-window.

**`.devin/skills/_shared/image-test.md`** — L69: drop `story-scorer`
from the gate list, keep "checkers / nitpicker".

**`story-scorer/` + `design/scoring-instrument.md` + novel `score.md`
files + `story-bible/scores/`** → archive per rule 2. Create
`story-bible/grades.md` with the header + the C–B note. Do NOT backfill
per-chapter grades — the author said "current chapters are C/B class";
record that only as the header note.

**`tools/` — the bash layer carries scorer logic too (don't miss it):**

- `tools/chapter-check.sh` — the `CHAIN_GATE` block (~L1993-2030)
  currently FAILs when the previous chapter lacks `score.md` + audit/,
  verifies the dim-table arithmetic sums to the filed TOTAL, checks the
  `AUTHOR-SCORE` row exists and isn't a template placeholder, and checks
  the `first-pass-log` row. Rewrite it: prev-chapter chain completeness
  becomes `audit.md` present + `director-brief.md` re-filed covering
  ch.N — every score/author-score/first-pass check dies. Keep the flag
  name (`CHAIN_GATE`) so template configs don't churn. Also ~L1976: the
  advisory "score exists but run-log carries no 'score:' row" → replace
  with the `shipped:` row check.
- `tools/chapter-cost.sh` (~L51,62) — remove the `score.md` span/row;
  the per-phase table ends at gate/director.
- `tools/checks.conf.example` + `templates/*/checks.conf` — the
  `CHAIN_GATE` comments name "the scorer→director chain"; re-comment
  ("prev chapter must carry audit.md + a brief covering ch.N"). All
  three kingdom templates run `CHAIN_GATE=1` — live, not dead config.
- `tools/selftest/run.sh` — ~L138-142 fabricates a `score.md` fixture
  (`TOTAL: 90/100 ±4` + `AUTHOR-SCORE: 9`) to exercise CHAIN_GATE, and
  the ~L267 PRE-LOAD fixture lists `score.md`. Update fixtures to the
  new world (audit.md + brief; drop score.md from load lists) so the
  selftest still passes.

# NON-GOALS

- No replacement scoring instrument. No AI grader, no rubric, no
  numeric anything — if you find yourself designing one, stop.
- The gate itself is untouched: hostile checkers, recheck loop,
  severity floor, SHIPS-WITH-RESIDUE all stay exactly as they are.
- Don't renumber/cross-fix historical evidence lines that merely
  *mention* past scores as history — only live machinery changes.
- Keep every skill's voice and formatting conventions (author-locked
  dates, terse doctrine style).

# VERIFY BEFORE DONE

```
grep -rni "story-scorer\|AUTHOR-SCORE\|first-pass\|ship checkpoint" .devin/skills tools templates AGENTS.md        → zero hits
grep -rn "score\.md" .devin/skills tools templates AGENTS.md                                                        → zero hits
grep -rniE "/100|88 floor|≥ ?90|author-deferred|EDGE:" .devin/skills tools templates AGENTS.md                        → zero hits (historical date-stamps aside)
grep -rn "grades.md\|AUTHOR-GRADE" .devin/skills AGENTS.md                                                          → the new machinery is present
tools/selftest/run.sh                                                                                             → green
```

Then trace `run ch.N` end-to-end mentally: brief → plan → draft → gate
→ director → **shipped report** — confirm no step waits on a rating and
`work/pipeline-state.md` can reach `shipped` with zero author input.
