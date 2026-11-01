---
name: chapter-writer
description: >-
  Write a full chapter draft from a locked plan or outline — the forge's most
  important step. Loads canon state first (Step 0), locks assets, mechanics,
  and constants (Step 0.5), declares each scene's engine — want, friction,
  turn, cost, question, beat-manifest (Step 0.9) — drafts one engine at a
  time at full effective density — an attention hierarchy, not a flat
  mandate (Step 0.75), then self-revises through four receipted
  re-reads (Step 4.5 — writer-runlog.md's `## rereads` is the evidence) before the
  self-audit and the chapter-gate handoff. Use for "write chapter",
  "draft ch.N", "write the chapter", "chapter writer".
---

> **Contract header (added 2026-11-10):** this file is a PROCEDURE — inputs,
> steps, filed outputs, hard gates. Doctrine (why the steps work) lives in
> `reference-library/` and `.devin/skills/_shared/` — cite it, don't paste it.
> A rule that accretes here without an enforcement row in AGENTS.md's gate
> contract is a convention — name it so or delete it (the new-rule protocol).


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
> `prose-craft/line-craft.md` (the ordered line sweep — the
> nitpicker's pass list inside the gate),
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

- **Chapter number · POV character · Location** — voice profile,
  emotional matrix, location card load from the bible.
- **Plot beats · Emotional arc · Reveal plan · Cliffhanger/hook ·
  Opening** — all from `work/chapters/ch-NNN/chapter-spec.md` when a locked
  plan exists (chapter-planner); planless drafting picks them in
  Steps 1/4.
- **Target word count** — `WORD_FLOOR`/`WORD_HARD_FLOOR` from the
  template-resolved `checks.conf` + style.md's length rule + the
  plan's `Target length`; no engine default — ask if none are set.
- **Style reference** — style.md incl. the numbered rules (hard gates,
  checked at delivery) + the REGISTER LOAD corpus when cited.
- **Previous chapter's closing emotion** — the opening continues,
  contrasts, or transforms it.
- **Chapter title** — 3 options.
- **Recap line · POV transition · Time marker** — re-anchor fast:
  where we left off, whose head (name in sentence one if switching),
  how much time passed.
- **Chapter type** — default standard; **interlude** (side POV /
  in-world document / meanwhile) needs a hook and a turn, serves the
  main plot from an angle, max ~1 per 10 chapters and never two
  running.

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
        audit.md + score.md weakest-3, each with the counter
        this draft applies — e.g. "semantic antithesis (×5 last
        chapter): zero — narration renders what the thing IS;
        name-registry leak (×3): every spoken/narrated term checked
        against narration-names.md at draft-time, not at gate">
        — a flagged class that recurs UNADDRESSED is a pipeline-level
        failure, not a chapter fault; "none (first chapter / TALLY
        clean)" is a legal row only when true
SHAPE: opens=<opening>, macro=<form>, closes=<closing>
       — checked against chapter-shapes.md (macro <3x run, closing <2x run)
PLAN: locked plan at work/chapters/ch-NNN/chapter-spec.md — or
      "none (author-waived <date>, W-NN)" recorded here and in
      loads-used — the waiver cites its waivers.md row (Waiver
      Discipline, AGENTS.md; the cost gets stated before it's
      accepted: a planless draft has no pinned constants, no engine
      manifest, no plan-gate).
      Planless drafting is the author's explicit waiver; it still runs
      Steps 0–5 in full and the director brief is NOT waivable.
PACK: the renderer's surfaces at work/chapters/ch-NNN/chapter-spec.md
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

- **chapter-spec.md** (mandatory when it exists) — the renderer's surface
  spec: the draft renders its declared rows, never re-invents them. A
  pack row cut consciously is dispositioned in writer-runlog.md's `## notes`; a surface
  invented over the pack is drift. Pack-vs-plan conflicts escalate.
