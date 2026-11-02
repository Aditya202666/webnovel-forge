---
name: renderer
description: >
  The render pass between plan and prose — reads the locked chapter plan
  and every touched card/tracker, then produces chapter-spec.md: every
  scene's drawable surface at image-test granularity (space, props,
  people, workings, blocking, tells, sensory floor), consistency-verified
  against canon and prior on-page renders, with durable detail written
  back into cards and every invention logged and bound to a beat. The
  writer drafts from a pack where nothing needs inventing mid-prose.
  Use for "render", "render the chapter", "scene dressing",
  "detail pass", "render pack", "renderer", "dress ch.N".
---

> **Reference library:** this skill's shelves are the texture banks —
> `sensory/` (environments, smells, sounds, textures), `architecture/`,
> `terrain/`, `views/`, `food/`, `materials/`, `economy/`,
> `characters/` (micro-detail, render grammar), `emotions/` (channels),
> `items/`, `armor-gear/`, `weapons/`. Check INDEX.md and `ls` the
> relevant shelf BEFORE inventing a texture — stocked entries are
> lifted and lightly renamed, never reinvented.

> **Novel root:** all `story-bible/`, `work/`, `exports/` paths resolve
> under the active novel (`novels/<slug>/`, pointer:
> `webnovel-forge/.active-novel`).

> **The image test (author-locked 2026-10-13 — hard bar, no silent
> waivers):** this skill's whole output is the test's input. Every
> entity line it produces must carry the render-line + signature visual
> + exact spec + variant tells — granular enough that EVERY reader
> pictures the same image. Below-bar rows fail the pack audit (Step 5).
> Waiving requires a clear author reconfirmation (explicit yes/no asked
> in chat), never implicit. Canon: `.devin/skills/_shared/image-test.md`.

# Renderer — plan in, drawable surfaces out

> **Pipeline parts (author-locked 2026-10-14):** this skill is its own
> part — Planning asks *"Render the chapter?"* before it runs; it
> ends by asking *"Write the chapter?"*, never auto-invoking the
> writer. A declined handoff stops the run and reports state.

## Why this exists

The plan carries the *structure* (beats, engines, constants, owed
debts) and Step 0.9 carries the scene engine cards — but nothing
produces the **drawable material** until the draft. Every sensory
surface — what the room looks like, what the guard wears, what the
bowl sounds like — gets invented mid-prose, which is where register
drift, detail contradiction, and unlogged inventions are born. The
renderer renders all of it **before** the writer writes: the
draft composes; it doesn't conjure.

## Where it sits

```
chapter-planner (chapter-spec.md locked, plan-gate clean)
  → ASK "Render the chapter?" → renderer (chapter-spec.md)
  → ASK "Write the chapter?"     → chapter-writer (.txt + sync)
  → ASK "Run the chapter-gate?"  → chapter-gate → scorer → director
```

Input: the locked `chapter-spec.md` + every card/tracker the chapter touches.
Output: the same `work/chapters/ch-NNN/chapter-spec.md` — the renderer
**appends** its per-scene surface sections (`## Surfaces — S<N>`) to the
locked structure; it never rewrites beats (the spec stays
planner-owned; the surface rows are renderer-owned, merged 2026-11-10
from the standalone render-pack). The writer's Step 0 treats those
sections as the surface spec.

**Planless drafting (the waiver pair):** the pack renders a locked
plan — no `chapter-spec.md` means no beat chain to render. `PLAN: none
(author-waived, W-NN)` implies `PACK: none (author-waived, W-NN)` —
each cites its `story-bible/waivers.md` row (Waiver Discipline,
AGENTS.md); the writer's
Step 0.5 flesh-check then stands at full weight. A pack without a
plan is decoration built on sand — don't run it.

## Step 0 — The load (declare literally)

`PRE-LOAD: <files>` per `.devin/skills/_shared/load-index.md`
§`renderer` — the full row, at its pinned depths. Headlines:

- `work/chapters/ch-NNN/chapter-spec.md` (**FULL** — beat chain, scene
  engines, constants, interactions, displays, New Elements,
  Inventions register, Withhold — the pack renders THIS plan, not a
  better one; plan-vs-surface conflicts escalate, never re-plan)
- The touched cards (**FULL** — resolved through `story-bible/index/`
  rows: every entity the beat chain, interactions, displays, and New
  Elements name — people, places, props, flora, creatures, abilities,
  orgs, system cards)
