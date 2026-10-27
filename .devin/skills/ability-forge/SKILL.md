---
name: ability-forge
description: >
  Create individual abilities and powered structures — skills, spells, techniques,
  powers, and functional buildings that run on the power system (spawners, wards,
  tower functions, dungeon rooms). Two scopes: a usable ability a character/creature
  wields, or a structure that produces a function. Every design includes mechanics,
  cost, limits, visual signature, and provenance. Use for "new skill", "design a
  spell", "create an ability", "new power", "spawner", "powered building", "ward",
  "tower function", "technique".
---

> **Design doctrine (added 2026-10-09):** load
> `reference-library/design/creature-ability-design.md` (Part B —
> Sanderson's laws operationalized, constraint-as-identity, counterplay
> symmetry, signature-move, headroom, the item doctrine) and
> `reference-library/design/micro-detail.md` (the ability's pins —
> visible signature, sensory aftermath, the habit it creates, the
> everyday use) before Wave 1. Assembly runs the ability battery —
> "can't-do / counter / signature / headroom / first-law" — alongside
> the story-uses check.
> **Directive gate (added 2026-10-09):** before Wave 1, read
> `story-bible/director-brief.md` for this entity's CARD-SPEC /
> card-implications row — a commissioned forge without its filed
> directive is off-process (escalate to story-director). The card
> writes `canon-pending` at lock; the director's creation audit flips
> it to LOCKED.
> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready.
> Relevant here: `power-systems/skills, power-systems/spells, power-systems/panel-design, architecture/towers`.

# Ability Forge: Skills, Spells & Powered Structures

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
> **Load (canonical):** `.devin/skills/_shared/load-index.md` §forges —
> director-brief directive + meta + the owning-category index
> (`story-bible/index/<category>.md`) for sibling texture +
> collision-free naming. **Index row at lock (mandatory):** the output
> card/file appends `| <path> | <name> | <status> | <class/scope> |`
> to its category index — the creation audit verifies the row exists
> before any LOCKED flip.

The Power System Forge designs the *system* — tiers, sources, costs. This forge
designs the *things inside it*: the specific skill a character wields, the spell with
a name and a cost, the tower function that spawns watch-beasts. One forge, two scopes:

- **Ability** — something a character or creature *does*: a skill, spell, technique,
  passive, or power. Lives in `powers/abilities/`.
- **Structure** — something that *produces a function*: a spawner, a ward network,
  a tower's domain effect, a dungeon room's mechanic. A building that runs on the
  power system. Lives in `powers/structures/` (plus a location card if scenes
  happen there).

## Generation discipline (author-locked 2026-10-07)

**Axes first:** before waves, pin the system's fixed mechanics — source
(element/domain), activation shape (sustained/burst/ritual/triggered),
target-shape (self/touch/area/aura), cost-model (per-use/drain/upkeep),
and counterplay (what defeats it). Options that break the pinned
system are invalid on arrival.

**Option-writing rules:** every option must (a) differ on a **named
mechanical axis** — not three damage-flavors; name what varies
("per-second drain vs per-cast cost"), (b) carry the **concrete render**
only that reading produces (the on-page behavior), (c) name which system
constraint drives it, (d) respect the power-system's locked rules
(`powers/`). Synonym-options are invalid.

**Ask-for-doubts (mandatory):** when the power-system can't pin an axis,
when two options collapse to the same mechanic, or when a spec field
contradicts the system — STOP and ask. Never average ambiguity.

## Step 0 — Scope & Detail (always ask first)