- **state-board.md** — per appearing character: position, condition
  (active injuries/limits), carrying, knows/doesn't-know. Plus
  **Residue** (last chapter's emotional carryover — acknowledged
  on-page), **Off-screen** paragraphs for returning NPCs (they moved
  while away), **Resources** (spend only what's logged).
- **callbacks.md** (if it exists) — echo-able moments/lines/objects;
  0–2 per chapter, best inverted; mark paid echoes in sync.
- **ledger.md** (if it exists) — purse + world prices: can't spend
  what isn't logged; meaningful purchases are beats, not lines.
- **b-plots.md** (if it exists) — secondary storylines due a touch,
  surfaced via **ripples** (the plot's motion as evidence — anywhere)
  or **cutaways** (`***`-fenced scene in the novel's narration
  register — person/tense per checker-config, ≥half-chapter, in the
  POV's low-load stretches never mid-tension, opens on the other
  character's ground with their agenda running, max 1–2, must feed
  the main plot).
- **relationship-map.md** — current feelings per pair; interactions
  match them or the change is shown. **Numeric edges:** −100…+100 per
  direction + emotion palette — scenes draw only from that edge's
  emotions at that intensity (matrix in emotional-map.md); every
  interaction moves a number, deltas logged in sync.
  **Per-character files:** `relationships/<name>.md` per named
  character — voice fingerprint, agendas, unsaid, touch register,
  soft-side pairings. Soft-side scenes run unhurried; a soft beat
  lands at paragraph scale (≥1 full paragraph or real exchange).
- **emotional-map.md** — cast emotional registers (shown face / real
  weather / signature tell) + body channels: same emotion, same
  intensity, different hands.
- **progression-log.md** — current abilities, limits, resources; no
  unlock-unused, no spend-unlogged.
- **Knowledge matrix** (in state-board.md) — the POV thinks/acts only
  on its Knows list.
- **reveal-plan.md** — what may be revealed, what stays hidden, what's
  due for payoff.
- **chapter-pipeline.md** — what this chapter owes: beats, open
  threads, standing rules — deliver or consciously defer (and say why).
- **pending-ledger.md** — owed items (F-ids), chapter pendings,
  flagged decisions: what the chapter's *allowed* to carry; mark
  paid/opened in sync.
- **lookahead.md** — the far-horizon radar: what must be seeded *now*,
  deadlines; shapes what the chapter plants, not just delivers.
- **growth-ledger.md (author-locked 2026-10-06)** — the running
  micro-growth record: growth is resumable, never re-earned or
  unearned silently; GROWTH declaration serves this phase's row;
  post-sync appends.
- **calendar.md + timeline.md (mandatory, author-locked 2026-09-29)** —
  the in-world clock: the chapter's date sits inside the chronology;
  ages derive from `Born:` + current date; a chapter without a dated
  calendar row fails the hard gate.
- **reference-library INDEX check (mandatory):** grep
  `reference-library/INDEX.md` for the chapter's domains BEFORE
  drafting — lift stocked detail, lightly renamed; log shelves used.
- **Event-bank render loads (conditional, added 2026-10-11):** a typed
  supply in the plan/brief renders per its bank entry — beat-shape is
  the spine, failure modes are constraints: conflict →
  `power-systems/conflict-taxonomy/`; edge-event →
  `relationships/relationship-taxonomy/` (one said-thing per fight,
  the gap-beat, sacrifice residue); comedic → `story-craft/comedy/` +
  `joke-mechanics.md` (wrong-lane joke = out-of-character fault;
  stakes-preservation law binds comic beats in tension scenes);
  org type/event → `org-craft/` (scale ladder + organ systems as
  render constraints; insta-loyal court, frictionless scaling, walls
  that never matter are draft-faults).
- **Register corpus load (mandatory where style.md cites a reference
  text — author-locked 2026-10-08):** open the corpus chapters AND
  `_register-card.md` BEFORE any prose — register is a
  generation-time input; a corpus first met at audit time finds only
  its own drift. Corpus rows land in loads-used — a register claim
  without a corpus row is unverified.
- **Recurring-entity card gate (author-locked 2026-09-26 — HARD
  STOP):** every named/recurring entity carded at ≥ needed depth
  (low→med, med→full — build ONE TIER deeper) or STOP — flag and
  forge the card first; never write entity cards by hand.
- **Backstory sourcing (mandatory, author-locked 2026-09-26):** any
  backstory on-page pulls its TYPE from
  `reference-library/characters/backstories-and-interiority.md`,
  re-skinned — never invented flat; card internal-thought lines may
  echo in marked interiority when the wound speaks.
- **Emotion sourcing (mandatory, author-locked 2026-09-26):** every
  emotional beat pulls from `emotions/emotion-types/*` — 2–3 channels
  max per beat, varied across chapters; the POV applies the
  style.md/checker-config register pin. Uniformity = flag.
- **themes.md** — each chapter echoes ≥1 thread through image/choice
  (never stated); dark-mirror beats render uncomfortable.
- **maps/** — travel/new location: the relevant cells, exits, times.
- **org-board.md** — if orgs involved: state, membership, resources,
  operations.
- **world/tech-tree.md** — if tech touched: what exists, tier, builder.
- **characters/habits-and-tells.md** — recurring habits appear
  consistently, with their logged reasons.
- **established-facts.md** — asserted prior history ("a dozen times,"
  "always," "used to") must trace to a row BEFORE drafting —
  unplanted history can't be claimed.
- **Voice + Personality Specs (mandatory, author-locked 2026-09-30):**
  every character with speaking lines or a `***` block loads
  `relationships/<name>.md ## Voice Spec` + `characters/<name>.md ##
  Personality Spec` where they exist; a spec-less speaker loads their
  card + fingerprint and the gap is flagged — the flesh check decides
  if the role demands the forge first.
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
- **Convention lock (added 2026-11-09 — the ch-008 escape set; folded
  into writer-runlog.md 2026-11-10):** the conventions the draft will
  apply are DECLARED before prose, to `writer-runlog.md`'s
  `## conventions` section — the registry naming map (every named
  entity → the pinned narration-form it carries this chapter + carrier
  state), the custody map (which copy/party holds which version of a
  record or object when copies disagree), the named-interior count vs
  the config floor, per-speaker never-words, and the tic-counts the
  config caps. NAMING_GATE mechanically enforces the naming map; the
  checkers diff the rest — a receipt that asserts what the draft never
  applied is a fabricated claim (pipeline-integrity's hunt). Format:

  ```
  ## conventions — ch-NNN (writer convention lock)
  narration-names @ <line-count at lock-time>   # the registry version
    the lock read — the gate diffs this against the live file; a moved
    registry means a pin landed mid-cycle and the lock is stale
  naming-map:
    <entity> → <pinned form used> — landed | metonym | lands-this-chapter
  custody:
    <record/object> → held by <who>; the other copy holds <state>
  interior: <N named interior states> (config floor: <M or unpinned>)
  never-words: <speaker> clean | <N hits — disposition>
  tics: <capped family> x<N> (cap <M>)
  ```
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
  exists. The resolution lands in writer-runlog.md's `## notes` as
  `entity-flesh: PASS (N carded: <names>) | deferred: <name> (author)`.

  **When `chapter-spec.md` exists (added 2026-10-14 — the render part
  ran):** the flesh-check reads the pack's Touch-Manifest + Forge-Flags
  instead of re-deriving the entity list — every manifest row must be
  `carded/rendered/invention-logged` at ≥ needed depth or carry a
  deferred-with-reason; a `NEW` row that shipped no card and no deferral
  is the same hard block. The pack's canon-sweep and write-back log are
  allegations to spot-verify, not evidence (hostile posture).

## Step 0.75: Prose Craft Rules (apply through the whole draft)
**Config sovereignty (added 2026-10-11 — read first):** every craft
rule in this step is a DEFAULT. The novel's `style.md` +
`checker-config.md` own the register — banned/required constructions,
caps, marks, tags, cadence, named-vs-shown policy, vocabulary ceiling,
ending rule — and may waive a rule or INVERT it. The doctrine files
cited are craft theory scoped by the config; where anything below
conflicts with the pinned register, **the config wins**. Structural
mechanics (engine cards, causal chain, load discipline, canon
fidelity) are not style and are not waivable.

### Locked rules (native — full text is the law)

- **Entity trait-quota (author-locked 2026-09-27 — hard gate):** every
  named entity on-page gets **concrete traits, not a name** — appearance,
  texture, scale, wear, smell, the distinguishing mark. A character
  introduced and never physically rendered = FAIL. *(Scope: concreteness
  — physical facts a reader could draw from — not ornament.)*
- **POV discipline (merged from pov-manager 2026-10-07 — hard rules):**
  one head per block (a `***` glimpse is its own head with its own
  register); the POV references only what it learned on-page or per
  card (knowledge matrix + pov-map.md); transitions signal whose head
  within the first paragraph; the identifiability test — a block read
  nameless must still sound like its owner.
- **No comparison-abstraction (author-locked 2026-09-27 — hard ban,
  novel-scoped):** where checker-config arms it, no describing a thing
  by comparing it to a generic category ("he was x just like how the
  gutter is x") — the thing renders itself. Mechanical where armed;
  nitpicker hunts soft cases.
- **Register ceiling on the POV's lexicon (added 2026-10-09 — third
  strike):** at PD4–5 narration borrows the character's lexicon inside
  the corpus ceiling — a term the register wouldn't produce lives in
  marked speech/mutter or gets translated, never free narration. The
  character may think it; the narrator may not say it plain.
- **New-element context (webnovel exposition):** a new thing gets the
  standard introduction — what it is, how it works, how it feels to
  the POV, why it matters to him — in 1–3 sentences inside the action.
- **Why-on-page (author-locked 2026-10-01):** a line that would make
  the reader ask "how/why is this so?" gets answered in one plain
  sentence at first touch. Every new object: **object → position →
  details** — what it is + where it sits before how it looks; gloss
  jargon visually on first touch.
- **Descriptive over abstract (novel-scoped):** render the concrete
  thing, not the category; judgments arrive through physical detail
  and decision. Where style.md pins a named-interior quota, named
  tells are REQUIRED at its floor — the ban is on *bare* naming; where
  naming is banned, the physical channel carries it.
- **Time-passage renders as scene or texture, never checklist
  (author-locked 2026-10-06):** hours/days get an anchored scene or a
  running texture thread — a stretch enumerating activities one line
  each is a montage-trap flag.
- **Mechanics arrive experientially (author-locked 2026-10-06):** a
  mechanic the POV hasn't met is discovered through the body — test,
  observe, feel — and a display/panel/book confirms AFTER; every
  mechanics beat carries its felt stake (cost, want, the face it
  lands on).
- **One breath, one fact (added 2026-10-09 — novel-scoped):** 3+
  distinct new facts in a sentence = a packing fault under a
  tight-parse register — split or dramatize. Inherited knowledge
  arrives through a rendered test or use, never a summary brief.
- **Character-lock guard for system chapters (author-locked
  2026-10-06):** in waiting/farming/economy/system stretches the
  System provides plot and the character's flaws/fears provide story
  — the novel's Author Directives own the specifics. A POV who only
  optimizes reads as a project manager.
- **Antithesis is a rationed device (author-locked 2026-10-06 —
  novel-scoped):** "not X but Y" family — capped at whatever
  checker-config pins; over-budget instances rewrite to what the
  thing IS.
- **Sentence rhythm matches tension (author-locked 2026-10-06 —
  novel-scoped):** where checker-config zones it, combine inside the
  pinned zones (and/but/as/while, participial phrases, varied length);
  ultra-short spends where the register says it hits.
- **Emotional phrasing order:** body sensation + concrete image +
  consequence + the named state where the config requires it —
  corpus order, not a canned recipe.

### Doctrine-sourced rules (locked — the file carries the full text)

- **Descriptive density — the attention hierarchy** →
  `narrative/scene-craft.md` §4: lavish the turn/spike, sketch transit;
  density = facts-per-paragraph, never imagery-per-sentence; corpus
  texture is the ceiling. Enrich by the discriminating detail, ≥1
  non-visual sense per scene, human comparators.
- **The distance dial (author-locked 2026-10-07)** →
  `narrative/pov-and-distance.md`: spikes live at PD4–5; slide, don't
  jump; at PD4–5 the narration's words are the character's (knowledge-
  leak = distance violation); filter-verbs insert distance — legal
  only when perceiving is the point.
- **Scene/sequel rendering (author-locked 2026-10-07)** →
  `narrative/scene-and-tension.md`: scene-units escalate to a
  yes-but/no-and turn; sequel-units metabolize the disaster — never
  amputate the reaction; in late, out early.
- **Render the declared dial (added 2026-10-11)** →
  `story-craft/pace-craft.md` §P-5: `[P+]` full scene at felt size,
  `[P]` tight grain (short S-V-O, dialogue-forward, filters cut,
  enter late), `[T]` languid license + a rendered live pull or it's
  a dead zone. Grain matches declared tempo by class.
- **The dialogue engine (added 2026-10-09)** → `narrative/people-craft.md`
  §5: every line performs a verb on the listener; directness is the
  config's call; status arrows per line; volleys escalate; silence is
  a move; bodies anchor the talk (white-room flag).
- **Emotion renders in channels (added 2026-10-09)** →
  `narrative/people-craft.md` §6: the config's pinned channels own
  hierarchy + rations; defaults: physical > mental > visceral, peak =
  sensory displacement, character-feel ≠ reader-feel.
- **Relationships run on bids (added 2026-10-09)** →
  `narrative/people-craft.md` §7: every small reach is a bid —
  turn-toward/away/against; care renders as action; every two-hander
  needs colliding objectives; a beat that moves neither closer nor
  distant was summary.
- **Line discipline (added 2026-10-09)** → `prose-craft/line-craft.md`:
  purge lists apply ONLY as armed by config; stress lands on the last
  words; paragraph ends on its kicker; cadence follows the corpus
  fingerprint. §9's ordered sweep is the re-read pass list.
- **The composition engine (added 2026-10-08)** →
  `narrative/composition-engine.md` — the generative layer the draft
  runs on: engine-by-engine (want pursued, friction ≥2 axes on
  load-bearing scenes, yes-but/no-and turn, cost nameable); causal
  chain therefore/but never and-then; MRU ordering; the ~250-word
  micro-tension line; the landing rule (intel = perception → body-
  cost → changed behavior); tell-pools; double-duty detail;
  perception-is-characterization; mode-mix. Constants cite the block.

### Register-local texture (defaults — config owns)

- **Tone register:** baseline is whatever style.md pins; dark/compressed
  rendering is spent only on beats the register says earn it.
- **Recovery gradient:** after dark scenes, baseline returns gradually
  — dark → grey → baseline is a slope, not a switch.
- **Weather & landscape as instruments** where the register uses them —
  deliberate instruments for rest, transition, contrast.
- **Dialogue delivery texture:** how a line is said, what's done while
  saying it, the pause, the look that answers — per the config's
  markup rules + the corpus's tag idiom. Naked-volley policy is the
  config's.
- **Pacing is an instrument:** scene-emotion matched (mystery slow-burn,
  action fast, tension stretched silence, awe the rare long sentence);
  never one pace through a chapter.
## Step 0.9: Scene-Engine Declaration (mandatory — before prose, added 2026-10-08)

The plan decides what beats exist; the engine decides how they pull.
Before drafting, declare **one engine card per scene** — including every
`***` glimpse/cutaway block, which has its own head and its own engine —
printed in chat like the PRE-LOAD declaration. **Seed from the plan:**
when `chapter-spec.md` carries `## Scene Engines` + `## Constants` (the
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
            stress-shape — seeded from chapter-spec.md's CHANNELS
            (its per-beat tell-channel map) when the pack exists>
```

An engine the writer can't fill is a **plan-gap, not a prose-gap** —
stop and fix the plan (author decides), never paper it with
description. Engines are drafted one at a time to their turns; the
chapter is the chain of engines, not one continuous pour.

**The declaration is an artifact:** append the full engine declaration
(every SCENE card + CONSTANTS + TELL-POOLS) as the `## Engines` section
of `work/chapters/ch-NNN/chapter-spec.md` before drafting — appended,
never over the planner's beats or the renderer's surfaces (merged
2026-11-10 — was a standalone engines.md). The mechanical
gate hard-fails a chapter whose spec carries no engine block, pipeline-integrity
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

A locked plan's `SHAPE opens=` already chose the opening — render it.
Planless: 3 options from `narrative/serial-craft.md` §2's taxonomy,
honoring works-when/cheap-when.

**The Debt Doctrine (added 2026-10-09 — serial-craft §2):** the first
line's one job is a debt only sentence two pays — motion / voice /
question. Orientation ≠ exposition: within 3 paragraphs the reader
knows who's in the scene and what's physically happening. Chapters 2+:
re-anchor POV/place/time in ≤2 sentences, be in motion by paragraph 2.
The opening's register is a promise — it must match the chapter.
The opening continues, contrasts, or transforms the previous closing
emotion.

### Step 2: Scene Execution

Per scene: render its plan-beats through its declared engine card
(beats and surfaces both land) — hit emotional beats in order, carry the
POV's voice profile in monologue + dialogue, micro-details per the
pack, pacing per the declared dial. Engines draft one at a time to
their turns — the chapter is the chain of engines, never one pour.

### Step 3: The Turn

Built to, not sprung (seeds planted if shock); the chapter's most
memorable moment; earned — inevitable, not arbitrary; written at
maximum specificity (slow down, let details breathe).

### Step 4: Chapter Ending

A locked plan's Ending wave picked type + hook — render it. Planless:
3 options from serial-craft §3's taxonomy. The ending makes the reader
want the next chapter; the closing emotion is the last thing felt and
carries forward.

**Cliffhanger variety check:** against the last 3–5 chapters' ending
types — no consecutive repeats unless deliberate escalation.

**Kicker-selection rule (added 2026-10-09 — novel-scoped):** the last
line is *chosen* — name the 2–3 candidate closing lines/images and
pick per the config's ending rule (pointing-concrete where pinned).
The file's most abstract sentence never sits on the largest beat
unless the register intends it.

**Cut before release + anti-landing (added 2026-10-09 — serial-craft
§3):** the ending pauses at maximum imbalance; scenes *inside* end
holding charge, not releasing it (the landing-the-plane reflex is the
fault). Diagnostic per scene-exit: does the last paragraph release or
hold? Release = rewrite charged.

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

### Step 4.5: Self-Revision — Four Re-Reads (mandatory)

A chapter written in one pass **will** miss things — skipped beats, thin
description, dropped threads, awkward transitions the drafting eye couldn't
see while it was writing. Before any check runs, the writer re-reads the
**entire chapter four times**, top to bottom, each pass under a
different lens, fixing as it goes. Four is the count — a fourth pass still
producing real fixes means the draft wasn't ready: fix, then stop and
say so in the report rather than silently looping.

*(Restructured 2026-11-09 — six → four. The deleted passes — flow-&-polish
and restraint — hunted the same line-level classes the gate's nitpicker
hunts with fresh eyes; the author's own eye demonstrably misses them
(ch-008 shipped 13× "the way" + 7× antithesis through its own restraint
pass). The surviving four are the passes only the writer can run: canon
truth, completeness, whole-chapter design, and the register-diff artifact
the gate verifies. Receipt numbering R1/R2/R4/R6 is kept — shipped
writer-runlog.md `## rereads` blocks cite the old numbers.)*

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
  |---

|---|---|---|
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
  self-audit (Step 5) and the chapter-gate (Step 5.4). A draft
  delivered straight from one writing pass is unfinished.
- Report with the delivery: `Self-revision: 4 re-reads — N fixed (R1 story:
  a, R2 description: b, R4 whole-chapter: d, R6 register: f —
  register-diff.md: X pass / Y flagged-fixed)`. The R6
  number is read off the artifact, never recalled.
- **Every pass leaves a receipt (added 2026-10-11 — an unrecorded check
  is an unrun check):** write `work/chapters/ch-NNN/writer-runlog.md` — one
  block per pass, each carrying its hunt-name + findings: the fixes
  applied (`before→after` at line), or `clean — hunted: <the checks
  run>` when nothing surfaced. `Self-revision: N fixed` is only true
  if the file shows N fixes. pipeline-integrity reads it the way it
  reads the `## claims` section — a report with no block is a claim, not evidence.
  Four is the count, not a loop: a fourth pass still producing real
  fixes means the draft wasn't ready — fix, then stop and say so in
  the report rather than silently looping.
- **The same file receipts the other self-review passes (added
  2026-10-11):** append a block for the 4.7 earned-page audit (the six
  questions, each with its verdict + the line evidence) and the 5.4
  pre-gate spot-check — a pass with no block in `## rereads` is a pass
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

### Step 5: Self-Audit — the writer-only checks (mandatory)

*(Restructured 2026-11-09: the three-pass checklist this section used
to run — macro / line-level / style-consistency, ~140 rows — duplicated
the checkers' hunts. The gate runs those with fresh eyes and catches
what the author's eye provably misses; a paraphrased copy inside the
writer was drift bait. What remains is the check surface only the
writer can verify — declared in the delivery report's **check output**
block. The line-level and style hunts are gate-owned now — see
nitpicker/consistency/prose-integrity.)*

- [ ] **Engines fired** — every scene ran its declared engine (want
  opposed → escalation → turn → cost) or its marked texture beat;
  every MANIFEST row ticked in chapter-spec.md.
- [ ] **Canon walls held** — POV knowledge, custody, dates, counts,
  and named-vs-metonym forms consistent with the loaded state; every
  `## conventions` declaration is TRUE of the shipped text (naming-map,
  custody, interior count, never-words, tics).
- [ ] **Plan-vs-page** — every locked beat landed or dispositioned in
  writer-runlog.md's `## notes`; the draft is the chapter the plan specified (shape, open,
  close); deviations logged.
- [ ] **Clock & resources** — scene times/weather/light agree with the
  chapter's clock and the calendar's season; every spend has a ledger
  row and every gain will get one at sync (the 5.4 spot-check's two
  lines: `scene-clock: PASS` / `resources: PASS`).
- [ ] **Surface compliance** — the config-armed rows the draft must
  satisfy BEFORE the gate sees it (the DRAFT-BOUNDARY tail, walked
  once against the finished text): subject-contractions where banned,
  banned-register vocabulary, interiority marks + fence conventions,
  markup/quote conventions, vocabulary ceiling.
- [ ] **Emotional phrasing** — beats render through the config's
  pinned channels (body + image + consequence + the named state where
  required); the named-interior count meets the floor.
- [ ] **The kicker** — the last line satisfies the novel's ending
  rule (pointing-concrete where pinned).
- [ ] **Reader-satisfaction floor** — the mandatory score block below
  is filed; <80 revises before delivery.

## Check Output

After the self-audit, generate a report:

```markdown
# Chapter [X] — Writer Self-Audit (check output)

## Writer-verifiable surface
- [ ] Engines fired: [pass/fail — MANIFEST coverage]
- [ ] Canon walls held: [pass/fail — conventions rows all true]
- [ ] Plan-vs-page: [pass/fail — deviations logged]
- [ ] Clock & resources: [scene-clock: PASS / resources: PASS]
- [ ] Surface compliance: [pass/fail — DRAFT-BOUNDARY walked]
- [ ] Emotional phrasing: [pass/fail — named-interior N vs floor M]
- [ ] The kicker: [pass/fail]
- [ ] Reader satisfaction: [see the mandatory block — /100]

## Gate-owned hunts (not re-run here)
- Line-level polish, restraint, register density, naming, canon
  semantics → nitpicker / consistency / prose-integrity inside the
  chapter-gate; findings land in audit/.

## Overall
- Status: [ready / needs revision / needs rewrite]
- Issues fixed: [N]
- Issues flagged for author review: [N]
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

The scored block is written into writer-runlog.md's `## notes` at delivery — a chapter
whose `## notes` lacks the `READER SATISFACTION` block has a dropped
mandatory step (ch-002 shipped without it; the scorer's calibration
caught the absence). Tooling recommendation: the mechanical gate can
grep writer-runlog.md for the block header.

## Sync stamp (mandatory — author-locked 2026-09-27)
The post-chapter sync isn't done until `ch-NNN/writer-runlog.md`'s `## notes` carries the
SYNC STAMP — one line per tracker (`updated` / `unchanged (why)`),
covering the full tracker list from chapter-pipeline.md's GATE STACK.
A chapter without the stamp isn't delivered.

## Chapter Output

```
work/chapters/ch-X.txt   — the chapter draft (plain text — chapters are
                           written and kept as .txt, platform-ready)
work/chapters/ch-X/      — EVERYTHING else lives here (author-locked
                           2026-10-03): only the .txt sits outside
  chapter-spec.md — THE spec (merged 2026-11-10 — was the plan /
                    the render-pack / engines.md): planner's beats +
                    dimensions + risk-register, the renderer's per-scene
                    surfaces, and the Step-0.9 `## Engines` declaration
                    (engine cards + CONSTANTS + TELL-POOLS appended by
                    the writer before drafting)
  canon-pins.md   — the planner's distilled pin-set (names / derived
                    numbers / reserved-terms / dates / contract rows the
                    chapter must honor — the downstream load)
  writer-runlog.md — the merged writer receipt (2026-11-10 — was
                    rereads / claims / notes / conventions / beats
                    files): `## conventions` (Step-0.5 convention lock —
                    naming map / custody / quotas), `## rereads`
                    (Step-4.5 pass-blocks), `## claims` (history-claim
                    reconciliation — each flagged claim traced),
                    `## beats` (action-compression reconciliation —
                    each flag's verdict), `## notes` (check-log / style
                    results / sync-stamp / reader-satisfaction /
                    deviation-flags)
  register-diff.md — the Re-read 6 corpus side-by-side (mandatory where
                    style.md cites a reference text — added 2026-10-08)
  loads-used      — the mandatory load log (PRE-LOAD rows + used-at/skipped)
  summary.md      — 3-5 sentence chapter summary (for long-range context)
  sync.md         — the post-chapter sync record (incl. bible-updates
                    rows — merged 2026-11-10)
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

**Before the handoff, run the mechanical pre-gate** (added 2026-11-09):
`work/tools/draft-check.sh work/chapters/ch-NNN.txt` — the deterministic
scan for classes the gate's checkers hunt by eye (cross-chapter
verbatim-echoes, underived on-page numbers). Every row resolves FIXED
or whitelisted-in-`echo-ok.conf` (audited — one row per intentional
callback) before the gate sees the file; `draft-check: clean` lands as
a row in the runlog's `## conventions`. Then `work/tools/chapter-check.sh` itself runs
early for the same reason — its FAILs are cheaper at writer-time than
gate-time.

The writer never checks its own draft beyond the steps above — the
four re-reads (4.5), the earned-page audit (4.7), and the
writer-only self-audit (5). All further verification hands off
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
revision left chapter-spec.md contradicting the shipped text and trackers
recording the pre-revision close — which is what ch-003's plan then
inherited as M1).

1. **Delta re-hunt** — the changed surface re-runs the check-types it
   can interact with: register-card banned shapes, never-words,
   vocabulary ceiling, POV/knowledge walls, canon nouns, panel-render
   byte-matches, the ±15-line adjacency hunt (gate Step 5's own rule —
   it applies to post-gate edits too). **Then re-run
   `work/tools/chapter-check.sh <chapter>.txt` (added 2026-10-11 —
   the CITE layer is the instrument: a post-edit stale quote in
   writer-runlog.md/regdiff/beats-ok only surfaces when the script runs,
   and nothing else schedules it). Every new `!` row gets a
   disposition in the same pass.** "The fix landed" is not the
   check; "what did the change break" is.
2. **Evidence-artifact sweep** — a revision sweeps every companion
   artifact that cites the changed text: writer-runlog.md `## claims`,
   chapter-spec.md's engine-manifest + surface rows (a revised
   scene's paint/blocking/states must still match),
   `## beats` cites, sync.md bible-rows. **Cites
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
counts, that mattered, actually* — the config owns any word-level
ban) after a stated claim read as the prose contradicting itself.
The fix: name the difference — stakes, object, who's watching — put
the fact on the page, not the volume knob.

## Emotional intensity floor (author-locked 2026-09-26 — hard gate, novel-scoped)
Emotions render at their felt size — never muted, never merely
referenced — at whatever intensity floor the novel's
style.md/checker-config pins. Intensity is not shouting: a quiet
emotion carries full weight at actual size. **Every character's
emotion renders in the register their card pins — age × experience ×
goals × current state** — an emotion rendered off-age or
off-experience = a rewrite, same as a muted one. A mask must cost
AND sometimes crack.
Peaks need floors (one-two peaks on a quiet floor, never monotone);
big emotions leave residue — an emotion that vanishes at the
scene-break was performed, not felt. **High emotion demands
explanation proportionate to its size** per the config's interiority
rules. **Peak-proportionality (added 2026-10-09):** the highest-stakes
beat renders at or above the concrete-density of quiet beats — the
largest moment may not carry the vaguest sentence. Chapters under
the pinned floor do not ship.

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