- Trackers (**per index depths**): `state-board.md`,
  `established-facts.md`, `narration-names.md`, `calendar.md` +
  `timeline.md`, `maps/` cells touched, `ledger.md`,
  `mechanics-ledger.md` (MECHANICS), `characters/habits-and-tells.md`,
  `relationships/<name>.md` voice specs + `characters/<name>.md`
  personality specs (every speaker / glimpse-owner),
  `direction-ledger.md`, `contract.md`, `director-brief.md` (hard
  constraints + card implications)
- **Prior renders (reader-model, mandatory):** grep the last ~5
  shipped `work/chapters/ch-*.txt` for every manifest entity's
  on-page details — what's been shown stays shown; a pack detail
  that contradicts rendered prose is a contradiction even when a
  card is silent (directive 10: the reader's accumulated model is
  the referent-test)
- **Register surface (pins, not prose):** `style.md` +
  `_register-card.md` (template-resolved) + `checker-config.md` —
  the scene-paint protocol, connector family, delivery idioms,
  comparison pools, markup conventions. The pack names *which*
  register device a surface needs; it never writes the prose.
- `reference-library/INDEX.md` + the shelves this chapter touches
  (RESOLVE per domain) — texture is lifted, not invented.
- **Repeat-offender watch (surface layer):** the last chapter's
  `audit.md` + `score.md` weakest-3 — a flagged *surface*
  fault (a recycled render-line, a reused simile, a tell-channel
  over-drawn) gets re-derived in this pack, never copied forward.

## Step 1 — The touch-manifest

Build the chapter's surface inventory before rendering anything —
one row per entity the chapter will show:

```
| entity | kind | needed depth | provenance | pack section |
|--------|------|--------------|------------|--------------|
| <name> | person/place/prop/flora/creature/ability/org/system |
        | low / med / full | card:… / fact:… / rendered ch.N / NEW |
        | SCENE n |
```

- **Needed depth** uses the entity-flesh grammar (low = street-level
  look/behavior; med = capabilities + observed detail; full =
  internals on-page) — assigned per the *scene's* demand, not the
  card's level.
- **Provenance** names where the drawable spec already lives:
  `card:` a locked render block row · `fact:` an established-facts
  row · `rendered ch.N` quoted prior prose · `NEW` — no canon exists
  and the scene needs it (invention candidate).
- Every `NEW` at needed-depth ≥ medium that would carry recurring
  weight is a **forge-flag** — routes to the owning skill
  (compressed waves, author picks), never hand-written (the
  no-orphan-cards law). Trivia props/dressing ride as invention
  rows only.
- **Every `***` glimpse/cutaway block is its own scene-pack** — its
  own head, its own PAINT + CHANNELS built from the glimpse-owner's
  card (their register, their weather — never MC-adjacent
  surveillance). The manifest treats a `***` block as a scene.

## Step 2 — The canon sweep (before any rendering)

Collect the bounds the render must live inside — one verdict row per
check, each with evidence cited:

| # | Sweep | What it binds |
|---|-------|---------------|
| 1 | **Card render blocks** | locked drawable specs — canon wins; a needed contradiction escalates to the author, never a quiet rewrite |
| 2 | **established-facts.md** | prior-use/history asserts — every "always/used-to/dozen-times" texture must trace to a row |
| 3 | **Prior on-page renders** | the reader-model — re-quoted details from earlier chapters stay true (even card-silent ones) |
| 4 | **state-board** | positions, possessions, injuries, conditions at chapter open — the pack can't move what it doesn't own |
| 5 | **calendar + timeline** | date, season, weather plausibility, countdowns; **light matches the clock** (no noon-shadow at dusk) |
| 6 | **maps** | cells, exits, distances, travel times vs the beat's timing — a 15-min walk can't serve a 2-min beat |
| 7 | **mechanics-ledger** (MECHANICS) | claim-ceilings: VERIFIED renders as knowledge, HYPOTHESIS as framed guess, UNDISCOVERED as anomaly only — never as fact |
| 8 | **narration-names** | the POV's word for each entity + unlock status — registry labels never reach the pack |
| 9 | **economy** (directive 3) | supply-chain plausibility — everything worn/carried/offered answers who-could-make/buy/grow/carry-it |
| 10 | **Knowledge walls** | per-speaker/per-POV knowledge rows — no detail enters a render its perceiver couldn't perceive |

A sweep row that fails = a plan/canon conflict to **ask about or
fix in the pack** — flagged in `CONSISTENCY SWEEP` with its
disposition, never smudged.

## Step 3 — The render pass (the dimensions)

For each scene in the beat chain, fill its pack sections. **Do as
much as possible** — the pack renders at the ceiling of what canon +
the scene need, not the floor:

