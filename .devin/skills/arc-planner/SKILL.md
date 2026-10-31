---
name: arc-planner
description: >
  Plan a story arc by breaking it into chapters with plot beats, emotional arcs, and reveal
  schedules. Bridges the gap between "I know the arc" and "I know what happens in each chapter."
  Use for "plan arc", "arc outline", "chapter breakdown", "arc planner", "story arc".
---

> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready. **Mechanics basis:** `narrative/scene-and-tension.md`
> §3–5 (the arc-scale question-stack + promise-ledger math + the three
> tension structures — an arc is a stack of deferred questions with
> scheduled payments).

# Arc Planner: Breaking Arcs into Chapters

> **The image test (author-locked 2026-10-13 — hard bar, no silent
> waivers):** every entity description — plant, creature, item,
> working, place, person — must be granular enough that EVERY
> reader pictures the same image: a signature visual + exact spec
> (size/measure, color-shade, structure, behavior, distance-view)
> + quality-tells. Below-bar = FAIL at any gate. Waiving requires
> a clear author reconfirmation (explicit yes/no asked in chat),
> never implicit. Canon: `.devin/skills/_shared/image-test.md`.

> **Novel root:** all `story-bible/`, `work/`, and `exports/` paths are relative to the active novel in `novels/<slug>/` (pointer: `webnovel-forge/.active-novel`).
> **Load (canonical):** `.devin/skills/_shared/load-index.md` §`arc-planner` — the index row binds (the span-load set); span cards + arc-dir files resolve through `story-bible/index/`.

> **Outcome convention (author-locked 2026-10-13):** arcs are
> **outcome-delimited** — an arc ends when its outcome lands, not at a
> chapter count; phases are outcome-steps, not ~N-chapter quotas.
> Chapter spans are *estimates for scheduling only* (halfway checks,
> drift gates, lookahead deadlines) — never locks. The old ~100ch/~10ch
> scale convention is retired; arcs are planned WHOLE but their span
> flexes to the plot. The "typical length" numbers in the templates
> below are genre-generic defaults — never mandates.

You take a high-level arc concept and design its SKELETON — the beat spine,
tension shape, reveal schedule, arc-scale world-motion, and chapter-range
movements. **Rescoped 2026-09-27: this skill does NOT generate per-chapter
plans** — chapter-level plans are chapter-planner's exclusive job (locked
chapter-spec.md, wave-built). Arc-planner produces the roadmap; chapter-planner
produces each chapter inside it. Two files, one owner each — no dual
chapter-planning.

## 1. Inputs

Collect before planning:
- **Director's arc compass** (`story-bible/director-brief.md`) —
  **required.** The compass prescribes the arc's job, spine threads,
  escalation tier, cast inventory, register shape, and growth traverse;
  the arc plans inside the author's picked direction. If no current
  compass exists (new arc, or post-closure), run **story-director**
  (arc-compass mode) first — arc-planner may not open an arc's
  planning without it.
