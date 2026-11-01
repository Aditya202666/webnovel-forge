---
name: chapter-planner
description: >
  Plan the next chapter before writing it — incremental chat waves: anchor first,
  then a beat-by-beat chain (who → where → talk/move/act/react/reveal/describe →
  result → then-what), then two bundled dimension passes (on-page surface /
  texture & structure) — 5 options per wave/row,
  author picks per wave or bundle, then assemble + lock the plan and ask before
  the chapter-writer runs (pipeline parts — never auto-invokes).
  Use for "plan chapter", "chapter plan", "chapter options", "plan the next chapter",
  "chapter planner", "what should happen in this chapter".
---

> **Contract header (added 2026-11-10):** this file is a PROCEDURE — inputs,
> steps, filed outputs, hard gates. Doctrine (why the steps work) lives in
> `reference-library/` and `.devin/skills/_shared/` — cite it, don't paste it.
> A rule that accretes here without an enforcement row in AGENTS.md's gate
> contract is a convention — name it so or delete it (the new-rule protocol).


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
  a stall can't absorb a bank run), the organ systems are the
> chapter's machinery, and the failure modes are plan-gaps.

# Chapter Planner: Context → Waves → Lock → Write

> **The image test (author-locked 2026-10-13 — hard bar, no silent
> waivers):** every entity description — plant, creature, item,
> working, place, person — must be granular enough that EVERY
> reader pictures the same image: a signature visual + exact spec
> (size/measure, color-shade, structure, behavior, distance-view)
> + quality-tells. Below-bar = FAIL at any gate. Waiving requires
> a clear author reconfirmation (explicit yes/no asked in chat),
> never implicit. Canon: `.devin/skills/_shared/image-test.md`.

> **The mechanics base (author-locked 2026-10-07):** every chapter is
> built from Swain's two units — **scenes** (goal → conflict → disaster:
  the POV wants a measurable thing, opposition escalates, the outcome
  is yes-but or no-and) and **sequels** (reaction → dilemma → decision:
  the POV metabolizes, faces a best-bad-choice, decides into the next
  goal). Every tension beat names its **PITQ** — the binary question
  the reader can formulate ("will she tell him / won't she") — because
  suspense is the reader holding a question, not an atmosphere. Every
  chapter carries its **question-stack** (scene/chapter/phase/arc-radius
  open questions) and pays the reader ≥1 mid-chapter payoff on a
  specific beat (the promise-ledger math: open threads are liabilities
  with interest rates; long threads need progress payments). See
  `narrative/scene-and-tension.md` for the full mechanics.
> **The engine layer (added 2026-10-08):** a plan is not complete when
> its beats are picked — it's complete when every scene's **engine
> card** is fillable honestly (measurable want, named friction-axes,
> escalation, yes-but/no-and turn, cost, reader-formulable question,
> value that turns). The Engine Pass (Wave 2.5) derives the cards from
> the picked beats and writes them to chapter-spec.md; chapter-writer's Step 0.9
> seeds `chapter-spec.md` from them. Beats chain by **therefore/but/
> meanwhile**, never and-then; intel beats carry a **landing** (what
> the information costs and which behavior it changes); numeric beats
> pin their **constants** in the plan — the plan-gate verifies numbers
> against cards, before prose exists. See `narrative/composition-engine.md`.

> **Novel root:** all `story-bible/`, `work/`, and `exports/` paths are relative to the
> active novel in `novels/<slug>/` (pointer: `webnovel-forge/.active-novel`).

Plans the chapter that's about to be written. Works **incrementally in chat** —
one dimension per wave on the spine (shape, anchor, beat chain, engines),
5 options per wave, **a marked recommendation per wave** (the planner's
pick + one line of why), author picks before the next wave — then **two
bundled dimension passes** (on-page surface / texture & structure, one
option-table each) — then assembles the picks into a locked plan and
asks before the chapter-writer runs (pipeline parts — author-locked
2026-10-14).

This sits between the arc/phase plans and the draft: arc → phases → **chapter plan** →
prose. A chapter written from a locked plan needs fewer revision rounds because the
direction was decided before a word of prose existed.

## The Core Loop

