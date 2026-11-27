# Cohesion classes — the reader-comprehension fault taxonomy

*Added 2026-11-11 (evidence: `optimization/engagement-rnd/07` — the
author's live read of ch-001 run-2, ~70–75 vs run-1's 60: pull improved,
the new fault-class was comprehension tax). The generation+detection
grammar for "the page assumes reader state it never built." Consumed
by chapter-drafter (INTRODUCTIONS ledger + skeleton rows + draft-rules),
reader-probe (P5 confusion-ledger), and prose-integrity Pass D (the
cohesion hunt). IDs (C-#) are checker-citable. This file is the doctrine;
procedures live in the consuming skills.*

**Config sovereignty (same rule as reader-model.md):** the STRUCTURE
here (classes, the marked-withhold rule, declared-vs-rendered diffs) is
mechanics — not waivable. Every THRESHOLD (the intro window, the dangle
window, the eval-run cap) is a DEFAULT the novel's `checker-config.md`
owns and may re-pin.

## 0. The unifying law

Every reference must resolve from **page-state alone** — what the reader
has actually seen — inside a bounded window. The reader's model is the
only ledger that counts; the writer's intent, the bible, and the plan
are invisible to it. A fault in this family is never a wrong line — it
is a line whose support never arrived.

## The marked-withhold rule (the adjudication)

Deliberate withholding is legal **only when the page marks it** — a beat
that notices the gap, a named delay, a question filed in the narration
("the answer, whatever it was, could wait"). Unmarked withholding is a
fault. This is the line between mystery (pull) and fog (confusion): a
marked gap makes the reader hold a question; an unmarked gap makes the
reader lose the thread. Checkers flag the unmarked kind only — never
the mechanism that creates pull.

## The classes

| ID | Class | Definition | On-page signature a checker hunts |
|---|---|---|---|
| **C-1** | USE-BEFORE-INTRO | a definite referent or term deployed before its introduction | `the <noun>` whose antecedent isn't yet painted; a term used more than `INTRO_WINDOW` (default 1 paragraph) before its gloss/context-resolve |
| **C-2** | PREMISE-WITHHELD | a load-bearing fact implied everywhere, stated nowhere | no line owns it; the accrual is missing — chapter-scope, no line cite |
| **C-3** | DANGLED SPEECH-ACT | a spoken question/offer/greeting gets no response or *marked* non-response | `"…?"` followed by >`DANGLE_WINDOW` (default 2 paragraphs) of narration/other action with no reply-beat and no page-marked delay |
| **C-4** | UNATTACHED NARRATION | description/perception with no perceiving subject | a paint-block opens with nobody seeing; perception arrives unattached to eyes/hands/mind |
| **C-5** | COLD TOPIC-CUT | a paragraph-level subject change with no bridge | ¶N+1's topical entity shares no referent with ¶N's tail and carries no time/space/attention marker or connector |
| **C-6** | ORPHAN REACTION | an emotion/evaluation landing before its perceivable cause | a named interior or verdict whose stimulus isn't in this ¶ or the prior one |
| **C-7** | SMUGGLED POSITION-CHANGE | a body, prop, or NPC relocates/changes state between lines with no transition | tracked position at line N ≠ implied position at N+1 and no movement/transfer verb carried it — generalizes body-state (POV) to NPCs and objects |
| **C-8** | COLLIDING ROLE-NOUN | `the <role-noun>` where a literal parse competes with the intended referent | "the old boy" parsing as an old man; "the boy" vs "him" colliding; a metonym whose plain reading is a different entity |
| **C-9** | UNMARKED TIME-SKIP | a temporal jump with no marker | light/clock/activity discontinuity across ¶-boundary, no time-connector |
| **C-10** | UNSEEN KNOWLEDGE | a character uses knowledge the reader never saw delivered | an asserted fact whose delivery isn't on-page or in prior summaries — the reader-side inverse of knowledge-leak |
| **C-11** | UNBRIDGED MODE-JUMP | narration↔description↔interiority switch with no attach point | a mode change mid-¶ or at ¶-boundary with no anchor carrying it |
| **C-12** | UNANCHORED EVAL-RUN | >`EVAL_RUN` (default 2) consecutive paragraph-blocks of evaluation/monologue with no concrete anchor | braided monologue or verdict runs with zero object/position/sense inside — legal register, cumulative fog |

## Generation-side rules (the drafter's half — full text in
`canon/hunts/draft-rules.md`; cited here as their class mapping)

- **C-1/C-2 → the INTRODUCTIONS ledger** — declared at Step 0.9, every
  named referent/term/collective gets `→ introduced at <beat> via
  <paint|gloss|context>`; premise-critical rows land in the first
  ~500 words, stated, never only implied.
- **C-3 → the dangle rule** — unanswered speech-acts get a marked beat
  inside the window.
- **C-4/C-11 → the perceiver rule** — every description beat attaches
  to a declared perceiver (the skeleton's `perceiver:` row).
- **C-5 → the bridge rule** — subject changes carry a one-line bridge;
  cuts are marked moves.
- **C-7 → the positions row** — skeletons declare character/prop
  positions at open/close; transitions render or compress-with-cause.
- **C-6/C-9/C-10** — existing hunts extended (anchor-before-detail
  mid-scene; time-markers; the reader-evidence version of knowledge).
- **C-12 → the eval-run re-anchor** — evaluative runs re-anchor to the
  concrete inside the cap.
- **C-8** — the naming-map already owns narration-forms; this class is
  its reader-side shadow: a legal form that still collides (literal
  parse ≠ intended referent) is a finding.
