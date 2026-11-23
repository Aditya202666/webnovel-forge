# 05 — Writer redesign: engagement as a generation-time pressure

*Synthesis of 01 (the failure), 02 (the research), 03 (the anatomy),
04 (the census). Every mechanism cites its evidence. The question this
answers: how does an LLM writer produce pull, given that it cannot
reliably feel pull?*

## The design constraint — what the evidence forces

Three findings bind every choice:

1. **Scaffolding > priming > exhortation** (02.A2). "Be engaging" is
   noise; structure that *decides the interesting thing before prose*
   is +20.7pp interestingness (DOC). Our pipeline — plan → draft —
   is already that architecture. **The failure isn't the shape; it's
   that the scaffold prices correctness, not pull.**
2. **Self-critique of felt quality ≈ zero** (02.A4). The writer cannot
   check its own warmth; the scorer cannot check its own family. Felt
   evidence must come from a context with the intent stripped.
3. **≤5 constraints per call** (02.A3). Every added rule dilutes the
   rest — and engagement rules drop first because they're the easiest
   to fake. The redesign adds the smallest set that carries the load.

And the census's three holes (04): no generation-time reader model ·
no pre-ship cold-reader pass · felt vocabulary never became render
rules.

## The architecture — four moves, no rebuild

**Do not rebuild the writer.** plan→constrained-draft→hostile-verify
is the best-validated shape in the literature. Re-route what flows
through it: priced pulls upstream, a cold-reader probe midstream,
honest instruments downstream.

### Move 1 — Price the pulls (planner + spec)

The engine card gains two reader-facing fields; the pull manifest
gains one:

```
QUESTION: <the micro-question the reader holds open>          (exists)
PRICE:    <what the reader stands to lose / not-know — and the
          line where the price becomes visible on-page>        (new)
TEMP:     <hot / warm / cold — the intended felt temperature>  (new)
```

Pull-manifest rows gain a `price:` column. Rationale: today QUESTION
measures *formulability* — a question can be perfectly phrased and
priced at zero (ch-001: Sylvie's probes carry no visible cost). A price
is **quote-verifiable** — "where on the page does the reader see what
it costs" has a right/wrong answer the gate's declared-vs-rendered
diff can already check. Constraint cost: +3 declared fields, replacing
nothing — inside the ≤5 budget because they're the *same kind* of
declaration the writer already makes (03, insertion 1+3).

**OPENING-PULL** becomes a declared row in PRE-LOAD / `## Anchor`:
*the first priced question the reader holds + the line it lands by.*
The word-1500 checkpoint (serial-craft) and the planner's hook-phase
event-budget (first state-change ≤30%, first non-POV voice, first
payoff — chapter-planner:509) move from doctrine to declared fields —
checkable at draft price instead of plan-price-only (03, insertion 2+3).

### Move 2 — The cold-reader probe (the missing instrument)

A new skill: `reader-probe` — ONE cold-context subagent run at draft
price (before the gate), shown **only the draft** — no spec, no plan,
no pins, no intent. Intent-stripped is the whole point (02.B3: a judge
that knows the intent scores conformance, not experience).

It runs three probes, all falsifiable — never "rate 1–10":

1. **Question ledger** — after each scene boundary: *"list the
   questions you are still reading to answer."* Empty list = dead
   zone — a kill-signal requiring zero judgment.
2. **Priced-stakes quote** — per scene: *"if the POV fails, quote the
   line establishing what is lost."* Ungroundable → asserted stakes.
3. **Continuation probe** — *"what happens next? What are you waiting
   for?"* — a behavioral question with a checkable answer; an
   uninterested reader names nothing.

Output: `work/chapters/ch-NNN/reader-probe.md` — the question-ledger
curve + unpriced-stakes list + continuation verdict. **The writer
fixes against it** (probe rows are evidence, not opinion — the fix
is making the invisible visible, same posture as the checkers).

Optional future probes (02.B4, validated-lite): pairwise continuation
vs reference scenes (a fixed opponent shelf); tension-curve via next-
beat prediction entropy. Stage them — the three probes above cover
the load-bearing classes at one-call cost.

**Why a subagent and not a reread:** same-context self-probing is
self-flattery — the writer knows what it *meant*, so it will always
find its own questions live (02.A4 self-preference). The probe's
coldness IS the instrument. Cost: one subagent (~5–8m) at draft
price — cheap next to the gate's checker fan-out, and it shifts the
expensive judgment findings left the same way pins-check shifted
mechanical ones.

### Move 3 — Temperature as a render requirement

- Engine card `TEMP:` (Move 1) becomes a writer-side audit row: the
  R4 felt-pass gains a **temperature map** — mark each paragraph-
  block's felt temperature; a uniform-temperature run >N paragraphs
  without a marked function (rest-beat, compression) is a flag. The
  corpus can't detect its own coldness — this catches the 240-line
  flat band that R6's register fidelity actively manufactures (03,
  insertion 5+8).