```
Load chapter context (pre-chapter load + pipeline obligations)
  → present the frame (what this chapter owes — not an option wave)
  → run the spine waves (one dimension each, 5 options, pick before next)
  → run the two bundled dimension passes (surface A + texture B, one
    option-table each)
  → assemble → whole-plan review (weaknesses + adjustments)
  → confirm the merged shape in one chat paragraph
  → lock → write work/chapters/ch-NNN/chapter-spec.md
  → THE PLAN GATE (mandatory — hostile fresh-eyes review →
    disposition → verify loop, capped at 3 iterations)
  → ASK "Render the chapter?" (pipeline parts — never auto-invoke)
  → on yes: renderer (chapter-spec.md → asks before the writer)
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

Run the chapter-writer's **pre-chapter load** (mandatory — the plan must respect canon):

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
- **state-board.md** — where everyone is, condition, possessions, knowledge
- **The arc/phase plan** — `story-bible/arcs/<arc>/phase-NN.md` if phases exist, else
  the arc's arc-outline.md — what this chapter's slot is meant to accomplish
- **reveal-plan.md** — what this chapter may reveal, what stays hidden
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
  continuity anchor. Summaries/trackers record *planned* state, not
  post-revision state — position continuity (who was where, in what
  state) must trace to the text, not the tracker (ch-003 R1 M1: the
  plan anchored on a close the shipped text had revised away)
- **Latest story-health report** — its Top 3 Priorities and flagged issues feed
  Wave 0's owed-beats list; the report's recommendations nominate shapes and
  beat-types (e.g., "rest chapter needed" → quiet/domestic shape; "thread going
  stale" → a touch owed this chapter). If no report exists yet, run story-health
  as part of this load.
- **story-bible/prose-window.md (mandatory — author-locked 2026-10-09):**
  the hostile fresh-eyes read of the last ~5–10 shipped chapters'
  ACTUAL prose — felt progression, per-character felt reads,
  sameness, genre-stock flags, dead bands, promised-not-felt,
  register flatness, carried pressure. Its flags
  land in the frame as owed-beats/constraints: a STALLING or DRIFTING
  verdict is Wave 0 evidence that must be dispositioned (which beat
  unstucks it), dead bands and sameness flags constrain Wave 0.5's
  shape pick and the beat-class variety rule, and carried-pressure
  rows name what the opening must acknowledge. **If the file is
  missing or its window doesn't cover the last shipped chapter, STOP —
  run story-director first** (its Step 0.5 owns the refresh); never
  wave on a stale window.

## 2. Present the Frame (Wave 0 — not an option)

Before any options, state the frame in chat — briefly:

- **This chapter owes:** pipeline beats, threads due, cadence obligations
- **Opens from:** last chapter's closing emotion/state
- **Must not:** reveal-plan locks, phase boundaries, canon constraints
- **Material audit (added 2026-10-09 — the planner's veto):** before
  waving, run the missing-material table from
  `design/editorial-diagnosis.md` §2 against the frame: does this
  chapter carry a colliding want, an opposition with a move, a second
  thread or counterweight, a closing door? If the brief's verdict was
  **INSUFFICIENT-MATERIAL or WIPE** (the two blocking verdicts — quote
  it verbatim from the brief's verdict section), its commissions must
  have landed first — verified against the actual cards/files, not the
  brief's word for it —
  if they haven't, or if the audit finds the chapter can't be good
  with the material on hand, **STOP and escalate to story-director**
  (or ask the author) rather than waving on sand. A plan built on
  insufficient material is a competent corpse — the planner's job is
  to say so before the beats start, not after.

Then begin the waves.

## 2.5. Wave 0.5 — Chapter Shape (mandatory, before the anchor)

The chapter's *skeleton* is chosen before its beats. Present **3–5 shape
options** — each a different macro-form (from `chapter-shapes.md`'s
vocabulary or invented for the occasion) — each named with what it does to
pacing and emotion, and **what content-types it invites**. Check the shape
log first: never the same macro-shape twice running, never the same
opening or closing skeleton three running — and mark which option best
delivers this chapter's owed beats.

**Also read the coverage ledger** (same file, second table): every row
marked `OWED` / `thin` / `distant` is a nomination — territory the book
should have covered by now and hasn't (world-building, the city, the
system, downtime, joy, cost, a non-POV's ground…). Surface the overdue
list *with* the shape options — the recommended shape must pay
down the most-overdue territory. `drip` rows nominate only when their
reveal-plan moment is scheduled.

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
tension band, theme touch) all nominate beat-types — surface the
nominations so the author sees what's due, not just what's possible.

## 3. The Waves — Frame → Anchor → Beat Chain → Chapter Dimensions

Run the waves **in this order**, one at a time. **Mark a recommended option in
every wave** — your pick plus one line of why; the author still decides. **Skip
a wave only when canon already pins the answer** (e.g., the locked phase dictates
the ending hook) — say "wave skipped, canon pins X" rather than offering fake
options.

**The choice advisory (batched 2026-11-10):** one fresh-eyes advisory
runs on the **assembled plan at lock** — never per wave
(`_shared/choice-advisory.md`). Each presented wave still carries the
planner's own marked recommendation + one line of why; the single
lock-time advisory verdicts the whole (per-pick reversals, weakest
joint, the case against). The locked plan's wave log records the
advisory verdict + `advisory: followed / declined (<why>)` per changed
pick.

### Wave 1 — Chapter Anchor

**Who does the chapter open on, and where?** Name the person carrying the opening
moment — the MC, a major NPC, an authority figure, a new character — and the place. 5 options (different
anchor, different location, different moment-in-time). Must connect to the last
chapter's close. This is also the POV check for multi-POV novels.

### Wave 2+ — The Beat Chain

The chapter's spine is planned **beat by beat**, each beat its own wave. For every
beat ask, in order:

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
     talk that doesn't re-price. **Every `[T]` names its live pull**
     (open question / clock / friction / withheld info) — pressure-
     bearing texture isn't slow; a `[T]` with no pull declared is a
     dead zone at plan price.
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
   the draft paper over adjacency.

**Beat-class variety (added 2026-10-09):** no more than 2 consecutive
   beats of the same content-class (survey-slice, window-view,
   enumeration-frame, panel-read, mutter-loop). A third same-class
   beat must change what the beat *carries* — a face, a body-cost, a
   returned word — or fold into a neighbor. ~250 words of same-class
   beats is the flat band the scorer keeps filing (ch-1's scan-middle,
   ch-2's frame-enumeration); fix it in the chain, at plan price.

**Relational planning:** for every talk/react beat between named characters, the
beat names the **edge** it runs on and which **palette emotion** it draws from
(`relationships/<name>.md` — edge value sets intensity), plus which **agenda** each
side is pursuing and which **unsaid topic** the dialogue navigates around (if any).
A dialogue beat with no edge-emotion chosen is a beat that will render generic.

**Carryover:** before Wave 1, read the previous chapter's closing residue
(state-board) — the opening beat must acknowledge it (mood, body, first
action shape) unless a timeskip/logged decay explains the clean break.

**Callbacks:** optionally offer 0–2 echo moments from `callbacks.md` —
best inverted (same line, changed context); never forced.

**Soft beats:** check each major character's soft-side cadence
(`relationships/<name>.md` — ≥1 soft channel per ~5 chapters). If a soft
beat is due, plan it as a beat (kids, ritual, confessor) — these scenes run
unhurried and carry interiority, not plot load.

Present **5 options per beat** when the direction is genuinely open; present a single
proposed beat for confirmation when the pipeline/canon dictates it (e.g., "the anomaly
interview is owed — the handler calls them in"). Keep chaining beats until the chapter's spine
is complete — typically 4–8 beats — then continue to the engine pass.
While chaining, note which beats *pay the reader* — the spine needs ≥1 payoff beat
before the closing stretch (see the Payoffs wave).

### Wave 2.5 — The Engine Pass (mandatory after the beat chain — added 2026-10-08)

The beat chain picked *what happens*; the engine pass proves it *pulls*.
Group the chained beats into scenes (a scene = one continuous attempt
in one place/time), and for each scene fill its **engine card** — the
format chapter-writer's Step 0.9 renders from
(`narrative/composition-engine.md` §1). Present the filled cards in
chat as one wave — the author confirms or adjusts each engine before
lock. Format per scene:

```
SCENE <n> — <where> (<chars>)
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
```

Derivation rules:
- **Scene-unit beats** → the typing already gave goal/conflict/
  disaster: promote to WANT/FRICTION/TURN, then *name the friction's
  axes*, the escalation, the COST, and the CHARGE — the fields the
  typing doesn't carry. The beat's PITQ becomes QUESTION.
- **Sequel-unit beats** → not engines; they carry QUESTION only (the
  reader waits while the POV metabolizes) — mark `SEQUEL: <dilemma>`.
- **Texture beats** (describe/dwell with no attempt) → mark `texture
  (marked)`; they must still name the open question they carry — a
  scene with no engine AND no question is a postcard: cut or merge it
  here, at plan price, not at draft price.
- **Intel-payload scenes** (a scene whose spine is the POV learning
  something) → COST must name **what the information costs and which
  behavior it changes** (the landing rule — intel that changes no
  behavior was filed, not felt; Mamet: information is not drama).
- **`***` glimpse/cutaway blocks** are scenes too — their own head,
  their own engine (the owner's want, not MC-adjacent watching).

**The unfillable-field rule:** an engine card that can only be filled
dishonestly (no real want, no friction, no flip, no cost) is a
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

### Chapter-dimension passes (after the engine pass — bundled 2026-11-10)

The dimensions run as **two bundled passes, each presented as ONE
option-table** — the author picks a recommended bundle or overrides
rows singly. (~15–18 per-dimension waves → 2 author interactions;
every dimension still gets decided and locked, none skipped silently.
A dimension canon already pins is filled, not offered.)

**Pass A — On-page surface** (what shows up):

| Dimension | What it decides |
|---

--------|-----------------|
| **Skill displays** | Which abilities/skills appear on-page within the chained beats — which ones, used how, rendered how (shown-in-action vs. felt vs. observed). Skills from the progression log + first-time displays. |
| **Panel displays** | Status windows / system panels / mark-readouts shown on-page (if the novel uses them) — which panels, in which beat, displaying what. Skip for no-panel novels. **Confirm-don't-teach (author-locked 2026-10-06):** a panel line about a mechanic the POV hasn't yet met must be planned as *confirmation* — the discovery/action beat precedes the readout. A panel that teaches a rule before the world showed it is an info-dump planned. |
| **POV & knowledge** | (merged from pov-manager 2026-10-07 — MANDATORY when >1 POV exists or a glimpse runs) Which POV(s) own this chapter's blocks + WHY this head (does it add what no other POV can?). Run the knowledge check: what does the POV know / not know that the chapter touches — flag anything it can't legally know; name the dramatic irony if the reader knows more. Check pov-map.md recency — a POV gone quiet too long is a balance flag; a transition needs its type named (chapter break / scene break / `***` glimpse). |
| **New elements** | Anything appearing for the first time across the beats — new characters, creatures, flora species, locations/environments, props/items, organizations. Each flagged: **needs card? at what depth?** (feeds the entity-flesh check). **Speaker/psyche debt (2026-09-30):** a character gaining recurring dialogue flags voice-forge; one gaining a `***` block flags personality-forge — the plan names the owed forge so Step 0.5 can enforce it. |
| **Special scenes** | If a beat is a **death**, **flashback**, **timeskip**, or **discovery/research** (the MC learns/tests a mechanism on-page), pick its module dimensions here (chapter-writer §Special Scene Modules): death → type/final-moment/gut-punch/arc; flashback → type/trigger/content/reliability/entry-exit; timeskip → duration/changed/anchored/reorientation/off-screen; discovery → pattern (from `narrative/discovery-craft.md` — hypothesis-loop/anomaly-drive/instrument-gate/learn-by-breaking/distributed-synthesis/…) + the wrong-first-model + iteration cost + what the panel/system withholds. Hook-phase chapters (1–3) check the opening module's requirements **and pin the event budget (added 2026-10-08):** position of the first state-change event (~≤30% of target length), the first voice that isn't the POV's, and the first payoff — the retention gauntlet prices these. An author-locked exception (e.g. a locked-room opening) must be *priced*, not just waived — the plan states what the slow stretch buys and what carries the reader through it. Skip for chapters without one. |
| **Life-glimpse** | Which character gets the chapter's `***`-fenced micro-POV — pick the subject + the moment (their own life/weather, not MC-adjacent), matching their card's register. Mandatory ≥1 per 2–3 chapters (track last-glimpse chapter in pipeline), ≥3–4 paragraphs on-page; first para must anchor who/where. |

**Pass B — Texture & structure** (how it lands):

| Dimension | What it decides |
|-----------|-----------------|
| **Reveals** | What the reader learns this chapter — within the reveal-plan budget. What's revealed, in which beat, and what's still withheld. **Reveal mechanics (merged from reveal-scene-forge 2026-10-07):** when a beat IS a reveal, pick its type (identity / motivation / betrayal / alliance / world / power / past / future / self / dead-alive), its mechanism (discovery / confession / confrontation / deduction / accident / action / environmental), and run the fairness check before locking: **planted?** (the clues exist in foreshadowing.md — a reveal the reader couldn't have figured out is a cheat) · **consistent?** · **earned?** (buildup ≥ payoff) · **creates new questions?** · **respects the reader?** |
| **Payoffs** | Where the reader gets *paid* inside the chapter — wins, reveals, advancements, set-pieces, genre candy delivered **before** the ending hook. Plan ≥1 mid-chapter payoff on a specific beat (promise → progress → payoff; a chapter whose only reward is the hook plans a ~7/10). 5 options: micro-advancement / clever win / small reveal / set-piece moment / genre-candy beat — each placed on a specific beat. |
| **Emotional arc** | Opening emotion → turn → closing emotion — 3 different emotional shapes over the locked beats. **Mandatory (2026-09-26 — novel-scoped):** pick the chapter's **spike beat** — where an emotion peaks per the novel's intensity floor (checker-config/style.md own the floor and the render channels) — plus its floor (the quiet it lands against), its residue (what still shakes after), **and its legible stakes** (the why rendered concrete — a spike whose stakes aren't legible is noise; amended 2026-09-30). Intensity at felt-size per the novel's pinned floor. **Want-timing (added 2026-10-08 — the bond is a budgeted beat):** name the beat where the POV's driving want lands on-page in the reader's ear (not just the plan's notes — a line or act the reader can point to). Readers bond to wanting; a want first landing past ~70% of the chapter is a late-bond flag — move it earlier or consciously accept the cost with a stated reason. |
| **Withhold map** | (author-locked 2026-09-30 — MANDATORY; renamed + rescoped 2026-10-11) Plan what the chapter does NOT *give away*: ≥2 beats whose full meaning stays withheld at the **information** level — the question left open past its scene, the read the reader must build themselves. How each withheld beat renders on-page is the novel's checker-config/style.md call — a shown-register leaves the image uninterpreted; a didactic register annotates what the loaded beat meant while still withholding the larger answer. The plan names what stays open, never dictates the render convention. |
| **Theme touch** | Which thematic thread(s) this chapter echoes (themes.md) + where the resonance lands — and whether a dark-mirror beat is planned. |
| **B-plot touches** | Which secondary plots surface this chapter (check b-plots.md cadences — anything past due must surface or get a `held` note), via which instrument (ripple / cutaway), and where a cutaway sits in a low-load stretch if used. |
| **Ending** | Cliffhanger type + the hook — check variety against the last 3-5 chapters (don't repeat the same type). Picked from the `narrative/serial-craft.md` §3 taxonomy: the ending lands on one of the four-hook stack (unanswered-question / raised-stake / revealed-secret / status-change — best endings stack 2–3) **cut before release, at maximum imbalance**; the closing line follows the novel's ending rule in checker-config/style.md (e.g. a pointing-concrete where pinned — CE-16); every hook is a ledgered debt due within 1–2 chapters. |

**Mandatory checks folded into Pass B (not optional waves — the plan
must answer them in its bundle rows):**

| Check | The rule |
|-------|----------|
| **Joy cadence** | (author-locked 2026-09-26) Every 50–60 chapters the book owes a **pure-joy chapter** — a whole chapter of warmth/delight/earned rest with *safe* stakes (nothing irreversible at risk). Check the counter in chapter-pipeline.md; at 50+ since last, this chapter is a candidate — flag it in Wave 0.5 shape-pick. |
| **Direction check** | (author-locked 2026-09-27 — MANDATORY) Wave 0 reads `direction-ledger.md`: this chapter must name which character's logged direction it advances and how — stated in the plan (`DIRECTION: <char> — <want> advances via <this chapter's engine>`). A chapter that advances nobody's direction is a failed plan before it's a failed draft. |
| **Character-lock check** | (author-locked 2026-10-06 — MANDATORY for bridge/system chapters and any progression beat) When the chapter's spine is waiting/farming/economy/system-management, or a power-up lands, apply the novel's Author Directives for these stretches — checker-config.md's directive block + _shared/author-directives.md's rows own the specifics (felt-stake, collective-stakes anchor, role-performance cost, power-up price). The plan names — in text, on the relevant beats — how each pinned directive lands. A system chapter planned calm-and-optimal is a locked character planned. |
| **Phase-close intensity** | (author-locked 2026-09-26 — MANDATORY) **A phase's final chapter IS its highest-intensity chapter** — the phase closes at max voltage in ONE register (tense/sad/action/scheme/dread/pursuit), rotating registers across phases. Wave 0 checks chapter-pipeline.md: if this chapter is the phase's LAST, it must be planned at peak intensity — the shape-pick is locked to high-voltage shapes. The 2–3 chapters before the close ramp toward it. A phase may not close quiet. |
| **Register check** | (author-locked 2026-09-26) Flag any beat touching a domain that pushes technical vocabulary — siege/court/craft/medicine/architecture scenes. For each, pre-decide the words the novel's vocabulary ceiling allows (checker-config owns the ceiling + its fix-idiom — plain descriptive words under a plain ceiling, taught glosses where allowed; slang/dialect policy is the config's). Cards may be technical; narration follows the pinned register. |

