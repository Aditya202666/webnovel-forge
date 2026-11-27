<!-- extracted from chapter-planner/SKILL.md 2026-11-10 — the plan-gate verification phase (hostile review, verify-round, lock). Section references (§5.5) resolve to this file. -->

## 5.5. The Plan Gate (mandatory — author-locked 2026-10-05)

A locked plan is verified like a draft is — the planner never
self-certifies. After `chapter-spec.md` is written and **before** the
chapter-drafter handoff, the plan runs the same hostile fresh-eyes
doctrine as chapter-gate, in miniature. The failure mode this kills:
a plan that "looked right" to the context that built it shipping a
load-fault, a knowledge leak, or an unflagged forge-debt into the
draft.

### Step 0 — Mechanical pre-pass (added 2026-11-09)

Before any subagent spawns, run `work/tools/plan-check.sh work/chapters/ch-NNN/chapter-spec.md`
— its rows are the mechanical-registry classes the review shouldn't
spend context on (never-on-page bible-terms, bare `#NN` refs, PRE-LOAD
gaps vs the writer's Step-0 list, missing risk-register). Every row
resolves FIXED or dispositioned **before the review spawns** — the
review file cites `plan-check: <N rows cleared>` as given context and
hunts semantics only.

### Step 1 — Review subagent (hostile, fresh eyes)

Spawn a **read-only subagent that never saw the planning session**.
**The `plan-notes.md` must be filed BEFORE this spawn** — the
review audits "the plan + its self-audit"; a review that cites a
not-yet-filed self-audit is a flag (the audit's content ran but its
receipt landed late — same class as ch-008's substitution, milder).
**v2.0 overlap (2026-11-11):** the review spawns at decision-table
presentation on the `STATUS: presented` spec — it reads while the
author picks; the author's pick-deltas and the review's findings
disposit in ONE fix pass (a pick-delta gets the same stale-string +
knock-on sweep as a fix). The spec locks only after dispositions +
verify land clean.
**Legacy specs (added 2026-11-11):** a spec locked before the pull
schema fails the new `plan-check.sh` pull rows by definition — a
re-gated legacy spec runs the planner's Pull Pass to fill the layer
first, then gates. That's intended, not a checker bug.
It reads `chapter-spec.md` + `canon-pins.md` (the artifact it
audits) + **the full load-set the draft will use** —
the writer's pre-chapter load scoped to what this chapter touches:
state-board, phase plan, last chapter's summary + draft tail,
checker-config, pending-ledger, lookahead, calendar + timeline,
established-facts, narration-names, emotional-map, chapter-shapes,
prose-window, callbacks, b-plots, reveal-plan, habits-and-tells,
every entity/power card the plan touches — and for a mechanics-heavy
plan, the chapter-drafter's gate rules. **The review file declares
the literal file list it read; a skipped file is named with its
reason — and a skipped file the plan's content depends on
invalidates the review**: re-run the reviewer on the complete set,
never let the verify pass discover the gap (learned from ch-004:
the R1 reviewer skipped 9 files; the verifier loaded them and found
14 new findings clustered in the skipped territory — a guaranteed
second round bought by the first round's thin load).

Standing prompt contract (state all of it):
- "You are a hostile auditor. Assume at least one fault exists; hunt
  until you find it or can name what you checked."
- Hunts: canon-fidelity (numbers, costs, names, knowledge walls,
  timeline math), **director-compliance (the brief's verdict honored —
  INSUFFICIENT-MATERIAL/WIPE commissions verified landed against the
  actual cards; the brief's prescriptions visibly answered or
  explicitly deferred with reason)**, beat-chain logic (arrows,
  causality), **causal-chain
  integrity (and-then-only joints = findings), scene-engine
  completeness (unfillable cards = plan-gaps, not prose to fix later),
  intel-landing fields present, constants pinned and card-consistent —
  **and rate-derived**: re-run the ledger-rate simulation over the
  scene-clock (base + rate × elapsed − spends), not just the
  arithmetic — pull-map dead zones**, **beat-class runs (≥3 consecutive
  same-class beats = the flat-band factory)**, load vs. word
  budget, payoff distribution, emotional arc, continuity hooks, voice/
  forge-debts the plan forgot to flag, risk register gaps,
  **template conformance (every §5 plan-template field present —
  the header rows + the `##` sections — PRE-LOAD, SPEC, PAYS, PACE,
  unit-typing/PITQ/[P]/[T] per beat, Interactions carrying
  edge+palette+agenda; a dropped section is a finding, not a style
  choice; sections the template marks conditional are exempt)**,
  **fake-fill (added 2026-10-11 — the dishonest-fill class):
  `COST: none` / `minimal` / `negligible` / a cost that restates
  the want = a card filled dishonestly = plan-gap, not a passed
  field (learned from engine cards shipping `cost=none` — every
  engine has a cost: attention, position, exposure, time, a
  resource, or a relationship)**,
  **self-audit receipt (work/chapters/ch-NNN/plan-notes.md
  exists with one row per §5.4 hunt — missing file = the audit
  never ran)**,
  **closed-set (hedge-pins — `optional`/`if any`/`may cut`/`if
  rendered`/`as needed` are banned; every element is in, out, or
  deferred-with-reason — a maybe can't be membership-diffed)**,
  **design-cost (added 2026-10-11 — the felt-cost hunt run at plan
  price): name the plan's top-2 most conservative elected
  constraints — the at-range frame, the withheld decision, the
  texture-only slot — and price each against the reader-side
  fronts: which front (pull · pace · bond · want-visibility) pays
  if this choice is wrong, and how hard? A constraint
  that could cost ≥2 fronts needs a written reason, not a vibe
  (learned from ch-004: a 4-round gate-clean plan scored 82 —
  ~10 of 18 lost points itemized as plan-level structural debt no
  hunt asked about))**,
  draftability — anything the draft would have to invent that the plan
  didn't pin,
  **pull-structure (added 2026-11-11 — the engagement hunts at plan
  price; structural preconditions, never felt judgment — the gate
  checks that pull is declared and shaped, not that it lands):**
  (a) **pull-card honesty** — every SCENE card carries the reader-side
  block and the fields are honest: `PRICE` concrete + placed at a
  named beat (an abstract or beat-less price = the ch-001 class),
  `READER-EXIT` ≠ entry restated, `LOOP` rows not all-empty outside
  marked rests — reader-side fake-fill is the same class as
  `COST: none`;
  (b) **page-state legality (RM-1 at plan price)** — a `READER-ENTRY`
  that cites plan-secrets / unshipped knowledge = an omniscient spec;
  the scene will explain what the reader doesn't doubt;
  (c) **the declared curve** — `PULL-CURVE` present and shaped: a
  named peak scene + position, rests marked, no uniform-TEMP run
  unmarked; `OPENING-PULL` present with a landing bound — missing or
  back-loaded = the ~130-lines-of-inventory class;
  (d) **the exit** — `EXIT-STATE` holds ≥1 named loop; a fully-closed
  chapter is a tidy-closure plan;
  (e) **K-MODE legality** — every scene's mode declared; a reader>POV
  mode whose privileged info was never installed on prior pages =
  unearned irony; a reader<POV mode with an invisible gap =
  mystery-without-awareness; withhold rows missing awareness-mode or
  due-by = undecided hiding;
  (f) **loop-ledger continuity** — `LOOP-SEED` accounts for every row
  of the prior spec's pull manifest + the last `## pulls` ledger (a
  held loop that vanishes is a dropped thread, not a plan choice);
  every `[T]` beat in the chain names the pull it carries (a
  ledger row, or a clock / friction / withheld info it keeps
  alive);
  (g) **CQUESTION honesty** — present, and it actually questions
  (a topic named is not a question asked; "can X survive being Y"
  formulates, "the contest" doesn't).
- Output: a /10 score + per-dimension subscores; every fault gets a
  severity + a fix-direction; strengths named briefly.
- "Every issue — however small — goes in the report. Borderline =
  FLAG, never forgiveness."
- **Writes findings to `work/chapters/ch-NNN/plan-review-R<n>.md`**
  (the file is the evidence; chat is the summary).

### Step 2 — Dispositions (nothing is flag-only)

Every finding resolves to `FIXED` / `KEEP` (deliberate, written
reason) / `FALSE-POSITIVE` (named evidence). **"Minor" is not a
disposition** — an unapplied flag is a fix not yet done. Fixes land in
chapter-spec.md in the same pass; author-decision items get surfaced to chat,
never silently assumed.

**The residual sweep (added 2026-10-09 — the two-site fault law;
extended 2026-10-10 — the knock-on law):** after applying each fix:

a. **Stale-string grep** — grep chapter-spec.md for the stale string and its
   variants file-wide. A fact corrected in Constants but surviving in
   Anchor or Interactions is not FIXED; a fix isn't FIXED until the
   old string's count is zero *at its flagged sites*. (Learned from
   ch-003: two of three verify rounds were fix-propagation failures —
   correct repairs that only touched one site.)
b. **Knock-on reference sweep** — for every fix that *moves,
   re-times, re-attributes, or re-sites* an element (not just renames
   it), list every plan site that asserts something *about* that
   element — when it lands, where it was seeded, who renders it, what
   it triggers, which payoff-slot it occupies — and confirm each
   still holds. String-grep catches renames; only the reference sweep
   catches moved logic (learned from ch-004: re-siting the rule-seed
   field→report left a "seeded at the field" pointer, a stale
   "first-rendered at ~25%" payoff claim, and a temporal knot —
   three of the R2 round's six findings). **And when the element is
   an entity/power/date/constant, re-derive the affected
   `canon-pins.md` sections (v2.0) — pins are generated FROM the
   spec; the sweep can't reach them. Stale pins = thin-pin faults at
   gate, or worse, a pre-pick constant transcribed into the draft.**
c. **Fix-at-cite** — each fix lands at the finding's *cited
   coordinate*; the disposition notes record the before→after quote
   at that cite. Repairing a parallel sentence while the flagged line
   stands is not FIXED (learned from ch-004: the "all day" flag at
   :156 was "fixed" on the :31 parallel — a whole verify round spent
   catching one word).
d. **Re-read before write (2026-11-11 — the 10:48 stomp class):** the
   fix-pass applies deltas to the file it just re-read — never a
   whole-buffer overwrite from earlier state. ch-001's spec was stomped
   by a stale-copy write mid-fix; a write landing content older than
   the on-disk file is a stomp. Re-read, then apply the delta — same
   rule binds canon-pins.md.

### Step 3 — Verify (one cold round, then mechanical — re-capped 2026-11-10)

The fix-verify loop used to spawn a fresh cold subagent per round —
~15–18 min each at a full load-set, ch-009 measured three rounds ≈
54 min. Re-capped on cost evidence: **one cold verify round; every
subsequent fix-verification is mechanical.**

**Round 1 — cold verify (one subagent, delta-scoped):** a second
subagent — **not the reviewer, not the fixer** — hunts **the delta
only**: every `FIXED` row re-checked against current chapter-spec.md;
every `KEEP`/`FALSE-POSITIVE` re-argued; each fix's knock-on radius
and any regression it could have introduced (wrong render, canon/
hard-gate breach). The full-load-set whole-plan backstop is retired —
the review already paid that load; paying it again per round is the
defect the 2026-11-09 latency audit named. Writes
`work/chapters/ch-NNN/plan-verify-R1.md`. Findings outside the delta
scope land in a `## Writer-notes` section (each dispositioned
`deferred-to-draft: <reason>` — they don't re-trigger the loop).

**A second cold round fires only when a fix touched a constants/mechanics
row** — the `## Constants` table, a canon-pins numbers/mechanics row, or
a PRE-LOAD/PAYS declaration (2026-11-11 — narrowed from "an engine
card's fields"; a QUESTION/PAINT row doesn't buy a cold context, and
the connector class is now owned mechanically at draft-check §6).

**Round 2+ — mechanical:** the planner runs
`bash work/tools/plan-check.sh chapter-spec.md --verify-fixes plan-verify-R1.md`
— the quoted fix-rows verify against the spec (before-strings gone,
after-strings present) and the stale-string advisory sites get eyeballed.
Rows carrying no quoted strings stay in the verify file's Writer-notes
with dispositions — they are dispositioned, not dropped. A fresh hostile
agent told "assume ≥1 fault" will always find the next-smaller layer —
ch-004 spent two subagent runs on seven word-level findings; the
converged scope is what lets the loop end.

### Step 4 — Converge or escalate

The plan is gate-clean when the cold verify + mechanical re-checks
return **zero new in-scope findings and zero regressions** (writer-notes
rows don't count against the gate). If the R1 verify's surviving rows
are all trivial one-line fixes with prescribed directions, the planner
applies them, files a `## Cap-closure` addendum on the R1 file
(before→after at each cite + the residual greps), and reports the
closure — no second cold subagent for word-level residue. A plan still
carrying ≥ MINOR or undecided findings after the mechanical round
**escalates to the author** with the surviving rows; it does not hand
off dirty.

### Step 5 — Handoff

Only a plan-gate-clean plan hands downstream (chapter-drafter). The
`plan-review-*.md` / `plan-verify-*.md` files stay in the chapter
folder as evidence — later checkers (chapter-gate, refiner) may read
them to trace what the plan meant to deliver.

**A plan edited after the gate re-runs the gate on the delta** — an
author's post-lock adjustment invalidates the evidence for the
changed surface; the reviewer hunts the delta plus its knock-ons.

