---
name: phase-planner
description: >
  Break a story arc into sequential phases — plan each phase one at a time with 3+ detailed
  options, lock each phase before planning the next. Sits between arc-planner (chapter
  breakdown) and the arc concept: arc → phases → chapters. Use for "plan phases",
  "phase planner", "break the arc into phases", "arc phases", "phase outline".
---

> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready.

# Phase Planner: Arc → Sequential Locked Phases

> **The image test (author-locked 2026-10-13 — hard bar, no silent
> waivers):** every entity description — plant, creature, item,
> working, place, person — must be granular enough that EVERY
> reader pictures the same image: a signature visual + exact spec
> (size/measure, color-shade, structure, behavior, distance-view)
> + quality-tells. Below-bar = FAIL at any gate. Waiving requires
> a clear author reconfirmation (explicit yes/no asked in chat),
> never implicit. Canon: `.devin/skills/_shared/image-test.md`.

> **Novel root:** all `story-bible/`, `work/`, and `exports/` paths are relative to the
> active novel in `novels/<slug>/` (pointer: `webnovel-forge/.active-novel`).
> **Load (canonical):** `.devin/skills/_shared/load-index.md` §`phase-planner` — the index row binds; span files resolve `arcs/<arc>/…`, cards via `story-bible/index/`.

An arc is too big to plan in one pass. This skill subdivides an arc into **phases** —
movements (author-locked outcome convention 2026-10-13: arcs are
phase ≈ 10 ch) with their own mini-arc (entry state → escalation → exit
state) — and plans them **one at a time, in order**. Each phase gets 3+ detailed options;
the author picks or remixes; the phase is locked and documented in full; only then does
the next phase get planned — **built on the locked phases before it**, never in parallel.

**Generation discipline (author-locked 2026-10-07):** phase options vary on
the *movement axes* — **the phase-question it opens** (its PITQ at arc
radius), **the escalation shape** (linear ramp / stepwise jumps /
valley-then-spike), **what it pays vs opens** (the promise-ledger balance),
**the register** it runs in (tense/sad/action/scheme — rotating across
phases). Every option carries the concrete beat-sequence only that reading
produces. When options collapse to plot-summary variants, STOP and ask.

**Choice advisory (batched 2026-11-10):** the assembled phase plan
carries ONE `ADVISORY:` block from a fresh-eyes subagent at lock —
never per wave (`_shared/choice-advisory.md`); the locked phase doc
records `advisory: followed / declined (<why>)` per changed pick.

The result: `story-bible/arcs/<arc-slug>/phase-NN.md` documents that arc-planner expands
into chapter-by-chapter plans.

## The Core Loop

```
Load the arc's Pass-A artifacts (arc-outline.md, world-motion.md,
  character-growth.md, b-plots rows — see §1 Inputs)
  → propose the arc's full phase division (phase-count scales to the arc's outcomes, not a fixed span)
  → author confirms or adjusts the division
  → FOR each phase, in order:
      1. Load the director's phase review for THIS phase (mandatory —
         run story-director phase-review mode first if absent; its
         slot-map, cast plan, and growth shape frame every wave)
      2. Build the phase in incremental chat waves (see Step 2)
      3. Author picks / mixes / modifies / rejects at each wave
      4. Assemble the full phase doc in chat → confirm → lock (≥500 words)
      5. Run the post-lock check (Step 3.5): verify consistency + recommend
         the next phase's direction
      6. Move to next phase, informed by all locked phases
  → if drafted reality drifts from a later phase, re-plan that phase on
    the fresh canon — phases lock sequentially, revisions are explicit
```

**Outcome convention (author-locked 2026-10-13):** arcs and phases are
**outcome-delimited** — a phase is an outcome-step, not an ~N-chapter
quota; its chapter span is an *estimate for scheduling* (halfway
checks, drift gates, lookahead deadlines), never a lock. Arcs are
planned whole, but their span flexes to the plot. (The ~100ch/~10ch
scale convention of 2026-10-06 is retired.)
The direction-ladder (trajectory) fixes escalation *direction*, not phase
contents.