- `checker-config` gains a novel-local row preserving *temperature*
  variance inside flat register (PTO's sentence-shape can stay flat;
  paragraph-level temperature must move).
- Self-verify surface gains two felt rows (03, insertion 7):
  `Opening pull: first priced question lands by line N — cite it` +
  `Temperature variance: no uniform-cool run unmarked`.

### Move 4 — The instrument hierarchy (measurement honesty)

| Instrument | Job | Status |
|---|---|---|
| **reader-probe** | pull-structure at draft price — question ledger, priced stakes, continuation | new — primary pull instrument |
| **gate** | conformance (canonical + declared-vs-rendered incl. `price:` fields) | unchanged |
| **scorer** | regression tripwire, re-based: its felt dims now read probe output as input, not its own cold read alone | re-scoped — explicitly NOT the engagement verdict |
| **prose-window** | felt time-series across shipped chapters | unchanged — already the best honest signal |
| **AUTHOR-SCORE** | metric of record — **proven this run: caught a 30-point engine-author gap in its first enforced use** | enforced, stays |
| **reader-signal** | real readers | dormant until publish — the eventual calibration anchor for every probe |

**What NOT to build** (design axiom + 02.B1): no LLM engagement score
gate — any single absolute score on self-fiction is near-noise. The
probe is a *detector* (empty ledger / unquoted stake / nothing-awaited
= kill-signals), not a grader — detection has right answers; grading
doesn't.

## The staged rollout

| Stage | Change | Cost | Evidence it works |
|---|---|---|---|
| 1 | Engine card `PRICE:`/`TEMP:` + `OPENING-PULL` + R4 temperature map + self-verify felt rows + directive-18 temperature row | doc-level, today | ch-002's spec carries priced pulls |
| 2 | `reader-probe` skill + question-ledger artifact at draft price | one new skill ~120 lines | probe ledger on ch-002 — compare its scene-coverage to the author's own read |
| 3 | pull-manifest `price:` column + gate diff extension | spec-schema + gate | declared-price-vs-rendered-price finding class |
| 4 | scorer re-based on probe input; blind-pairs seeded as pairwise opponent shelf | scorer + probe | score-basis transparency; pairwise > absolute per research |
| 5 | Calibration: human spot-check vs probe output every N chapters | author time | probe drift detection |

## The success metric — how we know it worked

**ch-002 is the first engagement-first test.** The measurements:

- The probe's question-ledger vs the author's own felt read — does the
  instrument see the same dead zones the author does? (Calibration.)
- AUTHOR-SCORE delta ch-001→ch-002 — the only honest grade.
- Findings-class shift: if priced pulls land at draft price, the gate's
  judgment findings should concentrate further into the irreducible
  semantic tail — the same flywheel pins-check started.
- The scorer-author gap should narrow — not because the scorer gets
  flattered, but because the *input* improves.

**The honest bound (02.B4 caveat):** probes measure structural
preconditions for engagement — open loops, unpredictability, grounded
stakes — necessary-not-sufficient. They will catch flat, tensionless,
intent-conforming prose far better than the current instruments. They
cannot certify a human will feel pulled. The calibration anchor —
periodic human spot-checks against probe output — is not optional;
without it the probe drifts and gets reward-hacked like every other
instrument in this system's history.
