---
name: chapter-writer
description: >-
  Write a full chapter draft from a locked plan or outline — the forge's most
  important step. Loads canon state first (Step 0), locks assets, mechanics,
  and constants (Step 0.5), declares each scene's engine — want, friction,
  turn, cost, question, beat-manifest (Step 0.9) — drafts one engine at a
  time at full effective density — an attention hierarchy, not a flat
  mandate (Step 0.75), then self-revises through six receipted
  re-reads (Step 4.5 — rereads.md is the evidence) before the
  reader-experience checks and the chapter-gate handoff. Use for "write chapter",
  "draft ch.N", "write the chapter", "chapter writer".
---

> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready.
> **Load every run:** `narrative/scene-and-tension.md` (the planner's
> physics — what beats exist) + `narrative/composition-engine.md` (the
> writer's grammar — how beats become paragraphs that pull) +
> `narrative/pov-and-distance.md` (the distance dial) +
> `prose-craft/line-energy.md` (the line-level rules) +
> `narrative/serial-craft.md` (the retention contract — Debt Doctrine
> openings, click-engine endings, tempo curve, setup/payoff economics).
> **Load when the domain fires:** `narrative/scene-craft.md` (scene
> mechanics + description economy — Re-read 2's enrich rules),
> `narrative/people-craft.md` (dialogue engine §5 / emotion channels
> §6 / relationship bids §7 — the people rules in Step 0.75),
> `prose-craft/line-craft.md` (the ordered line sweep — Re-read 3's
> pass list),
> `story-craft/pace-craft.md` §P-5 (the render grammar — `[P+]`/`[P]`/
> `[T]` rendering instructions + grain levers; every run a PACE
> declaration is made, which is every run).
> **Load when a re-read flags a composition fault:** `prose-craft/draft-exemplars.md`
> — the before/after bank (the "stupid" version vs the engine version, per CE-#).
> Relevant here too: `sensory/, emotions/, food/, language/, economy/currencies-prices`.

# Chapter Writer (Full Chapter Writing)

> **The image test (author-locked 2026-10-13 — hard bar, no silent
> waivers):** every entity description — plant, creature, item,
> working, place, person — must be granular enough that EVERY
> reader pictures the same image: a signature visual + exact spec
> (size/measure, color-shade, structure, behavior, distance-view)
> + quality-tells. Below-bar = FAIL at any gate. Waiving requires
> a clear author reconfirmation (explicit yes/no asked in chat),
> never implicit. Canon: `.devin/skills/_shared/image-test.md`.

This is the culmination of all forges — **the most important step in the system.**
It takes an outline and produces a full chapter draft optimized for reader
experience. It was extracted from the forge entry-point file; the forge routes
here for every "write chapter" request.

## Inputs (collect before writing — ask for what's missing)

**Ask-first rule (author-locked 2026-10-04):** when any detail the draft will
need is unpinned — a name, a mechanism, a cost, a witness, a prop, a layout, a
line of canon — STOP and ask the author, even mid-draft or mid-revision.
Asking is a mandatory step, not an interruption; a guessed detail is a future
contradiction. Never invent what a question would pin.

- **Chapter number**
- **POV character** (load their voice profile and emotional matrix from the bible)
- **Location** (load the location card for sensory details)
- **Plot beats** (what happens — from `work/chapters/ch-NNN/plan.md` if a locked chapter
  plan exists (chapter-planner), else from the arc/phase outline)
- **Emotional arc** (from the locked plan's `## Emotional Arc` section — opening, beats, turn, closing)
- **Information reveal plan** (what the reader learns, what's withheld)
- **Target word count** (the novel's `work/tools/checks.conf` —
  template-resolved: `templates/<name>/checks.conf` + `checks.local.conf`
  overlay when meta.md carries `**Template:**` —
  `WORD_FLOOR`/`WORD_HARD_FLOOR` + style.md length rule + the plan's
  `Target length` are the sources — there is no engine default; if
  none are set, ask the author before drafting)
- **Style reference** (load style.md — tense, person, sentence patterns, dialogue
  style — **and the numbered rules**: the bible's numbered style rules are hard
  gates, checked in the compliance report at delivery)
- **Previous chapter's closing emotion** (for continuity)
- **Cliffhanger type + hook** (from the plan's `## Ending` — locked at
  plan time; planless drafting picks it in Step 4)
- **Chapter title** (generate 3 options — descriptive, evocative)
- **Recap line** (for serialized novels — a subtle reminder of where we left off, woven into the opening)
- **POV transition** (if switching POV from last chapter — how to signal it: name in first sentence, scene break, distinctive voice)
- **Time marker** (how much time has passed since the last chapter — establish early, clearly)
- **Chapter type** (default: standard. Also: **interlude** — a side POV, in-world document,
  letter, report, or "meanwhile" chapter. Interludes still need a hook and a turn, but they
  serve the main plot from an angle: showing what the antagonist is doing, dramatizing
  consequences the MC hasn't seen, or delivering world-building through a document.
  Don't overuse — one interlude per ~10 chapters max, and never two in a row.)

## Step 0: Pre-Chapter Load (mandatory — before any prose is written)

**Canonical list:** `.devin/skills/_shared/load-index.md` §`chapter-writer`
— the index row is the binding list; this template renders it. When the
bible adds a mandatory file, the INDEX updates, never this skill — a list
here that disagrees with the index is a drift bug to file, not a fork to
copy. Cards resolve through the bible's `story-bible/index/` registry.

**The load must be DECLARED before drafting** (author-locked 2026-09-25):
state the files actually opened for this chapter — a literal read-list,
not "canon consulted." The chapter does not start until the pre-load
list is on the page. Format:

```
PRE-LOAD: state-board, pending-ledger, lookahead, pipeline,
          reveal-plan, relationships/<chars>, last summary,
          progression-log, established-facts, mechanics-ledger
          (novels with a mechanics layer — per the bible's mechanics-
          knowledge rule), habits-and-tells,
          direction-ledger, director-brief (mandatory — its verdict +
          material-audit + growth prescription bind the draft; if no
          brief exists for this chapter, run story-director first,
          then load it), character-arcs + character-growth + phase
          growth row +
          growth-ledger, powers/<system>.md + powers/abilities/<each
          ability the chapter touches>.md + powers/structures/<each
          powered structure touched>.md + powers/<lane|society|craft|
          detail files the chapter surfaces>.md (novels with a system
          layer — the system's cost-model/counterplay/asymmetry rules
          bind every power beat; the detail files load when the chapter
          surfaces a leveled NPC's behavior, prices/status/rumour
          texture, casting, or class texture — in a stratified world
          that is most social scenes),
          story-bible/index/INDEX.md + the category indexes for every
          card the chapter touches (the card registry — resolve "every
          X card" through it), INDEX shelves used: <list>
REGISTER LOAD: <the corpus chapters + _register-card.md named in
               style.md's reference-copy line (the template-resolved
               style.md under a `**Template:**` novel) — MANDATORY where a
               reference text exists; the draft is written FROM these
               files, not corrected toward their description later.
               No corpus row = no drafting>
DIRECTION: <char> — <want> advances via <this chapter's engine>
PAYS: <the contract.md rows this chapter delivers — inherited from
       the plan; which tag(s)/promise it pays on-page. Declared
       render so the gate measures delivery-vs-declared>
PACE: <target dial 1–10 vs the contract's band — inherited from
       the plan; the counted budget (P ~X/1k, ≥1 [P+], T-share,
       pressure, hook-type) AND the render spec per beat-class —
       `[P+]` full scene at felt size · `[P]` tight grain · `[T]`
       languid license + live pull · summary/transition compressed
       (pace-craft.md §P-5). Declared render so the scorer
       measures delivered-vs-declared pace>
GROWTH: <lane(s) evidenced this chapter — knowledge/emotion/
        character-direction — or "none (marked hold)">
        CADENCE RULE (author-locked 2026-10-06): max 2 consecutive
        holds — every 3rd chapter MUST evidence a lane (the MC
        struggles and evolves a little, never stalls silent)
REPEAT-OFFENDERS: <the last chapter's top finding-classes from its
        audit/TALLY.md + score.md weakest-3, each with the counter
        this draft applies — e.g. "semantic antithesis (×5 last
        chapter): zero — narration renders what the thing IS;
        name-registry leak (×3): every spoken/narrated term checked
        against narration-names.md at draft-time, not at gate">
        — a flagged class that recurs UNADDRESSED is a pipeline-level
        failure, not a chapter fault; "none (first chapter / TALLY
        clean)" is a legal row only when true
SHAPE: opens=<opening>, macro=<form>, closes=<closing>
       — checked against chapter-shapes.md (macro <3x run, closing <2x run)
PLAN: locked plan at work/chapters/ch-NNN/plan.md — or
      "none (author-waived <date>, W-NN)" recorded here and in
      loads-used — the waiver cites its waivers.md row (Waiver
      Discipline, AGENTS.md; the cost gets stated before it's
      accepted: a planless draft has no pinned constants, no engine
      manifest, no plan-gate).
      Planless drafting is the author's explicit waiver; it still runs
      Steps 0–5 in full and the director brief is NOT waivable.
PACK: the renderer's render-pack at work/chapters/ch-NNN/render-pack.md
      — the surface spec the draft renders (scene paint, render-lines,
      blocking, channels, displays, states); "none (author-waived
      <date>, W-NN)" when the render part was skipped — cited to
      waivers.md like any waiver — then Step 0.5's
      flesh-check stands at full weight.
```

The `used-at` column records **load depth**, per the load-index tiers
(added 2026-10-11): `full` for FULL files, `skim — <rows used or
"no match">` for SKIM files, `resolve — <trigger>` (or
`not fired — <why>`) for RESOLVE rows. A bare `used-at` with no
depth named is a ceremonial row — the depth is the contract, not
just the presence.

Load the current state of everything the chapter will touch. The chapter must be
consistent with established state — this load is what makes that possible:

- **render-pack.md** (the renderer's surface spec — mandatory when it
  exists, i.e. the render part ran): the draft renders its declared
  PAINT / ENTITIES / BLOCKING / CHANNELS / DISPLAYS / STATES rows — it
  composes the surfaces, it never re-invents them. A pack row cut
  consciously is dispositioned in notes.md; a surface invented over the
  pack is drift. Pack-vs-plan conflicts escalate, never silently resolve.
- **state-board.md** — for every character appearing: where they are, their condition
  (active injuries and limitations), what they're carrying, what they know and don't know.
  A character can't use an item they don't have, ignore an injury that's still healing,
  or act on knowledge they never learned. Also load: **Residue** (the last chapter's
  emotional carryover — the next chapter's opening weather; it must be acknowledged
  on-page), **Off-screen** paragraphs for returning NPCs (they moved while
  away — the scene must carry it), and **Resources** (purse/kit/org assets
  — spend only what's logged).
- **callbacks.md** (if it exists) — echo-able moments/lines/objects; 0–2 per chapter,
  best inverted (same line, changed context); mark paid echoes in sync.
- **ledger.md** (if it exists) — the purse + world prices: can't spend what
  isn't logged; meaningful purchases are beats, not lines.
- **b-plots.md** (if it exists) — the secondary storylines: which are due a
  touch (per cadence), and the two surfacing instruments — **ripples** (the
  plot's motion reaching the POV as evidence — usable anywhere) and
  **cutaways** (a `***`-fenced scene in the novel's narration register —
  person/tense per checker-config, ≥half-chapter, placed in the
  POV's low-load stretches — transit/waiting/routine, never mid-tension;
  it opens on the other character's ground with their agenda running;
  max 1–2 per chapter; must feed the main plot or reader understanding).
- **relationship-map.md** — current feelings between every pair of characters in the
  chapter. Their interactions must match their established feelings (or the change must
  be shown). **Numeric edges:** each direction carries a value (−100…+100) and an
  emotion palette — scenes draw only from that edge's emotions, rendered at that
  edge's intensity (the Emotion × Intensity matrix lives in
  emotional-map.md; style.md's relationship-render rules bind). Every
  interaction moves a number — deltas are logged in sync.
  **Per-character files:** for each named character in the chapter also load
  `relationships/<name>.md` — their voice fingerprint, personal agenda,
  per-person agendas, unsaid topics, touch register, interiority, and
  soft-side pairings; dialogue and behavior must honor them.
  Soft-side scenes run unhurried — full interior access, more dialogue and
  interiority; that's where the reader learns how the character thinks.
  **Rendering floor:** a soft beat must land at paragraph scale — ≥1 full
  paragraph of expression/interiority or a real dialogue exchange; a passing
  gesture is texture, not the beat.
- **emotional-map.md** — cast emotional registers (shown face / real weather /
  signature tell), expression banks, and body channels: the concrete vocabulary
  emotions render through. Characters must leak through their own signature —
  same emotion, same intensity, different hands.
- **progression-log.md** — the POV character's current abilities, limits, and resources.
  They can't use an ability they haven't unlocked or spend resources they don't have.
- **Knowledge matrix** (in state-board.md) — what each character knows. The POV character
  can only think/act on what's in their Knows list.
- **reveal-plan.md** — what this chapter is allowed to reveal, what must stay hidden,
  and what's due for payoff.
- **chapter-pipeline.md** — what this chapter owes: planned beats, open threads due for
  attention, standing rules. The chapter must deliver its owed beats or consciously
  defer them (and say why).
- **pending-ledger.md** — the per-chapter owed-items ledger: open threads awaiting
  payoff (F-ids), chapter-specific pendings, decisions the author flagged. Read it
  before drafting to know what this chapter's *allowed* to carry; mark items paid/
  opened in the post-chapter sync.
- **lookahead.md** — the far-horizon radar: what's approaching (phase needs, reveals,
  builds), what must be seeded *now*, open decisions with deadlines. Read alongside
  the pipeline — it shapes what this chapter plants, not just what it delivers.
- **growth-ledger.md (author-locked 2026-10-06)** — the running micro-growth
  record: read it to know what the MC already grew (growth is resumable, never
  re-earned or unearned silently); the chapter's GROWTH declaration serves this
  phase's row; post-sync appends the chapter's growth rows.
- **calendar.md + timeline.md (mandatory, author-locked 2026-09-29)** — the
  in-world clock. The chapter's date sits inside the log's chronology; every
  scene agrees with it; on-page ages derive from card `Born:` + current date.
  Every pipeline role (planner/writer/editor/refiner/checker) keeps both
  files current — a chapter without a dated calendar row fails the hard gate.
- **reference-library INDEX check (mandatory, per-chapter):** grep
  `reference-library/INDEX.md` for the chapter's domains (market/economy,
  tradecraft, sensory banks, weapons/kits, flora) BEFORE drafting. Lift stocked
  detail — lightly renamed — instead of inventing texture from air. Log the
  shelves used in the chapter plan.
- **Event-bank render loads (conditional, added 2026-10-11):** when the
  locked plan or the brief names a typed supply, its bank entry is the
  render spec — the beat-shape is the spine to execute, the failure
  modes are constraints the draft must not commit. Conflict-type →
  `power-systems/conflict-taxonomy/` + domain file. Edge-event (reveal/
  test/separation/betrayal/repair/romance beat) → `relationships/
  relationship-taxonomy/` + domain file — incl. its named rules (one
  said-thing per fight, the reveal's gap-beat, sacrifice residue).
  Comedic type or humor register → `story-craft/comedy/` — the scene-
  type entry PLUS `joke-mechanics.md` for the units and the character's
  humor lane (a joke from the wrong lane = an out-of-character fault);
  the stakes-preservation law binds every comic beat inside a tension
  scene (quip tax, dignity budget, tonal handoff). Org type or
  org-event (founding, audit, succession beat, trade-war move, muster,
  infiltration reveal) → `org-craft/` + the domain file (added
  2026-10-11) — the scale ladder and organ systems are render
  constraints (a 6-person band has no bureaucracy to leak through;
  a great sect's master is an arbiter not a teacher), the
  subversion verbs localize per domain, and the failure modes
  (insta-loyal court, frictionless scaling, walls that never
  matter) are draft-faults the gate hunts.
- **Register corpus load (mandatory where style.md cites a reference
  text — author-locked 2026-10-08, after the ch-001 register miss):**
  open the corpus chapters AND `_register-card.md` named in style.md's
  reference-copy line BEFORE any prose is written — not at revision
  time. Register is a generation-time input: the draft's sentences are
  produced beside the source's sentences, and a corpus first met at
  audit time finds nothing but its own drift (the same hand that wrote
  the lyric line will judge it fine). The corpus rows land in
  loads-used like every other load — a register claim without a corpus
  row is an unverified claim.
- **Recurring-entity card gate (author-locked 2026-09-26 — HARD STOP):**
  before drafting, list every named/recurring entity the chapter touches.
  If ANY lacks a card or sits below needed depth: STOP. Do not draft.
  Flag it, build the card through the owning skill FIRST, then draft.
  Depth rule: build ONE TIER deeper than the chapter's need (low need →
  med card, med → full). Never write an entity card by hand — the
  owning skill's waves own it.
- **Backstory sourcing (mandatory, author-locked 2026-09-26):** any
  backstory surfacing on-page — flashback, memory-beat, reveal,
  told-past — pulls its TYPE from
  `reference-library/characters/backstories-and-interiority.md` (200 emotion-oriented
  types), re-skinned to the character. Cards' backstories get
  chapter-sourced too — never invented flat. Internal-thought lines
  from cards may echo in marked interiority (the mark pinned in
  checker-config.md) when the wound speaks.
- **Emotion sourcing (mandatory, author-locked 2026-09-26):** every emotional
  beat pulls from `emotions/emotion-types/*` (800 renders) — 2–3 channels max
  per beat, varied across chapters. For the primary POV, apply the register
  style.md + checker-config.md pin (e.g. a teen register: hot/immediate
  emotions, naive judgments allowed, impulse beats the discipline corrects
  after, un-named feelings as pressure/location/direction). Emotional
  uniformity across chapters = a flag.
- **themes.md** — the thematic threads + their prose cues (if present): each
  chapter must echo ≥1 thread through image/choice (never stated), and
  dark-mirror beats are rendered uncomfortable, not explained.
- **maps/** — if the chapter involves travel or a new location: the relevant map cells,
  exits, and travel times.
- **org-board.md** (if organizations are involved) — current org state, membership,
  resources, active operations.
- **world/tech-tree.md** (if it exists — tech-forge output; and if the
  chapter touches technology, craft methods, or
  infrastructure the tree tracks) — what exists, at what tier, built by whom.
- **characters/habits-and-tells.md** (if it exists) — the POV character's recurring
  habits and tells, with their reasons. Habits must appear consistently.
- **established-facts.md** (if it exists) — the non-character history claims
  ledger: world-facts, lore, prior-event claims. If the draft plans to assert
  any prior history ("a dozen times," "always," "used to"), it must trace to
  a row here or in the character's habits section BEFORE drafting —
  unplanted history can't be claimed.
- **Voice + Personality Specs (mandatory, author-locked 2026-09-30):** for
  every character with speaking lines or a `***` block in the chapter —
  load `relationships/<name>.md ## Voice Spec` (speech band, never-words,
  moves, canonical lines) and `characters/<name>.md ## Personality Spec`
  (engine, chains) where they exist. A character speaking with no spec
  loads their card + fingerprint line and the gap is flagged in the
  load-declaration — the flesh check (Step 0.5) then decides if the role
  demands the forge before drafting.

If any required state file doesn't exist yet (early chapters), note it and proceed —
the post-chapter sync will create it. If a file exists but is stale (doesn't match the
last chapter's events), flag it and update before writing.

## Step 0.5: Asset & Mechanic Lock (mandatory — before any prose)

Most continuity bugs come from undefined props and invented mechanics. Before
writing a single line:

- **Prop lock**: list every object the chapter will touch — name it once, fix
  its state at scene start AND scene end (who holds it, where it ends). A knife
  can't be left at the guild AND sit in the MC's belt at home.
- **Term lock**: list every named thing (boards, lanes, ranks, rooms) — one
  name, one description, used identically every time it appears.
- **Mechanic lock**: every power-system element shown on-page must already
  exist in the system's bible cards (`powers/` or the novel's equivalent —
  `mechanics-ledger.md` rows count) + `progression-log.md` with a defined
  effect. Never invent mechanics during drafting — if the chapter needs a
  new mechanic, define it in the bible FIRST, then write it.
- **Skill lock**: skills/panels shown must match progression-log.md levels and
  effects — decide level/effect before the panel renders it. **Fidelity:** a
  skill's on-page output must match its current stage's depth (no over/under-
  shoot) — see the stage ladders in the bible's abilities index; descriptions
  show on book-first display only, on their own panel line.
- **Constant lock (added 2026-10-08 — the math-lock, §11 of
  `narrative/composition-engine.md`):** every number the chapter will
  assert — distances/ranges, costs and pool math, counts, times/clocks,
  ages — gets derived ONCE from the cards into the CONSTANTS block
  (Step 0.9). Numbers on-page cite the block; they are never improvised
  mid-scene. A number that isn't derivable from a card is a flesh-check
  flag, not a guess — inventing it is how "ten paces" becomes "twenty"
  three pages later.
- **Number-landing rule (promoted 2026-10-09 — verified ×2 in
  director-notes, scorer-cited):** a number that matters doesn't just
  appear — it lands spoken, derived, or priced. The model is the
  five-day derivation (ch-002: "Four thousand eight hundred… call it
  five days" — arithmetic aloud, in-view, re-priced as a clock). Big
  figures get a breath of derivation or a spoken mutter; spends render
  as visible deltas (the reader watches 214 become less); income ticks
  live. A listed figure is data — a derived figure is candy.
- **Entity-flesh check (mandatory, expanded 2026-09-27):** list every
  city, district, location/place (room, post, site), organization,
  family/alliance, ability, structure, creature, flora species, named
  character, **significant prop/item (incl. documents, letters, keys,
  weapons the scene leans on), payment/currency mechanism, and
  backstory-beat the prose will assert** the chapter will touch — then
  assign each a **needed detail level** (the
  knowledge depth the prose must render):
  - **Low needed** — street-level rendering: looks, public behavior, daily
    texture. The POV interacts without knowing internals.
  - **Medium needed** — close-knowledge rendering: capabilities, behavior
    patterns, observed stats; the POV knows it well or the scene leans on it.
  - **Full needed** — internals on-page: exact numbers, recipes, secrets,
    mechanics rendered precisely (a skill's cost readout, an org's ledger,
    a creature's weakness exploited).
  Every entity's card records its own `Detail level` — compare. If a card's
  level sits below what the chapter needs (or no card exists for something
  medium+), **stop and flag it to the author**: name what's missing, the
  level gap, and which skill upgrades it — then invoke that skill first
  (upgrade = run the remaining waves, not a rebuild). A chapter may also
  *deliberately* render less than the card knows — card level is a ceiling
  of available truth, not a floor of what must be shown.

  **Speaker/psyche coverage (author-locked 2026-09-30):** the flesh check
  extends to spec-files — a character is under-fleshed for their on-page
  role when:
  - they carry **recurring dialogue** (this chapter is their 2nd+ speaking
    appearance, or they carry a load-bearing exchange) and have no
    `## Voice Spec` in relationships/<name>.md → **voice-forge owed**
  - they own a `***` glimpse/cutaway/interlude and have no
    `## Personality Spec` in characters/<name>.md → **personality-forge
    owed** (the interiority wave is what makes the block a different head)
  - a **new recurring speaker** debuts → planner flags the forge-debt in
    the plan; writer resolves before the character's second scene
  Same hard-block discipline: the spec gets forged first, or the author
  explicitly defers it in the plan.

  **HARD BLOCK (author-locked 2026-09-27): NO PROSE IS WRITTEN while any
  entity sits below needed depth.** Flagging isn't permission — every flag
  must resolve to *carded at ≥ needed depth* or *explicitly deferred by the
  author in the plan* before a line is drafted. In delegated mode the
  writer runs the owning skill itself; the block lifts only when the card
  exists. The resolution lands in notes.md as
  `entity-flesh: PASS (N carded: <names>) | deferred: <name> (author)`.

  **When `render-pack.md` exists (added 2026-10-14 — the render part
  ran):** the flesh-check reads the pack's Touch-Manifest + Forge-Flags
  instead of re-deriving the entity list — every manifest row must be
  `carded/rendered/invention-logged` at ≥ needed depth or carry a
  deferred-with-reason; a `NEW` row that shipped no card and no deferral
  is the same hard block. The pack's canon-sweep and write-back log are
  allegations to spot-verify, not evidence (hostile posture).

## Step 0.75: Prose Craft Rules (apply through the whole draft)

**Config sovereignty (added 2026-10-11 — read first):** every craft
rule in this step and in the Pass checklists below is a DEFAULT. The
novel's `style.md` + `checker-config.md` own the register — banned
constructions, required constructions, caps, marks, tags, cadence,
named-vs-shown policy, vocabulary ceiling, ending rule — and may
waive a rule or INVERT it (a register requiring told interiors,
ornate delivery tags, echo-texture, or a floored connector family
turns the matching default off or flips it). The doctrine files cited
(`line-craft.md`, `people-craft.md`, `composition-engine.md`) are
craft theory, not law — their rows apply only as scoped by the
novel's config. Where anything below conflicts with the novel's
pinned register, the config wins. Structural mechanics (engine cards,
causal chain, load discipline, canon fidelity) are not style and are
not waivable.

- **Descriptive density — the attention hierarchy (amended 2026-09-30;
  reconciled 2026-10-08):** render the world, bodies, weather, light,
  objects, and action in concrete physical detail — but density is an
  **attention hierarchy**, not a flat mandate. Choose what the chapter
  lavishes (the turn, the spike, the thing the POV can't look away from —
  those paragraphs may carry one more specific) and what it sketches
  (transit, routine, background). A chapter rendered at maximum detail
  everywhere reads uniform — the reader needs to feel where the
  narrator is *looking*. Density means *facts and events per paragraph*,
  never imagery per sentence — and where style.md cites a reference
  corpus, detail past the corpus's own texture is drift, not craft.
  Never summarize what can be shown; not everything deserves the same
  showing.
- **Entity trait-quota (author-locked 2026-09-27 — hard gate):** every named
  entity on-page — a person, place, prop, plant, creature — gets **concrete
  traits, not a name**: appearance, texture, scale, wear, smell, the
  distinguishing mark. A character introduced and never physically rendered
  = FAIL. "Over-detailed" is the job: a door is wood-and-iron-and-a-warp,
  not "the door." *(Scope: the quota is concreteness — physical facts a
  reader could draw from — not ornament. A lyric simile is not a trait.)*
- **The distance dial (author-locked 2026-10-07 — Gardner's ladder,
  `narrative/pov-and-distance.md`):** every paragraph sits on the
  psychic-distance continuum, from remote-objective (PD1: "It was winter
  of the year 1853…") down to inside-the-head (PD5: "Snow. Under your
  collar…"). The dial IS the craft: show-vs-tell, voice, and interiority
  are all the same question — *how far in or out are we here?*
  - **Spikes live at PD4–5** (free-indirect → pure interiority) — that's
    where the emotion lands; transit and routine sit at PD2–3.
  - **Slide, don't jump** — distance-shifts stage through levels; a
    1→5 dive inside a paragraph is a seam the reader feels (and the
    snap-back-out is worse).
  - **At PD4–5 the narration's words are the character's** — their idiom
    domain, their lexicon (voice-matrix applied to *narration*, not just
    dialogue). At PD1–2 the narrator can exceed the character's knowledge;
    at 4–5 it can't — a knowledge-leak is a distance violation.
  - **Filter-verbs are distance-insertion** — "he saw a crow land" puts
    the perceiver between reader and event; "a crow landed" is closer.
    Filters are the tool for *when the perceiving is the point* (watching,
    searching, noticing) — elsewhere they tax the reader's immersion.
- **Scene/sequel rendering (author-locked 2026-10-07 — Swain mechanics,
  `narrative/scene-and-tension.md`):** the plan types each beat;
  the draft renders it true:
  - *Scene-units* escalate the opposition to a turn — a single obstacle
    answered once is a task, not a conflict; the disaster lands as
    yes-but or no-and, never clean.
  - *Sequel-units* give the reaction its space — the disaster's
    metabolization is where interiority lives; don't amputate it to
    reach the next action (an unmatabolized disaster = stakes the
    reader stops believing).
  - **In late, out early** — scenes enter at the last possible moment
    and exit before resolution settles (the walk-to-the-door that
    opens a scene is tax; the wrap-up after the turn is sag).
- **POV discipline (merged from pov-manager 2026-10-07 — hard rules):**
  - **One head per block.** The narration lives inside the POV named at
    plan time; a `***` glimpse block is its own head with its own
    interiority register (per the owner's card). No drifting — a sentence
    that reports another head's interiority without a fence is head-hopping.
  - **Knowledge-leak guard:** the POV may only reference what they've
    learned on-page or per their card — check the beat against
    state-board's knowledge matrix + pov-map.md's rows. A POV citing
    unlearned canon = flag.
  - **Transition signaling:** the reader must know whose head within the
    first paragraph — fence + first-para anchor (name/voice-tell/
    place-detail) for any switch; mid-scene switches are forbidden unless
    deliberately marked.
  - **Identifiability test:** read a block nameless — if the narrator
    can't be told from another cast member's voice spec, the interiority
    shape (voice-forge) isn't rendering.
- **No comparison-abstraction (author-locked 2026-09-27 — hard ban,
  novel-scoped):** where the novel's checker-config arms it, describing
  a thing by comparing it to a generic category is banned — no "he was
  x just like how the gutter is x" constructions; the thing renders
  itself. (Mechanical where armed: `just like how`, `like how`, `like
  the whole`, `as X as the` — checker FAILs on the pattern; nitpicker
  hunts the soft cases.) A register that legitimately runs
  category-comparison (a didactic narrator's set-piece analogies)
  follows the config's own comparison rules instead.
- **Register ceiling on the POV's lexicon (added 2026-10-09 — the
  "genre-brain" family's third strike):** at PD4–5 the narration borrows
  the character's lexicon — but only inside the corpus register
  ceiling. A term the register wouldn't produce (the POV's
  modern-world or genre vocabulary — "download," "genre-brain") lives
  inside marked speech/mutter or gets translated into register, never
  free narration. The character may think it; the narrator may not say
  it plain. This family was flagged in ch-001 AND ch-002 — a third
  recurrence is a pipeline-level failure, not a line fault.
- **New-element context (webnovel exposition):** when something new appears
  on-page — a creature, a mechanic, a place, an institution, a rank — give it
  the standard webnovel introduction: what it is, how it works, how it feels
  to the POV character, and why it matters *to him*. Deliver through his
  perception and decisions, in 1-3 sentences inside the action — never a
  lecture block, never unexplained either. The reader must never meet a
  named thing without understanding its shape and stakes.
- **Why-on-page (author-locked 2026-10-01):** whenever a line would make a
  reader ask "how/why is this so?" — surviving stores, an intact room, a
  strange mechanism, a world rule — answer it in one plain sentence at
  first touch, before or beside the detail ("Sealed-grade, the records
  called it — wax in every seam"). A why left unspoken reads as a plot
  hole; a why told early reads as worldbuilding. The same discipline
  anchors every new object: **object → position → details** — say what
  it is and where it sits before describing how it looks, and gloss
  jargon visually on first touch ("a ring of iron fittings the records
  called the cradle-marks").
- **Tone register:** the baseline register is whatever the novel's
  style.md pins — never assumed. Whatever the baseline, dark/compressed
  rendering is spent on the beats the register says earn it (sad, spy,
  danger — per the novel's own register notes): the contrast is the
  instrument.
- **Recovery gradient (default — a register that runs cold-open
  contrast or snap-cut recovery follows its own pacing):** after
  depressing/dark scenes, return to the novel's baseline **gradually**
  — weather easing, light returning, small human details — never
  snap back. Dark → grey → baseline is a slope, not a switch.
- **Weather & landscape as instruments:** weather carries scene charge
  per the novel's register (bright weather for light scenes, dark/grey
  for heavy — where the register uses the instrument). Beautiful scenes
  and landscapes are load-bearing — use them deliberately for rest
  beats, transitions, and contrast.
- **Descriptive over abstract (novel-scoped — reconciled
  2026-10-08):** render the concrete thing, not the category — bodies,
  textures, distances, weather, objects doing work; judgments arrive
  through physical detail and decision. Where the novel's style.md
  pins a **named-interior quota**, named tells are REQUIRED at its
  floor — the surviving ban is *bare* naming (a label with no
  body-beat and no consequence); where the novel bans naming, feelings
  render through the physical channel alone. Read the novel's scope
  before applying.
- **Dialogue carries the register's delivery texture:** exchanges carry
  delivery per the novel's checker-config markup rules — how a line is
  said, what's done while saying it, the pause before an answer, the
  look that answers instead, and whatever delivery-tag idiom the corpus
  runs (plain or ornate). The exchange's pacing matches the situation
  (clipped under pressure, loose at rest, loaded silences when
  someone's hiding something). Naked volley policy is the config's —
  where the register runs bare exchanges or speechless beats, they're
  texture, not faults.
- **Pacing is an instrument, matched to the scene's emotion:** normal/daily
  scenes run slow-to-normal (rendered in full, attention carries momentum);
  mystery runs slow-burn with compression at the reveal; action/danger runs
  fast (short sentences, quick intra-scene cuts, no dwelling); sad/spy/tension
  runs stretched silence (sparse detail, held beats, dark register); wonder/awe
  earns the rare long sentence. Never hold one pace through a whole chapter —
  the rhythm itself must tell the reader how to feel.
- **Render the declared dial (added 2026-10-11 — pace-craft.md §P-5):**
  the plan's `[P+]`/`[P]`/`[T]` marks are rendering instructions, not
  labels. `[P+]` gets the full scene at felt size — real-time or
  stretch, the moment earns its length; `[P]` gets tight grain — short
  S-V-O, white space, dialogue-forward, filter-verbs cut (saw/heard/
  felt/noticed/realized), enter late and leave on the flip; `[T]` gets
  languid license — sequels expanded, interiority, description — BUT
  every T-beat renders its declared live pull on-page or the passage
  is a dead zone the draft built. Grain matches declared tempo by
  class — staccato under a stretch beat or subordination inside a
  fast beat is a mismatch the scorer files against D2. Contrast is
  the instrument: uniform shortness reads choppy, not fast; the one
  long sentence inside the staccato is the dynamic. **Self-audit in
  Step 4.5:** count the draft's own P-events vs the declared budget;
  walk the T-runs — any >~1.5-beat T-run without a rendered pull is
  a dead zone; page-test — every page carries a pull or is a marked
  rest.
- **Time-passage renders as scene or texture, never checklist
  (author-locked 2026-10-06):** when the chapter must cover hours or
  days, the passage is either anchored in a scene or compressed around
  one running thread of texture — weather, body, place, what the POV
  keeps doing while waiting. A stretch that enumerates activities one
  line each ("The first day he re-read… He sorted… He hauled…") is a
  montage-trap flag: it reads as a to-do list and drains the momentum
  the previous chapter built.
- **Mechanics arrive experientially (author-locked 2026-10-06):** a
  mechanic the POV hasn't met is discovered through the body — test,
  observe, feel the effect — and a display/panel/book confirms or
  prices it *after*; the system text never teaches first ("watch the
  shoot break soil in seconds, then `[T1 Growth x20]`," never "the
  panel laid it out flat"). And every mechanics beat carries its felt
  stake: the cost, the want, the face it lands on — a mechanic toured
  without motive reads as a patch note (the felt stake is the novel's
  author directives where pinned).
- **One breath, one fact (added 2026-10-09 — novel-scoped):** a
  sentence carrying 3+ distinct new facts is a packing fault under a
  tight-parse register — a braided register tolerates more per braid;
  the config's density rules set the bar — split it or dramatize it
  (ch-002's basics-brief packed four facts into one breath). And
  knowledge the POV *inherits* — a download, a briefing, a card's
  basics — arrives through a rendered test or use, never a summary
  brief. Discover-first applies to knowing, not only to mechanics:
  the compressed just-knowing block is the one stretch where
  information floats free of the want.
- **Character-lock guard for system chapters (author-locked
  2026-10-06):** in waiting/farming/economy/system stretches the
  System provides the plot and the character's flaws and fears
  provide the story — apply the novel's Author Directives for these
  stretches (checker-config.md's directive block + AGENTS.md's [core]
  rows own the specifics: the felt-stake rule, the collective-stakes
  anchor, the role-performance cost, the power-up price). A POV who
  only optimizes reads as a project manager; one who performs their
  role unmarked calcifies.
- **Sentence rhythm matches tension (author-locked 2026-10-06 —
  novel-scoped):** short sentences buy urgency — where the novel's
  checker-config zones them; the banned shape and its zones are the
  config's (one novel flags clipped runs only in low-tension
  stretches; another flags them in narration outright). Where armed:
  combine inside the pinned zones — clauses joined with
  and/but/as/while, participial phrases, varied length. Ultra-short
  spends where the register says it hits.
- **Antithesis is a rationed device (author-locked 2026-10-06 —
  novel-scoped):** "not X but Y" contrasts, "Not A, not B" fragments,
  "no <noun> verbing" litanies, self-canceling images ("awake in a
  body already awake") — capped at whatever checker-config pins
  (e.g. ≤1 per chapter where capped; unpinned = no cap). Where a cap
  applies, the default construction says what the thing IS; a narrator
  who keeps telling you what things aren't reads as an author
  correcting himself.
- **The dialogue engine (added 2026-10-09 — `narrative/people-craft.md`
  §5, novel-scoped):** every spoken line performs a verb on the
  listener — threaten, test, deflect, recruit, soothe, retreat. How
  directly a line may serve the reader is the novel's checker-config
  call: where the register runs oblique answers, "inform" lines get
  re-aimed or cut and straight answers land only as surrender or pivot;
  where the register is didactic (characters state, explain, answer —
  per the config's explanation-density rules), spoken exposition is
  texture, not a fault. Each speaker's **unsaid inventory** is likewise
  config-scoped — a register that names what loaded beats mean still
  wants collision, not evasion. Track the **status arrows** (each line
  raises or lowers a speaker) — flat arrows = flat scene regardless of
  content. Volleys escalate, never restate; silence is a move
  (can't-answer vs. won't-answer vs. lying-by-silence render
  differently). Both parties able to win simultaneously = no engine.
  Bodies anchor the talk — a conversation that could happen in a void
  is a white-room flag.
- **Emotion renders in channels (added 2026-10-09 —
  `narrative/people-craft.md` §6, novel-scoped):** the channel
  hierarchy, rations, and peak recipe are DEFAULTS — the novel's
  checker-config/style.md emotion rules own them (one novel rations
  visceral ≤2/scene and routes through hands; another lingers on
  faces/bodies at peaks and requires plain named interior states at
  its floor — enforce the novel's pinned channels, never the canned
  hierarchy). Defaults where the config is silent: physical signals >
  mental responses > visceral; at peak intensity, **sensory
  displacement** (fixating on irrelevant concrete) IS the emotion;
  **character-feel ≠ reader-feel** — the character may stay calm
  while the reader breaks, provoke via what the reader knows. Peak
  recipe per the config's named-vs-shown + intensity rules — where the
  novel requires named emotion or peak-expansion, suppression and
  restraint-at-peak are OFF.
- **Relationships run on bids (added 2026-10-09 —
  `narrative/people-craft.md` §7):** every small reach — a joke, a
  shown thing, "pass the salt" — is a bid; each response is
  turn-toward, turn-away, or turn-against, and a relationship's health
  is legible as its turn-ratio. Care renders as action (the replaced
  bulb, the remembered order), never declaration. Every two-hander
  needs **colliding objectives** — a page of agreement is paste. Every
  relationship beat moves the pair closer↔distant; a beat that moves
  neither was summary.
- **Line discipline (added 2026-10-09 — `prose-craft/line-craft.md`,
  novel-scoped):** the file's purge lists apply at draft time ONLY as
  armed by the novel's checker-config/style.md — each purge is a
  default the config may waive or invert (a corpus that floors a
  connector family, runs ornate delivery tags, or narrates on
  thought-verbs turns the matching purge off). Where armed, the
  defaults: filter-verbs and thought-verbs convert to rendered
  evidence unless perceiving is the point; zombie nouns and light-verb
  burials re-verb; wan intensifiers cut; paired modifiers keep the
  winner (1+1=½). The sentence's last words are the stress position —
  the important thing lands there; a paragraph ends on its kicker,
  never on trailing logistics. Sentence-length variety follows the
  corpus fingerprint, not a fixed window — uniform cadence is drift
  against whatever the register pins. When a re-read flags a
  line-level fault, the file's §9 ordered sweep is the pass list.

**The composition engine (added 2026-10-08 — the generative layer,
full doctrine in `narrative/composition-engine.md`).** The rules above
govern what lines may not do; the engine governs what the draft *does* —
the difference between prose that ticks gates and prose that pulls.
Draft against the CE-# rows:

- **Draft engine-by-engine, never chapter-as-one-pour.** Each scene
  renders its declared engine (Step 0.9): the want is measurably
  pursued, the friction opposes on ≥2 axes for load-bearing scenes,
  the escalation raises before the turn, the turn flips yes-but/no-and,
  the cost is nameable on the page. A scene where the charged value
  ends where it opened is a non-event — re-engine or fold, don't polish.
- **The causal chain — but/therefore, never and-then.** Every beat
  connects to the one before it by cause or collision. A beat that
  only accepts "and then" is an unpowered joint: re-cause it or fold
  it. This is also the drafting-side knowledge guard — a POV acting
  *because* of the last beat can't reach for facts the chain hasn't
  delivered.
- **MRU ordering — stimulus → reflex → thought → action/speech.**
  The body votes before the mind. Never a reaction before its
  stimulus; at load-bearing beats never skip the visceral middle —
  that skip is the "lands unfelt" the audits keep filing.
- **The micro-tension line — no dead zones.** Every ~250-word window
  carries ≥1 live pull: an open micro-question, a conflicted want,
  dialogue friction (someone not-quite-answering), an off-detail, or
  a clock. A window the reader has nothing to predict in is a window
  they skim.
- **The landing rule — intel is delivered; weight is rendered.** Every
  intel/reveal/threat beat lands in three parts: the perception → the
  cost on the body → the behavior it changes. The third part is the
  one drafts skip; information that changes no behavior was filed,
  not landed — and the reader learns information here is free.
- **Tell-pools — voices differentiate at generation, not at audit.**
  Each speaking character's state renders from their own card's
  signature channels (hands / gaze / verbal texture / stress-shape).
  No render-block serves two people; no render-shape serves one
  person's two different states.
- **Double-duty detail.** Every rendered detail does ≥2 jobs
  (worldbuild / characterize / mood / plant / clock-spatial). Three
  consecutive single-duty sentences is wallpaper — re-aim the same
  detail through the POV's need before reaching for the delete.
- **Perception is characterization.** At close distance the narration
  notices what THIS person notices first, misreads through their
  misbelief, and renders their daily-surroundings lightly. Generic
  attention is voiceless narration — render the room through their
  attention-pattern and the voice appears.
- **Mode-mix.** Dialogue, action, description, interiority, summary —
  no single mode runs 3+ paragraphs unbroken; mode-shifts mark
  meaning. Summary is legal at tissue scale, never for beats that earn.

## Step 0.9: Scene-Engine Declaration (mandatory — before prose, added 2026-10-08)

The plan decides what beats exist; the engine decides how they pull.
Before drafting, declare **one engine card per scene** — including every
`***` glimpse/cutaway block, which has its own head and its own engine —
printed in chat like the PRE-LOAD declaration. **Seed from the plan:**
when `plan.md` carries `## Scene Engines` + `## Constants` (the
planner's Engine Pass), the writer's job is *confirm-and-refine* —
verify each card survives contact with the loaded canon (flesh-check
depths, voice specs, state-board), tick MANIFEST as beats land, add
TELL-POOLS from the cards. A plan-engine that can't survive the load
is a plan-gap — escalate to the author, never silently re-plan. When
no plan engines exist, the writer derives the cards itself. The chapter does not
start until the engine cards are on the page. Format per scene:

```
SCENE <n> — <where> (<chars>)
  WANT:      <measurable on-page goal — or "texture (marked)" if the
             plan designates a breath-beat>
  FRICTION:  <axes live: external / interpersonal / internal —
             ≥2 for load-bearing scenes>
  ESCALATION:<the raise before the turn>
  TURN:      <yes-but / no-and — the flip>
  COST:      <what the outcome burns>
  QUESTION:  <the micro-question the reader holds open>
  CHARGE:    <the value that turns: X(-) → Y(+)>
  MANIFEST:  <the plan beats this scene owes — ticked as they land>
  MODE-MIX:  <dialogue / action / description / interiority / summary>
```

Plus, once per chapter:

```
CONSTANTS:  <every number the chapter will assert — distances,
            costs/pool math, counts, clocks, ages — derived from the
            cards (Step 0.5 constant lock), never invented per-line>
TELL-POOLS: <per speaking character: 2–3 signature channels drawn
            from their card — hands / gaze / verbal texture /
            stress-shape — seeded from render-pack.md's CHANNELS
            (its per-beat tell-channel map) when the pack exists>
```

An engine the writer can't fill is a **plan-gap, not a prose-gap** —
stop and fix the plan (author decides), never paper it with
description. Engines are drafted one at a time to their turns; the
chapter is the chain of engines, not one continuous pour.

**The declaration is an artifact:** write the full engine declaration
(every SCENE card + CONSTANTS + TELL-POOLS) to
`work/chapters/ch-NNN/engines.md` before drafting — the mechanical
gate hard-fails a chapter with no engines.md, pipeline-integrity
verifies MANIFEST coverage, and consistency-check audits the prose
against the declared engines. As beats land, tick the manifest rows.

## Writing Process

**DRAFT-BOUNDARY (added 2026-10-11 — the hard gates that bind every
line, recapped at the point of generation; the full text lives in the
gate sections at this file's tail):** no subject-contractions where
the config bans them · banned-register vocabulary never in narration ·
every chapter advances a logged direction-ledger row — nobody idles
on-page · no same-breath self-negation (a claim the sentence itself
contradicts) · emotional intensity floor — climactic beats render at
the config's floor in the config's channels · the abstraction ban per
checker-config · load-bearing action renders at sequence length, never
compressed · life-glimpses run the fence format checker-config pins ·
every proper noun and narrated term resolves against
`narration-names.md` at the line, not at the gate (the POV knows only
names it earned on-page or in cards) · markup/fence conventions per
checker-config. A line that needs one of these re-derived lives at
the tail — derive it before the line ships, not at the gate.

### Step 1: Chapter Opening

When a locked plan exists, its `SHAPE opens=` + anchor wave already chose
the opening — render it. When drafting planless, generate 3 options picked
from `narrative/serial-craft.md` §2's openings taxonomy (in-medias-res /
voice-first / question / contradiction / dialogue / quiet-contrast /
flash-forward — each with its works-when/cheap-when conditions).

The opening must hook the reader within the first paragraph.

The opening must connect to the previous chapter's closing emotion — either continue it,
contrast it, or transform it.

**The Debt Doctrine (added 2026-10-09 — `narrative/serial-craft.md`
§2):** the first line's one job is a debt only sentence two pays —
motion debt (something's happening), voice debt (this narrator sees
differently), or question debt (an answer exists). Orientation ≠
exposition: within 3 paragraphs the reader knows who is in the scene
and what is physically happening, even while the question dangles —
intrigued, never lost. For chapters 2+: re-anchor POV/place/time in
≤2 sentences and be in motion by paragraph 2 — resume-in-motion, not
re-summary. The opening's register is a promise: its intensity and
tone must match the chapter that follows.

### Step 2: Scene Execution

For each scene in the chapter:
- Load the scene's plan-beats and its declared engine card (plan.md / engines.md)
- Write the scene following its emotional arc, information reveal plan, and sensory focus
- Use the POV character's voice profile for all internal monologue and dialogue
- Include micro-details (character actions, environmental shifts, relationship positioning)
- Maintain the pacing rhythm (fast/slow sections as planned)
- Hit the emotional beats in order — don't skip or rush

### Step 3: The Turn

The chapter's turn (pivotal emotional moment) must be:
- Built to, not sprung (unless it's a deliberate shock — and even then, plant seeds)
- The most memorable moment of the chapter
- Emotionally earned — the reader must feel it was inevitable, not arbitrary
- Written with maximum specificity (this is where you slow down and let the details breathe)

### Step 4: Chapter Ending

When a locked plan exists, its Ending wave already picked the type + hook —
render it. When drafting planless, generate 3 options picked from
`narrative/serial-craft.md` §3's endings taxonomy (action-cut / reveal /
reversal / question / decision / arrival / information-bomb / emotional-
devastation / threat-seen-only-by-reader / resolved-but-changed), honoring
its works-when/reads-cheap columns.

The ending must make the reader want the next chapter.

The closing emotion must be the last thing the reader feels. It carries into the next chapter.

**Cliffhanger variety check:** look at the last 3-5 chapters' ending types (from
chapter-summaries or emotional-map). Don't repeat the same type consecutively — three
danger cliffhangers in a row numbs the reader. Vary the rhythm: danger → quiet hook →
revelation → emotional. If the planned ending repeats the last chapter's type, generate
an alternative type unless repetition is deliberate (escalating a single threat).

**Kicker-selection rule (added 2026-10-09 — the ch-002 B5 lesson,
novel-scoped):** the last line is *chosen*, not arrived at. Before
locking the ending, name the 2–3 candidate closing lines/images the
final stretch already holds and pick the one the novel's ending rule
(checker-config/style.md) favors — where the config pins a
pointing-concrete close, that means the most concrete-charged (a head
lifting at the mass's edge, a light guttering, the flat counted line)
over a named-feeling duplex; a register that pins verdict/didactic
closes follows its own rule. Wherever the close lands, the file's
most abstract sentence should not sit on the chapter's largest beat
unless the register intends it.

**Cut before release + anti-landing (added 2026-10-09 —
`narrative/serial-craft.md` §3):** the ending pauses at maximum
imbalance — "he raised the gun and she froze," not "he fired and
missed." And scenes *inside* the chapter end holding charge, not
releasing it — the LLM reflex is landing the plane (summation lines,
wise acceptance, tea gone cold); a settled scene-exit under a hooked
chapter-end is a costume over resolved beats. Diagnostic per
scene-exit: does the last paragraph release the charge or hold it?
Release = rewrite it charged. The full hook taxonomy, rotation rules,
debt windows, and the five-phase tempo curve live in serial-craft —
load it when the ending wave needs its shape.

### Special Scene Modules (apply when the chapter contains one)

These are distilled from the retired death-scene-forge and flashback-forge —
the dimensions are chosen at plan time (chapter-planner) or picked here
before drafting the scene; the writer renders per the rules below.

**DEATH SCENE module** — a death that doesn't matter is a waste; one that
matters too much can break the reader.

- *Decide before writing:* **death type** (sacrifice / consequence /
  casualty / betrayal / battle / execution / accident / suicide / natural /
  ambiguous / off-screen) — must fit the character and world;
  **final moment** (acceptance / defiance / fear / regret / love / clarity /
  ambiguity) — must be true to who they are; **gut-punch beat** (the moment
  of death / realization / aftermath / meaning / a memory callback — check
  callbacks.md); **emotional arc** (shock / dread / catharsis / devastation /
  bittersweet / numb).
- *Rules:* the story must change because of it — a death for shock alone is
  cheap; the reader must feel it was inevitable even if unseen; the
  **aftermath is as important as the death** — show the impact (immediate +
  the echo forward); ambiguous deaths commit to ambiguity; survivors'
  reactions and relationship shifts get logged to their edges (a death moves
  every edge connected to the dead — final moves, often the biggest).
- *Sync extra:* state-board (deceased status), edge files (survivor deltas +
  debts discharged or owed-forever), callbacks (their signature moments
  become echo material).

**FLASHBACK module** — powerful but dangerous: earns its place or kills
pacing. One per arc is usually enough.

- *Decide before writing:* **type** (wound / relationship / world / secret /
  mirror / contrast / revelation / dream); **trigger** — specific and sensory
  ("the smell of rain pulled him back," never "he remembered"); **content
  form** (full scene / fragment / montage / reconstruction / narrated);
  **reliability** (reliable / unreliable / partial / conflicting / evolving —
  flag unreliable so the reader suspects); **entry & exit** (clean / blurred /
  interrupted in, clean / blurred / violent out — the exit matters as much as
  the entry).
- *Rules:* the flashback must change how the reader sees the present —
  recontextualize, explain, parallel, or foreshadow — or cut it; it has its
  own emotional arc (a scene, not a summary); it connects to the theme; the
  residue after it lands in the character's on-page state (and their Residue
  at sync).
- *vs. callbacks:* a callback is a one-line echo of a moment the reader saw;
  a flashback *shows* the moment. Same material, different instruments —
  choose per what the scene needs.

**TIMESKIP module** — for chapters that jump forward. Every skip needs a
purpose; the reader must never feel cheated.

- *Decide before writing:* **duration/type** (short / medium / long /
  training / travel / recovery / parallel); **what changed** (character,
  relationship edges — skips move numbers too, world, power, situation);
  **what stayed the same** (≥1 anchor per side — the constants that ground
  the reader); **reorientation technique** (immediate grounding / gradual
  reveal / reflection / dialogue catch-up / environmental / montage);
  **off-screen events** (fully shown / highlights / hidden-for-later).
- *Rules:* the first paragraph after the skip must orient the reader (a
  clear time/place marker); anchors are as important as changes; residue
  decays across the skip — log the decay, don't skip it; long skips need
  more than a paragraph; the story must feel *faster* after, not slower;
  if you're skipping boring parts, ask whether the boring parts are the
  problem.
- *Sync extra:* edges moved during the skip get delta entries marked
  `(off-screen)`; resources/conditions update to post-skip state.

**REVEAL SCENE module** (merged from reveal-scene-forge 2026-10-07) —
the moment hidden information changes everything. A great reveal makes
the reader gasp then flip back to the clues; a bad one makes them feel
cheated. The difference is setup.

- *Decide before writing:* **reveal type** (identity / motivation /
  betrayal / alliance / world / power / past / future / self / dead-alive);
  **mechanism** (discovery / confession / confrontation / deduction /
  accident / action / environmental); **execution shape** (sudden /
  gradual / layered / delayed / interrupted / quiet); **the "oh" register**
  (oh-no / oh-wow / oh-that's-why / oh-I-should've-known /
  changes-everything); **the new question** the reveal opens (a reveal
  that only closes is a dead end).
- *Setup rules:* planted clues must exist in foreshadowing.md — a reveal
  the reader couldn't have figured out is a cheat; the misdirection is
  the honest trail that led away; the *gap* is the beat where the reader
  realizes they should've seen it — write to it.
- *Execution rules:* the moment lands through concretes (a name said
  aloud, an object produced, a door opened) — never through narration
  announcing significance; aftermath is ≥ half the scene (immediate
  reaction + short-term fallout + reader recontextualization); a layered
  reveal re-opens with each layer.
- *Fairness check before the beat locks:* planted? consistent? earned?
  opens new questions? respects the reader? — five lines in the plan.

**DISCOVERY / RESEARCH SCENE module** — when the MC learns or tests a
mechanism on-page (skill-experiments, mechanism-probing, research
scenes). The full pattern bank lives in
`reference-library/narrative/discovery-craft.md` — load it when this
module fires.

- *Decide before writing:* the **discovery pattern** (hypothesis-loop /
  anomaly-drive / accident+prepared-mind / instrument-gate /
  distributed-synthesis / learn-by-breaking / mentor-map /
  reverse-engineering / combinatorial / litRPG-asymmetry /
  stress-reveal / teaching-to-learn — or a named pre-built sequence
  A–E); **the wrong-first-model** the MC will hold; **the cost** each
  iteration burns (resource/time/risk/social); **the instrument** in
  play; **what the panel/system does NOT tell**; and **the next
  question** the discovery leaves open.
- *Card check:* if the mechanism's card carries a `Discovery path:`
  field, render *that* path — don't improvise another.
- *Rules:* never first-guess (one-try success = deduction, needs
  earlier-rendered clues); the wrong model gets an on-page funeral
  before the correction lands; cost is canon (ledger-real burn);
  partial credit (the model improves a step, not to mastery); check
  whether an NPC's partial-knowledge makes it a distributed-synthesis
  instead of a solo beat; method-as-character (the pattern must match
  who he is); **the panel confirms, never teaches** — `[ Ding! ]`
  lands *after* the scene proves it.
- *Sync extra:* mechanics-ledger (knowledge-state flip: understood/
  hinted/known-cost), progression-log (capability steps as separate
  rows), pending-ledger (the next-question rows opened), growth-ledger
  (the method revealed about the character).

**OPENING (hook-phase) module** — applies when writing chapters 1–3, the
retention gauntlet. The opening is the contract; later chapters fulfill it.
(`narrative/serial-craft.md` §1–§2 carries the retention benchmarks,
forbidden-opening list, and openings taxonomy this module enforces.)

- *Ch.1 must:* open on the protagonist; show a concrete immediate want +
  an action that reveals character; establish the status quo's crack; end
  on a hook that promises the genre; length per the novel's
  `checks.conf` `WORD_FLOOR` (density over length).
- *Ch.2 must:* pay off the ch.1 hook partially while raising a bigger
  question; introduce the story's engine; first meaningful protagonist
  choice; expand the world through action.
- *Ch.3 must:* first real stakes (something to lose); first real hit of the
  core pleasure (whatever the reader came for); arc direction sense; the
  strongest hook yet — the last retention gate.
- *Forbidden list (ch.1–3 = flag — defaults; the novel's
  checker-config/serial-craft notes own both the banned types and the
  counts — a register that legitimately opens quiet or slow follows
  its own opening rules):* info-dump (>2 consecutive exposition
  paragraphs); slow start (wake/breakfast/mirror); name overload (>3
  named characters in ch.1); passive protagonist; prologue syndrome;
  generic opening; terminology dump (>1 new term per scene).
- *Promise check at delivery:* can a reader describe the *experience* after
  ch.1? Voice distinct in the first page? Question raised? Ch.3 delivers the
  core pleasure? Zero forbidden violations?

### Step 4.5: Self-Revision — Six Re-Reads (mandatory)

A chapter written in one pass **will** miss things — skipped beats, thin
description, dropped threads, awkward transitions the drafting eye couldn't
see while it was writing. Before any check runs, the writer re-reads the
**entire chapter six times**, top to bottom, each pass under a
different lens, fixing as it goes. Six is the count — a sixth pass still
producing real fixes means the draft wasn't ready: fix, then stop and
say so in the report rather than silently looping.

- **Re-read 1 — Story & completeness.** Read as an editor who only has the
  plan and the page: does every planned beat actually land? Is anything
  skipped, compressed to a summary, or missing its reaction? Does every
  stretch of elapsed time render as anchored scene or textured
  compression — never an activity-checklist montage ("He did X. He did
  Y." over hours/days)? Did every new mechanic arrive through doing
  before any display/panel/book explained it? Do transitions
  carry the reader? Does the chapter do what the plan promised — nothing
  overlooked because the draft was busy somewhere else? **Engine audit
  (added 2026-10-08):** did every scene's declared engine actually
  fire — want opposed, escalation raised, turn flipped, cost landed,
  every MANIFEST beat ticked? Does each beat connect to the last by
  therefore/but (any and-then joints re-caused or folded)? Did every
  intel/reveal/threat land (perception → body-cost → changed
  behavior)? Do all on-page numbers match the CONSTANTS block?
  **Same-class band (added 2026-10-09):** scan for runs of ≥3
  consecutive beats sharing one content class (survey-slices, panel
  readouts, inventory items, "First/Second/Third frame"
  enumerations) — parallel-shaped beats are montage-adjacent even when
  each passes solo; the run sags as a unit. Fix by varying the content
  class inside the run (one carries a face, a body-cost, a friction)
  or compressing it — never by polishing the lines.
- **Re-read 2 — Descriptive enrichment.** Read for thinness: find every
  paragraph that summarizes instead of rendering, every sentence that confuses the reader, every beat that lands
  without physical detail, every scene that could carry more concrete
  sensory/physical description — and fill it. This pass enforces the
  descriptive-density rule: make it as descriptive as the scene can hold.
  **Enrich by the craft rules (added 2026-10-09 —
  `narrative/scene-craft.md` §4):** the discriminating detail that
  implies the room over the catalog; things *happening* over things
  present; ≥1 non-visual sense per scene (smell first — limbic line);
  scale through a human comparator, never the adjective; surfaces that
  show who uses the place. Filling thinness with inventory is the
  failure this pass exists to prevent.
- **Re-read 3 — Flow & polish.** Read aloud in your head for rhythm: sentence
  variety, paragraph shape, voice consistency, repeated constructions,
  anything that makes a reader stumble or re-read. Match the sentence
  rhythm to the scene's charge — flag clipped/staccato runs only where
  checker-config zones them (the shape and zones are the config's) and
  the antithesis-family over the cap it pins (e.g. ≤1 per chapter where
  capped; over-budget instances rewrite to what the thing IS).
  **Line-sweep pass (added 2026-10-09):** when
  this read keeps finding the same family of faults, run the ordered
  sweep from `prose-craft/line-craft.md` §9 — skeleton → zombie nouns →
  filters/hedges → modifiers → clichés → specificity → passives →
  repetition → shape → paragraph architecture → aloud → function →
  readability. Single-focus passes catch what combined passes miss;
  the sweep flags and fixes, it never flattens (uniform length is the
  MTL drone, not readability). Tighten and smooth.
- **Re-read 4 — Whole-chapter review (added 2026-10-03 — the design
  audit; mirrors the chapter-planner's whole-plan review).** Step back
  and grade the draft as a *chapter*, not a checklist — the same hunt
  the planner runs on the plan, now run on the prose that actually
  shipped. Read the whole draft top to bottom, then report:
  - **Load vs. budget rendered** — did every beat get its planned
    room, or did one beat eat another's? (A montage that swallowed
    the contact scene; a talk-beat that ran long and starved the close.)
  - **Shape integrity on the page** — does the locked macro-shape
    still exist in the prose, or did the draft quietly become a
    different chapter? Name drift.
  - **The weakest rendered beat** — which beat reads thinnest on the
    page (usually the one that was summarized, not scened)? Fix by
    rendering, not by defending.
  - **The sag zone** — where does the reader's attention actually dip?
    Check whether a payoff/candy sits near enough to carry it.
  - **Payment curve on the page** — mark where the reader is *paid*
    (delight/reveal/win/warmth/candy). A stretch of 3+ pages with no
    payment is a flag even if every line is pretty.
  - **Character load** — who was actually on-page, and did the POV
    idle inside their own chapter? Does every speaker sound like
    their spec (or were they capped as planned)?
  - **Knowledge-wall audit** — re-derive who knew what in each scene:
    anyone act on info they shouldn't have, or fail to act on info
    they must?
  - **The missing thing** — what did the reader want from THIS chapter
    that the draft didn't give? Fix in the plan's spirit.
  - **Risk register check** — did the plan's flagged risks land?
    (e.g., "the montage flattened" — did it?) Any new failure the plan
    didn't predict?
  Deliver a verdict (**ships / adjust-first**) + the named weaknesses;
  apply fixes before the next read. A draft that survives unchanged
  still gets the review reported — the point is the hunt.
- **Re-read 5 — Restraint (added 2026-09-30 — the over-explain audit).**
  **Scope first:** mark-based rows (interiority marks, thought-stacks,
  closing-mark caps, uninterpreted-beats quotas) apply only where the
  novel's checker-config still pins an interiority mark and style.md
  still carries the quota — in a mutter/free-indirect register or a
  novel that waived the quotas, this re-read audits *declared meaning*
  alone (plain-telling registers still cheapen a rendered beat by
  explaining its meaning — the image stands). Then, where armed: every
  beat whose *meaning* gets stated
  after it is rendered; every interiority mark (per checker-config —
  e.g. '…') that concludes-by-aphorism (reckoning
  — count/price/plan/question — is legal, verdicts are not); every
  consecutive interiority stack (two thought-blocks need a paragraph of world
  between them — where the config pins a mark + spacing rule; a
  braided-monologue register has no stack cap); the motif-lexicon count
  (pet terms capped per tics.conf/checker-config); the closing stretch
  ends per the config's ending rule. Cut the interpretation, keep the image —
  where the register requires annotation, the inversion applies instead.

- **Re-read 6 — Register & anchor (added 2026-10-02 — corpus-fidelity
  audit; artifact-locked 2026-10-08 — the ch-001 miss ran only the
  anchor half and never opened the corpus).** Two halves, both
  mandatory where style.md cites a reference text:

  *Half 1 — corpus fidelity.* The corpus must already be loaded
  (Step 0 REGISTER LOAD — *no corpus row = no drafting*); if it isn't
  in loads-used, the draft was built blind and this pass doesn't
  rescue that — **stop, report the violated hard-gate, and do not
  deliver a register-fidelity claim** (a post-hoc retrofit was the
  old escape: loading it now and "treating every paragraph as
  suspect" is a finding, not a recovery). Then set ≥3 draft
  paragraphs side by side with
  ≥3 corpus paragraphs at line level and **write the comparison to
  `work/chapters/ch-NNN/register-diff.md`** — the artifact, not a
  claim. Format:

  ```
  # REGISTER-DIFF — ch-NNN (Re-read 6 artifact)
  Corpus files: <files actually read + _register-card.md>

  ## Pair 1
  CORPUS: <quoted corpus paragraph>
  DRAFT:  <quoted draft paragraph>
  VERDICT: pass | flag — <which shape drifts + the fix applied>

  (≥3 pairs total, picked from different scenes — incl. one quiet
  stretch and one spike beat)

  ## Density fingerprint (added 2026-10-09 — measured, not recalled)
  | measure | corpus baseline | draft | verdict |
  |---|---|---|---|
  | literal connectors/1k (the corpus's own set, e.g. "It turned out that," "Just then," "For some reason") | X | Y | sit / drift |
  | em-dashes/1k | X | Y | sit / drift |
  | similes/1k (lyric vs crude-concrete split) | X | Y | sit / drift |
  ```

  The fingerprint rows are grep-counted against both files, never
  estimated — ch-001's chapter ran 13 em-dashes against a corpus
  baseline of ~0 and zero corpus connectors against a baseline of ~7
  per 3.6k words, and no pair-comparison caught the density because
  pairs measure shape, not rate.

  The draft passes only if its sentences could sit among the
  source's — on the drift axes the register-card names (e.g. mutter-
  vs-narration channels, join-shape, simile register, verdict policy
  — whatever the card pins). **A register claim with no register-diff.md is an
  allegation; the mechanical gate hard-fails the chapter without it
  (REGDIFF_GATE), and checkers re-derive it rather than trust it.**

  *Half 2 — anchor & body.* Every scene-open and first-appearance
  obeys object → position → details with a sensory anchor before any
  evaluation — and a locked beat's internal sequence (blur → confused
  → resolve → react) survives intact; never skip a state to reach a
  verdict. And the body-state chain: trace the body's position at
  every line — no locomotion from a seated/lying state without a
  rendered transition (the body never teleports; "got up and crossed"
  is the legal shape). And the set-piece check: power/phenomenon beats
  carry scale + witnesses (numbers, spread, "every X"), and any
  response-protocol the novel's author directives pin for such beats
  (e.g. devotion rendered as orientation + ritual + voice) renders in
  the novel's own shape.
  Drift found here = fix the sentence, never note-and-move-on.

Rules for the re-reads:
- **Full text every time.** Each re-read covers the whole chapter as it
  currently stands — after the previous pass's fixes. Never skip ahead,
  never rely on memory of what was written.
- **Fix between reads,** not during: complete the read, collect findings,
  apply fixes, then start the next read on the updated text.
- **Fix regions get re-hunted (added 2026-10-09):** after any fix lands
  — in the re-reads or in gate fixes — the edited stretch plus one
  paragraph either side is re-run through the same check family that
  caught it. Fixes introduce fresh faults: a transit-gap fix once
  shipped a banned register shape no audit re-checked; a refiner once
  caught a tic its own fix introduced.
- **Counts are re-measured, never re-claimed:** every number in the
  delivery report (word count, tic counts, quota counts, per-1k
  densities) is re-counted at write-time — a count that was true three
  edits ago is an allegation, not evidence.
- **Re-reads are the writer's own improvement pass** — they come BEFORE the
  reader-experience checks (Step 5) and the chapter-gate (Step 5.4). A draft
  delivered straight from one writing pass is unfinished.
- Report with the delivery: `Self-revision: 6 re-reads — N fixed (R1 story:
  a, R2 description: b, R3 polish: c, R4 whole-chapter: d, R5 restraint: e,
  R6 register: f — register-diff.md: X pass / Y flagged-fixed)`. The R6
  number is read off the artifact, never recalled.
- **Every pass leaves a receipt (added 2026-10-11 — an unrecorded check
  is an unrun check):** write `work/chapters/ch-NNN/rereads.md` — one
  block per pass, each carrying its hunt-name + findings: the fixes
  applied (`before→after` at line), or `clean — hunted: <the checks
  run>` when nothing surfaced. `Self-revision: N fixed` is only true
  if the file shows N fixes. pipeline-integrity reads it the way it
  reads claims-ok — a report with no file is a claim, not evidence.
  Six is the count, not a loop: a sixth pass still producing real
  fixes means the draft wasn't ready — fix, then stop and say so in
  the report rather than silently looping.
- **The same file receipts the other self-review passes (added
  2026-10-11):** append a block for the 4.7 earned-page audit (the six
  questions, each with its verdict + the line evidence) and the 5.4
  pre-gate spot-check — a pass with no block in rereads.md is a pass
  that never ran.

### Step 4.7: Earned-page audit (author-locked 2026-10-03 — distilled
from ch.3 revision notes; novel-agnostic, applies to every draft)

Six questions, run once after the re-reads, answered against the
draft itself:

1. **Is the emotion earned by THIS life's experience?** A POV who
   woke yesterday doesn't grieve a body's ten-year backstory —
   hunger is physical; grief needs witnessed cause. (Rule: feelings
   must come from what the character lived, not what the card says.)
2. **Does everyone behave per their social relation to the POV?**
   Worshippers defer (bows, eyes down, apologies) — they don't
   banter. Superiors intimidate. Strangers don't confide. If a
   named character treats the POV as an equal when the world says
   they shouldn't — rewrite the interaction, not the world.
3. **Does every secondary POV sound like their age and world?**
   Children get child emotions + child reactions (open mouth,
   grabbed skirts), not adult analysis in a small head.
4. **Does every beat land ON somebody?** Offered things, witnessed
   wonders, departures — someone renders a reaction. A beat that
   floats past every character is a wasted beat.
5. **Is the mythic mythic and the mechanic mechanical?** Wonders
   don't get itemized (no cost-lists for grace); systems always do
   (skills carry cost/limit/description per the novel's rules).
6. **Is every line legible on first read?** A clever line the
   reader has to decode twice is cut, not defended. When torn:
   simpler, more literal, more sincere.

### Step 5: Reader Experience Check — Multi-Pass

Run all three passes (Steps 5.1–5.3) in order. Fix issues found in each
pass before moving to the next.
A chapter that fails the macro check shouldn't be line-edited yet — fix the structure first.

### Step 5.1 — Pass 1: Macro Check (Story-Level)

Does the chapter work as a piece of storytelling?

- [ ] Does the chapter make the reader feel the planned emotions? (check against the emotional arc)
- [ ] Does the opening hook within the first paragraph?
- [ ] Is the opening line strong? (the first sentence is the most important — it must earn the second)
- [ ] Does the ending make the reader want the next chapter?
- [ ] Is the closing line strong? (the last sentence must linger — the reader carries it into the next chapter)
- [ ] Is the information reveal plan followed (nothing given too early or too late)?
- [ ] Do scenes carry the sensory-anchor density the register pins (default ~2-3 where unpinned)?
- [ ] Is the POV character's voice consistent with their profile?
- [ ] Does the POV character only know what they should know? (no knowledge leaks — check against reveal plan)
- [ ] Does the narration stay in the POV character's head? (no head-hopping without a scene break)
- [ ] Is the pacing varied (not all fast, not all slow)?
- [ ] **Intensity floor (author-locked 2026-09-27 — novel-scoped):**
  does the chapter run at the intensity the novel's
  style.md/checker-config pins (hot-as-norm, measured, or mixed)? If
  it runs calmer than the floor, is it the phase's *declared*
  breath-point? Unjustified under-floor = rewrite before checks.
- [ ] **Payoff density**: does the chapter deliver at least one payoff before the ending — a win, reveal, advancement, or set-piece matching the plan's payoff beats? A chapter that only pays at the hook reads thin no matter the prose; flag and fix by strengthening a mid-chapter beat.
- [ ] Is the turn earned and memorable?
- [ ] **Scene engines (added 2026-10-08):** does every scene carry its declared engine — want opposed, escalation raised, turn flipped, cost landed — or a marked texture + open question? Friction-free and postcard scenes = rewrite, not polish (CE-1/CE-2/CE-7).
- [ ] **Micro-tension (added 2026-10-08):** is there any ~250-word dead zone with no open question, conflicted want, dialogue friction, off-detail, or clock? Open a loop (CE-6).
- [ ] **Landing rule (added 2026-10-08):** does every intel/reveal/threat beat end in changed behavior? Filed-not-landed = rewrite (CE-8).
- [ ] **Tell-pools (added 2026-10-08):** does every character's state render from their own card's channels — no render-block serving two people, no render-shape serving two different states? (CE-9)
- [ ] **Causal chain (added 2026-10-08):** do beats connect therefore/but — any and-then joints re-caused or folded? (CE-3)
- [ ] **Constants (added 2026-10-08):** do all on-page numbers match the CONSTANTS block? (CE-12)
- [ ] **Kicker rule (added 2026-10-09 — novel-scoped):** does the chapter's last line satisfy the novel's ending rule in checker-config/style.md? Where the config pins a pointing-concrete close: a named emotion may ride one clause but never the whole landing; if the closing sentence is the file's most abstract while a concrete beat sits a paragraph up, swap the order (CE-16).
- [ ] Are there any info-dumps (long exposition without action or dialogue)? Flag and fix.
- [ ] Is elapsed time rendered (anchored scene or textured compression) — no activity-checklist montage ("He did X. He did Y.") covering hours or days? Flag and anchor/weave.
- [ ] **Same-class bands (added 2026-10-09):** any run of ≥3 consecutive beats of one content class (survey-slice, panel readout, inventory item, frame-enumeration)? Vary the class inside the run or compress — legal-per-beat is not legal-per-run.
- [ ] Do mechanics arrive experientially — test → observe → display/books/knowledge confirms — with no rule taught by a panel/book before the world showed it? Does every mechanics beat carry its felt stake? Flag and fix.
- [ ] Does the chapter feel like a complete unit (a scene or beat that resolves while teasing the next)?
- [ ] Does every scene serve a purpose (reveal character, advance plot, build world, create tension, provide relief, plant foreshadowing, or show relationship change)? Cut or merge scenes that don't.
- [ ] Is there at least one moment the reader will remember after finishing the chapter?
- [ ] Are scene transitions smooth? (the reader knows where they are when a new scene starts — no disorientation)
- [ ] **Spatial anchoring**: does every scene open with a physical anchor — where the POV character is, what's around them, the exits/landmarks? The reader should be able to say "where we are" within the first paragraph of each scene.
- [ ] **Camera rule**: does the narration follow the POV character's gaze? Shifts of focus are mediated (eyes lift, follow, drop, slide) — the camera pans through space rather than teleporting between distant details. A wide view must be *reached* by the character's eyes, not cut to.
- [ ] **Connective tissue**: are location changes traveled, not cut? Every move between places gets a transit beat (movement + time/place marker). Never arrive somewhere new without crossing the distance.
- [ ] **New-place rule**: does every newly named place get a position + one visual detail? (The reader should be able to put it on the mental map.)
- [ ] **Focus-order rule**: when focus shifts to a new subject, do the following lines stay on it? Commentary about the previous subject belongs in the previous paragraph — never trail old commentary after a shift.
- [ ] **Establishing shot**: after every transition, is there a general outlook before details — space (width/type), crowd (density, kind, dress), light? The reader needs the establishing shot to imagine the scene.
- [ ] **Named-things rule**: is every proper name load-bearing? Only name what recurs or matters — named things get detail and a bible entry; no throwaway names.
- [ ] **Character-purpose rule**: does every roled character serve a story purpose (warden, clerk, vendor)? Cut or justify — a character who does a job must matter to plot, world, or the POV's interiority.
- [ ] **Character-appearance rule**: is the POV character's physical tag (age, build, face, hair, marks) established on-page by the end of chapter 1 and logged in their character sheet? Recurring characters get one visual tag on first appearance.
- [ ] **Motive rule**: is every action purposeful from the doer's perspective — stated or evident? Habits carry their reason; actions that fail the "why did they do that" test get cut.
- [ ] **Reaction-paired sensory**: does every significant sensory reveal arrive with the POV character's personal-level response? Show the world *through* what it does to him.
- [ ] **Emotional phrasing**: do emotional beats render through the channels the novel's checker-config/style.md pins (e.g. body sensation + concrete image + consequence + the named interior state where the config requires it — corpus order, not a canned recipe)?
- [ ] **Sense-authority**: is every revealed fact something the POV character (or the character speaking) could actually know? Never narrate a non-POV character's knowledge as fact — reveal through the POV's own read or behavior.
- [ ] Is the timeline consistent? (references to past events match the established chronology — check timeline.md)
- [ ] Is the dialogue-to-narration ratio appropriate for the genre and scene type? (action scenes need more dialogue; introspection needs more narration)
- [ ] Is the time marker clear? (the reader knows how much time has passed since the last chapter)
- [ ] If switching POV, is the transition signaled clearly? (name in first sentence, scene break, or distinctive voice)

### Step 5.2 — Pass 2: Line-Level Check (Prose Quality)

Does the prose read smoothly? Check every paragraph for:

**Grammar & Mechanics**
- [ ] No grammatical errors (subject-verb agreement, tense shifts within a sentence, pronoun clarity)
- [ ] No spelling errors or typos
- [ ] No punctuation errors (misplaced commas, missing periods, incorrect dialogue punctuation)
- [ ] Dialogue tags are correct: `"Hello," she said.` not `"Hello." she said.`
- [ ] Paragraph breaks are logical (new speaker = new paragraph, new topic = new paragraph)

**Sentence Flow & Rhythm**
- [ ] Sentence lengths track the novel's cadence fingerprint (style.md/checker-config — mean, spread, braid-vs-clip policy), not a universal mix
- [ ] No clipped/staccato runs where checker-config zones them (the banned shape + zones are the config's — e.g. low-tension stretches only, or narration outright)
- [ ] No run-on sentences that lose the reader
- [ ] No sentence fragments that confuse (intentional fragments for effect are fine — flag if unclear)
- [ ] Transitions between sentences are smooth — no jarring jumps in topic or tone
- [ ] The first sentence of each paragraph connects to the last sentence of the previous paragraph
- [ ] No awkward phrasing that makes the reader re-read a sentence to understand it

**Readability** *(each row applies only as armed by the novel's
checker-config/style.md — the config owns what counts as complex,
purple, clichéd, or over-ceiling; an inverted register waives the row)*
- [ ] No overly complex sentences where the register's simpler shape would work
- [ ] No prose past the register's ornament ceiling (per checker-config — "purple" is defined by the corpus, not by this list)
- [ ] No dead clichés per the register's own stock-phrase rules (checker-config may name its banned set; hesitation-trails/echo-texture the corpus keeps are not clichés)
- [ ] Filter-words per the config's distance/interiority rules ("she saw," "he felt" — cut where the register bans them; legal where perceiving is the point OR where the register narrates on them)
- [ ] Adverbs per the register's tag/connector economy (checker-config owns it — a corpus running "coldly replied"/"Suddenly," has adverbs as required texture, not waste)
- [ ] Verb strength per the register — no canned "weak verb" swap ("said loudly" → "shouted" strips texture where ornate tags are corpus idiom)
- [ ] **Vocabulary ceiling** — flag any word above the ceiling checker-config/style.md pins for the POV (the config owns the ceiling + its offender list; fixes use the config's own idiom — plain descriptive words under a plain ceiling, taught glosses where it allows)

**Repetition & Redundancy**
- [ ] No repeated words within the same paragraph (unless deliberate for rhythm/emphasis or corpus texture per checker-config — echo-replies/ritual phrasing the register keeps are exempt)
- [ ] No repeated sentence structures (three sentences in a row starting with "She" or "He" — unless the register runs litany/parallelism as texture)
- [ ] No repeated information (telling the reader something they already know)
- [ ] No redundant phrases ("nodded her head" → "nodded," "shrugged his shoulders" → "shrugged")
- [ ] No echo words per the register's repetition rules (corpus-kept echoes exempt per checker-config)

**Clarity**
- [ ] Every sentence is clear on first read — no ambiguity about who is doing what
- [ ] Pronouns have clear antecedents (the reader knows who "he" or "she" refers to)
- [ ] Action sequences are easy to follow (the reader can visualize what's happening)
- [ ] Dialogue attribution is clear (the reader knows who's speaking without counting lines)
- [ ] No metaphors or similes that require the reader to stop and parse — legibility stands; *which* comparison pools are legal is the register's (checker-config)
- [ ] No words with misleading in-world double meanings (e.g., "bare hands" where "bare" could read as *unmarked* vs. *ungloved* — if a word collides with a world rule, disambiguate it)
- [ ] Vocabulary level matches style.md — if the fingerprint says plain English, flag ornate words; names should follow the style's naming convention (functional/self-explanatory vs. ornate)
- [ ] No confusing spatial/direction words that imply geography that doesn't exist (e.g., "uphill/downhill" in a flat city, "north" without established orientation)
- [ ] No internal contradictions within the scene — details that fight the established scene state (e.g., "hood up against weather that didn't exist" while it's raining and the POV is hooded)
- [ ] Similes and idioms parse on first read per the register's comparison rules (checker-config owns concrete-only vs. lyric-legal)
- [ ] Lists use commas for pacing, not stacked "and" (except deliberate triads for rhythm)
- [ ] **Physical plausibility**: objects and bodies behave the way they physically can — a boy can't hide between roof tiles (use the roof's edge), a hand can't reach what geometry forbids. If a mechanism wouldn't work in the real world, rewrite it with something that would.
- [ ] **Skill provenance**: does every skill/habit have a plausible source? (A researcher mother doesn't teach roof-work; a gutter orphan's street skills are self-taught.) Check habits-and-tells.md's source rule.
- [ ] **Rename sweep**: after any rename or change, are ALL references updated — including dialogue, earlier scenes, and bible files? Stale names survive edits; grep for the old term before calling a revision done.

**Named-vs-Shown (line-level — the novel's config owns the split)**
- [ ] Emotions render per checker-config/style.md's interior rules — where a named-interior quota is pinned, named tells are REQUIRED at its floor (a bare label alone still fails); where naming is banned, the physical channel carries it
- [ ] Character traits land per the register's stated-vs-shown rules (a didactic corpus may state-and-confirm; a restraint corpus demonstrates only)
- [ ] Relationships render through interaction — the degree of explicit naming is the register's (didactic registers name what loaded beats meant)
- [ ] The setting is experienced through the character's senses, not described from a distance

- [ ] **In-POV naming**: narration uses the POV character's own names for people and things (their own word — not the card's registry label; the guild — not its formal name). Bible labels are for the bible; the page speaks the character's language.
- [ ] **Markup**: dialogue/interiority marks + speaker-tag convention per `story-bible/checker-config.md` — never mixed; the config's ASCII-quote rule enforced.
- [ ] **Tic check**: flag any construction used past the cap checker-config/tics.conf pins (default 3+ in a chapter where unpinned — "the way X did," "as if," "like a," dash inserts; corpus-kept ritual texture exempt). A repeated construction past the config's cap is a tic, not a style. **Semantic devices count toward the same budget (added 2026-10-09):** a deferral catchphrase, ritual phrase, or repeated gambit accrues the tic even when the syntax varies — the accumulation is the tic, not the construction. Count semantic family members, not regex hits. Antithesis-family budget is whatever checker-config pins (e.g. ≤1 per chapter where capped); over-budget instances rewrite to what the thing IS.
- [ ] Habits match `story-bible/characters/habits-and-tells.md` — recurring behaviors appear consistently and carry their logged reasons; new habits get logged after the chapter.

### Step 5.3 — Pass 3: Style Consistency Check

- Load style.md and compare:
  - Tense (past/present) — consistent throughout
  - Person (1st/3rd) — consistent throughout
  - Sentence length distribution — matches the style fingerprint
  - Dialogue-to-narration ratio — matches the style fingerprint
  - Vocabulary level — matches the style fingerprint
  - Paragraph length — matches the style fingerprint
  - Chapter structure — matches established patterns (cold open? flashback? in-media-res?)
- Flag any deviations and fix

## Check Output

After all three passes, generate a report:

```markdown
# Chapter [X] — Reader Experience Check

## Pass 1: Macro
- [ ] Emotions match plan: [pass/fail — details]
- [ ] Opening hook: [pass/fail]
- [ ] Ending hook: [pass/fail]
- [ ] Info reveal: [pass/fail]
- [ ] Sensory anchors: [pass/fail — count per scene]
- [ ] Voice consistency: [pass/fail]
- [ ] Pacing variety: [pass/fail]
- [ ] Payoff density: [pass/fail — mid-chapter payoff beat(s) named]
- [ ] Turn earned: [pass/fail]
- [ ] Composition engines: [pass/fail — engines fired, dead zones, unfelt landings, and-then joints]
- [ ] Info-dumps: [none found / found at paragraph X — fixed]
- [ ] Complete unit: [pass/fail]
- [ ] Memorable moment: [yes/no — what it is]

## Pass 2: Line-Level
- Grammar errors found: [N] — [fixed/flagged]
- Flow issues found: [N] — [fixed/flagged]
- Readability issues found: [N] — [fixed/flagged]
- Repetition issues found: [N] — [fixed/flagged]
- Clarity issues found: [N] — [fixed/flagged]
- Named-vs-shown violations (per checker-config's pinned convention): [N] — [fixed/flagged]

## Pass 3: Style
- Tense: [consistent / deviation at paragraph X]
- Person: [consistent / deviation at paragraph X]
- Sentence length: [matches / deviation]
- Dialogue ratio: [matches / deviation]
- Vocabulary: [matches / deviation]
- Paragraph length: [matches / deviation]

## Overall
- Status: [ready / needs revision / needs rewrite]
- Issues fixed: [N]
- Issues flagged for author review: [N]
- Reader experience score: [see the mandatory READER SATISFACTION
  block — /100, evidence-cited]
```

## Reader Satisfaction Score (author-locked 2026-09-27 — MANDATORY; self-estimate only — amended 2026-10-08)

**This is a self-check, not the verdict** — the authoritative score is
filed post-gate by story-scorer (a fresh-eyes subagent, into
`work/chapters/ch-NNN/score.md`). Write this estimate anyway: the
scorer's calibration tail reads the divergence — a self-score that
runs hot vs the independent read is itself diagnostic signal.

Every chapter delivery ends with a scored report — **out of 100** —
built from validated reading psychology, not vibes:

| Dimension | Pts | Grounded in |
|---|---|---|
| **Transportation** — sensory anchoring, scene presence | /10 | Green & Brock: narrative immersion predicts enjoyment |
| **Curiosity gap** — a priced need-to-know | /10 | Loewenstein's information-gap theory |
| **Emotional impact** — the spike at felt size | /10 | affect intensity + embodiment |
| **Emotional contrast** — peaks on a floor, not monotone | /10 | affective pacing / hedonic contrast |
| **Character bond** — recognizability + interiority | /10 | parasocial attachment / identification |
| **Payoff delivery** — mid-chapter reward + hook | /10 | reward anticipation (the serial dopamine loop) |
| **Peak-end** — the peak lands + the last line lingers | /10 | Kahneman's peak-end rule |
| **Direction felt** — the POV's striving is legible | /10 | self-determination (agency/competence read) |
| **Tension pacing** — varied pressure, no sag | /10 | excitation-transfer / suspense pacing |
| **Prose fluency** — zero-friction reading | /10 | processing fluency → liking |

Scoring rules: each dimension scored with a one-line evidence cite —
never "fine." A 7 is competent; 8+ is memorable. **<80 = revise before
delivery is final.** Report format:

```
READER SATISFACTION — ch.NN: XX/100
<dimension>: <score> — <one-line evidence>
...
```

The scored block is written into `notes.md` at delivery — a chapter
whose notes.md lacks the `READER SATISFACTION` block has a dropped
mandatory step (ch-002 shipped without it; the scorer's calibration
caught the absence). Tooling recommendation: the mechanical gate can
grep `notes.md` for the block header.

## Sync stamp (mandatory — author-locked 2026-09-27)
The post-chapter sync isn't done until `ch-NNN/notes.md` carries the
SYNC STAMP — one line per tracker (`updated` / `unchanged (why)`),
covering the full tracker list from chapter-pipeline.md's GATE STACK.
A chapter without the stamp isn't delivered.

## Chapter Output

```
work/chapters/ch-X.txt   — the chapter draft (plain text — chapters are
                           written and kept as .txt, platform-ready)
work/chapters/ch-X/      — EVERYTHING else lives here (author-locked
                           2026-10-03): only the .txt sits outside
  outline.md      — the chapter outline (plan.md, or arc/phase outline)
  plan.md         — the locked plan (chapter-planner output)
  engines.md      — the Step 0.9 scene-engine declaration: per-scene
                    engine cards + CONSTANTS + TELL-POOLS (added
                    2026-10-08 — the artifact checkers audit against)
  register-diff.md — the Re-read 6 corpus side-by-side (mandatory where
                    style.md cites a reference text — added 2026-10-08)
  notes.md        — reader experience check results, style check results, flags
  rereads.md      — the Step 4.5 self-revision receipts (one block per
                    pass — added 2026-10-11)
  render-pack.md  — the renderer's surface spec (present when the
                    render part ran — added 2026-10-14)
  loads-used      — the mandatory load log (PRE-LOAD rows + used-at/skipped)
  claims-ok       — history-claim reconciliation (each flagged claim traced)
  beats-ok        — action-compression reconciliation (each flag's verdict)
  summary.md      — 3-5 sentence chapter summary (for long-range context)
  bible-updates.md — any new bible entries or changes needed
```

## Chapter Summary (for long-range context)

After writing, generate a 3-5 sentence summary covering:
- What happened (plot)
- What was revealed (information)
- What the emotional arc was (emotions)
- What was set up (foreshadowing)
- What the cliffhanger was (hook)

Save to `story-bible/chapter-summaries/ch-X.md`. This is what the AI reads for long-range context
instead of full chapters.


### Step 5.4: Chapter-gate (mandatory — author-locked 2026-10-04)

The writer never checks its own draft beyond the steps above — the
six re-reads (4.5), the earned-page audit (4.7), and the three
reader-experience passes (5.1–5.3). All further verification hands off
to **`.devin/skills/chapter-gate/SKILL.md`**,
the master check: it arms the gates from checker-config + checks.conf,
runs the mechanical tool, fans consistency / prose-integrity (one
reader running the nitpicker → dialogue → emotion passes — all three
ledgers filed) / pipeline-integrity out to independent hostile
fresh-eyes subagents (+ refiner when its triggers fire; story-health +
bible-audit on phase-boundary/halfway triggers only), tallies every
finding into `work/chapters/ch-NNN/audit/`,
applies fixes, and runs the mandatory recheck loop until a full pass
comes back with zero new findings and zero regressions.

What this replaced (2026-10-04): the writer-side invocations of
dialogue-check, the scene-clock spot-check, nitpicker, structured-fix
routing, the conditional refiner pass, and the compliance report —
all now run inside the gate, where every check is a fresh-eyes
subagent, every finding lands in a ledger file with a fix-direction,
and nothing resolves as "flagged, noted." A chapter is not delivered
until the gate's consolidated report says SHIPS.

**Scene-clock + resource spot-check (still mandatory — pre-gate):**
confirm scene times/weather/light agree with the chapter's clock and
the calendar's season; every spend has a ledger row and every gain
will get one at sync. Two lines in the report —
`scene-clock: PASS` / `resources: PASS` — before the gate runs.

**Ask-first handoff (author-locked 2026-10-14 — pipeline parts):** the
writer's part ends at the delivery block — draft + sync manifest +
the report. The gate is the *next part*, not the next step: **ask
"Run the chapter-gate?"** before invoking it.

- **Yes** → invoke `.devin/skills/chapter-gate/SKILL.md` with the
  chapter folder as context.
- **Anything else** → stop and report state: draft + sync filed at
  `work/chapters/ch-NNN/`, gate pending, resume with "gate ch.N".
  A declined gate leaves the chapter **undelivered** — the ask moves
  the *when*, never the *whether*: a chapter is not delivered until
  the gate's consolidated report says SHIPS.

### Step 5.5: The revision-propagation rule (mandatory — added
2026-10-09, learned from ch-002's escape set)

The gate covers the draft it was shown. **Any text changed after the
gate's last full pass — a score-redo edit, an author tweak, a
post-refiner touch — re-enters through this rule**, because fixes and
revisions breed their own faults and stale evidence (ch-002: the
CS-18 fix added a corpus-banned line no check re-ran; the 83→92
revision left engines.md contradicting the shipped text and trackers
recording the pre-revision close — which is what ch-003's plan then
inherited as M1).

1. **Delta re-hunt** — the changed surface re-runs the check-types it
   can interact with: register-card banned shapes, never-words,
   vocabulary ceiling, POV/knowledge walls, canon nouns, panel-render
   byte-matches, the ±15-line adjacency hunt (gate Step 5's own rule —
   it applies to post-gate edits too). **Then re-run
   `work/tools/chapter-check.sh <chapter>.txt` (added 2026-10-11 —
   the CITE layer is the instrument: a post-edit stale quote in
   claims-ok/regdiff/beats-ok only surfaces when the script runs,
   and nothing else schedules it). Every new `!` row gets a
   disposition in the same pass.** "The fix landed" is not the
   check; "what did the change break" is.
2. **Evidence-artifact sweep** — a revision sweeps every companion
   artifact that cites the changed text: notes.md claims, engines.md
   manifest, render-pack.md surface rows (when present — a revised
   scene's paint/blocking/states must still match), claims-ok /
   beats-ok cites, bible-updates.md. **Cites
   carry quote-anchors, not bare line numbers** — a line-number-only
   cite dies on every revision; an anchored cite can be grep-verified
   stale in one pass. Any cite whose anchor no longer matches the
   shipped text gets corrected or struck in the same pass.
3. **Tracker-invalidation queue** — the revision names which synced
   rows its delta invalidates (state-board positions, chapter
   summary's quoted lines, engines/claims declarations, lookahead
   numbers, emotional-map's quoted close). Correction rows land at the
   next sync — and the revision's notes section lists them so the next
   chapter's planner never inherits pre-revision state. **A revision
   that changes the chapter's close, its on-page numbers, or who did
   what is never allowed to leave the old record standing.**
4. **Plan-delta honesty** — a post-score revision that departs from
   the locked plan (a scene added, a close changed, a constant
   renumbered) logs the departure in the plan's `## Deviations vs
   brief` / a `## Post-gate revisions` note — the plan stays the
   record of intent; the revision note is the record of what shipped.


## Emotion-check (author-locked 2026-09-26 — MANDATORY PASS)
Runs inside the chapter-gate (Step 5.4 owns invocation — procedure
lives in `chapter-gate/SKILL.md` + `emotion-check/SKILL.md`). A FLAG on
any dimension (depth / axes / glimpse / teen-register / variety) is a
gate finding — dispositioned and rechecked there, not here.
Emotionally flat chapters do not ship.


## Power-sourcing check (author-locked 2026-09-26)
Any skill, spell, technique, or power appearing on-page — cast,
copied, derived, trained, or merely named — must trace to its locked
card (`powers/abilities/<name>.md`, or the `powers/<system>.md` card
it lives under). Copy/scavenged powers especially: pull the visual +
cost + limit from the card, don't invent surface details on the fly.
Unsourced = flag — escalate to ability-forge before drafting the
beat; never guess a mechanism mid-draft.


## Progression fidelity on-page (canon lock 2026-09-26)
- Skill level-ups change *execution* (cleaner/cheaper/precise), never
  add features. No "+STR" or stat pop-ups from skills — stats only move
  via shown training or profession levels.
- Skill-power on-page must respect stats: a Legendary move in weak
  hands fizzles — write the shortfall when stats can't carry the move.
- Fusion/evolution moments are rare landmarks — never casual.


## Life-glimpse format (author-locked 2026-09-26; fence convention corrected 2026-10-08; novel-scoped 2026-10-11)
Glimpses are micro-POV scenes, NOT captions — **≥1 every 2–3 chapters** (author-locked cadence, unless the novel's checker-config re-pins or waives it):
- Format: the fence convention the novel's checker-config markup
  section pins — default the named open fence `*** <Name>'s POV ***`
  (anonymous owners take a role-name) with a bare `***` line closing
  the block. A novel pinning a different glimpse/fence convention
  follows its config. The FIRST paragraph
  must establish the location or the person (anchor-object, place-
  detail, or voice-tell) — the reader should know whose ground this is
  within two sentences. Never the word "glimpse" on-page.
  (AGENTS.md carries the default convention; checker-config.md wins
  where they differ.)
- **Minimum 3–4 paragraphs** — a complete moment: the character's
  action/situation → their own emotional weather → a landing beat.
- Register matched to their card; content = their OWN life (not
  MC-adjacent surveillance of them).


## Chapter header (author-locked 2026-09-27 — convention)
Title every chapter `Chapter N — <title> (arc.phase)` — the phase tag
is derived from phases-overview, not guessed. Wrong tag = the chapter
was planned against the wrong phase's obligations.

## No contractions (author-locked 2026-09-26 — hard gate)
Subject-contractions expand — *she is, it is, I have, I will,
they are, you would*. **Negative auxiliaries stay contracted** —
*don't, won't, can't, didn't, isn't* keep their natural shape.
Apostrophes survive for true possessives (*the wall's top*,
*the ledger's margin*) and *o'clock*. Applies to narration, interiority,
dialogue, and panels.
**Novel-scoped (added 2026-10-08):** this gate arms only where the
novel's `checks.conf` sets `SUBJECT_CONTRACTIONS_BAN=1` or its style.md
pins a formal register. A novel whose style.md frees contractions
(casual/corpus register) overrides this section — read the novel's
config before applying; a no-contractions habit in a contractions-free
novel is itself drift.

## Vocabulary ceiling (author-locked 2026-09-26 — hard gate, novel-scoped)
Draft inside the register ceiling style.md + checker-config.md pin for
the POV — the ceiling, its offender list, and its fix-idiom all live
in the novel's config, not here. Where the config pins a plain
ceiling: if a common word exists for a thing, the common word goes on
the page; the banned set is the config's (e.g. architectural/literary
register terms), narration fixes use plain descriptive words or a
taught in-context gloss, and slang/dialect policy is the config's.
Where the config pins an ornate/technical ceiling, that bar applies
instead. Cards/ledgers may be technical; prose follows the pinned
register. Test: the POV's mouth or the cast's driest transactional
voice — if neither would say it, narration doesn't. The nitpicker
hunts register drift line-by-line as a mandatory gate.

## Direction gate (author-locked 2026-09-27 — hard gate)
Before drafting, read `direction-ledger.md`: the chapter must advance
a logged direction for at least one main character — usually the MC's.
**The chapter's open and close must not be the same state.** The MC's
scenes carry the direction audibly (what they're building toward — the
intel, the answers, the climb); glimpse-scene owners act on
*their* logged wants, not on MC-adjacent atmosphere. A chapter that
only spends days is a rewrite, not a draft.

## Same-breath self-negation (author-locked 2026-09-26 — hard gate)
A sentence may not assert a claim and rewire it with a qualifier in
the same breath unless the qualifier carries the *concrete
difference*. Scalar qualifiers (*for real, really, properly, that
counts, that mattered, actually* — illustrative family, not a banned
list; the novel's checker-config owns any word-level ban) after a
stated claim read as the prose contradicting itself — "first time it
was for real" following
"used it once before" makes both halves false to the reader. The
fix is always the same: name the difference. Stakes changed, object
changed, who's watching changed — put the fact on the page, not the
volume knob. "I used it once for scraps; tonight it carries
something hunted" — the reader feels the escalation because the
*facts* escalated.

## Emotional intensity floor (author-locked 2026-09-26 — hard gate, novel-scoped)
Emotions render at their felt size — never muted, never merely
referenced — at whatever intensity floor the novel's
style.md/checker-config pins (a hot register pins ≥1 spike per
chapter — the feeling overloading the body; a measured register pins
its own bar; unpinned = felt-size only). Intensity is not shouting —
a quiet emotion carries full weight when its stakes are felt at
actual size. ALL characters reach scene-voltage when their moment
warrants it: NPC weather burns under flat faces,
glimpses run at full emotional voltage. **Every character's emotion
must also render in the register their card pins — age × experience ×
goals × current state.** A child emotes unmediated and immediate; an
adult prices and delays; a survivor reads danger into everything. An
emotion rendered off-age or off-experience for its owner = a rewrite,
same as a muted one. If the POV's register carries a
mask, it must cost AND sometimes crack — a mask that never slips is
armor, not a person.
Peaks need floors: one-two peaks against a quiet floor, never a
monotone scream; and big emotions leave residue (shaking hands,
wrong laughter, sleep that won't take) — an emotion that vanishes
at the scene-break was performed, not felt. **High emotion demands
explanation proportionate to its size per the novel's interiority
rules** — the stakes, the history, the cost (the config owns whether
that accounting renders as marked interiority, braided monologue, or
physical channel). An unexplained spike is noise; an explained
one is experience. **Peak-proportionality (added 2026-10-09):** the
chapter's highest-stakes beat renders at or above the concrete-density
of its quiet beats — the largest moment may not carry the vaguest
sentence. Where a quieter beat got the file's sharpest image, the
peak's render is under-spent: re-render the peak, don't demote the
quiet line. Chapters under the novel's pinned floor do not ship.

## No-abstraction rule (author-locked 2026-09-26 — hard gate)
Every line renders the concrete: bodies, textures, distances, objects
doing work, specific verbs. Banned: named-emotion summaries, category-
nouns standing for the thing, aphorism-enders, and interiority blocks that
describe a feeling's shape instead of doing the concrete reckoning.
The nitpicker hunts this line-by-line as a mandatory gate — a chapter
with abstraction drift does not ship.
**Novel-scoped:** the gate's reach is set by the novel's
`checker-config.md` + `style.md` — a novel that waived named emotions
keeps this gate against aphorism-enders, category-nouns, and
metaphor-stacks only. Always read the novel's scope first.

## Action-density mandate (author-locked 2026-09-26 — HARD GATE)

Load-bearing actions (the climb/crossing/fight/chase/theft/drop the
scene exists for) must render at **sequence length** — approach,
contact, micro-beats (hands, feet, breath, weight, tools, terrain,
timing), cost, result — at the length checker-config pins (default
≥3–4 paragraphs where unpinned). One-line compression of
a load-bearing action = rewrite, not polish. Compression is legal only
for transit and routine the scene isn't about. If the POV owns a skill
that governs the action, the skill's texture surfaces in the moment
(trained grip, practiced timing, the body's own rhythm) — not only in
the status block. Test: a reader must be able to replay the action
physically from the text.

