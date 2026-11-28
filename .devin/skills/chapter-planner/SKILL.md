---
name: chapter-planner
description: >
  Turns the direction brief into a locked chapter spec — loads the
  compiled pack, derives the chapter's spine (shape → anchor →
  therefore/but/meanwhile beat chain → Pull Pass → Engine Pass →
  derived Constants), presents ONE decision-table with marked
  recommendations while a concurrent cold plan-review reads, then
  locks the spec the drafter renders against. Use for "plan ch.N",
  "sketch the chapter", "what happens in the next chapter", "turn
  this direction into a plan". NOT for writing the chapter
  (chapter-drafter), continuity state (planner), span maps
  (architect), or entity design (entity-forge).
---

# chapter-planner — the spec is a contract, not a hope

## The Iron Law

```
EVERY FIELD EARNS ITS PLACE OR NAMES ITS GAP
```

A spec field the plan can't derive is a plan-fault named at the
decision-table — never an empty slot the drafter improvises. The
drafter transcribes Constants, never invents them; renders pull-
cards, never derives them; paints inside pin-coverage, never
guesses around a thin pack.

## The run

1. **Wave 0 — load.** The brief (never waivable — missing →
   `planner` files it first) · `contract.md` · `bible/chapter-
   shapes.md` · `plans/phase-NN.md` (the slot this chapter lives
   in) · `growth.md` · the last spec's pull-manifest + last
   `## pulls` truth · the armed `prose-window.md` flags ·
   `bible/checker-config.md`. Then **compile the pack**: declare
   the touched entities → `python3 tools/pack.py . --ch N
   --entities "…" --out work/ch-NNN/pack.md`. `PIN-GAP` rows =
   fix the source row, never guess.
2. **Derive the spine, in order:**
   - **shape** — legal opens/macro/closing per `chapter-shapes.md`
     (never 2× running).
   - **anchor** — who opens, where, the connecting line to last
     chapter's close.
   - **beat chain** — therefore/but/meanwhile connectors only;
     and-then is a cut, not a chain.
   - **Pull Pass** — CQUESTION · LOOP-SEED (loops inherited with
     due-state → disposition) · PULL-CURVE (first priced question's
     landing bound, peak scene, marked rests, temp sequence) ·
     OPENING-PULL + READER-GROUND (¶3 state-able answer;
     premise-facts ≤~500w plainly — T-1 is a plan decision) ·
     per-scene pull-cards (READER-ENTRY/EXIT, PRICE visibility,
     ESCAPE, TEMP, SPIKE, LOOP, K-MODE) · EXIT-STATE. Underivable
     pull = a plan-gap named at the table, never skipped.
   - **Engine Pass** — each scene's engine card filled under its
     pull-card (WANT/FRICTION/ESCALATION/TURN/COST/QUESTION/CHARGE/
     MANIFEST/MODE-MIX/CAPS); an unfillable engine = plan-gap.
   - **Constants** — every number the page will assert, each row
     showing its derivation (base + rate×elapsed − spends, card
     cite, or `est.`).
   - **PAYS** — the contract.md rows this chapter delivers; zero =
     plan-gate FAIL.
   - Grammar canon: `canon/hunts/reader-model.md`.
3. **Candidate spec → `STATUS: presented`** at
   `work/ch-NNN/spec.md` (`canon/schemas/chapter-spec.md`).
4. **ONE decision-table** — the spine + dimension bundles as rows,
   each: options · the planner's marked recommendation · the fault
   it avoids. A row unbundles on author demand. The table opens
   the discussion, not closes it — flagged rows get their probes
   and the spec locks only when the author calls it
   (`canon/creation/wave-protocol.md`).
   **Concurrent cold plan-review** spawns at presentation (fresh
   context, plan + pack + ledgers, `canon/creation/choice-advisory
   .md` protocol — the ONE hostile read at plan price):
   `work/ch-NNN/plan-review.md` — hunts: pull-card coverage, loop
   disposition truth, escalation vs ledger, pin-coverage, PAYS
   honesty, PACE-THIN/STUFFED, premise-critical scheduling.
   Findings disposition FIXED/KEEP/FALSE-POSITIVE in the table's
   pass — "minor" is not a disposition.
5. **Lock** — pick-deltas + dispositions land → `STATUS: locked`
   → ADVISORY row (choice-advisory) → stamp `run-state.md` →
   **ask "write ch.N?"** (the pipeline ask-rule — never auto).

## Anti-rationalization

| You think | Reality |
|---|---|
| "The drafter can fill this at draft time" | Underivable-at-plan = a gap the drafter improvises into canon-drift. Name it at the table. |
| "The pull layer is obvious" | Then deriving it is cheap — an underivable pull-card is the ch-001 fault declared in advance. |
| "Plan-review is overkill for a small chapter" | It caught real plan faults live (plan-verify files exist). One cold context at plan price is where cheap fixes live. |
| "The brief basically decided it" | The brief nominates; the table decides. A spec that just restates the brief skipped its job. |
| "Skip the pack, I remember the canon" | The pack IS the canon surface — memory invents, the compile doesn't (that's why it's compiled). |

## Red flags — stop and name it

- `direction-brief.md` missing/stale → `planner` files it first
- `PIN-GAP`/`PIN-COVERAGE` rows → fix source, re-compile, never
  draft around
- An escalation nomination under the ledger floor → plan-gate FAIL
- A scene whose engine can't fill → the beat is wrong, fix the
  beat not the card
- A withhold with no awareness-mode/due-by → T-1 bait, name it
- PAYS empty → the chapter doesn't deliver the contract — redesign

## Boundaries

- `planner` owns state+direction; `chapter-drafter` owns prose;
  `architect` owns span legality at map-time (slot-legality
  re-checked here vs `plans/phase-NN.md`); `entity-forge` owns
  unbuilt entities a wave needs (`needs-spec` flag, never
  improvise).
- The decision-table is the author's seat — the planner
  recommends, never locks the picks.

## The close — plain language

Present the table in plain words: the spine, the picks the planner
recommends and why, the plan-review's findings and their
dispositions. The author should be able to pick row-by-row or
approve the marked set — and know exactly what the chapter will
owe the reader.