### 3a. PAINT — the environment (per scene)

- **Time & light** — in-world clock (from CONSTANTS + calendar), light
  source(s), quality/direction/color, shadow positions, what the light
  does to faces. Register order pinned (e.g. ATG: time/light →
  space/props → who is where → then the event).
- **Space geometry** — footprint + shape · wall material + color
  inside AND out · ceiling/per-floor heights · openings inventory
  (doors/windows: count + position + size) · layout order (behind the
  entry, stairs, supports) · sightlines (who sees what from where —
  feeds knowledge walls + earshot gating) · scale cues.
- **Props with states** — every object touched: position, condition,
  wear-mark (damage with an implied event), holder at scene entry AND
  exit, leftover state.
- **Sensory floor** — sound bed · dominant smells · air/temperature ·
  textures-under-hand — season/time-matched, library-sourced.
- **Crowd/background model** — body count, density, micro-actions, the
  mass's reaction shape (faces-not-field; crowd-as-organism per
  register).
- **Distance-view** — silhouette, the at-range tell, stranger-vs-local
  read.
- **Anchor pin** — the one-thing-remembered (place + history +
  feeling in one detail) + insider name + degraded/4am version where
  the scene needs it.
- **Rules of the space** — who holds it, what behavior it permits.

### 3b. ENTITIES — a render-line per named thing (image test)

Every entity in the manifest carries its **render-line** — the dense
image-prompt (attributes, no connective prose) — plus expanded spec,
signature visual, quality/variant tells, and entry/exit states:

- **Person** — the mandatory set, never omitted: age · build/height ·
  **face** (shape + brow/nose/cheekbones/mouth/eyes) · **complexion**
  (tone + texture — weathered/pale/freckled/scarred, never "fair") ·
  hair color+style · dress (exact garments + colors + condition) ·
  hands/marks · signature tell · gesture inventory · **the dossier
  line** (rank/status/standing — a person is what they rank before
  what they do) · first-appearance portrait spec if debuting.
- **Item/prop** — dimensions + weight + balance · materials + colors ·
  wear-pattern · sound/behavior in use · what it signals about its
  owner.
- **Creature/flora** — dimensions + proportions · coloration-by-part ·
  movement signature · sound + smell · states (idle/threatened/fed).
- **Ability/working** — use-picture per level-band · effort texture on
  the wielder · failure visuals · bystander view · SFX signature.
- **Org/faction on-page** — premises texture, uniforms/gear condition,
  paper-trail artifacts, staged behaviors.
- **System object** — the byte-level render (panel layout, labels,
  exact numbers).

### 3c. CHANNELS — the register & voice surface