**Never generate options for phase N+1 before phase N is locked.** Later phases depend
on earlier ones — an unlocked phase means every downstream option is built on sand.

## 1. Inputs

Collect before proposing the division:

- **Director's compass/review** (`story-bible/director-brief.md`) —
  **mandatory at both zooms.** The arc compass (filed at arc start)
  is the opening position for the whole division — its spine threads,
  escalation tier, and cast inventory frame the phase division; if
  absent, run **story-director** (arc-compass mode) first. **And
  before each phase's Wave 1, the director's phase review for *that*
  phase must be filed** — its slot-map, cast plan, growth shape, and
  span audit frame every wave. If no phase review exists for the
  phase about to be planned, run **story-director** (phase-review
  mode) first — a phase plans inside its review or not at all.
- **Materials manifest** (`story-bible/materials-ledger.md` — the
  span's section, filed by the same phase review). **Wave-1 gate
  (mandatory):** every row in this phase's span must be ✅ carded or
  scheduled with owner+deadline before Wave 1 opens — a needed entity
  with no card and no ledger row is a STOP: escalate to
  story-director, don't wave around it.
- **Arc outline** — load `story-bible/arcs/<arc-slug>/arc-outline.md`
  (arc-planner Pass A's locked skeleton) plus its sibling artifacts
  (`world-motion.md`, `character-growth.md`, the arc's b-plots rows).
  If no arc-outline exists, the arc was never planned — escalate to
  arc-planner Pass A; only for a pre-ladder arc (legacy canon) may
  the author dictate the outline in chat.
- **Starting state** — where the story is when this arc opens (from state-board.md /
  last chapter's ending)
- **Ending state** — where the arc must land (the next arc's entry conditions)
- **Target length** — chapters or word count, if known
- **Must-hit events** — plot points the author has already decided
- **Locked context** — reveal-plan.md, foreshadowing.md (setups due this arc),
  character-arcs.md (where each character's arc must move), **character-growth.md
  (the arc's per-MC growth projection — the targets this phase's growth wave
  must serve; mandatory read 2026-10-06)**, series-plan.md (if the arc
  is part of a larger structure)
- **Design doctrine (added 2026-10-09):** load
  `reference-library/design/editorial-diagnosis.md` §2–3 — the
  missing-material table runs per phase (a phase with no colliding
  want or no closing door is thin, not quiet) and the five gates set
  the post-lock ambition check.
- **Event banks (added 2026-10-11 — resolve per committed type):**
  for every event-type/edge-event/comedy-type the phase commits to,
  load the owning entry (`power-systems/conflict-taxonomy/` ·
  `relationships/relationship-taxonomy/` · `story-craft/comedy/` ·
  `org-craft/` — org-events like succession crisis, trade war,
  audit, purge, muster, siege-craft: the domain file's scale-ladder
  tier is a precondition like any other — a succession crisis needs
  a mature org, not a band):
  its yield must fit the span (~10ch wants pulse/burst rows;
  sustained for the spine; structural types are arc-owned, not
  phase-owned), and its unmet preconditions become span-rows with
  owners — never assumptions. A phase whose spine rows can't fill
  its chapter capacity is PHASE-THIN *upstream*: the phase plan
  names the supplying type; the director's span-debt read shouldn't
  have to catch it mid-run.

## 2. Step 1 — Propose the Phase Window

From the arc outline, propose the arc's **full phase division** —
phases scale to the arc's outcomes (outcome convention, author-locked
2026-10-06). Each phase is still planned and locked one at a time, in
order; if drafted reality drifts from a later phase, that phase gets
explicitly re-planned on fresh canon. Present in chat (this is the one
structural decision made in conversation, not in a file):

```markdown
## Arc: [name] — Proposed Phases

| Phase | Chapters | Movement | Question it answers |
|-------|----------|----------|---------------------|
| 1 | 1-4 | [what changes] | [the dramatic question driving this phase] |
| 2 | 5-9 | ... | ... |
| 3 | 10-14 | ... | ... |

Each phase gets planned in detail, one at a time. Adjust the division now —
once we start locking phases, the division is fixed.
```

Rules for the division:
- **~10 phases per arc** (arc ≈ 100 ch / phase ≈ 10 ch) — much fewer means
  phases are too big to plan usefully; much more means overhead without benefit
- Each phase needs its own **dramatic question** — if a phase can't state what it's
  about, merge it with a neighbor
- Phase boundaries land on **state changes** — a reveal, a reversal, a new status quo
- Tension should vary across phases — flag if the division puts three quiet phases
  in a row

The author confirms or adjusts the division. **Once phase 1 planning starts, the
division is locked** — changing it later means re-planning unlocked phases.

## 3. Step 2 — Phase Design Waves (per phase, in order)

Build each phase **incrementally in chat** — slow and divided, one dimension per
wave, 3 options each. Each wave builds on prior picks.

**Wave order — plan the MC's JOURNEY, not the style.** Options differentiate on
what happens to the protagonist: what he pursues, gains, faces. Skip dimensions
the author already fixed.

1. **The journey focus** — 3 genuinely different journeys through the phase:
   what the MC is pursuing and how the phase moves him (his goal this phase +
   the plot vehicle carrying it — a job line, a hunt, a mystery, a debt).
2. **The plots & encounters** — 3 concrete event sequences for the picked
   journey: the jobs, conflicts, encounters, and complications he actually runs
   into (4-6 beats each: what happens → what it costs him).
3. **Progression outcome** — what he gains/masters by phase end: skill levels,
   stage-breaks, copied patterns, resources, rank, knowledge. Check the power
   system's gates — the gain must be legal for his access.
4. **The MC's growth (mandatory wave — author-locked 2026-10-06)** — how he
   *grows* this phase in three lanes, asked separately: **knowledge** (what he
   learns/can do that he couldn't — world, system, people), **emotion** (what
   shifts inside — which pressure lands on his lie), **character-direction**
   (which arc-stage moves — lie held → cracked → turned → new truth; what
   evidence the phase must produce). A phase where the MC doesn't grow in ANY
   lane is flagged, not silently locked. The phase doc also plans the
   **micro-beat cadence**: which chapter slots carry growth beats so the
   ≤2-consecutive-holds rule never binds late.
5. **Exit state & handoff** — where he and the world land; what the next phase
   inherits.
6. **Arc pressure + reveals/setups + risks** — whose arc moves; what's revealed
   vs. planted (check reveal-plan.md, foreshadowing.md, character-arcs.md);
   honest risks + reader experience.

Then **assemble the full phase in chat** — one consolidated block with premise,
entry state, beat sequence (each beat: what/why/cost), exit state, arcs, reveals
& setups, threads, risks, reader experience — confirm or adjust, then lock.

### Handling the author's opinion

- **Pick** → proceed to lock
- **Mix** ("A's opening with C's ending") → merge into a hybrid, confirm the merged
  shape in one chat paragraph, then lock
- **Modify** → apply the change, confirm, lock
- **Reject all** → ask what's wrong with the direction (too safe? wrong focus? missed
  the tone?), generate a fresh set informed by the rejection — never just reshuffle
  the same ideas
- **"Surprise me"** → pick the option with the best risk/payoff balance and say why

## 4. Step 3 — Lock the Phase

Once the author confirms, write the locked phase document:

```
story-bible/arcs/<arc-slug>/phase-NN.md
```

**Minimum 500 words.** This is the canonical reference arc-planner and the chapter
forge will build from — thin phase docs produce thin chapters.

```markdown
# Phase [N]: [Name] — [arc name]

**Status:** LOCKED — [date]
**Chapters:** [estimated range]
**Halfway chapter:** [the chapter where story-health's drift gate
fires (§3.6) — named at lock, never "about the middle"]
**Dramatic question:** [what this phase is about]

## Premise
[the core idea, expanded — what makes this phase necessary to the arc]

## Entry State
[where every relevant character, thread, and world element stands when the phase opens —
must match the previous phase's exit state exactly]

## The Movement
[the full beat sequence — each beat: what happens, why, what it costs, what it changes.
This is the heart of the document — be specific enough that a chapter plan can be
derived from it without inventing new plot]

## Exit State
[where things land — the handoff conditions for the next phase]

## Character Arcs
[whose lie gets pressured, whose stage moves, what evidence the phase must
produce. **MC growth row (mandatory):** knowledge gained / emotional shift /
character-direction moved this phase — three lanes, each named.]

## Reveals & Setups
[what's revealed (with target chapter), what's planted (with payoff phase), what's
deliberately withheld]

## Threads
[open threads advanced, threads opened, threads resolved]

## Reader Experience
[emotional texture, tension level (1-10), the moment readers will remember]

## Risks & Mitigations
[what could go wrong in execution and how the chapter plan should handle it]

## World in Motion (mandatory — author-locked 2026-09-27)
[≥2 non-MC threads: entity → intent → in-phase actions → consequences →
on-page surface points. The world acts while the MC isn't looking.]
```

After writing, confirm in chat: *"Phase [N] locked — `arcs/<arc-slug>/phase-NN.md`.
Ready to plan Phase [N+1]?"* — then generate the next phase's options **using the
locked phase's exit state as the new entry state**.

## 3.5. Post-Lock Check — consistency + recommended direction (MANDATORY)

After EVERY phase lock, before offering the next phase, run this check in chat —
and, since 2026-10-16, this self-audit is the first stage of the **span gate**
(`_shared/span-gate.md`): once the list below passes, the locked phase doc goes
to a hostile fresh-eyes review subagent (phase tier: the phase's job in one
sentence ≠ the arc's job restated; drift-check schedulable; entity needs cascaded
to lookahead with deadlines). Findings disposition FIXED/KEEP/FP before the next
phase's waves open; the phase doc carries `SPAN-GATE: clean after N round(s)` —
a phase without the line shipped ungated.

**Receipt (added 2026-11-09):** the check's rows land in
`arcs/<arc>/phase-NN-self-audit.md` beside the phase doc — one row
per check (the span gate's Step-1 receipt; a check that lived only
in chat is a check the reviewer assumes never ran).

**Consistency check** — verify against everything already locked:
- **Entry = prior exit** — the locked phase's entry state matches the previous
  phase's exit state exactly; flag any drift. Entry/exit states are written
  as **itemized state-tables** (character power / possessions / knowledge /
  standing / resources / world-state — one row each) so the match is
  checkable item-by-item, not prose-parity vibes.
- **World-motion present (author-locked 2026-09-27):** the locked phase
  carries ≥2 non-MC threads in `## World in Motion` + world-threads.md
  rows — a phase whose world doesn't move is rejected at lock.
- **Thread-flesh (author-locked 2026-09-27):** every world-motion thread
  passes the four-point bar (entities carded / mechanics defined /
  consequences concrete / surfaces scheduled). A thread failing the bar
  can't lock — its missing entities go to lookahead with owner+deadline.
- **Lookahead handshake (author-locked 2026-09-27 — mandatory):** at lock,
  the phase's entity/lore needs get WRITTEN as lookahead.md rows — each
  with owner skill + needed-by chapter. Rows the director's phase review
  pre-staged get reconciled, not duplicated: a moved chapter assignment
  updates the needed-by; a staged row the locked phase dropped gets a
  🔶/dropped note with a reason, never a silent delete. The refresh
  ritual runs here, not in someone's memory.
- **Arc trajectory** — the phase still lands the arc's must-hit events on
  schedule (check the arc outline/series-plan); flag if the locked phase moved,
  cut, or retimed a must-hit event.
- **Canon compliance** — no locked phase contradicts the powers/ system
  cards, power rules,
  species cards, or earlier canon; any canon changes the phase introduced are
  written back to their owner files.
- **Setup integrity** — every planted setup has a payoff home; every promised
  reveal has a delivery phase; flag orphans.
- **Pacing shape** — tension across locked phases still alternates; flag a
  flat run.
- **Ambition check (added 2026-10-09 — editorial-diagnosis §3):** the
  locked phase's best possible execution must clear "discerning reader
  remembers it." A phase that locks competent-but-dead (no collision,
  no closing door, no question it answers with force) gets flagged
  back to the director's phase review — not polished into place.
- **Template pins (added 2026-11-09 — deterministic; a grep convicts
  these before the hostile pass does):** `**Halfway chapter:**`
  populated and inside the declared chapter range · doc ≥500 words ·
  `## World in Motion` carries ≥2 threads · no bare `#NN` refs (cite
  `ch-NNN` / `phase-NN` / `ledger-#NN` — the plan-check namespace rule
  at phase scale).

**Recommended direction** — then give one recommendation for the NEXT phase:
the journey focus, the must-hit beats, and the threads that most need
advancing — derived from the locked exit state + the arc's remaining
obligations. The author still runs the next phase's waves; the recommendation
is the starting posture, not a decision. **It feeds the director's phase
review** — the review must run before the next phase's Wave 1 and turns
this posture into the prescribed frame (slot-map, cast plan, growth shape).

Report in chat as:
```
Post-lock check — Phase [N]:
✓/⚠ entry↔exit chain · arc trajectory · canon · setups · pacing
Recommended for Phase [N+1]: [direction — journey focus, must-hits, threads]
```

## 3.6. Mid-phase drift gate (author-locked 2026-09-27 — MANDATORY)

A phase locks, then its drafting span happens (estimated at lock, flexed by the plot) — the dangerous
silence is mid-phase. At the phase's halfway chapter — named in the
phase doc's `**Halfway chapter:**` field at lock — story-health runs
a **drift gate**. **Trigger (author-locked):** the chapter-gate's
story-health invocation checks the shipped chapter number against
the active phase's `Halfway chapter:` field — a match fires the
drift-gate audit inside story-health (`story-health/SKILL.md`,
drift-gate mode), whose verdict lands in `audit/health.md` + the
phase doc. The gate owns the firing; nobody has to remember.

- Is the exit state still reachable from the drafted reality?
  (planned gains arrived? planned losses happened? planned knowledge
  states hold?)
- Are the declared reveals still on schedule inside the phase's
  chapter range?
- Shape-spread check: does the shape-map intent still hold for the
  remaining chapters (any macro-form already at its budget cap)?
- Direction check: each main character's phase-direction row —
  striving or stalled?

Verdicts: **on-course** (continue) / **drifted** (adjust next plans
to re-aim) / **broken** (exit state unreachable → unlock and re-plan
the phase — a broken phase discovered at halfway is cheaper than one
discovered at the closer).

## 5. Completion

When the last phase locks:

1. **Run the arc-level coherence audit (Step 5.5) — MANDATORY.**
2. Write `story-bible/arcs/<arc-slug>/phases-overview.md` — one line per phase:
   name, chapters, dramatic question, exit state
3. Update `chapter-pipeline.md` — add the phase-level obligations upcoming
   chapters owe
4. Update `foreshadowing.md` / `reveal-plan.md` with the phase plan's setups
   and scheduled reveals
5. Suggest next step: **arc-planner** (expand phases into chapter-by-chapter
   plans) or **chapter-planner** (plan the next chapter directly)

## 5.5. Arc-Level Coherence Audit

After all phases are locked, walk the whole arc end-to-end and verify the
phases align *seamlessly* — not just pairwise. Report every finding with a
flag (⚠) and a concrete recommendation; never silently patch.

**Check, phase by phase AND across the whole arc:**

- **Chain integrity** — each phase's entry state = the previous phase's exit
  state, item by item (character power, possessions, knowledge, standing,
  world state). Flag any gain that appears without a source or a state that
  vanishes.
- **Arc spine** — lay the must-hit events on the timeline; verify spacing,
  order, and that each lands inside its phase's chapter range. Flag events
  that drifted, doubled, or orphaned.
- **Protagonist journey continuity** — trace his goal, means, and growth
  across phases: is the pursuit coherent (does phase N's focus follow from
  N-1's outcome)? Flag motivation jumps and power-level inconsistencies
  against the progression log and system gates.
- **Thread coverage** — every thread opened has a status by arc end:
  resolved, carried (to next arc — say which), or flagged orphaned. Setups
  planted in phase N must have a payoff scheduled before the arc ends.
- **Escalation shape** — stakes, opposition quality, and tension should rise
  arc-wide; flag flat runs (3+ same-register phases) and premature peaks.
- **Direction rows (author-locked 2026-09-27 — MANDATORY):** a phase
  cannot lock until `direction-ledger.md` carries a row for every main
  character appearing in it — surface want, deep want, on-page
  expression. Phase-start refreshes the ledger (2 phases ahead);
  phase-end reconciles each row (striving/stalled/blocked/paid).
- **MC growth present (author-locked 2026-10-06):** the locked phase's
  Character Arcs section carries the MC growth row — knowledge,
  emotion, character-direction lanes all named. Zero-lane growth =
  flag before lock.
- **Phase-close peaks (author-locked 2026-09-26)** — each phase's LAST
  chapter must be its highest-intensity chapter; the 2–3 chapters before
  it ramp toward the peak. When laying out a phase, name the closing
  chapter's register (tense/sad/action/scheme/dread/pursuit) and check it
  doesn't repeat the previous phase-closer's register. A phase ending
  quiet = failed close.
- **Canon deltas** — list every canon change the arc introduced; verify each
  was written back to owner files (powers, creatures, glossary, world).
- **Cast continuity** — recurring characters' positions track phase to phase
  (who knows what when, who's alive when); flag a character who vanishes or
  knows something they never learned.
- **End-state handoff** — the arc's exit state must equal the next arc's
  required entry conditions; flag any promised setup with no destination.

**Report format:**

```
## Arc Audit — <arc name>
| Check | P1 | P2 | ... | Verdict |
| Chain integrity | ✓ | ⚠ ... | |
...
### Flags & recommendations
- ⚠ [finding] → [recommendation]
- ✓ [clean items, one line]
```

## 6. Rules

- **Sequential, always.** Phase N+1 waves never start before phase N is locked.
  If the author wants to skip ahead, lock the current phase first — even a
  provisional lock is better than planning on an open question.
- **Locked means locked.** A locked phase can only be changed by explicitly unlocking
  it — which flags every later phase for review, since they were built on it.
- **Options live in chat, one dimension per wave** — 3 options each; the next wave
  builds on prior picks. Slow and divided.
- **Every wave is a real choice.** 3 options that differ genuinely — not three
  costumes on the same direction. **And every option names the mediocre
  default** — the genre's average version of this beat — so the pick is
  Excellence-Bar legible (_shared/creation-gates.md): the author must be able to see why
  each option isn't the generic thing. If the best available option is
  still generic, say so and route the dimension through its owning skill
  instead of locking filler.
- **Check the trackers.** Every option must respect reveal-plan.md, foreshadowing.md,
  character-arcs.md, and the locked phases before it. An option that contradicts
  locked canon isn't an option — it's a retcon proposal; say so.
- **The phase serves the reader.** Every option states its reader experience — the
  arc is designed for how it feels to read, not just what happens.
