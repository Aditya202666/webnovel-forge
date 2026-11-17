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
> waivers; waiving needs an explicit author reconfirmation, never
> implicit):** canon: `.devin/skills/_shared/image-test.md` — every
> entity description must be granular enough that EVERY reader
> pictures the same image. Below-bar = FAIL at any gate.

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
PRE-LOAD: contract, chapter-spec.md, canon-pins.md (FULL — the pins
          carry the tracker state), director-brief (mandatory — its
          verdict + material-audit + growth prescription bind the
          draft; if no brief exists for this chapter, run
          story-director first, then load it), checker-config, style,
          chapter-shapes, last chapter's audit.md + score.md,
          SKIM rows per load-index (relationship-map, progression-log,
          character-arcs, habits-and-tells, pov/emotional maps,
          foreshadow/b-plots/callbacks, org-board, glossary, ledgers,
          last ~4 summaries), relationships/<chars>.md +
          characters/<card>.md the chapter touches,
          powers/<system>.md + powers/abilities/<each ability the
          chapter touches>.md + powers/structures/<each powered
          structure touched>.md + powers/<lane|society|craft|detail
          files the chapter surfaces>.md (novels with a system layer —
          the system's cost-model/counterplay/asymmetry rules bind
          every power beat; the detail files load when the chapter
          surfaces a leveled NPC's behavior, prices/status/rumour
          texture, casting, or class texture — in a stratified world
          that is most social scenes),
          story-bible/index/INDEX.md + the category indexes for every
          card the chapter touches (the card registry — resolve "every
          X card" through it), INDEX shelves used: <list>
          — the pin-covered trackers (state-board, pending-ledger,
          established-facts, lookahead, direction-ledger,
          narration-names, calendar/timeline, mechanics-ledger) are
          RESOLVE rows: `resolve: <tracker> — <the thin pin that fired it>`
          or `resolve: none — pins held` — never a silent full load.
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
      (The spec's surface rows — PAINT/BLOCKING/STATES/DISPLAYS —
      live inside its scene-engine cards; a planless draft has none,
      so Step 0.5's flesh-check stands at full weight.)
```

The `used-at` column records **load depth**, per the load-index tiers
(added 2026-10-11): `full` for FULL files, `skim — <rows used or
"no match">` for SKIM files, `resolve — <trigger>` (or
`not fired — <why>`) for RESOLVE rows. A bare `used-at` with no
depth named is a ceremonial row — the depth is the contract, not
just the presence.

Load the current state of everything the chapter will touch — the *files*
resolve per load-index's `chapter-writer` row (pins first; trackers are
RESOLVE depth — open one only on a thin pin, citing the pin that failed).
The *contracts* the load buys still bind:

**From the pins (RESOLVE the tracker only when the pin is thin):**

- **Knowledge matrix** — the POV thinks/acts only on its Knows list.
- **State rows** — per appearing character: position, condition (active
  injuries/limits), carrying; **Residue** (last chapter's emotional
  carryover acknowledged on-page); **Off-screen** paragraphs for
  returning NPCs (they moved while away); **Resources** (spend only
  what's logged; can't spend what isn't logged — meaningful purchases
  are beats, not lines).
- **Pending + lookahead** — owed F-ids / chapter pendings / decisions:
  what the chapter is *allowed* to carry (mark paid/opened in sync);
  armed lookahead rows shape what it plants, not just delivers.
- **Established-facts** — asserted prior history ("a dozen times,"
  "always," "used to") must trace to a row BEFORE drafting — unplanted
  history can't be claimed.
- **Direction-ledger** — the chapter advances a logged direction; nobody
  idles on-page.
- **Calendar/timeline (mandatory, author-locked 2026-09-29)** — the
  chapter's date sits inside the chronology; ages derive from `Born:` +
  current date; no dated row = hard-gate fail.
- **Mechanics-ledger** (novels with a mechanics layer) — mechanism-
  knowledge is ledger-bound; undiscovered mechanics draft as
  anomaly/ignorance, never knowledge.

**SKIM depth (row-level, per the index):**

- **relationship-map** — interactions match logged feelings or the change
  is shown. **Numeric edges:** −100…+100 per direction + emotion
  palette — scenes draw only from that edge's emotions at that
  intensity; every interaction moves a number, deltas logged in sync.
- **emotional-map** — shown face / real weather / signature tell + body
  channels: same emotion, same intensity, different hands.
- **progression-log** — no unlock-unused, no spend-unlogged.
- **growth-ledger (author-locked 2026-10-06)** — growth is resumable,
  never re-earned or unearned silently; the GROWTH declaration serves
  the phase row.
- **b-plots / callbacks** — a due touch surfaces via **ripples** (plot
  motion as evidence) or **cutaways** (`***`-fenced scene in the novel's
  narration register — ≥half-chapter, in POV low-load stretches, opens
  on the other character's ground, max 1–2, feeds the main plot);
  callbacks: 0–2 echoes, best inverted.
- **chapter-pipeline** — owed beats/threads/standing rules: deliver or
  consciously defer and say why.
- **habits-and-tells** — recurring habits appear with their logged
  reasons.
- **reveal-plan** — what's revealable, what stays hidden, what's due.
- **themes.md** — each chapter echoes ≥1 thread through image/choice
  (never stated).
- **maps/, org-board, world/tech-tree** — when the chapter travels,
  involves orgs, or touches tech.

**FULL loads (cards + registries + sourcing — never pin-covered):**

- **chapter-spec.md** — the draft renders its declared rows, never
  re-invents them; a cut surface is dispositioned in runlog `## notes`.
- **Per-character files:** `relationships/<name>.md` per named character —
  voice fingerprint, agendas, unsaid, touch register. Soft-side scenes
  run unhurried (≥1 full paragraph or real exchange).
- **Voice + Personality Specs (mandatory, author-locked 2026-09-30):**
  every speaker or `***` owner loads `relationships/<name>.md ## Voice
  Spec` + `characters/<name>.md ## Personality Spec` where they exist;
  a spec-less speaker loads the card + fingerprint and the gap flags.
- **Register corpus (mandatory where style.md cites a reference text —
  author-locked 2026-10-08):** corpus chapters + `_register-card.md`
  BEFORE any prose — generation-time input; corpus rows land in
  loads-used.
- **Recurring-entity card gate (author-locked 2026-09-26 — HARD
  STOP):** every named/recurring entity carded at ≥ needed depth or
  STOP — forge the card first.
- **reference-library INDEX check (mandatory):** grep `INDEX.md` for the
  chapter's domains before drafting; log shelves used.
- **Event-bank render loads (conditional):** typed supplies render per
  their bank — conflict → `power-systems/conflict-taxonomy/`; edge-event
  → `relationships/relationship-taxonomy/`; comedic → `story-craft/
  comedy/` + `joke-mechanics.md`; org type/event → `org-craft/`.
- **Backstory sourcing (mandatory, author-locked 2026-09-26):** on-page
  backstory pulls its TYPE from
  `reference-library/characters/backstories-and-interiority.md`,
  re-skinned — never invented flat.
- **Emotion sourcing (mandatory, author-locked 2026-09-26):** every
  emotional beat pulls from `emotions/emotion-types/*` — 2–3 channels
  per beat, varied; uniformity = flag.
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

The craft-rules block + the tail gate sections moved to
`.devin/skills/_shared/draft-rules.md` (2026-11-10 god-file split —
checker/editor consume the same rules; one canonical home). Load it
with this step; every rule in it is a DEFAULT under
`checker-config.md`/`style.md` sovereignty.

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
never over the planner's beats or surfaces (merged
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

**Per-scene mechanical check (v2.1, 2026-11-11):** when a scene's prose
lands, run `draft-check.sh --from <scene-start> --to <scene-end>` on it
and fix what fires before the next scene — a tic caught at scene 2
stops being written into scenes 3-6 (the post-draft full run still owns
the cross-scene classes). The card's `CAPS:` row is the bound the check
measures — compose inside it.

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

Death / flashback / timeskip / reveal / discovery / opening-hook —
the conditional craft modules live in
`reference-library/narrative/scene-modules.md` (loaded when the plan or
draft names the scene type; distilled from the retired forges). The
writer renders per that file; the rules there bind as if printed here.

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

### Steps 4.7→5.5: Self-verify + deliver — `chapter-writer/self-verify.md`

The post-draft phase (earned-page audit 4.7, self-audit Step 5, check
output, reader-satisfaction, sync stamp, chapter output, chapter
summary, gate handoff 5.4, revision-propagation 5.5) lives in
`chapter-writer/self-verify.md` — extracted 2026-11-10 (god-file
split by job: draft → verify → deliver). Run it in order after the
four re-reads; its section names are unchanged.

## Draft rules — the compliance tail

The locked gate sections (emotion-check, power-sourcing, progression
fidelity, life-glimpse, header, contractions, vocabulary, direction,
self-negation, intensity, no-abstraction, action-density) live in
`.devin/skills/_shared/draft-rules.md` — loaded at Step 0.75,
verified at the gate. Same text, canonical home.
