---
name: chapter-planner
description: >
  Plan the next chapter before writing it — the planner derives the spine
  (shape → anchor → beat chain → PULL PASS → engines) and presents ONE
  batched decision-table (every row carries options + a marked
  recommendation; the pull-spine — chapter-question, pull-curve, opening-
  pull, exit-state — sits as visible rows the author picks like any
  other) while the hostile plan-review runs concurrently — then locks
  chapter-spec.md and asks before the chapter-drafter runs (pipeline
  parts — never auto-invokes).
  Use for "plan chapter", "chapter plan", "chapter options", "plan the next chapter",
  "chapter planner", "what should happen in this chapter".
---

> **Contract header (added 2026-11-10):** this file is a PROCEDURE — inputs,
> steps, filed outputs, hard gates. Doctrine (why the steps work) lives in
> `reference-library/` and `.devin/skills/_shared/` — cite it, don't paste it.
> A rule that accretes here without an enforcement row in AGENTS.md's gate
> contract is a convention — name it so or delete it (the new-rule protocol).

> **Rebuild note (2026-11-11 — the pull rebuild):** evidence
> `optimization/engagement-rnd/08` — ch-001's spec carried pull *intent*
> (PITQs, a pull manifest, [P+] deltas) and still shipped flat (engine
> 89–92, author 60): the plan **audited** pull in review hunts and
> **derived** it nowhere — every reader-facing decision (what the scene
> costs the reader, where the price shows, the temperature curve, the
> opening's landing bound, which loops stay open) was left to draft-time
> invention. The rebuild inserts the **Pull Pass** (Wave 2.4) between
> the beat chain and the engine pass: pull is now *derived at plan
> price* into the same fields the chapter-drafter's Step-0.9 declares —
> seed-and-confirm replaces derive-when-absent. Every audit verdict
> (KEEP / REWORK / KILL) is logged in 08 §5.


> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready. **Load `narrative/scene-and-tension.md` +
> `narrative/composition-engine.md` + `narrative/pov-and-distance.md`
> every run** — the mechanics this skill executes (scene/sequel typing,
> PITQ formulation, promise-ledger math, psychic-distance planning, and
> the scene-engine card format the plan must feed) live there.
> **Load `narrative/serial-craft.md` for the Opening and Ending
> waves** (added 2026-10-09) — the hook-type taxonomy, rotation rules,
> cliffhanger debt windows, and the openings/endings type-tables the
> waves pick from live there.
> **Load `design/editorial-diagnosis.md` every run** — the Wave 0
> material audit (missing-material table, verdicts) executes its §2;
> it is not optional background.
> **Load `story-craft/pacing-and-tempo.md` §pace-budget +
> `story-craft/pace-craft.md` §P-4 every run** (added 2026-10-11) —
> the design-side pace grammar: `[P+]`/`[P]`/`[T]` beat classes, the
> dial→budget table, the material check, the delta rule, gap ledger,
> and hook rotation the `**PACE:**` field + whole-plan review execute.
> **Load `power-systems/conflict-taxonomy/INDEX.md` + the owning
> domain file when the brief names an event-type** (added 2026-10-11)
> — the event bank carries each type's preconditions, beat-shape,
> and failure modes; a brief that prescribes "a relief-siege beat" or
> "an auction-war" means the plan inherits that type's shape and its
> unmet preconditions are plan-gaps to resolve, not free choices.
> **Same rule for the sibling banks** (added 2026-10-11): a brief
> naming an edge-event → `relationships/relationship-taxonomy/INDEX.md`
> + the domain file (dyad-events / ensemble-structures / romance-
> grammar) — the bond ladder's rung gates which types are legal and
> the entry's beat-shape is the spine; a brief naming a comedic type
> or humor register → `story-craft/comedy/INDEX.md` + the domain file
> (joke-mechanics / comedic-scenes) — the type's preconditions +
> the carried-pull law + the stakes-preservation law are plan
> constraints, not vibes. **And `org-craft/`** (added 2026-10-11): a
> brief naming an org type or org-event (founding, succession, audit,
> purge, recruitment drive, trade war, mutiny, subversion) →
> `org-craft/INDEX.md` + the domain file (sect / kingdom / business /
> army / city / org-craft for shared engine + specialist orgs) —
> the entry's lifecycle stage and scale-ladder tier are hard
> preconditions (a Tier-2 sect can't run a succession war arc;
>  a stall can't absorb a bank run), the organ systems are the
> chapter's machinery, and the failure modes are plan-gaps.
> **`_shared/reader-model.md` — FULL, adjacent to the Pull Pass
> (added 2026-11-11):** the pull grammar the plan writes in — the
> field semantics, loop economics, suspense geometry, temperature
> rule, and RM-checklist the gate cites. Load it at Wave 2.4, not at
> the stack's bottom (the position law).

# Chapter Planner: Context → Derive → Table → Lock → Write

> **The image test (author-locked 2026-10-13 — hard bar, no silent
> waivers; waiving needs an explicit author reconfirmation, never
> implicit):** canon: `.devin/skills/_shared/image-test.md` — every
> entity description must be granular enough that EVERY reader
> pictures the same image. Below-bar = FAIL at any gate.

> **The mechanics base (author-locked 2026-10-07):** every chapter is
> built from Swain's two units — **scenes** (goal → conflict → disaster:
>  the POV wants a measurable thing, opposition escalates, the outcome
>  is yes-but or no-and) and **sequels** (reaction → dilemma → decision:
>  the POV metabolizes, faces a best-bad-choice, decides into the next
>  goal). Every tension beat names its **PITQ** — the binary question
>  the reader can formulate ("will she tell him / won't she") — because
>  suspense is the reader holding a question, not an atmosphere. Every
>  chapter carries its **question-stack** (scene/chapter/phase/arc-radius
>  open questions) and pays the reader ≥1 mid-chapter payoff on a
>  specific beat (the promise-ledger math: open threads are liabilities
>  with interest rates; long threads need progress payments). See
>  `narrative/scene-and-tension.md` for the full mechanics.
> **The pull layer (added 2026-11-11):** a chapter is also a **reader-
> state sequence** — the question the chapter is about, what the reader
> holds entering each scene, what each scene's failure costs them,
> which exit visibly closes, the temperature the scene runs, and what
> stays open at the close. Those are PLAN decisions (discourse order,
> knowledge-mode, peak placement, withhold scheduling are decided by
> where information sits, not by how sentences are written) — the Pull
> Pass derives them before the engine pass fills event-physics.
> See `_shared/reader-model.md` + `optimization/engagement-rnd/08`.
> **The engine layer (added 2026-10-08):** a plan is not complete when
> its beats are picked — it's complete when every scene's **engine
> card** is fillable honestly (measurable want, named friction-axes,
> escalation, yes-but/no-and turn, cost, reader-formulable question,
> value that turns). The Engine Pass (Wave 2.5) derives the cards from
> the picked beats *under the Pull Pass's reader-side declarations* and
> writes them to chapter-spec.md; chapter-drafter's Step 0.9 seeds
> `chapter-spec.md` from them. Beats chain by **therefore/but/
> meanwhile**, never and-then; intel beats carry a **landing** (what
> the information costs and which behavior it changes); numeric beats
> pin their **constants** in the plan — the plan-gate verifies numbers
> against cards, before prose exists. See `narrative/composition-engine.md`.

> **Novel root:** all `story-bible/`, `work/`, and `exports/` paths are relative to the
> active novel in `novels/<slug>/` (pointer: `webnovel-forge/.active-novel`).

Plans the chapter that's about to be written. The planner **derives the
spine itself** (shape → anchor → beat chain → **pull pass** → engine
pass — the §3 rules bind every decision) and presents **ONE batched
decision-table** — every row carrying options and **a marked
recommendation**, the pull-spine rows visible as picks like every
other. The author picks/edits/rebuilds in one interaction while the
hostile plan-review runs concurrently (v2.0 — cold context hides
inside pick latency), then locks the plan and asks before the
chapter-drafter runs (pipeline parts — author-locked 2026-10-14).

This sits between the arc/phase plans and the draft: arc → phases → **chapter plan** →
prose. A chapter written from a locked plan needs fewer revision rounds because the
direction was decided before a word of prose existed — and a chapter whose pull was
*decided* before a word of prose existed doesn't inherit a flat skeleton.

## The Core Loop

```
Load chapter context (pre-chapter load + pipeline obligations
    + the pull layer: last probe/pulls, promise-board, reader-model)
  → present the frame (what this chapter owes + its tension debt —
    not an option table)
  → derive the spine in order (shape → anchor → beat chain →
    PULL PASS → engine pass → constants → dimension bundles —
    §3's rules bind each)
  → write the candidate spec (STATUS: presented) + §5.4 self-audit
    + canon-pins.md + plan-check clean
  → present ONE decision-table (all rows — spine, pull-spine band,
    engines, bundles; options + recommendations)
    AND spawn the §5.5 hostile review concurrently — it reads while
    the author picks
  → apply pick-deltas + disposition findings in one fix pass → verify
    (mechanical; one cold round only on load-bearing fixes)
  → lock (STATUS: locked)
  → ASK "Write the chapter?" (pipeline parts — never auto-invoke)
  → on yes: chapter-drafter (chapter-spec.md + canon-pins.md)
```

## 1. Inputs — Load Before Planning

- **story-bible/director-brief.md (mandatory — the director's
  prescription):** the current brief is the plan's *opening position*
  — its picked direction, chapter-type, hard constraints, cast flags,
  and progression budget frame every wave. If no current brief exists
  for this chapter, run `story-director` first and get the author's
  direction-pick. The planner may reshape beats but must serve the
  picked direction or escalate the conflict back to the author.

**Canonical list:** `.devin/skills/_shared/load-index.md` §`chapter-planner`
— the index row is the binding list; this section renders it. When the
bible adds a mandatory file, the INDEX updates, never this skill — a list
here disagreeing with the index is a drift bug to file. Cards resolve
through `story-bible/index/` (the registry), never by inventing lists.

Run the **planning load** (mandatory — the plan must respect canon):
the tracker-level read the pins get distilled FROM — this role is the
pin producer, so its sources are the trackers themselves (pins-first
binds the writer/checkers downstream, never the producer):

- **powers/ (novels with a system layer)** — the system card
  (`powers/<system>.md`: cost-model, counterplay, asymmetry rules) +
  every ability/structure card the chapter might touch + **every
  lane/craft/society detail file the chapter surfaces** (a leveled
  NPC's behavior, prices/status/rumour texture, casting, class
  texture — in a stratified world, most social scenes touch the lane
  + society files by definition). Options that
  break the locked system are invalid on arrival — same rule as
  ability-forge.
- **chapter-pipeline.md** — what this chapter owes: planned beats, threads due for
  attention, standing rules. Every wave's options must deliver the owed beats or
  consciously defer them.
- **calendar.md + timeline.md (mandatory, author-locked 2026-09-29)** — the
  in-world clock. The chapter's date sits inside the log's chronology; every
  scene agrees with it; on-page ages derive from card `Born:` + current date.
  Every pipeline role (planner/writer/editor/refiner/checker) keeps both
  files current — a chapter without a dated calendar row fails the hard gate.
- **state-board.md** — where everyone is, condition, possessions, knowledge.
  The knowledge rows now feed two consumers: canon walls AND the K-MODE
  pass (where the reader sits relative to what each character knows).
- **The arc/phase plan** — `story-bible/arcs/<arc>/phase-NN.md` if phases exist, else
  the arc's arc-outline.md — what this chapter's slot is meant to accomplish
- **reveal-plan.md** — what this chapter may reveal, what stays hidden —
  the withholding budget the Pull Pass's awareness-modes draw against
- **emotional-map.md** — the previous chapter's closing emotion (this chapter's opening
  must connect to it)