**Chapter size scales the bundles.** A quiet chapter's Pass A skips
panels/skills; a battle chapter's Pass B may need extra act-type beats.
Never fill a dimension the chapter can't use — but never skip one the
chapter will need on-page.

## 4. Wave Mechanics

Per wave:
- **Present 5 options** — one dimension only, no bundling waves together
- **Each option is concrete** — names, places, specific beats — not "he does something"
- **Brief why** — one line each on what the option does for the chapter
- **Vary the axis** — options must be genuinely different directions, not costume changes
- **Always recommend** — mark the option that best fits the frame and the picks
  already locked (e.g., *"recommended: 3 — ch.1 opened slow-competence, this
  varies the register"*); the author can still override freely

Author response handling:
- **Pick** → note it, next wave
- **Mix** → merge, note the merged pick, next wave
- **Modify** → apply, confirm, next wave
- **Skip/defer** → only if canon or the author pins it — otherwise a decision is needed
- **"Surprise me"** → pick the best risk/payoff option for that wave and say why

Options must respect canon — check against the pre-chapter load each wave. An option
that contradicts state-board, reveal-plan, or locked phases isn't an option.

## 5. Assemble → Lock

After the last wave:

1. **Assemble** — show the merged chapter shape in one chat paragraph (anchor →
   beat chain → displays → reveal → closing → hook)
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
   - **Shape integrity** — does the picked macro-shape survive the beats, or
     did the chain quietly become a different chapter? Name drift.
   - **The weakest beat** — which beat earns its place least? Say which and
     why (usually a describe-beat doing transition-work, or a talk-beat with
     no agenda collision).
   - **The sag zone** — where will the reader's attention dip? Every chain
     has one; name it and check whether a payoff/candy sits near enough to
     carry it.
   - **Payment curve** — plot the reader's gets across the chapter
     (delight/reveal/win/warmth). A chapter that withholds everything until
     the hook is a bridge, not a chapter.
   - **Question-stack audit (2026-10-07):** name the open question at
     each radius the chapter touches — ≥1 scene-question (the live PITQ),
     the chapter-question, and which phase/arc threads get progress
     payments. A chapter that opens no question AND pays nothing is a
     connective-tissue chapter — sometimes correct, always flagged.
   - **Scene/sequel sanity (2026-10-07):** count the units — is the
     ratio right for the register? Check for amputated reactions
     (a disaster with no sequel) and clean wins (a goal reached with
     no yes-but).
   - **Pace-budget check (added 2026-10-11):** count the chain's
     marked `[P]`/`[P+]` events against the `**PACE:**` budget —
     declared P-count ÷ target words × 1000 must land inside the
     target dial's density band (pacing-and-tempo.md §pace-budget),
     and the T-run between P-events must not exceed ~1.5 beats
     (≈400w — the scorer's dead-band). **Plus (same date, research-
     grounded):** the **delta rule** — ≥1 `[P+]` irreversible
     exists and is named; **the pull audit** — every `[T]` beat
     names its live pull or gets a pull seeded/folded; **hook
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
     named charge. Any field that can only be faked = plan-gap —
     revise the chain, don't ship the gap.
   - **Causal-chain integrity (added 2026-10-08):** read the beat
     chain's connectors aloud — therefore/but/meanwhile. Any
     and-then-only joint is an unpowered beat: re-cause or fold.
   - **Pull-map (added 2026-10-08):** mark every stretch longer than
     ~1 scene-equivalent and name what the reader is waiting for
     there — a question, a threat, a clock, friction. A stretch with
     nothing planned is a dead zone built into the spine: seed a loop
     or compress the stretch now. **Event-position probe:** name where
     the first state-change lands and where the first non-POV voice
     lands — a live question is a pull, but it doesn't excuse a
     front-half with no event (for hook-phase chapters this is the
     priced budget from the special-scenes wave).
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
     renders as wallpaper"), each with its mitigation.

   Deliver: a **verdict** (ships / adjust-first), the named weaknesses,
   and the concrete adjustments. Apply accepted fixes to the picks before
   step 5. A plan that survives review unchanged still gets the review
   reported — the point is the hunt, not the verdict.
5. **Confirm** — author approves the whole (or adjusts one wave back)
6. **Write the locked plan:**

```
work/chapters/ch-NNN/chapter-spec.md
```

```markdown
# Chapter [N] Plan
**world-threads:** <threads surfaced this chapter — or `none — <reason>`> — LOCKED [date]
**SPEC:** chapter-planner as of <YYYY-MM-DD>  *(the skill-version the plan
was built against — post-dated rules read as not-yet-required, never violations)*
**PRE-LOAD:** <literal file list the planner actually opened — director-brief,
prose-window, contract.md, the writer Step-0 stack, the phase plan, the
touched cards, the last chapter's audit.md + score.md weakest-3
(the repeat-offender watch — plan-level recurrences get named: "pool-math
recycled dusk value last chapter → dawn sim re-derived from ledger rate,
not copied")>. An undeclared load is an unproven one — the plan-gate
reviewer checks this list against the plan's claims.

**Premise:** [...]
**POV:** [...]  **Tension:** [1-10]  **Target length:** [...]
**SHAPE:** opens=<opening>, macro=<form>, closes=<closing>  *(author-locked — validated against chapter-shapes.md: macro <3x run, closing never 2x)*
**DIRECTION:** <char> — <want> advances via <this chapter's engine>  *(author-locked)*
**PAYS:** <the `contract.md` rows this chapter delivers — which tag(s)/promise it pays on-page; a plan paying zero contract rows fails the plan-gate>  *(contract-mapped, author-ruled 2026-10-10)*
**PACE:** dial <N> · `band: <quoted verbatim> @<contract changelog date>` · budget: <P-events ~X (≈X/1k at ~Y target words, of which ≥1 `[P+]`: <the irreversible named>) · T-share ~Z% · pressure ~P pulls/1k · elapsed ~H story-hrs · tempo-profile <movement sequence — summary/scene/stretch/pause/iterative, 3–4 settings> · hook-type <question/stake/reveal/status-change — rotated from last 2> · dead-band cap 400w> · material: <~M P-events supplied by owed beats — covered / PACE-THIN (fix carried: lowered dial / pulled <thread> / split / pay <droughted currency>) / PACE-STUFFED (deferred <material>)>  *(author-ruled 2026-10-11 — designed per pacing-and-tempo.md §pace-budget + pace-craft.md §P-4; the scorer measures delivery against this; a dial with no counted budget is a vibe)*
**GROWTH:** <lane(s) evidenced — knowledge/emotion/character-direction — or "none (marked hold)">  *(max 2 consecutive holds)*

## Anchor
[who opens the chapter / where / moment — connecting line to last chapter]

## Beat Chain
1. [P|T] [who / where / talk|move|act|react|reveal|describe: what / result /
   → THEREFORE|BUT|MEANWHILE → next]
2. ...
(P/T pace-class per beat — the P-count feeds the PACE budget)

## Scene Engines
[added 2026-10-08 — one engine card per scene from the Engine Pass;
the writer's Step 0.9 seeds work/chapters/ch-NNN/chapter-spec.md from
these. SEQUEL and texture blocks carry QUESTION only.]
SCENE <n> — <where> (<chars>)
  WANT:      ...
  FRICTION:  ...
  ESCALATION:...
  TURN:      ...
  COST:      ...
  QUESTION:  ...
  CHARGE:    ...
  MANIFEST:  ...
  MODE-MIX:  ...

## Constants
[added 2026-10-08 — every number the chapter will assert: distances,
costs/pool math, counts, clocks, ages — derived from cards, verified
at plan-gate. The writer transcribes; nobody improvises on-page.
Amended 2026-10-09: **derived, not asserted** — each row shows its
derivation (base + rate × elapsed − spends, card cite, or `est.`).
A number that can't show its derivation is a guess — mark it or cut it.]

## Inventions register
[added 2026-10-09 — every non-canon pin the plan asserts: new props,
spatial facts, times, labels, invented objects. The gate diffs
membership — anything the draft would have to guess that this list
didn't name = a finding. "none" is a required answer.]

## Deviations vs brief
[added 2026-10-09 — every departure from the director-brief's letter,
with reason (locked-cards-override included). "none" is a required
answer — silence reads as an unlogged deviation.]

## Interactions
[each talk/react beat expanded: participants / about / accomplishes /
edge value (−100…+100 per relationship-map) / palette emotion(s) the
beat draws from / each side's agenda-in-scene / unsaid. A dialogue
beat with no edge-emotion chosen is a beat that will render generic.]

## Displays
- Skills shown: [which, how rendered]
- Panels shown: [which, when, contents] (omit section if none)

## Reveals & Setups
[learned / planted / withheld]

## Payoffs
- Mid-chapter: [beat # — what the reader is paid — type (advancement / win /
  reveal / set-piece / candy)]
- Ending hook: [from Ending — its own payoff]

## New Elements
[name — kind — needs card at [depth]? yes/no]

## Emotional Arc
[opening → beats → turn → closing]

## Withhold
[beats whose full meaning stays withheld (≥2) / questions kept open
past their scene / ending register — render convention per
checker-config.md/style.md]

## Ending
[cliffhanger type + hook]

## Owed Beats Delivered
[pipeline obligations fulfilled — or deferred, with reason]

## Risk Register
[the top 2–3 ways this plan fails at draft time — each a named
failure-mode + its mitigation or an accepted-risk reason. Required:
`tools/plan-check.sh` and the §5.5 review both read this section; a
plan without it is a plan that never priced its own fragility.]
```

7. **Emit `work/chapters/ch-NNN/canon-pins.md`** (added 2026-11-10 —
   the load-distillation): while the full load is still hot, extract
   the pin-set every downstream stage needs — **over-include: a pin
   too many costs a line, a pin too few costs a draft invention.**

   ```markdown
   # canon-pins — ch-NNN (extracted at plan-lock)
   ## names/forms      <entity → pinned page-form, from narration-names>
   ## numbers          <the Constants rows + every derived value the
                       chapter asserts — pool/census/wages/distances/clocks>
   ## reserved-terms   <registry rows declaring `reserved for` — the
                       forms that must not leak outside their entity>
   ## dates/clock      <the in-world date this chapter opens on +
                       elapsed-time pins + deadlines in force>
   ## mechanics        <the mechanics-ledger rows the touched
                       powers/lanes bind — costs, caps, preconditions>
   ## contract         <the contract.md rows this chapter's PAYS rows
                       deliver + any PACE band pins>
   ## pending          <pending-ledger rows due/touched this chapter>
   ## state            <the state-board rows the chapter inherits —
                       who is where, in what condition, carrying what,
                       knowing what — at open>
   ## lookahead        <armed/due lookahead rows this chapter surfaces>
   ## facts            <established-facts rows the chapter asserts —
                       habits, prior uses, named claims it relies on>
   ## direction        <the direction-ledger row(s) this chapter
                       advances — name it, the direction-check binds>
   ## touched-files    <the tracker/cards the sync will write — so the
                       gate knows which registries this chapter owns>
   ```

   Completeness is the contract: every entity the spec's beat-chain +
   naming needs must resolve against these pins, or the writer
   invents. The gate's pin-coverage row diffs spec-entities vs
   pin-rows — **a spec touching an unpinned entity is a FAIL, not a
   gap to improvise around.**

## 5.4. The pre-gate self-audit (mandatory — added 2026-10-09)

Before the hostile pass, the planner convicts its own plan — the gate
exists to catch what survives this, not to do this work. Ten hunts,
each mapped to a fault-class the gate kept finding. Every check's
result lands in `work/chapters/ch-NNN/plan-notes.md` — one row
per hunt (`<hunt>: <what ran> → <finding, or "clean — hunted: X">`);
an unrecorded check is an unrun check, and a hunt with no file-row
is one the reviewer assumes never ran.

1. **Ground-truth diff** — every position/continuity claim (who was
   where, in what state, what was said or seen) traced to the shipped
   text of the last chapter, not to trackers or summaries — they
   record *planned* state, not post-revision state.
2. **Constant derivation** — every number in Constants shows its
   derivation: ledger/pool sims as `base + rate × elapsed − spends`
   per row, card cites, or `est.` Compute the table; don't assert it.
3. **Multi-site sweep** — every pinned fact (number, label, name,
   object) appearing in ≥2 sections (Anchor / Beats / Constants /
   Interactions / Displays / Tally) is grep-checked: one canonical
   form, owned by Constants — narrative sections may render it,
   never restate it differently. A fact that exists in two versions
   across the plan is a fault before the gate sees it. **The
   canonical form is checked against its *source*** — narration-names'
   orthography locks, established-facts, the touched cards — not just
   internally: a fact consistently wrong in five sites is still a
   fault (ch-004: "gray-templed" vs the locked "grey-" — consistent
   inside the plan, wrong against canon; recidivist from ch-003's
   lock-pass).
4. **Object-name diff** — every named place-object, prop, and
   location feature traced verbatim to a touched card's inventory;
   untraced names are `NEW` pins and land in the Inventions register
   (the ward-stone/offerings-edge class — real names, swapped
   referents).
5. **Inventions register** — filled; the gate diffs membership
   instead of hunting for unpinned inventions.
6. **Deviations table** — filled; "none" written, not assumed.
7. **Hard-constraint diff** *(added 2026-10-10)* — every row in the
   director brief's `## Hard constraints handed to the planner` (plus
   its named rations, bans, and register locks) checked verbatim
   against the plan: each constraint named + where the plan complies,
   in the self-audit notes. A constraint that sits in the planner's
   own Wave-0 load and still reaches the hostile reviewer violated is
   the most expensive fault-class there is — a full subagent round
   spent finding what a diff finds free (ch-004: the mutter-ration
   BLOCKER; the brief's line was quoted verbatim in the load).
8. **Closed-set diff** *(added 2026-10-11)* — grep the plan for the
   hedge-pins: `optional`, `if any`, `may cut`, `if rendered`,
   `as needed`. Every element is IN, OUT, or DEFERRED-WITH-REASON —
   a maybe can't be membership-diffed, and the plan's own cut-order
   pre-commits every maybe to death (ch-004: five optional beats
   starved the middle band exactly where the scorer priced it).
   Hedge-pins rewrite to a decision before the gate sees them.
9. **Template conformance** *(added 2026-10-11)* — every §5 plan-
   template field present in chapter-spec.md: the header rows (world-threads ·
   SPEC · PRE-LOAD · Premise · POV · Tension · Target length · SHAPE ·
   DIRECTION · PAYS · PACE · GROWTH) and the `##` sections (Anchor ·
   Beat Chain incl. unit-typing + PITQ + [P]/[T] + Result + connectors ·
   Scene Engines · Constants · Inventions register · Deviations vs
   brief · Interactions incl. edge/palette/agenda · Reveals & Setups ·
   Payoffs · New Elements · Emotional Arc · Withhold · Ending · Owed
   Beats Delivered · Risk Register). Sections the template itself marks conditional
   (Displays — "(omit section if none)") may be absent with the
   template's own reason. Any other dropped section is a finding,
   not a style choice — ch-006's plan drifted ~10 sections under
   the spec and the gate had no hunt for it.
10. **Fake-fill diff** *(added 2026-10-11)* — every Scene Engine
   card's fields read for honest content, not just presence:
   `COST: none` / `minimal` / `negligible` / a cost that restates
   the want = a dishonest fill = plan-gap, fix the chain at plan
   price. Every engine has a cost — attention, position, exposure,
   time, a resource, or a relationship. A card that can only be
   filled falsely is a scene that can't pay for itself.

## 5.5. The Plan Gate (mandatory — author-locked 2026-10-05)

A locked plan is verified like a draft is — the planner never
self-certifies. After `chapter-spec.md` is written and **before** the
chapter-writer handoff, the plan runs the same hostile fresh-eyes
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
It reads `chapter-spec.md` + **the full load-set the draft will use** —
the writer's pre-chapter load scoped to what this chapter touches:
state-board, phase plan, last chapter's summary + draft tail,
checker-config, pending-ledger, lookahead, calendar + timeline,
established-facts, narration-names, emotional-map, chapter-shapes,
prose-window, callbacks, b-plots, reveal-plan, habits-and-tells,
every entity/power card the plan touches — and for a mechanics-heavy
plan, the chapter-writer's gate rules. **The review file declares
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
  **design-cost (added 2026-10-11 — the scorer's hunt run at plan
  price): name the plan's top-2 most conservative elected
  constraints — the at-range frame, the withheld decision, the
  texture-only slot — and price each in scorer-dims: which dimension
  loses points if this choice is wrong, and how many? A constraint
  that could cost ≥2 dims needs a written reason, not a vibe
  (learned from ch-004: a 4-round gate-clean plan scored 82 —
  ~10 of 18 lost points itemized as plan-level structural debt no
  hunt asked about)**,
  draftability — anything the draft would have to invent that the plan
  didn't pin.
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
   three of the R2 round's six findings).
c. **Fix-at-cite** — each fix lands at the finding's *cited
   coordinate*; the disposition notes record the before→after quote
   at that cite. Repairing a parallel sentence while the flagged line
   stands is not FIXED (learned from ch-004: the "all day" flag at
   :156 was "fixed" on the :31 parallel — a whole verify round spent
   catching one word).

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

**A second cold round fires only when a fix touched a load-bearing
surface** — an engine card's fields, the `## Constants` table, a canon
pin, the beat chain's connectors, or the PRE-LOAD/PAYS declarations.
Word-level and site-level fixes don't buy another cold context.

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

Only a plan-gate-clean plan hands downstream (renderer →
chapter-writer). The
`plan-review-*.md` / `plan-verify-*.md` files stay in the chapter
folder as evidence — later checkers (chapter-gate, refiner) may read
them to trace what the plan meant to deliver.

**A plan edited after the gate re-runs the gate on the delta** — an
author's post-lock adjustment invalidates the evidence for the
changed surface; the reviewer hunts the delta plus its knock-ons.

## 6. Handoff — ask-first (pipeline parts, author-locked 2026-10-14)

Tell the author the plan is locked **and plan-gate-clean**, then **ask —
never auto-invoke**: *"Render the chapter?"*

- **Yes** → the **renderer** runs
  (`.devin/skills/renderer/SKILL.md`): it renders every scene
  surface to image-test granularity into `chapter-spec.md`, sweeps it
  against canon + prior renders, writes durable detail back into
  cards, and resolves/flags the New Elements' card debt — then it
  asks *"Write the chapter?"* and hands plan + pack to the
  chapter-writer (Step 0.5 asset & mechanic lock still applies — the
  plan fixes direction, not props; the `## Scene Engines` +
  `## Constants` sections **seed the writer's Step 0.9 `chapter-spec.md`**
  — the writer confirms/refines the cards (ticks MANIFEST as beats
  land), and escalates plan-vs-page conflicts to the author instead
  of silently re-planning).
- **Anything else** → stop and report state: chapter-spec.md is locked and
  plan-gate-clean at `work/chapters/ch-NNN/chapter-spec.md`; resume with
  "render ch.N" (or "write ch.N" to skip the render pass). A
  parked plan stays valid until the bible moves under it — stale
  cards or a re-filed brief means re-run the plan-gate on the delta
  before drafting.

If the author skips planning and goes straight to Chapter (write) — an
explicit waiver — the chapter-writer works from the arc/phase plan +
pipeline, but the director-brief load is still mandatory (the writer's
PRE-LOAD requires it; `PLAN: none (author-waived, W-NN)` is recorded in
loads-used — the waiver cites its `story-bible/waivers.md` row, and
the cost is stated before it's accepted: planless drafting means no
pinned constants, no engine manifest, no plan-gate). This skill is an
accelerator, not a gate; the director
brief is a gate on both paths.

## 7. Rules

- **Options live in chat, one wave at a time** for the spine (shape,
  anchor, beat chain, engines); the chapter-dimensions run as the two
  bundled passes (one option-table each — the author picks a bundle or
  overrides rows). No option files.
- **5 options per wave / per bundle row** unless canon pins the answer
  (then say so, no fake options).
- **The dimension list is exhaustive by default** — decide every
  applicable dimension; skip only what the chapter genuinely can't use
  or what canon already decided.
- **Owed beats are obligations.** Waves that ignore the pipeline must flag the
  deferral explicitly, with reason.
- **Locked plan feeds the draft.** The chapter-writer treats chapter-spec.md as the outline —
  deviation mid-draft needs a reason, not drift.
- **New elements always flagged for depth** — this is what makes the entity-flesh
  check catch gaps before prose exists.
- **Payoff density is planned, not hoped for.** Every locked plan names ≥1
  mid-chapter payoff beat (promise → progress → payoff). Even a connective
  chapter needs *a* candy — a small win, a reveal, a set-piece — not just the
  hook. Skipping it requires a stated reason, not drift.
- **Plan prose is functional, not a register model (added 2026-10-08).**
  Write the plan plainly — compressed, workmanlike. The plan is the
  writer's highest-attention context: a lyric line in the plan is a
  style suggestion the draft inherits by accident. Save the register
  for the corpus; the plan carries decisions, not cadence.
- **Plans are closed sets (added 2026-10-11).** `optional`, `if any`,
  `may cut`, `if rendered`, `as needed` are banned in chapter-spec.md — every
  element is IN, OUT, or DEFERRED-WITH-REASON. A maybe can't be
  membership-diffed at audit time, and the plan's own cut-order
  pre-commits every maybe to death (learned from ch-004: five
  optional beats starved the middle band exactly where the scorer
  priced it).
- **The whole-plan review is mandatory** — no plan locks without the
  weakness hunt (step 4, §5): load vs. budget, weakest beat, sag zone,
  payment curve, character load, knowledge walls, mechanic completeness,
  the missing thing, risk register. The review reports even when the
  plan passes clean.
- **The plan gate is mandatory** (author-locked 2026-10-05; re-capped
  2026-11-10) — no plan hands to the chapter-writer without the hostile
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

## Pending-ledger integration (mandatory)
- Read `story-bible/pending-ledger.md` + `lookahead.md` + `story-bible/established-facts.md` + `story-bible/characters/habits-and-tells.md` + `story-bible/mechanics-ledger.md` (novels with a mechanics layer — rule 19: undiscovered mechanics plan as anomaly/ignorance, never as knowledge) alongside chapter-pipeline when
  loading a chapter's owed items; mark paid/opened items in post-
  chapter sync. Refiner/consistency-check: verify the draft addressed
  its ledger rows or consciously deferred them.