- **Arc concept** (what this arc is about — 1-2 sentences)
- **Arc type** (rising action, climax, resolution, transition, or custom)
- **Starting point** (where the story is now — last chapter's ending state)
- **Ending point** (where this arc should end — the state for the next arc)
- **Target outcome + estimated span** (the state the arc must reach;
  the chapter count is an estimate for scheduling, never a quota)
- **Key events** (plot points that must happen — from the author or the plot hook forge)
- **Characters involved** (who drives this arc)
- **Genre** (for genre-specific arc conventions)
- **Growth trajectory** (`story-bible/arcs/growth-trajectory.md`) —
  required before Pass A's growth step. A missing ladder is a
  NO-TRAJECTORY flag: escalate to story-director (growth-trajectory
  mode) BEFORE the arc plans — not mid-run.
- **Design doctrine (added 2026-10-09):** load
  `reference-library/narrative/serial-craft.md` §5–§6 (arc structure:
  big-P/little-p loops, arcs-not-acts, 7-point spine, swap test,
  arc ingredients, finale economics — the templates below are
  *shapes*; the doctrine is what makes one good) and
  `reference-library/design/editorial-diagnosis.md` (the five-gate
  bar — an arc option that tops out at "adequate" is a rejected
  option, not a safe one) before generating the skeleton.
- **Event banks (added 2026-10-11 — always at skeleton-time):** an arc
  IS an event-selection — load the four INDEX lookups
  (`power-systems/conflict-taxonomy/` · `relationships/
  relationship-taxonomy/` · `story-craft/comedy/` · `org-craft/`)
  before the
  structure options generate. The spine's named types must come from
  the banks, not invented: yield-class fits the span (a book-scale arc =
  structural+arc supply; a pulse can't carry a spine), the domain
  file resolves per committed type (preconditions/board-needs become
  arc-canon asks), and every committed type's failure modes are the
  arc's design constraints. Edge-arcs need the bond ladder's rung
  check — a phase can only run the events its rung permits.
  `org-craft/` covers org-development arcs (sect-founding,
  kingdom-building, trade war, army-raising, city growth): the
  domain file's **scale ladder gates which events are possible at
  the org's current size**, and its lifecycle stage (founding /
  survival / growth / maturity / decline) sets which grammar the
  arc speaks.

## 2. Arc Structure Templates

Generate **3 arc structure options** based on the arc type — and per
the choice-advisory rule (author-locked 2026-10-16,
`_shared/choice-advisory.md`), every option-set presented to the
author carries an `ADVISORY:` block from a fresh-eyes subagent that
didn't generate the options; the locked arc docs record
`advisory: followed / declined (<why>)` per wave:

### Rising Action Arc
- Setup → Complication → Escalation → Crisis → Cliffhanger into next arc
- Tension curve: steady rise with small dips
- Typical length: 15-30 chapters (genre-generic default — estimate only, outcomes bind)

### Climax Arc
- Convergence → Confrontation → Revelation → Peak → Aftermath
- Tension curve: sharp rise to peak, then release
- Typical length: 5-15 chapters (genre-generic default — estimate only, outcomes bind)

### Resolution Arc
- Aftermath → Processing → New normal → Seeds for next arc
- Tension curve: declining with small bumps
- Typical length: 5-10 chapters (genre-generic default — estimate only, outcomes bind)

### Transition Arc
- Bridge → New situation → New characters/locations → Setup for next arc
- Tension curve: low with a rising tail
- Typical length: 5-15 chapters (genre-generic default — estimate only, outcomes bind)

### Custom Arc
- Define your own structure — the planner will help you break it into chapters

## 3. Breakdown Process — two passes (author-locked flow, fixed 2026-10-09)

This procedure runs in **two passes around phase-planner**:

- **Pass A** — Steps 1 → 1.5 → 1.6 → 1.7: the arc-scale design every
  phase inherits (skeleton, world-motion, subplots, growth projection).
- **STOP** — run **phase-planner**: it divides the locked skeleton
  into ~10-chapter phases and locks them.
- **Pass B** — Steps 2 → 3 → 4: the movement breakdown expands the
  LOCKED phases (never re-derives them), then checks + projection +
  output files.

### Step 1 (Pass A): Arc Skeleton

Generate the arc's skeleton — the major beats that must happen.
**Every skeleton declares its promise-loop (serial-craft §5):** the
arc's little-p promise, where it pays, which capital-P thread it
re-aims at the close, and the finale's cost (an ending where nothing
was given up reads unearned — name the cost at skeleton time).
**Scope guard (author-flagged 2026-10-06):** the skeleton is broad
MOVEMENTS (what moves + tension/reveal/texture per movement), NOT a
per-phase or per-month table — phases are phase-planner's job between
the passes, and a table that walks phases-by-row is a movement-
breakdown, not a skeleton.

```
Arc: [Name]
Type: [type]
Chapters: [est. span]

Beat 1 (Ch.X-Y): [What happens] — [Why it matters]
Beat 2 (Ch.X-Y): [What happens] — [Why it matters]
Beat 3 (Ch.X-Y): [What happens] — [Why it matters]
...
Climax (Ch.X): [The peak moment]
Resolution (Ch.X-Y): [How the arc closes]
```

### Step 1.5 (Pass A): Arc-Scale World-Motion (author-locked 2026-09-27 — MANDATORY)

The phase-level threads live in world-threads.md — the ARC carries the
LONG game: threads too big for any phase, advancing across all of them.
Design ≥2 arc-scale threads covering the big players:

- **Enemy powers at kingdom-scale** — what the antagonist state/faction
  (the throne, not its field team) is doing this arc: strategy, court
  moves, its other probes elsewhere — the war that isn't declared yet
- **The home side** — what the home city/base/tower does while the MC
  grows: its steward's management, its economy, its clocks
- **Relations & economy evolution** — how trade routes, treaty-posture,
  and prices shift across the arc — the world's weather-system
- **Power-system tide** — what the towers/professions landscape does
  (new awakenings, tower migrations, monster movements)