- **foreshadowing.md** — setups due for payoff or planting
- **progression-log.md** — advancement due (check the delivery cadence in meta.md —
  is a progression beat owed?)
- **character-arcs.md** — whose internal arc this chapter should pressure
- **character-growth.md + the phase's MC growth row + growth-ledger.md**
  (author-locked 2026-10-06) — the arc's growth targets AND the running
  micro-growth record; the chapter plan must name which growth lane it
  evidences (knowledge / emotion / character-direction) or explicitly
  hold none — **cadence: max 2 consecutive hold-chapters, every 3rd
  must evidence a lane**
- **Last chapter's summary + shipped .txt tail (~last 60 lines)** —
  continuity anchor + **the page-state base for READER-ENTRY** (added
  2026-11-11): the reader's model is built from the page, not the
  trackers. Summaries/trackers record *planned* state, not
  post-revision state — position continuity (who was where, in what
  state) must trace to the text, not the tracker (ch-003 R1 M1: the
  plan anchored on a close the shipped text had revised away)
- **The last chapter's `reader-probe.md` + `writer-runlog.md ## pulls`
  (added 2026-11-11 — the delivered-pull truth):** what the cold
  reader actually held per scene + the filed loop-ledger — which
  declared pulls *landed*, which scenes ran empty-ledger, which
  stakes went unpriced. This is the LOOP-SEED's ground truth and the
  engagement repeat-offender watch: a scene-class the probe found
  dead last chapter is a named counter in this plan. Absent (first
  chapter / pre-drafter chapters) → derive LOOP-SEED from the prior
  spec's pull manifest + pending-ledger and mark the probe row `none`.
- **director-state.md — the promise-board rows** (2026-11-11 — pulled
  out of the SKIM stack to named use): the cross-chapter loop-ledger —
  each promise's kind, age, last-touched, and what this chapter owes
  it. Feeds LOOP-SEED due-bys and the pull manifest's `due-by` column.
- **Latest story-health report** — its Top 3 Priorities feed Wave 0's
  owed-beats; recommendations nominate shapes/beat-types. Missing → run
  story-health as part of this load.
- **story-bible/prose-window.md (mandatory — author-locked 2026-10-09):**
  the hostile fresh-eyes read of the last ~5–10 shipped chapters'
  ACTUAL prose — felt progression, per-character felt reads, sameness,
  genre-stock flags, dead bands, promised-not-felt, register flatness,
  carried pressure. Its flags land in the frame as owed-beats/
  constraints: a STALLING or DRIFTING verdict is Wave 0 evidence that
  must be dispositioned, dead-band/sameness flags constrain the shape
  row and the beat-class variety rule, carried-pressure rows name what
  the opening must acknowledge — **and promised-not-felt rows are
  pull-debts the Pull Pass must disposition** (added 2026-11-11: a
  promise the prose never made felt is a loop-ledger row due).
  **Missing or stale window → STOP — run
  story-director first** (its Step 0.5 owns the refresh).
- **`_shared/reader-model.md` (added 2026-11-11 — FULL, adjacent to the
  Pull Pass):** the field semantics this plan writes in — loaded at
  Wave 2.4 so the grammar is live at derivation, not decayed mid-stack.

## 2. Present the Frame (Wave 0 — not an option)

Before any options, state the frame in chat — briefly:

- **This chapter owes:** pipeline beats, threads due, cadence obligations
- **Opens from:** last chapter's closing emotion/state
- **Must not:** reveal-plan locks, phase boundaries, canon constraints
- **Tension debt (added 2026-11-11 — the pull inventory):** the
  loops the chapter inherits — LOOP-SEED candidates from the last
  spec's manifest + `## pulls` ledger + promise-board rows due or
  aging (each named with its due-state: fresh / owing / souring) ·
  last-probe dead zones and unpriced-stakes flags (the classes this
  plan must not repeat) · prose-window promised-not-felt rows ·
  the armed pulls the brief names. The frame now states what the
  reader is already holding, not just what the bible owes.