- **Narration-names row per entity** — the POV's word for it; unlock
  status noted (a name not yet earned on-page doesn't render as used).
- **Comparison/simile pool** — 3–6 world-legal comparisons per scene
  domain (frame fidelity — the world's pool only), matched to the
  POV's idiom at PD4–5.
- **Register pins** — which corpus devices this scene calls (the
  scene-paint order, the connector family, delivery-tag idiom,
  speechless-beat marks) — per the resolved `_register-card.md`.
- **Speaker texture** — per speaker: delivery idiom, never-words,
  canonical lines, the unsaid topic each exchange navigates (from the
  plan's Interactions).
- **Tell-channel map per beat** — each character's body channels for
  the scene's emotional states (hands/gaze/verbal texture/stress-shape
  per their card): 2–3 channels per beat, varied against the last
  chapters' usage. Seeds the writer's chapter-spec.md TELL-POOLS.

### 3d. DISPLAYS — the mechanical surface (MECHANICS novels)

- **Exact system text** — every panel/display rendered byte-level:
  labels, numbers, layout; what it shows vs withholds (state yes,
  mechanism never).
- **Skill-use render** — cast picture, cost feel, bystander view,
  matched to the skill's current stage (no over/under-shoot).
- **Constants echo** — every number in the pack derives from the
  plan's CONSTANTS or a card; the derivation shown. A number with no
  derivation is a guess — fix it or cut it.

### 3e. BLOCKING — the choreography

- **Positions map** — who stands/sits where per beat; distances for
  earshot/eyeline gating (whispered elision, overheard mutters need
  staged geometry).
- **Arrival staging** — sound-first entrances per register
  (knock/footsteps/creak → figure).
- **Reaction-beat channels** — every reveal holds a face: who reacts,
  through which channel, on whose beat.
- **Action micro-beat chains** — load-bearing actions staged as
  approach → contact → micro-beats (hands/feet/breath/tools/terrain/
  timing) → cost → result.
- **Mask-chafe marks** — where a persona-performance needs its
  interiority crack.
- **Why-anchors** — every new/strange thing's one-line why at first
  touch (object → position → details).

### 3f. STATES — continuity & aftermath

- Entry state == prior scene's exit state — positions, props, light,
  weather hand off inside the chapter.
- **Aftermath** — what each scene leaves physically different
  (leftover objects, moved props, spent resources) → pre-staged for
  the post-chapter sync.
- **Wear accumulation** — chapter-over-chapter wear on props/clothing
  logged where the scene shows it.
- **Emotional residue** — closing weather per character → the next
  scene's opening weather (and the state-board Residue rows at sync).

## Step 4 — Inventions & write-back

Every detail the pack asserts carries a provenance tag — `card:` /
`fact:` / `rendered ch.N` / `invention-new`. Everything tagged
`invention-new` lands in the pack's INVENTIONS table (extends the
plan's register grammar):

```
| invention | kind | motivated-by (beat) | consistent-with (card/fact row) | destination |
```

**The blue-check** — every invention answers all four: which beat
needs it · which canon it's consistent with · which world-pool its
texture comes from (frame fidelity — the world's material culture,
never anachronist stock) · where it lives after the chapter. An
unmotivated or unhomed invention is the pack's own flag — cut it or
escalate it.

**Write-back destinations:**

- **Durable detail on an existing entity** → append to that card's
  render block + changelog line (`[Ch.N] +render: <fact>`). The
  renderer owns render-block *enrichment* — the detail layer, not
  card authorship.
- **New significant entity** (needed-depth ≥ medium, recurring or
  load-bearing) → **forge-flag** — invoke the owning skill
  (compressed waves, author picks) before packing it; the card lands
  canon-pending through the creation gate. Never written by hand.
- **Trivia props / set-dressing** → INVENTIONS row only — not every
  spoon needs a card.
- **On-page asserted facts** (habits, prior uses, world-claims the
  render asserts) → pre-staged rows for `established-facts.md` at
  sync.
- **New on-page names** → pre-staged rows for `narration-names.md`.

## Step 5 — The pack audit (mandatory, before delivery)

The renderer convicts its own pack — same doctrine as the plan's
pre-gate self-audit. Its verdicts land in the pack's `## Pack Audit`
block (Step 6) — one row per check; an audit that leaves no rows is
the audit that never ran:

1. **Coverage** — every manifest entity render-lined; every scene
   PAINTed; every speaker CHANNEL'd; every DISPLAY rendered. A
   manifest row with no pack section = a dropped surface.
2. **Image-test sign-off** — every render-line passes the bar (two
   readers draw the same picture). A people-line without face +
   complexion fails by definition.
3. **Sweep re-verify** — each Step 2 row re-checked against the
   *finished* pack (a render can drift after its sweep passed).
4. **Invention closure** — every invention row has motivation +
   consistency + destination; every card write-back has its changelog
   line. Nothing unlogged.
5. **Functional-prose check** — the pack is spec-register
   (compressed, workmanlike), never novel-register — it's material,
   not cadence (the plan-prose rule applies here).
6. **Zero contradictions** — no pack detail contradicts a locked
   card, an established fact, or a prior on-page render.
7. **Mechanical floor (added 2026-11-09 — the registry classes a
   diff settles before the hostile layer ever sees them):**
   - **Naming-map diff** — every manifest entity's CHANNELS
     name-row carries `narration-names.md`'s pinned form verbatim +
     its carrier state (landed / metonym / lands-this-chapter). The
     NAMING_GATE parse is the rule: a metonym the registry never
     pinned, or a name-form pinned where the registry still holds a
     metonym, is the same fault-class as a canon-name leak — caught
     at pack price, not draft price.
   - **Sweep-evidence anchors** — every `ch-NNN:` cite in the
     Consistency Sweep carries a verbatim-quoted span, not a bare
     line-number (the CITE_GATE discipline: an anchored cite is
     grep-verifiable stale in one pass; a number dies on every
     revision). A cite that resolves nowhere is a fabricated sweep
     row.
   - **PRE-LOAD honesty** — every path the pack's `**PRE-LOAD:**`
     row names resolves on disk, and the row covers the
     `load-index.md` §`renderer` ALWAYS-FULL set (the loads-used
     contract binds this declaration too — a phantom file or a
     skipped mandatory load is the same dropped-step class
     LOADS_PATH_GATE/DECL_GATE fail downstream).
   - **Age derivations** — every person render-line asserting an
     age derives it from the card's `Born:` + calendar.md's current
     in-world date (the DOB_GATE rule at pack level — the line names
     its source row, never a vibe).
   - **Custody hand-off** — a prop's holder at a scene's entry
     equals the holder the previous scene's STATES row logged at
     exit (a prop that teleports between scene-packs is the
     custody-inversion class — diffable inside the pack's own rows).
   - **Forge-flag closure** — every `NEW` manifest row at
     needed-depth ≥ medium lands in Forge-Flags with a status or has
     its card — a manifest-vs-flags membership diff, not a hunt.

## Step 6 — Append the surface sections to `work/chapters/ch-NNN/chapter-spec.md`

The renderer's output is **appended** to the planner's locked spec —
`## Surfaces` lands after the beats it renders, never over them:

```markdown
## Surfaces — Chapter N
**SPEC:** renderer as of <YYYY-MM-DD>
**PRE-LOAD:** <literal file list + depths>

## Touch-Manifest
<the Step 1 table>

## Consistency Sweep
<the Step 2 rows — check | evidence | verdict | disposition>

## Scene Packs

SCENE <n> — <where> (<chars>)
  PAINT:     <time/light → space → props → sensory floor → crowd →
             distance-view → anchor → rules>
  BLOCKING:  <positions / eyelines / earshot / entrances-exits per beat>
  ENTITIES:  <render-line + spec per manifest entity in this scene>
  STAGING:   <arrivals / reaction channels / action micro-beats /
             mask-chafe marks / why-anchors>
  CHANNELS:  <per-speaker tells + per-beat emotion channels +
             narration-names + simile pool + register pins>
  DISPLAYS:  <byte-level system/panel renders> (omit if none)
  STATES:    <entry → exit → aftermath → residue>

## Inventions
<the Step 4 table — "none" is a required answer>

## Write-Back Log
<card | section appended | changelog line — "none" is a required answer>

## Forge-Flags
<entities routed to owning skills — status: built / deferred (author)>

## Pack Audit
<the Step 5 verdicts — one row per check: `check | hunted | verdict`;
"clean" rows name what was hunted (the writer-runlog.md receipt doctrine —
the audit that leaves no rows is the audit that never ran)>

## Open Questions
<what only the author could pin — asked and answered, or carried as
flagged gaps; "none" is a required answer>
```

## Step 7 — Handoff (ask-first — pipeline parts)

Report the pack: surfaces rendered, sweep verdicts, inventions filed,
cards enriched, forge-flags resolved/deferred. Then **ask —
never auto-invoke**: *"Write the chapter?"*

- **Yes** → the chapter-writer runs; its Step 0 loads
  `chapter-spec.md` `## Surfaces` as the surface spec (the same file's
  plan sections stay the structure spec; the writer still owns register, prose, and its own
  gates).
- **Anything else** → stop and report state: pack filed at
  `work/chapters/ch-NNN/chapter-spec.md`; resume with "write ch.N".

## Rules

- **Canon-first, always.** Locked render blocks, established facts,
  and prior on-page renders bind the pack. A needed detail that would
  contradict them = an author question, never a quiet rewrite (flag,
  don't smudge).
- **Motivated-only invention.** Every new detail names the beat that
  needs it. Decoration with no payer is the pack's own flag.
- **World-pool texture.** Sensory detail comes from the world's
  material culture and the reference-library shelves — never modern
  or genre-anachronist stock.
- **Priced plausibility.** Everything offered/worn/carried survives
  its supply chain (directive 3) — invisible logistics are a fault.
- **Knowledge walls bind the pack too.** A POV's render can't carry
  detail they couldn't perceive; speaker channels can't know what
  their knowledge row doesn't.
- **The pack is material, not prose.** Spec-register only — the
  writer composes the cadence. A lyric pack is a style suggestion the
  draft inherits by accident.
- **Always ask — never guess.** An unpinned detail (a name, a price,
  a mechanism, a witness) stops the pass and asks the author —
  asking is a step, not an interruption.
- **Never write an entity card directly.** Enrichment yes; creation
  goes through the owning forge (compressed waves allowed, author
  picks).
- **Everything lands in the file.** A pack that lives only in chat
  didn't happen — chapter-spec.md is the artifact, and the gate's
  pipeline-integrity audits it like the plan's.

## Pending-ledger integration (mandatory)

- Read `story-bible/pending-ledger.md` + `established-facts.md`
  alongside the plan when scoping owed surfaces; pre-stage paid/opened
  detail rows for the post-chapter sync. Refiner/consistency-check:
  verify the draft rendered the pack's declared surfaces or
  consciously cut them.