**The mandatory questionnaire (author-locked 2026-09-27 — every
question answered, none skippable):**

**How it runs (author-locked 2026-10-06 — one-by-one, no prefill):**
ONE entity at a time, ONE dimension at a time — never a batch, never
prefilled answers. For question 1, walk the neighbor list **one
neighbor per wave**; for each neighbor, ask each dimension separately:
(a) what it is (type/character — combat tower, trade hub, tribe…),
(b) relation to the MC's ground (ally/rival/neutral), (c) direction of
motion (warming/cooling/hostile), (d) what trade flows change and why.
Only when a neighbor's dimensions are answered does the next neighbor
come up. The author may create NEW neighbors mid-walk — they get
questionnaire lines here and real cards via their owning skills later
(carded = lookahead rows, never written directly). Questions 2–5 run
the same way — each sub-item its own wave. Canon facts are scope-notes,
never answers.

**Two hard rules while it runs (author-flagged 2026-10-06):**
- **Canon-gated options** — before offering options on any domain,
  read that domain's canon file first: tower-element/level questions
  require `powers/element-taxonomy.md` + `powers/tower-mechanics.md`;
  economy questions require `powers/aether-economy.md`; structure
  questions require `powers/structures/`. Never generate options from
  vocabulary you haven't checked — the taxonomy may already answer it
  ("race tower" = a lineage ELEMENT, not a lord's ethnicity).
- **Dictation is canon** — when the author dictates world-facts or
  mechanics mid-walk (a muster system, a title↔level band, a trade
  loop), write them to the owning bible file IMMEDIATELY with a
  changelog line (`world/overview.md`, `powers/*.md`, `locations/*.md`),
  THEN continue the wave. Planning chat is where canon gets authored.

1. **Relations/trade evolution with EVERY neighbor** — name them all,
   one line each: ally/rival/neutral, warming/cooling/hostile, what
   trade flows change this arc and why.
2. **Economy/army/resource strength — the moving numbers** — each
   major power's trajectory (strengthening/straining/depleting), the
   resource that matters most right now, and who's losing it.
3. **The parent kingdom's own moves** — the throne's agenda this arc
   (a kingdom is not its border-posts: succession, factions, debts,
   its OTHER wars/peaces that shape attention here).
4. **The tower-map, both directions** — which towers sit inside the
   kingdom's relations/trade/war web AND outside it; for each: rank,
   role, position, power-class. **If a war/crisis hits this arc, name
   THE specific tower it lands on** — war is fought on one tower's
   ground, not "the kingdom generally." Its rank/role/position/power
   get locked here.
5. **What changes irreversibly** — the arc must end with the map
   different from where it started: a relation broken, a route closed,
   a tower fallen or risen. Name the irreversible delta.

Each thread = long intent → phase-by-phase actions → consequences that
change the world (a border closed, a price regime broken, a faction
fallen) → where each move surfaces. **The arc-scale flesh bar is the
same four points as phase-level** — entities carded, mechanics defined,
consequences concrete, surfaces scheduled — at kingdom resolution.

### Step 1.6 (Pass A): Subplot Design (merged from subplot-forge 2026-10-07 — MANDATORY)

Every arc's B-threads are designed HERE, at arc resolution — the
chapter-planner only *touches* them per cadence. For each subplot the
arc carries or opens, wave the dimensions:

- **Type** — character (personal journey) / relationship (dyad arc) /
  world (political/economic shift) / mystery (the running question) /
  mirror (same theme, different context) / relief / setup-for-later /
  antagonist-side
- **Connection shape** — parallel / convergent / divergent / nested /
  thematic-only — and the intersection points (which movements they
  collide with the A-plot at)
- **Carrier** — who drives it (usually NOT the MC) + supporting cast +
  the MC's role (aware / unaware / peripheral / directly affected) +
  the antagonist's role (connected / opposed / unaware / exploiting)
- **Pacing shape** — weaving (every few chapters) / clustered / slow
  burn / intermittent / countdown (a deadline forces it)
- **Resolution** — resolved-in-arc / merged-into-A-plot / abandoned-
  for-a-later-arc / transformed / truncated — and which movement owns
  the resolution
- **Weave points** — the specific movements/chapters where it surfaces
  and what happens at each (feeds b-plots.md's cadences the chapter-
  planner checks against)

Record each as a row in b-plots.md (the tracker owns state; this step
owns design). A subplot with no weave points is a dead thread planned —
either give it surfaces or cut it.

### Step 1.7 (Pass A): MC Growth Projection (author-locked 2026-10-06 — MANDATORY)

Every MC (and each major POV) gets their arc-level direction planned —
run per character, one at a time:

- **Emotion lane** — the pressure-curve on their lie across the
  movements: where it holds, cracks, turns.
- **Character-direction lane** — the stage progression the arc demands
  (lie held → cracked → turned → new truth), with the movement where
  each turn lands.
- **Knowledge lane** — what they'll know/learn by arc end that they
  didn't at start (world, system, people).

The traverse **descends, never invents**: the arc's person-change is
the rung `arcs/growth-trajectory.md` pins for this arc, confirmed by
the director's compass — this step details *how the arc delivers* the
rung, it doesn't pick a destination. No ladder filed = escalate to
story-director (growth-trajectory mode) before the arc plans.

Saved as `character-growth.md` in the arc directory — phase-planner
inherits it as the growth targets phases must serve (its per-phase
knowledge/emotion/character-direction wave asks how each phase
*delivers* these projections).

### → PASS BOUNDARY — phase-planner runs here (mandatory)

Pass A is done — but before phases divide it, the skeleton convicts
itself, then runs the **span gate**.

**Skeleton self-audit (added 2026-11-09 — the span gate's Step-1
receipt, which no Pass-A step produced until now):** run the hunts
and write one row per hunt to
`story-bible/arcs/<arc>/arc-skeleton-audit.md` — an unrecorded check
is an unrun check. Hunts: promise-loop declared + priced (little-p,
pay point, re-aimed capital-P, finale cost) · every spine thread
load-bearing (re-derives at phase scale — a thread that can't fill
a phase is a decoration) · compass accounting (the arc-compass's
spine/escalation/cast rows visibly answered or deferred-with-reason
— the hard-constraint diff at arc scale) · ≥2 world-motion threads
fleshed to the four-point bar · every major POV's growth row named
(knowledge / emotion / character-direction) · grafts named + priced ·
**the mechanical rows (a grep convicts before the subagent does):**
every named entity resolves through `index/` or carries a
lookahead/forge row · every cited tracker row exists · no bare `#NN`
refs (cite `ch-NNN` / `phase-NN` / `ledger-#NN`).

Then the **span gate** (`_shared/span-gate.md`, added 2026-10-16 —
hostile fresh-eyes review of the arc outline: spine threads
load-bearing, promise-loop declared and priced, grafts named,
contract accounting, sibling fit against the trajectory's rungs).
Findings disposition FIXED/KEEP/FP; the outline carries `SPAN-GATE:
clean after N round(s)`. An ungated skeleton fed to phase-planner
multiplies its faults by every phase that inherits it.

Then run **phase-planner**: it divides the locked skeleton
(+ world-motion, subplots, growth projection — the Pass A artifacts
phases inherit) into ~10-chapter phases and locks them. Pass B does
not start until phases exist — a movement breakdown written without
phases is re-derivation, not expansion, and it lands outside the
phase reviews the director filed.

### Step 2 (Pass B): Movement-Range Breakdown — expands the locked phases

For each locked phase, expand it into its internal chapter-range
movements — what must be true entering/leaving each range and which
phase obligations each range delivers. Chapter-planner expands each
range into locked chapter plans later. A range is ~2–4 chapters
inside a phase, not a chapter row — a per-chapter table here is dual
chapter-planning (rescoped away 2026-09-27).

```markdown
## Movement: [name] (Phase NN, Ch.X–Y)

### Plot movement
- Beats: [the range's story motion, 2-4 lines]
- Purpose: [what this range accomplishes inside the phase]
- Characters: [who drives it]
- Ground: [where it happens]

### Emotional curve
- Enters feeling: [carried from prior movement]
- Turn: [the pivotal shift inside the range]
- Exits feeling: [carries to the next movement]

### Information
- Reveals: [what the reader learns this range]
- Opens: [new questions]
- Withheld: [what's held — target reveal point]

### Tension & pacing
- Level band: [low / mid / high — obeying the phase's close-peak]
- Register: [the range's dominant feel]

### Hand-off
- Requires entering: [what must be established before]
- Leaves set up: [what it plants]
- Phase obligations delivered: [which phase-NN rows it serves]
```

### Step 3 (Pass B): Arc-Level Checks

After generating the movement breakdown + output files, verify —
**each check's result lands in `story-bible/arcs/<arc>/arc-checks.md`**
(one row per check, added 2026-11-09 — the Pass-B receipt; an
unrecorded check is an unrun check):

- [ ] **The mechanical rows (added 2026-11-09 — deterministic; a grep
  convicts these before any prose hunt or hostile pass):** every §4
  output file lands (arc-outline · chapter-plan · emotional-arc ·
  reveal-schedule · tension-map · foreshadowing · reader-projection ·
  character-growth · world-motion) · movement `Ch.X–Y` ranges are contiguous and
  non-overlapping inside each locked phase's span · every "Phase
  obligations delivered" cite resolves to a real `phase-NN` row ·
  every named-but-uncarded entity carries a lookahead row · no bare
  `#NN` refs.
- [ ] **Tension curve (intensity doctrine):** per-chapter spikes are the
  default (calm is rare and justified); peaks obey phase-close rules —
  each phase's last chapter is its most intense; consecutive closers
  don't share a register. No long flat run at ANY level.
- [ ] **Emotional variety:** Do consecutive chapters have different emotional profiles? (not all the same emotion)
- [ ] **Reveal pacing:** Is information revealed at the right rate? Not too fast (info-dump arc), not too slow (frustrating arc).
- [ ] **Foreshadowing coverage:** Are all planted setups in this arc tracked? Do they have planned payoffs?
- [ ] **Character coverage:** Do all key characters get meaningful moments? No major character disappears for too long.
- [ ] **Chapter variety:** Do chapters vary in type? (not all action, not all dialogue, not all introspection)
- [ ] **MC growth projected (author-locked 2026-10-06):** every MC/major
  POV has a `character-growth.md` row — emotion, character-direction,
  and knowledge lanes all named. A protagonist with no growth
  projection = FAIL.
- [ ] **Arc completeness:** Does the arc have a clear beginning, middle, and end? Does it resolve while setting up the next arc?
- [ ] **Arc-scale world-motion present + fleshed (author-locked 2026-09-27):**
  ≥2 long threads in the arc doc + world-threads.md arc section —
  kingdom-scale moves with carded entities, defined mechanics, concrete
  consequences, scheduled surfaces. An arc whose world only exists
  around the MC = FAIL.
- [ ] **Phase/thread handoff:** every arc-scale thread names which
  phase(s) it moves through — phases inherit rows, they don't invent
  the long game.
- [ ] **Swap test (serial-craft §5 — added 2026-10-09):** pick two
  mid-arc chapter-ranges — if they could trade places unchanged, the
  arc isn't escalating (real escalation isn't portable). Flag, never
  wave through.
- [ ] **Arc ingredients:** one measurable progression step earned
  on-page · one new/escalated antagonistic force · one personal
  stake resolved *inside* the arc · one capital-P stake advanced.
- [ ] **Ambition (editorial-diagnosis G5):** would this arc, perfectly
  executed, produce chapters a discerning reader remembers? If the
  ceiling is "fine," the skeleton gets re-scoped — bigger stakes,
  deeper opposition, a second colliding desire — not polished.

### Step 4 (Pass B): Reader Experience Projection

Generate a projected reader experience for the arc:

```
Arc: [Name]
Projected emotional journey:
  Ch.1-5: [emotion] — [why]
  Ch.6-10: [emotion] — [why]
  Ch.11-15: [emotion] — [why]
  ...
  Peak (Ch.X): [emotion] — [the moment readers will remember]
  End (Ch.Y): [emotion] — [what carries into next arc]

Projected tension curve:
  [ASCII or description of the curve]

Reader engagement risks:
  - [Risk 1: e.g., "Ch.8-10 are all setup — may feel slow"]
  - [Risk 2: e.g., "The twist in Ch.12 needs more setup — currently planted in only 1 chapter"]

Reader engagement strengths:
  - [Strength 1: e.g., "Strong emotional turn in Ch.7"]
  - [Strength 2: e.g., "Good cliffhanger chain from Ch.10-12"]
```

## 4. Output

Save to `story-bible/arcs/[arc-name]/`:

```
story-bible/arcs/[arc-name]/
  arc-outline.md       — the arc skeleton and structure
  chapter-plan.md      — chapter-by-chapter breakdown
  emotional-arc.md     — the ARC's emotional curve (story-level felt-
                         register per movement; MC's load is a column
                         inside it — NOT a character arc)
  reveal-schedule.md   — what's revealed when
  tension-map.md       — tension levels per chapter
  foreshadowing.md     — setups and payoffs for this arc
  reader-projection.md — projected reader experience
  character-growth.md  — per-MC/POV arc-level growth: emotion,
                         character-direction, knowledge lanes
                         (feeds phase-planner's growth wave)
  world-motion.md     — the arc-scale long threads (feeds world-threads.md)
```

**Save-time sync (author-flagged 2026-10-06):** the questionnaire
produces geography — update `story-bible/maps/` (world.md rows,
direction tables, travel times) in the same pass; flag hand-authored
visual maps (e.g., `maps/*.html`) for a map-forge redraw. Also land:
`world-threads.md` arc-scale section, `lookahead.md` arc ledger
(every named-but-uncarded entity/mechanic = a row),
`arcs/trajectory.md` changelog.

### Step 5: Arc Closure Gate (merged 2026-09-30 — owns arc-completion's job)

Run this when the arc's last chapter ships — before the next arc plans.
Verify against `foreshadowing.md`, `reveal-plan.md`, `emotional-map.md`,
`characters/`, `chapter-summaries/`, `timeline.md`:

- **Thread resolution:** every setup planted this arc is resolved /
  carried-forward / escalated — anything left open without intention is
  **orphaned** (a problem — fix or log a callback row)
- **Emotional arc:** a clear peak, a resolution after it, a hook into the
  next arc — no peak = flat; no resolution = unsatisfying; no hook =
  dead end
- **Character arcs:** every major character got a meaningful moment; each
  mini-arc resolved; no behavior contradicting traits without explanation
- **World consistency:** changes fit established facts; timeline coherent;
  power-system rules never broken silently
- **Reader satisfaction:** the arc delivered its promise, had a memorable
  climax, resolved completely, and set up what comes next
- **Finale economics (serial-craft §5–6 — added 2026-10-09):** the
  close resolved the little-p promise AND paid ≥1 seeded setup AND
  re-aimed a capital-P thread · the finale named its cost (nothing
  given up = unearned) · ketsu discipline — settled fast, no
  lingering (denouement ≤~15% of climax) · a finale that mirrors or
  inverts the arc's opening hook scores bonus; one that merely stops
  is flagged

Write the completion report to `story-bible/arcs/[arc-name]/closure-report.md`
(thread table with statuses, emotional-arc verdict, character table, issues
to fix, carried-forward list). **Critical issues block the next arc's
planning.** *Critical* = an issue that would corrupt the next arc if
carried: a canon contradiction, a dropped promise the reader was made
to expect, an unlogged open thread, a character-state that can't be
where the next arc needs it. Everything else is non-critical (a thin
stretch, a saggy texture) — logged, not blocking. Carried threads MUST
be logged in the foreshadowing ledger — unlogged open threads are
orphaned by definition.

## 5. Chaining

The planning ladder: **arc concept → arc-planner Pass A (skeleton +
arc-scale design) → phase-planner (locked phases) → arc-planner Pass B
(movement breakdown + checks) → chapter-planner (locked chapter plan)
→ chapter-writer (draft)**.
If phases already exist for this arc, resume at Pass B — expand them
into movements, don't re-derive the structure.

After arc planning, suggest:
- (a) "Break this arc into phases?" → phase-planner (the Pass A→B handoff)
- (b) "Plan the next chapter?" → chapter-planner
- (c) "Create a character for this arc?" → character-planner
- (d) "Write the first chapter?" → chapter-writer
- (e) At the arc's last chapter: "Run the arc closure gate?" → Step 5
  (absorbed arc-completion 2026-09-30)
- (f) **After the closure gate: the story-director's arc compass runs
  automatically** (`.devin/skills/story-director/SKILL.md` §arc-compass)
  — it prescribes the next arc's job/spine/escalation/cast inventory
  and files it into `story-bible/director-brief.md`. **Arc-planner
  loads the compass as its opening position** when planning the next
  arc — it plans inside the author's picked direction, or escalates
  a conflict back to the author.

## 6. Rules

- Always generate 3 arc structure options — let the author pick; every
  option names the mediocre default it avoids (Excellence Bar — a pick
  must be legible as better-than-generic, not merely different)
- Always include a tension curve — it's the arc's backbone
- Always flag chapters that might feel slow or rushed — the author must know before writing
- Always check that every planted setup has a planned payoff — no orphaned foreshadowing
- Always project the reader experience — the arc must be designed for how it feels to read, not just what happens
- If the arc is too long for its content, suggest splitting it into two arcs
- If the arc is too short for its content, suggest expanding it or merging with the next arc