- **Ability** — wielded by a person/creature. Ask who holds it (or who it's for).
- **Structure** — embodied in a place/object. Ask what it produces or does.
- **Detail level** — how deeply the card knows it:
  - **Low** — user-level knowledge: what it does, roughly what it costs;
    internals and exact numbers unknown.
  - **Medium** — practitioner knowledge: mechanics, limits, signature,
    progression paths — but not internals/exact figures.
  - **Full** — A-to-Z: exact mechanics, costs, failure modes, provenance,
    internals.

Choose by what the story must render — a signature skill the POV uses daily
with numbers on-page needs full; an ability glimpsed once needs low. Cards
upgrade later via the remaining waves. Every card records `**Detail level:**
low|medium|full` (boundary grades allowed) — chapters check it
(chapter-writer Step 0.5 flesh check + consistency-check).

**Every card also carries a `Discovery path:` field** (author-locked
2026-10-08) — how the mechanism is *learned on-page*, drawn from
`reference-library/narrative/discovery-craft.md`'s pattern bank
(hypothesis-loop / anomaly-drive / instrument-gate / mentor-map /
learn-by-breaking / distributed-synthesis / litRPG-asymmetry …),
plus the intended **wrong-first-model** and iteration cost. If the
holder already knows it at story-open, the field records
`pre-known (established)` — but for anything the MC will learn during
the story, the path is designed HERE, at forge-time — never improvised
mid-draft (the chapter-writer's discovery module renders it).
- **Either way**, check `powers/` first — the design must fit the locked system
  (source, cost model, tier rules). An ability that ignores the system's cost model
  is a continuity bug, not a cool idea.

## 1. Inputs

- **Scope** (from Step 0) + **holder/location** — who wields it or where it sits
- **System fit** — which Path/tier/source it belongs to (check the powers/
  system cards); if it's system-breaking (like Nil's copying), that's a design
  decision — flag it, don't smuggle it
- **Purpose** — what story job it does: combat tool, utility, signature move,
  progression milestone, economy engine, defense
- **Power budget** — where it sits on the system's scale; a ch.1 gutter kid's skill
  and a Holder's tower function are different budgets
- **Author's seed** — ask: "What's fixed? A name, an effect, a visual, a mechanic?"

## 2. Generate Options — Incremental Chat Waves

Present options **in chat, one dimension at a time** — slow and divided, never
a wall of design for approval. Each wave: **3 short options** for a single
dimension; author picks / mixes / modifies; next wave builds on prior picks.

**Wave order (abilities — skip what the author's seed already fixed):**

1. **Core effect** — the one-line mechanic (what it does, essence)
2. **Mechanics** — exactly how it works, step by step
3. **Cost** — what using it spends (stamina, mana, cooldown, attention,
   materials) — must match the system's cost model
4. **Limits** — range, duration, conditions, failure modes. The limit is where
   the story lives.
5. **Visual/sensory signature** — the reader-facing render
6. **Counterplay** — what beats it, what it can't do
7. **Progression path** — levels, stages, evolution, combo potential
8. **Provenance** — taught, copied, granted, awakened, researched
9. **Name + classification** — skill/spell/technique/passive; Path or source

**Wave order (structures):**

1. **Function** — what it produces or does
2. **Mechanics** — inputs → process → output, rate, capacity
3. **Power source & upkeep** — what fuels it, decay if unmaintained
4. **Limits** — throughput, range, failure modes
5. **Physical form** — what it looks like, where it sits
6. **Control & access** — who commands it, what happens if captured
7. **Name**

Design requirements (checked at assembly, enforced in every option):

**Abilities:**
- **Name + classification** — skill/spell/technique/passive; Path or source it
  belongs to
- **Mechanics** — exactly what it does, step by step. "Moves quietly" fails;
  "muffles footfalls within 2 paces by dampening sound at contact" passes
- **Cost** — what using it spends (stamina, mana, cooldown, attention, materials)
  — must match the system's cost model
- **Limits** — range, duration, conditions, failure modes. The limit is where the
  story lives.
- **Visual/sensory signature** — what it looks/sounds/feels like on-page (the
  reader-facing render)
- **Provenance** — where it comes from: taught, copied, granted, awakened,
  researched. An ability without a source is an orphan.
- **Progression path** — how it grows: levels, mastery stages, evolution, combo
  potential with other abilities
- **Counterplay** — what beats it, what it can't do, who shrugs it off

**Structures:**
- **Name + function** — what it produces or does (spawns watch-beasts, projects a
  ward, refines materials, grants a domain buff)
- **Mechanics** — how the function works: inputs → process → output, rate, capacity
- **Power source** — what fuels it (tower core, holder's reserve, ambient radius
  energy, materials consumed)
- **Upkeep & decay** — what it costs to run, what happens when unmaintained
- **Limits** — throughput, range, what it can't produce, failure modes
- **Physical form** — what it looks like, where it sits, how characters interact
  with it
- **Control & access** — who can use/command it, how it's secured, what happens
  if it's captured or broken
- **Story function** — what it enables in the plot (defense, economy, escalation,
  a thing worth fighting over)

**Every assembled design ends with:**
- **Story uses** — 3+ ways it serves the plot
- **Risk** — the honest weakness (too strong for its tier, boring visual,
  duplicates an existing ability, breaks the cost model)
- **The battery** (`design/creature-ability-design.md` §3 — added
  2026-10-09): one-sentence rule a reader could repeat · limitation
  creates techniques (not just tires) · three can't-dos · a named
  counter · the power couldn't belong to a different personality ·
  a canonized signature technique · legible growth ceiling ·
  abuse-paths walked · (LitRPG) ledgered from first appearance.
  Failures get re-waved, not explained away.

## 3. Assemble & Confirm

When all waves are picked, assemble the complete design **in chat** — one
consolidated block covering mechanics, cost, limits, signature, counterplay,
progression, provenance, name — plus story uses and risk. Confirm or adjust,
then lock.

## 4. Lock & Store

On the author's pick/mix/modify:

- **Abilities** → `story-bible/powers/abilities/<slug>.md`
- **Structures** → `story-bible/powers/structures/<slug>.md` (+ a location card in
  `locations/` if scenes happen inside it)

```markdown
# [Ability|Structure]: [Name]

**Status:** canon-pending — [date] (flips to LOCKED when the
director's creation audit passes — an unaudited card is pending)
**Detail level:** [low | medium | full]
**Battery:** [PASS <date> — ability battery (can't-do / counter /
signature / headroom / first-law) · or the FAIL→re-waved record]
**Waves run:** [manifest — which waves ran / which canon pinned]
**Library refs:** [reference-library entries consulted — files +
sections — or `none stocked for <class>`]
**Scope:** [ability / structure]
**System fit:** [Path / tier / source]
**Discovery path:** [how the mechanism is learned on-page — the
pattern + wrong-first-model + iteration cost, or
`pre-known (established)`]
**Bank source:** [domain file + entry · or `designed new — appended
to <domain>.md` · structures: `n/a`]
**Bank rarity:** [C/U/R/E/L + the stat-floor flag where rarity
demands one · structures: `n/a`]

## Mechanics
[exactly what it does — step by step]

## Cost & Limits
[cost, range, duration, conditions, failure modes]

## Signature — the render block (Blueprint Bar)
[the scene-writeable surface — draftable without inventing:
- use-picture: what it looks like happening (per level-band if the
  render changes with mastery)
- effort texture: what it costs the wielder's body/face/breath
- failure visuals: what a bad/wrong attempt looks like on-page
- bystander view: what an unpowered witness actually sees
- micro-details: the glow/scratch/pulse specifics — color, motion,
  residue, the after-image it leaves
- the tell: what an opponent can read before it fires
- the habit it creates: what the power does to the user's body/behavior
  over time (overuse marks, compensating rituals)
- the petty use: the everyday chore it touches — cooking, travel,
  chores; everyday use is what makes powers feel real]

## Provenance / Construction
[where it comes from / how it was built]

## Progression / Upkeep
[how it grows — or what it costs to run]

## Counterplay / Vulnerability
[what beats it / how it breaks]

## Known Holders / Instances
[who has it / where instances exist]

## Changelog
- [date] created — locked
```

Update `glossary.md` with the name. If it's a holder's ability, add it to their
character card and progression-log baseline.

**Mechanical lock-check (mandatory — greps, not vibes):**
- **Name-collision** — grep the locked name + aliases against
  `index/powers.md`, `narration-names.md`, and `glossary.md`. A hit is
  a rename decision in chat, never a silent ship.
- **Required fields filled** — Status / Detail level / Battery /
  Waves run / Library refs / Scope / System fit / Discovery path /
  (ability cards) Bank source + Bank rarity — present with real
  values, not template brackets. A missing `Bank source:` row on an
  ability card fails the bank-backfill rule on arrival.
- **Index row landed** — `index/powers.md` carries the card's row
  (`| powers/<abilities|structures>/<slug>.md | <name> | canon-pending
  | <class/scope> |`) before the lock is reported.
- **System-fit receipt** — the card's cost + counterplay lines cite
  the locked-system rule they conform to (a `powers/` system card or
  mechanics-ledger row). A cost model asserted without a cite is
  unverified — flag it, don't file it.

## 5. Handoff

- **Creation audit** → offer "Send the card to the director's creation
  audit?" — the LOCKED flip; the card sits `canon-pending` until it runs
- **Holder integration** → add to the character's card + progression-log; if it's
  a copied/learned ability, log the provenance
- **Structure placement** → location card + map entry if it's a place
- **Scene use** → chapter-writer / action-forge renders it on-page using the locked
  mechanics — the signature stays consistent because the design is locked

## 6. Rules

- **Ask scope first.** Abilities and structures are different deliverables.
- **System fit is mandatory.** Check the locked power system before designing —
  cost model, tier rules, source. System-breakers get flagged, not smuggled.
- **Options live in chat, one dimension per wave** — 3 options each; the next
  wave builds on prior picks. Granularity follows the author.
- **Progression "all" = all directions *open*.** When the author picks all
  progression lines, it means every direction is *possible* — the actual path
  is chosen later, stage by stage, in play. Record as "all lines open," never
  as simultaneous upgrades.
- **Mechanics + cost + limits + signature = a design.** "A fire spell" isn't.
- **The limit is the design.** An ability without a failure mode is a plot hole
  generator. Every option states what it can't do.
- **Provenance is mandatory.** Every ability has a source; every structure has a
  builder. Orphaned powers break the world.
- **Signature is reader-facing.** The visual/sensory render is what appears on
  page — design it like prose, not stats. **A one-line signature is a
  THIN card** (Blueprint Bar) — a drafter must be able to render the
  ability from this section alone: every scratch, glow, and pulse.


## MANDATORY BANK SOURCING (author-locked 2026-09-26)
Before designing ANY skill or spell — new, derived, or copied —
load `power-systems/skills/domains/<domain>.md` and/or
`power-systems/spells/domains/<domain>.md` — the canonical domain
banks (~3,000 base entries + evolution chains + combos files);
`INDEX-skills.md` / `INDEX-spells.md` are the lookups. Rules:
- If a bank entry covers the need → **lift and adapt it** (rename +
  restat to the novel; keep the mechanic). Log the bank row used.
- If nothing covers it → design new, then **append it to the bank**
  in its section with all fields filled. The bank only grows.
- Rarity must be declared (C/U/R/E/L) and justified vs the power
  ceiling — the bank's tiers are the yardstick.
- A chapter plan/draft introducing an unbanked, undesign-gated
  skill = flag, same weight as a missing entity card.

- **Existing cards must be backfilled (author-locked 2026-09-26):**
  every `powers/abilities/*.md` card gets a `**Bank source:**` line
  (domain file + entry) and a `**Bank rarity:**` tag. Cards that
  predate the bank are not exempt — refill at next touch, and a
  sync pass fills any card still missing the fields.


## Progression canon (novel-side, locked 2026-09-26)
When statting a card for a novel using the Path system:
- **Output = level × stats.** A card's *mechanic* doesn't grow — the
  LEVEL expresses how much of the mechanic the wielder can reach, and
  STATS decide the throughput. Design the mechanic's full ceiling in
  the card; the level-gate is a reach problem, not a feature unlock.
- **No stat-grants on skills/spells.** A card may never list
  "+stat per level" — stats come from training + professions only.
- **Fusion = rare, evolution = very rare.** Don't design either as a
  routine growth path; a chain/combo on a card is a *ceiling*, not a
  plan.
- **Rarity must respect stats:** a high-rarity entry must flag its
  stat floor — an E/L entry with no stated stat demand fails the audit.
