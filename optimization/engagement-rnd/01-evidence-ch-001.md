# 01 — The evidence file: ch-001 (untitled-novel), 2026-11-11

The first chapter produced under v2.0. Every claim here is measured,
not intuited — this file exists because the failure is *informational*:
the system produced exactly what it was asked for, and the reader
rejected it. The gap between those two facts is the design problem.

## The verdicts

| Scorer | Score | Basis |
|---|---|---|
| story-scorer (fresh-eyes) | 89/100 ±4 | rubric — engines, register, canon, craft |
| second scorer (DECISION-EDGE) | 92/100 ±4 | divergence 3 ≤5 → validated |
| blind-pairs (register) | 4/4 draft | register fidelity vs corpus |
| **author (metric of record)** | **60** | "no engagement at all from the very start" |

A 30-point engine-vs-author divergence on the very first run of the new
architecture. The gates all passed; the chapter is not wanted.

## What the chapter is (the audit trail)

- 3.1k words, 16KB, 241 lines — drafted engine-by-engine per spec.
- Pull manifest: 9 declared rows; every row nominally "landed."
- Gate: 93 flagged → 62 dispositions → 49 FIXED. Findings were
  *correctness* findings (naming, staging, knowledge-order, register).
  **Zero findings addressed engagement.**
- The prose passes every armed gate. It also fails to make a reader
  keep reading.

## Where the engagement dies (line-cited)

1. **The priced question opens at ~82%.** The actual hook — a boy
   found collapsed in a cold cellar on the one night every lamp was
   lit, three days razored clean from memory — assembles at
   L199–223. The first ~130 lines are inventory: hands, porridge,
   graft-lore, jar-labels, orchard-rows. Pull-manifest row 1
   ("is he him — and can she tell?") exists but renders at
   room-temperature: Sylvie's probes carry no price — nothing is
   threatened if she decides he's wrong.

2. **The protagonist is a spectator.** His register is filing
   ("He filed it," "he shelved it," "He was sorry about it"). The
   system built him a forensic character and the chapter inherits
   his flatness *as its own* — the POV's cold discipline becomes
   the chapter's temperature instead of its friction.

3. **Decisions are reported, not acted.** "Therefore, Aldric
   decided to audit the boy's life" (L143). "He was resolved" /
   "It was a decision" (L231). These are spec-engine fields
   (`WANT:`/`COST:`) narrated — the plan's bookkeeping on the page
   instead of behavior. The one moment the chapter prices a state
   through action — checking the already-latched window twice
   (L235–237) — is the best beat in the chapter.

4. **Uniform temperature for 241 lines.** The enforced register
   (corpus-matched flat declarative, braid-checked, em-dash-free)
   homogenized every paragraph to the same band. Nothing can spike
   because nothing is allowed to — the sameness class the
   prose-window exists to catch, rendered by the register gate's
   own enforcement.

## The structural diagnosis (the thesis of this R&D)

The system has TWO quality instruments:

- **Conformance** — gates, pins, checkers, mechanical tools: "did
  X happen on the page as declared." Strong, layered, working.
- **Engagement** — pull manifest, engine QUESTION field, scorer
  rubric, author-score: "did X land on a reader." The machinery
  *declares* engagement intent but has **no mechanism that makes
  engagement load-bearing at generation time.**

The composition-engine doctrine (reference-library/narrative/) already
contains the theory — micro-tension, the reader's running model,
"never leave the reader with nothing to predict," "a scene with no
engine AND no open question is a postcard." The writer loads that
file. The draft still came out flat. **So the failure is not missing
knowledge — it's that loaded knowledge doesn't convert into
generation pressure.** An LLM that reads "keep the question open"
produces structurally-compliant scenes; what it does not do is keep
checking, per paragraph, whether a reader would continue.

That gap — **engagement as a generation-time pressure, not a
gate-time check** — is what the writer redesign has to solve.

## The questions the R&D must answer

1. What *is* engagement, operationally — the measurable classes a
   chapter must satisfy (not "good prose" but "a reader continues")?
2. How can an LLM measure felt-quality on its own output without
   self-flattery? (The scorer's 89-vs-60 is exactly this failure —
   it scored conformance-to-intent because it knew the intent.)
3. Given how LLM agents actually work (attention, in-context
   instruction vs demonstration, self-evaluation limits), how should
   the writer be redesigned so engagement is *produced*, not
   *checked for*?