- **Material audit (added 2026-10-09 — the planner's veto):** run the
  missing-material table from `design/editorial-diagnosis.md` §2
  against the frame: does this chapter carry a colliding want, an
  opposition with a move, a second thread or counterweight, a closing
  door? A brief verdict of **INSUFFICIENT-MATERIAL or WIPE** (quote it
  verbatim) means its commissions must have landed first — verified
  against the actual cards/files, not the brief's word. If they
  haven't, or the audit finds the chapter can't be good with the
  material on hand, **STOP and escalate to story-director** (or ask the
  author) rather than waving on sand.

Then derive the spine.

## 2.5. Wave 0.5 — Chapter Shape (mandatory, before the anchor)

The chapter's *skeleton* is chosen before its beats. The shape row
offers **3–5 options** — different macro-forms (from
`chapter-shapes.md`'s vocabulary or invented), each named with its
pacing/emotion effect and **what content-types it invites**. Check the
shape log first: never the same macro-shape twice running, never the
same opening or closing skeleton three running — and mark which option
best delivers this chapter's owed beats.

**Also read the coverage ledger** (same file, second table): `OWED` /
`thin` / `distant` rows are nominations — territory the book should
have covered by now. Surface them with the shape row — the recommended
shape pays down the most-overdue territory; `drip` rows nominate only
when their reveal-plan moment is scheduled.

**SHAPE declaration is mandatory in the finished plan (author-locked
2026-09-26):** chapter-spec.md must carry a `SHAPE:` line —
`opens=<opening>, macro=<form>, closes=<closing>` — validated against
the shape log: same macro never 3x running; same closing skeleton
**never 2x running**; same opening never 3x running. If the last
chapter closed `home+ritual`, this one may not.

With the shape, suggest **which beat-types the chapter should carry** —
the content menu (pick what serves the owed beats, don't stuff):

- **Conflict:** fight / chase / escape / argument / standoff / death
- **Transaction:** trade / negotiation / payment / the ask / debt called
- **Intel:** research / info-gathering / tailing / overhearing / decoding /
  interrogation
- **Craft:** planning / preparation / kitting / training / building
- **World:** exploration / discovery / ritual or ceremony / travel /
  world-dwell (the reader needs the ground explained)
- **Emotional:** soft-side / confession / separation / reunion / grief /
  comfort / celebration
- **Turn:** reveal / betrayal / reversal / arrival / departure
- **Pressure:** deadline / warning / summons / price coming due
- **Discovery:** the MC tests/learns a mechanism on-page — skill-experiment,
  mechanism-probing, research beat (its own special-scene module)

*Suggested by the trackers:* owed beats + cadences (soft-side, B-plots,
tension band, theme touch) nominate beat-types — surface what's due.

## 3. The Waves — Frame → Anchor → Beat Chain → Pull Pass → Chapter Dimensions

Derive the spine **in this order** — every step's rules bind the
decision-table row it produces. **Every row carries options + a marked
recommendation** — your pick plus one line of why; the author still
decides. **Skip a row only when canon already pins the answer** (e.g.,
the locked phase dictates the ending hook) — mark it `canon pins X`
rather than offering fake options. **On pull-bearing rows, options must
differ on the pull axis** (2026-11-11 — different question opened,
different peak placement, different knowledge-mode, different held
loop — not costume changes; the modal option is the flat one).

**The choice advisory (batched 2026-11-10):** one fresh-eyes advisory
runs on the **assembled plan at lock** — never per row
(`_shared/choice-advisory.md`): per-pick reversals, weakest joint, the
case against. The locked plan's decision log records the advisory
verdict + `advisory: followed / declined (<why>)` per changed pick.

**The missing-tension stop-rule (added 2026-11-11 — parallel to the
unfleshed-mechanics rule):** a wave or beat whose pull can't be
derived — no formulable question, no nameable price, no reader delta —
stops the line. Fix the beat at plan price (fold / merge / re-cause /
escalate to the author), never delegate flatness to prose. An owed
beat that can't carry a pull is a *material* finding, not a texture
slot.

### Wave 1 — Chapter Anchor

**Who does the chapter open on, and where?** Name the person carrying the opening
moment — the MC, a major NPC, an authority figure, a new character — and the place. 5 options (different
anchor, different location, different moment-in-time). Must connect to the last
chapter's close. This is also the POV check for multi-POV novels.

### Wave 2+ — The Beat Chain

The chapter's spine is derived **beat by beat** — each beat lands as a
decision-table row (or bundled inside the chain row). For every beat, in
order:

1. **Who** — who's on page for this beat (present characters, or the anchor alone)
2. **Where** — the location for this beat (or: they're moving — then the move itself
   is the beat, and the destination question comes next)
3. **Do what** — the beat's action type:
   - **talk** — conversation: about what, what it accomplishes, what stays unsaid
   - **move** — travel, transition, approach: the route and what's noticed on the way
   - **act** — task, fight, training, ritual, search: the concrete action
   - **react** — the anchor responds to something that happens to them
   - **reveal** — information surfaces: someone learns/tells/discovers something — what
     info, who gains it, what it changes (must respect the reveal-plan budget). A
     mechanic the POV hasn't met on-page arrives through *doing* — the
     test/observation is the beat, and any display/panel line confirms it after
     (planned reveal order: world first, system text second)
   - **describe** — the chapter dwells: a place, person, creature, object, memory, or
     system gets detailed on-page — what is detailed, how deep, why it earns the space
     (flavor, grounding, foreshadow, awe)

   **Unit-typing (author-locked 2026-10-07 — every beat is typed):**
   each beat is a **scene-unit** (goal → conflict → disaster — the POV
   has a measurable want + opposition escalates + the outcome creates
   a new problem: yes-but or no-and) or a **sequel-unit** (reaction →
   dilemma → decision — the POV processes the last disaster, faces the
   choice, decides into the next goal). The scene/sequel ratio is the
   chapter's pacing dial — action-register chapters run compressed
   sequels; emotional-register chapters expand them. **Amputation
   flags:** a disaster with no following reaction = the reader can't
   metabolize; a goal reached clean = the reader's permission to stop.
   Every goal-vs-opposition beat also names its **PITQ** — the binary
   question the reader should be holding ("will the "X" answer straight /
   deflect") — if the reader can't formulate the question, the beat
   isn't suspenseful, it's just things happening.
   Every beat also carries its **content-type** from the Wave-0.5 menu
   (conflict/transaction/intel/craft/world/emotional/turn/pressure/
   discovery) — the
   job it does for the reader, so the spine's variety is visible at a
   glance.

   **Pace-class (added 2026-10-11 — every beat is marked `[P+]` /
   `[P]` / `[T]`, per pace-craft.md §P-4):**
   - `[P+]` = **irreversible** — the result can't be undone/unsaid/
     unlearned (a no honored, a secret out, a domain first). Weight 2;
     **every chapter carries ≥1 — it IS the chapter's delta.** A plan
     with no `[P+]` merges or cuts ("nothing happened" = nothing
     CHANGED).
   - `[P]` = a priced event — the beat's result re-prices (a spend,
     a growth, a decision executed, a verdict rendered, a cost
     landed — same definition the scorer counts in SI-6).
   - `[T]` = texture — interiority, description, rest, procession,
     talk that doesn't re-price. **Every `[T]` names its live pull** —
     and since the Pull Pass (2026-11-11), that pull is a **named
     row of the chapter's loop-ledger** (the held question it carries)
     **or a clock / ambient friction / withheld info it keeps
     alive** — pressure-bearing texture isn't slow; a `[T]` with no
     pull to hold is a dead zone at plan price.
   Scene-units are usually P; sequels usually T; a describe/move beat
   is P only if its result re-prices. The P-count is what the
   `**PACE:**` budget and the whole-plan review measure against —
   an unmarked beat is an uncounted one.

   **Time-passage guard (author-locked 2026-10-06 — the montage
   trap):** a beat that must cover more than a scene's worth of
   elapsed time names its passage shape — *anchored scene* /
   *textured compression* (one running thread: weather, body, place,
   what the POV does while waiting) / *hard cut*. Never leave
   elapsed time to be filled at draft time — "he did X, he did Y"
   over days is the checklist-montage that drains momentum, and it's
   a flag, not an efficiency. If the spine needs waiting, the plan
   names the thread that carries it.

   **Mechanics-stake guard (author-locked 2026-10-06):** every
   system/farming/base-building beat names the POV's felt stake in
   the beat — the cost, the want, the face it lands on (per the
   novel's Author Directives where pinned). A mechanic beat with no
   motive named is a patch-note waiting to be written.
4. **Result** — what changes because of this beat (information gained, relationship
   shifted, danger introduced, item acquired, skill used)
5. **Then what** — the transition to the next beat, which restarts the loop at
   "who". Every transition also names its **connector** (added 2026-10-08 —
   the causal chain): **THEREFORE** (the next beat is caused by this one —
   the POV/NPC acts on the outcome) / **BUT** (the next beat opposes or
   complicates this one) / **MEANWHILE** (a `***`-fenced thread whose landing
   lands because of where the main thread is). A beat that only connects by
   "and then" is an unpowered joint — re-cause it in the chain now; don't let
   the draft paper over adjacency. *(2026-11-11 scope note: the connector
   tests causality, never pull — a caused beat with no reader delta is
   still unpowered; the Pull Pass applies the second test.)*

**Beat-class variety (added 2026-10-09):** no more than 2 consecutive
   beats of the same content-class (survey-slice, window-view,
   enumeration-frame, panel-read, mutter-loop). A third same-class
   beat must change what the beat *carries* — a face, a body-cost, a
   returned word — or fold into a neighbor. ~250 words of same-class
   beats is the flat band the scorer keeps filing (ch-1's scan-middle,
   ch-2's frame-enumeration); fix it in the chain, at plan price.

**Relational planning:** every talk/react beat between named characters
names its **edge** + **palette emotion** (`relationships/<name>.md` —
edge value sets intensity), each side's **agenda**, and any **unsaid**
navigated. No edge-emotion chosen = a beat that renders generic.

**Carryover:** before Wave 1, read the previous chapter's closing residue
(state-board) — the opening beat must acknowledge it (mood, body, first
action shape) unless a timeskip/logged decay explains the clean break.

**Callbacks:** optionally offer 0–2 echo moments from `callbacks.md` —
best inverted (same line, changed context); never forced.

**Soft beats:** check each major character's soft-side cadence
(`relationships/<name>.md` — ≥1 soft channel per ~5 chapters). If a soft
beat is due, plan it as a beat (kids, ritual, confessor) — these scenes run
unhurried and carry interiority, not plot load.

Present **5 options per beat** when the direction is genuinely open; a single
proposed beat for confirmation when pipeline/canon dictates it. Keep chaining
beats until the spine is complete — typically 4–8 — then the Pull Pass.
While chaining, note which beats *pay the reader* — the spine needs ≥1 payoff
beat before the closing stretch (see the Payoffs wave).

### Wave 2.4 — The Pull Pass (mandatory after the beat chain — added 2026-11-11)

*The beat chain picked what happens; the Pull Pass decides what the
reader holds. Grammar: `_shared/reader-model.md` (loaded FULL at this
step). Evidence: `optimization/engagement-rnd/08` — discourse order,
knowledge-mode, peak placement, and loop scheduling are decided by
where information sits, not by how sentences are written — so they
are plan decisions, and the spec must carry them as declared fields.
A plan whose pulls are derived here hands the drafter pull-cards to
confirm; a plan that skips this wave hands the drafter a flat
skeleton to rescue at draft price.*

Group the chained beats into scenes **now** (a scene = one continuous
attempt in one place/time — the engine pass reuses this grouping).
Then derive, in order:

1. **`CQUESTION:` — the chapter-question.** What the chapter is
   *about* in question form — resolves or pivots by the close
   (question-stack: the chapter pays at its own radius). Present 3–5
   candidate questions as the pull-spine's first table row — different
   candidates frame different chapters over the same beat chain. A
   chain that yields no chapter-question is a connective-tissue
   design: sometimes correct (bridges), always flagged — the author
   accepts it in writing or the chain gets another beat.
2. **`LOOP-SEED:` — the inherited ledger.** From the last spec's pull
   manifest + last `## pulls` + promise-board + pending-ledger: which
   loops the reader holds entering this chapter, each with due-state
   (fresh / owing / souring) and this chapter's disposition —
   `resolve / progress-pay / re-declare hold`. An inherited loop the
   plan never mentions is a dropped thread, not a choice.
3. **`K-MODE:` per scene — where the reader sits.** For each scene
   (and each load-bearing thread inside it), name the reader-vs-POV
   knowledge position: **reader < POV** (curiosity-structure — the
   gap is *visible*; never a mystery-without-awareness) · **reader =
   POV** (joint discovery) · **reader > POV** (irony/suspense —
   requires the privileged info was installed earlier; check the
   reader actually holds it, via page-state). The mode is a
   discourse-order decision — the same events pull differently by
   where the information sits; declare it or it defaults to whatever
   the draft drifts into.
4. **Per-scene reader deltas — the pull-cards.** For every scene —
   including `***` glimpse blocks (own head, own card):

   ```
   SCENE <n> —
     READER-ENTRY: <questions/beliefs the reader holds at open —
                   cited from page-state only (prior pages, prior
                   chapters' summaries), never the plan's secrets>
     READER-EXIT:  <the felt delta — new question / shifted belief /
                   paid curiosity / new debt — ≠ entry restated>
     PRICE:        <what the reader stands to lose / not-know if the
                   want fails — concrete, not "he fails"> — visible
                   at: <the beat where the cost shows>
     ESCAPE:       <exits the reader counts on> — closes/narrows:
                   <which — and was the door ever shown open? an
                   unseen close is a cheat> (or "holds all — marked")
     TEMP:         <hot|warm|cold> (prev: <temp>) — marked rest-beat?
                   y/n — a same-temp run needs the mark
     SPIKE:        <the apex beat + the charge it lands — the
                   highest-charge moment this scene exists for; the
                   verbatim line is the drafter's commit at skeleton>
     LOOP:         opens: <q> · pays: <q> · holds: <q>
   ```

   Rules: `READER-ENTRY` cites only what a reader has actually seen —
   a card that smuggles plan-knowledge manufactures taught-not-found
   scenes (the RM-1 fault at plan price). A scene whose `READER-EXIT`
   restates entry and whose `LOOP` rows are all empty is a postcard —
   fold it here, don't let it ride a THEREFORE connector to page.
   `PRICE` must be concrete *and placed* — an unplaceable price is an
   asserted stake.
5. **`PULL-CURVE:` — the chapter's felt shape.** One declared row:
   `first priced question lands by <¶/% bound> · peak scene <n> at
   ~<% position> · rests marked: <scenes> · temp sequence: <hot/warm/
   cold per scene>`. The peak is *declared* — LLM drafting mis-places
   climaxes early by default; a plan that doesn't name its peak has
   none. A uniform temp sequence with no marked rest is the ch-001
   fault declared in advance: fix the curve or the chain.
6. **`OPENING-PULL:` + `READER-GROUND:`** — the first priced question
   the reader holds + the line/¶ it lands by (every chapter — the
   hook-phase event-budget was the ch-1–3 instance of this rule) ·
   and what the reader can state by ¶3: the POV's condition + one
   live question. Premise-critical facts the chapter deploys are
   scheduled into the first ~500 words — stated plainly, never only
   implied (the T-1 comprehension fault is a *plan* decision: what
   must be plain is pinned here).
7. **`EXIT-STATE:` — what stays open.** The ≥1 loop the chapter
   exits holding + the hook type (rotation-checked against the last
   2–3 closes) + the kicker's job (which open question it points at).
   A fully-closed chapter is a stop-reading invitation.
8. **`## Pull manifest` — the chapter ledger, written from the
   cards.** Derived, never free-styled: one row per live pull —
   `| # | what the reader holds | mode | opens | pays | due-by | price |`
   — plus the `[P+]` delta and the hook owed. `due-by` binds against
   reveal-plan/pending-ledger/promise-board; `price` is the reader's
   stake in that pull (the same field, ledger granularity).

**The stop-rule applies here hardest:** an underivable pull-field —
no question, no price, no delta, no visible close — is a plan-gap.
Fix the chain (fold / merge / re-cause / escalate), at plan price.

### Wave 2.5 — The Engine Pass (mandatory after the Pull Pass — added 2026-10-08; re-ordered 2026-11-11)

The Pull Pass decided what the reader holds; the engine pass proves
the scenes *run* — the event-physics the reader-side fields ride.
Using the Pull Pass's scene grouping, fill each scene's **engine
card** — the format chapter-drafter's Step 0.9 renders from
(`narrative/composition-engine.md` §1) — **reader-block first, event-
block second** (the card's object is the reader delta; the engine is
its engine). The filled cards land in the decision-table — the author
confirms or adjusts each engine at the pick. Format per scene:

```
SCENE <n> — <where> (<chars>)
  [reader-side block — from the Pull Pass, verbatim]
  READER-ENTRY: ...
  READER-EXIT:  ...
  PRICE:        ... — visible at: <beat>
  ESCAPE:       ... — closes/narrows: <which>
  TEMP:         <hot|warm|cold> (prev: <temp>) — rest? y/n
  SPIKE:        <apex beat + charge>
  LOOP:         opens: <q> · pays: <q> · holds: <q>
  K-MODE:       <reader<POV | reader=POV | reader>POV — + per-thread
                note where a thread's mode differs>
  [event-side block — derived now, under the pull constraints]
  WANT:      <measurable on-page goal — or "texture (marked)" if the
             spine designates a breath-beat>
  FRICTION:  <axes live: external / interpersonal / internal —
             ≥2 for load-bearing scenes>
  ESCALATION:<the raise before the turn>
  TURN:      <yes-but / no-and — the flip>
  COST:      <what the outcome burns>
  QUESTION:  <the micro-PITQ the reader holds — from the beat's typing>
  CHARGE:    <the value that turns: X(-) → Y(+)>
  MANIFEST:  <the plan beats this scene covers>
  MODE-MIX:  <dialogue / action / description / interiority / summary>
  CAPS:      <the armed numeric caps the scene sits inside — resolved
             from checks.conf + tics.conf + checker-config.md
             (compose-inside-locks 2026-11-11 — the cap binds at
             write-time, not just receipt-time)>
  PAINT:     <time/light → space → props → sensory floor → crowd →
             distance-view → anchor — image-test specifics, not
             mood-words (merged from the renderer 2026-11-10)>
  BLOCKING:  <positions / eyelines / earshot / entrances-exits per beat>
  STATES:    <entry → exit → aftermath/residue — what physically changed>
  DISPLAYS:  <byte-level system/panel renders — omit the row if none>
```

Derivation rules:
- **Scene-unit beats** → the typing already gave goal/conflict/
  disaster: promote to WANT/FRICTION/TURN, then *name the friction's
  axes*, the escalation, the COST, and the CHARGE — the fields the
  typing doesn't carry. The beat's PITQ becomes QUESTION.
- **Sequel-unit beats** → not engines; the event-side collapses to
  QUESTION + `SEQUEL: <dilemma>` — **but the pull-card still stands**
  (the reader waits while the POV metabolizes): LOOP rows + TEMP
  (the marked rest it is) + READER-ENTRY/EXIT (a sequel's delta is
  usually the dilemma sharpening). Skipping the reader-side block on
  a sequel fails the pull-card hunt — every scene card carries it.
- **Texture beats** (describe/dwell with no attempt) → mark `texture
  (marked)` on the event side; the pull-card still stands — it names
  the pull the texture carries. A scene with no engine AND no pull
  is a postcard: cut or merge it here, at plan price, not at draft
  price.
- **Intel-payload scenes** (a scene whose spine is the POV learning
  something) → COST must name **what the information costs and which
  behavior it changes** (the landing rule — intel that changes no
  behavior was filed, not felt; Mamet: information is not drama).
- **`***` glimpse/cutaway blocks** are scenes too — their own head,
  their own engine (the owner's want, not MC-adjacent watching),
  their own pull-card.

- **The cross-check (added 2026-11-11):** the event-side card must
  *serve* the pull-card — a `QUESTION` that isn't the `LOOP`'s opened
  question, a `TURN` that doesn't produce the `READER-EXIT` delta, a
  `COST` unrelated to `PRICE`, or a `CHARGE` flip that doesn't land
  the `SPIKE` beat = misaligned engine, plan-gap. The two blocks
  describe one machine, not two.

- **Surface rows (PAINT/BLOCKING/STATES/DISPLAYS)** — the renderer's
  unique rows folded in (2026-11-10; CHANNELS/ENTITIES/STAGING died —
  they restated pins/cards/Interactions). PAINT/BLOCKING are the
  spatial contract consistency-check audits against prose — a scene
  whose surfaces can't be filled at plan-time is a location-gap:
  resolve it against the cards or invent it **here, at plan price**
  (`## Inventions register`), never at draft price.

**The unfillable-field rule:** an engine card that can only be filled
dishonestly (no real want, no friction, no flip, no cost) — **or a
pull-card that can only be filled dishonestly** (price asserted,
entry=exit, loops empty, no visible close) — is a
**plan-gap — fix the beat chain now**, while the fix is a wave, not a
rewrite. This is the writer's Step-0.9 stop-rule moved upstream: gaps
are cheapest here.

**Constants (planned, derived, verified):** every scene touching
numbers — distances, costs/pool math, counts, clocks, ages — pins
them in the plan's `## Constants` section now, derived from the
cards. Pinning means **deriving**: pool/ledger numbers come from
running the mechanics-ledger's rates across the plan's scene-clock
(base + rate × elapsed time − spends, at each timestamped beat), not
from arithmetic that merely doesn't contradict itself — a frozen pool
that survives subtraction can still be impossible under accrual
(ch-002's CS-02: 214 held ~20 min at ~43/hr — internally consistent,
canonically wrong, forced a mid-draft deviation). The plan-gate
re-runs the rate-simulation, not just the subtraction; the writer
transcribes; nobody improvises numbers mid-draft again.

**The length pin derives the same way (added 2026-11-11 — ch-001's
+51% was arithmetic, not craft):** the target-length row shows its
work — `beats × ~per-beat-cost(register) ≈ target` (ATG texture runs
~250–350w/manifest-tick; PTO clipped ran lighter). A beat-count the
band can't price is a plan-gap resolved here — fewer beats, the
band's upper end, or a declared deviation — never a drift discovered
at gate.

### Chapter-dimension passes (after the engine pass — bundled 2026-11-10)

The dimensions derive as **two bundled passes** whose rows land in the
ONE decision-table (v2.0: the spine table absorbs both bundles — the
author picks a recommended bundle or overrides rows singly).
(~15–18 per-dimension waves → table rows; every dimension still gets
decided and locked, none skipped silently. A dimension canon already
pins is filled, not offered.)

**Pass A — On-page surface** (what shows up):

| Dimension | What it decides |
|---
--------|-----------------|
| **Skill displays** | Which abilities/skills appear on-page within the chained beats — which ones, used how, rendered how (shown-in-action vs. felt vs. observed). Skills from the progression log + first-time displays. |
| **Panel displays** | Status windows / system panels / mark-readouts shown on-page (if the novel uses them) — which panels, in which beat, displaying what. Skip for no-panel novels. **Confirm-don't-teach (author-locked 2026-10-06):** a panel line about a mechanic the POV hasn't yet met must be planned as *confirmation* — the discovery/action beat precedes the readout. A panel that teaches a rule before the world showed it is an info-dump planned. |
| **POV & knowledge** | (merged from pov-manager 2026-10-07 — MANDATORY when >1 POV exists or a glimpse runs) Which POV(s) own this chapter's blocks + WHY this head (does it add what no other POV can?). Run the knowledge check: what does the POV know / not know that the chapter touches — flag anything it can't legally know; **this is now also the K-MODE check (2026-11-11): where the reader sits vs that knowledge — name the dramatic irony if the reader knows more, and verify the privileged info was actually installed on prior pages.** Check pov-map.md recency — a POV gone quiet too long is a balance flag; a transition needs its type named (chapter break / scene break / `***` glimpse). |
| **New elements** | Anything appearing for the first time across the beats — new characters, creatures, flora species, locations/environments, props/items, organizations. Each flagged: **needs card? at what depth?** (feeds the entity-flesh check). **Speaker/psyche debt (2026-09-30):** a character gaining recurring dialogue flags voice-forge; one gaining a `***` block flags personality-forge — the plan names the owed forge so Step 0.5 can enforce it. |
| **Special scenes** | If a beat is a **death**, **flashback**, **timeskip**, or **discovery/research** (the MC learns/tests a mechanism on-page), pick its module dimensions here (chapter-drafter/writer-contract.md §Special Scene Modules): death → type/final-moment/gut-punch/arc; flashback → type/trigger/content/reliability/entry-exit; timeskip → duration/changed/anchored/reorientation/off-screen; discovery → pattern (from `narrative/discovery-craft.md` — hypothesis-loop/anomaly-drive/instrument-gate/learn-by-breaking/distributed-synthesis/…) + the wrong-first-model + iteration cost + what the panel/system withholds. Hook-phase chapters (1–3) check the opening module's requirements **and pin the event budget (added 2026-10-08):** position of the first state-change event (~≤30% of target length), the first voice that isn't the POV's, and the first payoff — the retention gauntlet prices these; **since 2026-11-11 these pins are instances of `OPENING-PULL`/`PULL-CURVE`, which every chapter carries.** An author-locked exception (e.g. a locked-room opening) must be *priced*, not just waived — the plan states what the slow stretch buys and what carries the reader through it. Skip for chapters without one. |
| **Life-glimpse** | Which character gets the chapter's `***`-fenced micro-POV — pick the subject + the moment (their own life/weather, not MC-adjacent), matching their card's register. Mandatory ≥1 per 2–3 chapters (track last-glimpse chapter in pipeline), ≥3–4 paragraphs on-page; first para must anchor who/where. **Its own pull-card + K-MODE (2026-11-11):** the glimpse head holds different knowledge than the main-POV reader — name the irony it creates or the loop it opens. |

**Pass B — Texture & structure** (how it lands):

| Dimension | What it decides |
|-----------|-----------------|
| **Reveals** | What the reader learns this chapter — within the reveal-plan budget. What's revealed, in which beat, and what's still withheld. **Reveal mechanics (merged from reveal-scene-forge 2026-10-07):** when a beat IS a reveal, pick its type (identity / motivation / betrayal / alliance / world / power / past / future / self / dead-alive), its mechanism (discovery / confession / confrontation / deduction / accident / action / environmental), and run the fairness check before locking: **planted?** (the clues exist in foreshadowing.md — a reveal the reader couldn't have figured out is a cheat) · **consistent?** · **earned?** (buildup ≥ payoff) · **creates new questions?** · **respects the reader?** **+ its awareness-mode (2026-11-11):** does the reader know there's a question here (declared-gap / curiosity-structure) or is the omission silent (surprise-structure)? A reveal aimed at a gap the reader never knew existed lands flat — that's the mystery-without-awareness anti-pattern, decided here not at draft. |
| **Payoffs** | Where the reader gets *paid* inside the chapter — wins, reveals, advancements, set-pieces, genre candy delivered **before** the ending hook. Plan ≥1 mid-chapter payoff on a specific beat (promise → progress → payoff; a chapter whose only reward is the hook plans a ~7/10). 5 options: micro-advancement / clever win / small reveal / set-piece moment / genre-candy beat — each placed on a specific beat. |
| **Emotional arc** | Opening emotion → turn → closing emotion — 3 different emotional shapes over the locked beats. **Mandatory (2026-09-26 — novel-scoped):** pick the chapter's **spike beat** — where an emotion peaks per the novel's intensity floor (checker-config/style.md own the floor and the render channels) — plus its floor (the quiet it lands against), its residue (what still shakes after), **and its legible stakes** (the why rendered concrete — a spike whose stakes aren't legible is noise; amended 2026-09-30). **Wire to the curve (2026-11-11):** the arc's spike beat *is* the pull-curve's peak — cite it, don't re-derive a second apex. Intensity at felt-size per the novel's pinned floor. **Want-timing (added 2026-10-08 — the bond is a budgeted beat):** name the beat where the POV's driving want lands on-page in the reader's ear (not just the plan's notes — a line or act the reader can point to). Readers bond to wanting; a want first landing past ~70% of the chapter is a late-bond flag — move it earlier or consciously accept the cost with a stated reason. |
| **Withhold map** | (author-locked 2026-09-30 — MANDATORY; renamed + rescoped 2026-10-11; awareness-mode added 2026-11-11) Plan what the chapter does NOT *give away*: ≥2 beats whose full meaning stays withheld at the **information** level — the question left open past its scene, the read the reader must build themselves. **Each row names its awareness-mode + due-by:** `declared-gap` (the reader knows a question exists — curiosity-structure, it pulls) or `silent-omission` (the reader isn't told anything is missing — surprise-structure, it detonates) + where/when it's owed. How each withheld beat renders on-page is the novel's checker-config/style.md call — a shown-register leaves the image uninterpreted; a didactic register annotates what the loaded beat meant while still withholding the larger answer. The plan names what stays open + what the reader knows about the hiding, never dictates the render convention. |
| **Theme touch** | Which thematic thread(s) this chapter echoes (themes.md) + where the resonance lands — and whether a dark-mirror beat is planned. |
| **B-plot touches** | Which secondary plots surface this chapter (check b-plots.md cadences — anything past due must surface or get a `held` note), via which instrument (ripple / cutaway), and where a cutaway sits in a low-load stretch if used. |
| **Ending** | Cliffhanger type + the hook — check variety against the last 3-5 chapters (don't repeat the same type). Picked from the `narrative/serial-craft.md` §3 taxonomy: the ending lands on one of the four-hook stack (unanswered-question / raised-stake / revealed-secret / status-change — best endings stack 2–3) **cut before release, at maximum imbalance**; the closing line follows the novel's ending rule in checker-config/style.md (e.g. a pointing-concrete where pinned — CE-16); every hook is a ledgered debt due within 1–2 chapters. **`EXIT-STATE:` (2026-11-11) names the ≥1 loop the chapter exits holding** — the live question the next chapter opens on — declared at Wave 2.4, confirmed here. |

**Mandatory checks folded into Pass B (not optional waves — the plan
must answer them in its bundle rows):**

| Check | The rule |
|-------|----------|
| **Joy cadence** | (author-locked 2026-09-26) Every 50–60 chapters the book owes a **pure-joy chapter** — a whole chapter of warmth/delight/earned rest with *safe* stakes (nothing irreversible at risk). Check the counter in chapter-pipeline.md; at 50+ since last, this chapter is a candidate — flag it in Wave 0.5 shape-pick. |
| **Direction check** | (author-locked 2026-09-27 — MANDATORY) Wave 0 reads `direction-ledger.md`: this chapter must name which character's logged direction it advances and how — stated in the plan (`DIRECTION: <char> — <want> advances via <this chapter's engine>`). A chapter that advances nobody's direction is a failed plan before it's a failed draft. |
| **Character-lock check** | (author-locked 2026-10-06 — MANDATORY for bridge/system chapters and any progression beat) When the chapter's spine is waiting/farming/economy/system-management, or a power-up lands, apply the novel's Author Directives for these stretches — checker-config.md's directive block + _shared/author-directives.md's rows own the specifics (felt-stake, collective-stakes anchor, role-performance cost, power-up price). The plan names — in text, on the relevant beats — how each pinned directive lands. A system chapter planned calm-and-optimal is a locked character planned. |
| **Phase-close intensity** | (author-locked 2026-09-26 — MANDATORY) **A phase's final chapter IS its highest-intensity chapter** — the phase closes at max voltage in ONE register (tense/sad/action/scheme/dread/pursuit), rotating registers across phases. Wave 0 checks chapter-pipeline.md: if this chapter is the phase's LAST, it must be planned at peak intensity — the shape-pick is locked to high-voltage shapes **and the pull-curve's peak is pinned to the close** (2026-11-11 — a phase-close whose apex lands mid-chapter is a mis-placed peak). The 2–3 chapters before the close ramp toward it. A phase may not close quiet. |
| **Register check** | (author-locked 2026-09-26) Flag any beat touching a domain that pushes technical vocabulary — siege/court/craft/medicine/architecture scenes. For each, pre-decide the words the novel's vocabulary ceiling allows (checker-config owns the ceiling + its fix-idiom — plain descriptive words under a plain ceiling, taught glosses where allowed; slang/dialect policy is the config's). Cards may be technical; narration follows the pinned register. |

**Chapter size scales the bundles.** A quiet chapter's Pass A skips
panels/skills; a battle chapter's Pass B may need extra act-type beats.
Never fill a dimension the chapter can't use — but never skip one the
chapter will need on-page.

## 4. Decision-Table Mechanics

Per decision-table row:
- **Present up to 5 options** — one dimension per row
- **Each option is concrete** — names, places, specific beats — not "he does something"
- **Brief why** — one line each on what the option does for the chapter
- **Vary the axis** — options must be genuinely different directions, not costume changes.
  **On pull-spine rows the axis is the pull structure itself** (added
  2026-11-11): candidate CQUESTIONs frame different chapters over the
  same beats; peak-placement options move the apex; exit-state options
  hold different loops open; opening-pull options plant different first
  questions. A pull row whose options differ only in content is a fake
  option row.
- **Always recommend** — mark the option that best fits the frame and the picks
  already locked (e.g., *"recommended: 3 — ch.1 opened slow-competence, this
  varies the register"*); the author can still override freely

**Table order (2026-11-11 — the pull-spine band):** the ONE table
lands in four bands so the author watches pull get decided like
everything else:

1. **Spine rows** — shape · anchor · beat-chain
2. **Pull-spine rows** — `CQUESTION` · `PULL-CURVE` (peak + rests +
   temp sequence) · `OPENING-PULL` (+READER-GROUND) · `EXIT-STATE`
   (+hook type) · `LOOP-SEED` dispositions
3. **Scene cards** — reader-block + engine-block per scene (the pair
   reads as one machine)
4. **Dimension bundles** — Pass A + Pass B rows

Author response handling (per row):
- **Pick** → note it
- **Mix** → merge, note the merged pick
- **Modify** → apply, confirm
- **Skip/defer** → only if canon or the author pins it — otherwise a decision is needed
- **"Surprise me"** → pick the best risk/payoff option for that row and say why

Options must respect canon — check against the pre-chapter load. An option
that contradicts state-board, reveal-plan, or locked phases isn't an option.

## 5. Assemble → Present → Lock

After the spine + pull pass + bundles are derived:

1. **Assemble** — the merged chapter shape (anchor →
   beat chain → pull-cards → engines → displays → reveal → closing →
   hook → loop-ledger)
2. **Stress-test the logic** — before locking, probe every load-bearing
   mechanism: for each notice/anomaly/reveal/deduction beat, answer *who
   notices, from what evidence, and does that evidence distinguish the target
   from the ordinary case?* If the ordinary case produces identical evidence,
   the beat is broken — fix the mechanism in the plan, not in prose. Also walk
   any two systems being compared (ledger vs. web, law vs. practice) and check
   what each actually records. Report the probe results in one line each.
3. **Payoff-density check** — name the payoff beat(s) and where they sit in the
   chain. ≥1 must land before the closing stretch. If the only reward is the
   hook, the plan caps at ~7/10 — add a payoff beat or consciously accept the
   ceiling (say which; some bridge chapters choose it).
4. **Whole-plan review** (author-requested 2026-10-03 — MANDATORY before
   lock) — step back and grade the assembled design as a *chapter*, not a
   checklist. Run the review in chat before asking for confirmation. Hunts:

   - **Load vs. budget** — does the beat chain fit the target length? Flag
     overstuffed plans (a 7-beat chapter in 1,800 words is a failed draft
     wearing a plan) and starved ones (2 beats in 3,000 words = a sag plan).
     **Run the arithmetic, not the vibe (2026-11-11):** beats × the
     register's per-beat cost vs the locked band — the Constants row's
     derivation is what this hunt verifies.
   - **Shape integrity** — does the picked macro-shape survive the beats, or
     did the chain quietly become a different chapter? Name drift.
   - **The weakest beat** — which beat earns its place least? Say which and
     why (usually a describe-beat doing transition-work, or a talk-beat with
     no agenda collision).
   - **The sag zone** — where will the reader's attention dip? Every chain
     has one; name it and check whether a payoff/candy sits near enough to
     carry it. **Since 2026-11-11 the answer is read off the pull-curve:**
     the predicted sag is the longest un-priced stretch — check it against
     the declared curve, not vibes.
   - **Payment curve** — plot the reader's gets across the chapter
     (delight/reveal/win/warmth). A chapter that withholds everything until
     the hook is a bridge, not a chapter.
   - **Question-stack audit (2026-10-07):** name the open question at
     each radius the chapter touches — ≥1 scene-question (the live PITQ),
     the chapter-question (**now declared as `CQUESTION:` — this hunt
     diffs the declaration against the assembled spine**), and which
     phase/arc threads get progress payments. A chapter that opens no
     question AND pays nothing is a connective-tissue chapter —
     sometimes correct, always flagged.
   - **Scene/sequel sanity (2026-10-07):** count the units — is the
     ratio right for the register? Check for amputated reactions
     (a disaster with no sequel) and clean wins (a goal reached with
     no yes-but).
   - **Pull-curve sanity (added 2026-11-11):** read the declared
     `PULL-CURVE` — does the peak land where the owed beats need it
     (phase-close chapters pin apex-to-close)? Is the temp sequence
     uniform-unmarked anywhere? Does `OPENING-PULL`'s bound hold
     against the beat chain's actual front-stretch, or does inventory
     precede the first priced question (the ch-001 fault — ~130 lines
     before the priced question assembled)? Does `EXIT-STATE` hold ≥1
     named loop?
   - **Pace-budget check (added 2026-10-11):** count the chain's
     marked `[P]`/`[P+]` events against the `**PACE:**` budget —
     declared P-count ÷ target words × 1000 must land inside the
     target dial's density band (pacing-and-tempo.md §pace-budget),
     and the T-run between P-events must not exceed ~1.5 beats
     (≈400w — the scorer's dead-band). **Plus (same date, research-
     grounded):** the **delta rule** — ≥1 `[P+]` irreversible
     exists and is named; **the pull audit** — every `[T]` beat
     names its live pull — a **loop-ledger row it carries, or a
     clock / friction / withheld info it keeps alive** — or gets a
     pull seeded/folded; **hook
     rotation** — the declared hook-type differs from the last two
     chapters' (the tempo log's closes column); **tempo variance** —
     the declared profile visits ≥3 NT/ST settings. A chain that
     can't produce its declared dial = plan-gap: add event-supply,
     lower the declared dial, or split — fix it in the chain, at
     plan price, not in the scorer's report.
   - **Engine completeness (added 2026-10-08):** every scene-unit's
     engine card is honestly filled — measurable want, ≥2 named
     friction-axes (load-bearing scenes), a raise before the turn, a
     yes-but/no-and flip, a nameable cost, a formulable question, a
     named charge. **And every pull-card honestly filled (2026-11-11):**
     reader-entry cited from page-state, an exit delta ≠ entry, a
     concrete price with a named visibility beat, a declared
     escape-status, a temp + rest-mark, a spike assignment, loop rows. Any field that can only be faked = plan-gap —
     revise the chain, don't ship the gap.
   - **Causal-chain integrity (added 2026-10-08):** read the beat
     chain's connectors aloud — therefore/but/meanwhile. Any
     and-then-only joint is an unpowered beat: re-cause or fold.
     **Second test (2026-11-11):** a *caused* beat whose reader delta
     is empty is also unpowered — check the pull-cards' deltas, not
     just the joints.
   - **Pull-map (added 2026-10-08):** mark every stretch longer than
     ~1 scene-equivalent and name what the reader is waiting for
     there — a question, a threat, a clock, friction. A stretch with
     nothing planned is a dead zone built into the spine: seed a loop
     or compress the stretch now. **Now read off the loop-ledger
     (2026-11-11):** a stretch with no held loop row is the same dead
     zone, mechanically. **Event-position probe:** name where
     the first state-change lands and where the first non-POV voice
     lands — a live question is a pull, but it doesn't excuse a
     front-half with no event (for hook-phase chapters this is the
     priced budget from the special-scenes wave).
   - **Knowledge-mode audit (added 2026-11-11):** every scene's
     K-MODE declared and *legal* — a reader>POV mode whose privileged
     info was never installed on prior pages is an unearned irony;
     a reader<POV mode whose gap is invisible is mystery-without-
     awareness. Withhold rows carry awareness-mode + due-by.
   - **Landing plan (added 2026-10-08):** every intel/reveal beat
     names its landing — what the information costs and which POV
     behavior it changes. An intel beat with no planned landing is
     "files as intel" scheduled at plan time.
   - **Beat-class runs (added 2026-10-09):** mark any run of ≥3
     consecutive same-class beats (survey-slices, window-views,
     enumeration-frames, panel-reads, mutter-loops) — the ~250-word
     flat-band factory. Break the run with a class-varying beat
     (a face, a body-cost, a returned word) or compress it.
   - **Character load** — who's actually on-page and for how long; is the
     POV idle inside their own chapter (direction violation in waiting)?
     Is a planned speaker running on a missing voice spec?
   - **Knowledge-wall audit** — walk each reveal/interaction against
     state-board knowledge rows: does anyone act on info they shouldn't
     have, or fail to act on info they must?
   - **Mechanic completeness** — every on-page mechanism is carded or
     flagged with its owed forge; nothing left to be invented at draft time.
   - **The missing thing** — what will the reader want from THIS chapter
     that isn't planned? (Often: a face for the mass, a body cost, one
     funny line, proof the last chapter mattered.)
   - **Social-relation + world-logic check** (author-locked 2026-10-03) —
     does every named character's manner toward the POV match their world
     relation (worshippers defer, nobody banters with a god, children
     behave their age — load the novel's Author Directives in
     checker-config.md)? And do planned props/food/gifts survive the
     commoner economy — no kitchens implied for a starving village, no
     imports for an inland one, no props an empty place can't produce,
     ground/material per canon?
   - **Risk register** — the top 2–3 ways this plan fails at draft time
     (e.g., "the montage eats the contact scene's voltage," "the crowd
     renders as wallpaper"), each with its mitigation. **Pull-risks
     belong here (2026-11-11):** a price that exists only as a card
     field, a peak the word-budget can't reach, a held loop the close
     forgets to re-point at.

   Deliver: a **verdict** (ships / adjust-first), the named weaknesses,
   and the concrete adjustments. Apply accepted fixes to the picks before
   step 5. A plan that survives review unchanged still gets the review
   reported — the point is the hunt, not the verdict.
5. **Write the candidate spec + self-audit** — `chapter-spec.md` at
   `STATUS: presented` + §5.4 self-audit → `plan-notes.md` +
   `canon-pins.md` + `plan-check.sh` clean.
6. **Present the decision-table + spawn the review** (v2.0): ONE table
   — spine + pull-spine + scene cards + Pass A/B rows, options +
   marked recommendations — AND the
   §5.5 hostile review spawns on the presented spec **concurrently**:
   it reads while the author picks.
7. **Apply pick-deltas + dispositions in one fix pass** — picks/edits
   and findings land together; a pick-delta gets the same stale-string
   + knock-on sweep as a fix (§5.5's sweep now also re-derives
   `canon-pins.md` on entity/power/date/constant deltas and
   re-presents rows a delta invalidates).
8. **Verify + lock** — §5.5's verify; then `STATUS: locked`.

```
work/chapters/ch-NNN/chapter-spec.md
```

```
# Chapter [N] Plan  — the merged spec; the FULL schema + every
# section's contract lives in `.devin/skills/_shared/spec-schema.md`
```
## 5.4. The pre-gate self-audit (mandatory — added 2026-10-09)

The thirteen hunts + their plan-notes.md receipt contract live in
`.devin/skills/_shared/plan-review.md` — extracted 2026-11-10
(god-file split: the hunts serve planner, reviewer, and
pipeline-integrity — one canonical list; hunts 11–13, the pull
audits, added 2026-11-11). Run all thirteen before
§5.5; every result lands in `work/chapters/ch-NNN/plan-notes.md`.

## 5.5. The Plan Gate (mandatory — author-locked 2026-10-05)

The hostile-review + verify + lock procedure lives in
`chapter-planner/plan-gate.md` — extracted 2026-11-10 (god-file
split by job: plan → self-audit → gate). A plan may not lock
without its clean review; run it after §5.4.

## 6. Handoff — ask-first (pipeline parts, author-locked 2026-10-14)

Tell the author the plan is locked **and plan-gate-clean**, then **ask —
never auto-invoke**: *"Write the chapter?"*

- **Yes** → the **chapter-drafter** runs
  (`.devin/skills/chapter-drafter/SKILL.md`) — its Step 0.5 asset &
  mechanic lock applies: the spec fixes direction, not props; the
  `## Scene Engines` + `## Constants` + the per-scene surface rows
  (PAINT/BLOCKING/STATES/DISPLAYS — merged from the renderer
  2026-11-10) **seed the writer's Step 0.9 `chapter-spec.md`** — and
  since 2026-11-11 the reader-side pull-cards seed with them:
  **the writer confirms/refines the cards (ticks MANIFEST as beats
  land, re-derives READER-ENTRY against shipped page-state, commits
  the SPIKE verbatim at skeleton), and escalates spec-vs-page
  conflicts to the author instead of silently re-planning.** A
  pull-card that can't survive the load is a plan-gap, same class as
  an unfillable engine.
- **Anything else** → stop and report state: chapter-spec.md is locked and
  plan-gate-clean at `work/chapters/ch-NNN/chapter-spec.md`; resume with
  "write ch.N". A
  parked spec stays valid until the bible moves under it — stale
  cards or a re-filed brief means re-run the plan-gate on the delta
  before drafting.

If the author skips planning and goes straight to Chapter (write) — an
explicit waiver — the chapter-drafter works from the arc/phase plan +
pipeline, but the director-brief load is still mandatory (the writer's
PRE-LOAD requires it; `PLAN: none (author-waived, W-NN)` is recorded in
loads-used — the waiver cites its `story-bible/waivers.md` row, and
the cost is stated before it's accepted: planless drafting means no
pinned constants, no engine manifest, no pull-cards, no plan-gate).
This skill is an
accelerator, not a gate; the director
brief is a gate on both paths.

## 7. Rules

- **Options live in ONE decision-table** (v2.0, 2026-11-11) — the whole
  spine + pull-spine band + scene cards + both dimension bundles
  presented together; the author picks a
  bundle, overrides rows singly, or rebuilds. No option files. A row the
  author wants walked beat-by-beat unbundles on demand — batching is
  the default, never the wall.
- **5 options per row** unless canon pins the answer
  (then say so, no fake options).
- **The dimension list is exhaustive by default** — decide every
  applicable dimension; skip only what the chapter genuinely can't use
  or what canon already decided.
- **Owed beats are obligations.** Waves that ignore the pipeline must flag the
  deferral explicitly, with reason. **Inherited loops are obligations
  too (2026-11-11)** — every LOOP-SEED row is resolved / progress-
  paid / re-declared-held, never silently dropped.
- **Locked plan feeds the draft.** The chapter-drafter treats chapter-spec.md as the outline —
  deviation mid-draft needs a reason, not drift.
- **New elements always flagged for depth** — this is what makes the entity-flesh
  check catch gaps before prose exists.
- **Payoff density is planned, not hoped for.** Every locked plan names ≥1
  mid-chapter payoff beat (promise → progress → payoff). Even a connective
  chapter needs *a* candy — a small win, a reveal, a set-piece — not just the
  hook. Skipping it requires a stated reason, not drift.
- **Pull is declared, not hoped for (added 2026-11-11).** Every locked
  plan carries: `CQUESTION` · `PULL-CURVE` (opening bound + peak +
  rests + temp sequence) · `LOOP-SEED` dispositions · `OPENING-PULL` +
  `READER-GROUND` · `EXIT-STATE` ≥1 held loop · a pull-card per scene
  (reader-block honestly filled) · the pull manifest with
  mode/price/due-by columns. A spec without them is an unaudited
  intent, not a plan.
- **Plan prose is functional, not a register model (added 2026-10-08).**
  Write the plan plainly — compressed, workmanlike. The plan is the
  writer's highest-attention context: a lyric line in the plan is a
  style suggestion the draft inherits by accident. Save the register
  for the corpus; the plan carries decisions, not cadence. **Reader-
  side fields name beats and deltas, never lines (2026-11-11):** the
  plan assigns the spike's beat + charge; the verbatim is the
  drafter's at skeleton — a plan that writes the line is prose
  cosplay and a spec-size violation both.
- **Plans are closed sets (added 2026-10-11).** `optional`, `if any`,
  `may cut`, `if rendered`, `as needed` are banned in chapter-spec.md — every
  element is IN, OUT, or DEFERRED-WITH-REASON. A maybe can't be
  membership-diffed at audit time, and the plan's own cut-order
  pre-commits every maybe to death (learned from ch-004: five
  optional beats starved the middle band exactly where the scorer
  priced it).
- **The whole-plan review is mandatory** — no plan locks without the
  weakness hunt (step 4, §5): load vs. budget, weakest beat, sag zone,
  payment curve, pull-curve sanity, knowledge-mode audit, character load,
  knowledge walls, mechanic completeness,
  the missing thing, risk register. The review reports even when the
  plan passes clean.
- **The plan gate is mandatory** (author-locked 2026-10-05; re-capped
  2026-11-10) — no plan hands to the chapter-drafter without the hostile
  fresh-eyes review → disposition → verify loop (§5.5). Reviewer and
  verifier are separate subagents; nothing is flag-only; the cold
  verify runs **one round** (a second only on load-bearing fixes) —
  further fix-verification is mechanical via `plan-check.sh
  --verify-fixes`. Undecided or ≥ MINOR residue escalates to the author.
- **Always ask — never guess (author-locked 2026-10-04).** When any detail the
  plan or the draft will need is unpinned — a name, a mechanism, a cost, a
  witness, a prop, a layout — stop and ask the author, even mid-wave or
  mid-procedure. Asking is a mandatory step, not an interruption; a guessed
  detail is a future contradiction.
- **Unfleshed mechanics stop the line.** If a wave or beat will put a mechanism
  on-page whose *process* isn't defined in the bible — how a skill actually
  advances, what a panel displays line-by-line, how contract work pays out, how a system/family/org functions, how a creature is born/created, how an ability is actually functioning, how
  a ritual works — stop and flesh it out first (chat wave or the owning forge:
  ability-forge, org-forge, etc.). Never let the draft invent a mechanism the
  plan didn't specify — an assumed mechanic becomes tomorrow's contradiction.
- **Underivable pull stops the line (added 2026-11-11 — the parallel
  rule).** A wave or beat whose pull can't be derived — no question a
  reader could formulate, no price that could show on-page, no delta
  between entry and exit — stops the spine at plan price. Fix the
  beat (fold / merge / re-cause / escalate to the author); never hand
  the drafter a scene whose pull has to be invented mid-pour.

## Pending-ledger integration (mandatory)
- Read `story-bible/pending-ledger.md` + `lookahead.md` + `story-bible/established-facts.md` + `story-bible/characters/habits-and-tells.md` + `story-bible/mechanics-ledger.md` (novels with a mechanics layer — rule 19: undiscovered mechanics plan as anomaly/ignorance, never as knowledge) alongside chapter-pipeline when
  loading a chapter's owed items; **these plus the promise-board feed
  LOOP-SEED due-bys**; mark paid/opened items in post-
  chapter sync. Refiner/consistency-check: verify the draft addressed
  its ledger rows or consciously deferred them.
