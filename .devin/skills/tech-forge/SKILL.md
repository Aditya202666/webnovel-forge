---
name: tech-forge
description: >
  Build the world's technology tree and advancement system — incremental
  chat waves, element-systems-first. First the element systems that exist
  (cultivation, spells, wizardry, alchemy, rune-craft, golemry, mark-science,
  engineering…), offered in batches until the author says enough. Then the
  domains (weapons, warfare/invasion, communication, transportation,
  medicine, research, agriculture, construction, economy, law, energy,
  daily life), offered in batches until the author says enough. Then each
  chosen domain gets its own sub-waves. Delegates named sub-entities to
  sibling skills (items, creatures, flora, orgs, abilities, locations).
  Use for "tech tree", "technology", "advancement", "what can this world
  build", "tech forge".
---

> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready.
> Relevant here: `materials/, architecture/, world-mechanics/, alchemy/`.

# Tech Forge — The World's Technology Tree, Elements → Domains

> **The image test (author-locked 2026-10-13 — hard bar, no silent
> waivers):** every entity description — plant, creature, item,
> working, place, person — must be granular enough that EVERY
> reader pictures the same image: a signature visual + exact spec
> (size/measure, color-shade, structure, behavior, distance-view)
> + quality-tells. Below-bar = FAIL at any gate. Waiving requires
> a clear author reconfirmation (explicit yes/no asked in chat),
> never implicit. Canon: `.devin/skills/_shared/image-test.md`.

> **Novel root:** all paths relative to the active novel in `novels/<slug>/`.
> **Load (canonical):** `.devin/skills/_shared/load-index.md` §forges —
> director-brief directive + meta + the owning-category index
> (`story-bible/index/<category>.md`) for sibling texture +
> collision-free naming. **Index row at lock (mandatory):** the output
> card/file appends `| <path> | <name> | <status> | <class/scope> |`
> to its category index — the creation audit verifies the row exists
> before any LOCKED flip.

Builds the canonical answer to *"what can this world build, know, and wield —
and who controls it."* Wave discipline: **one dimension per wave, 3 options +
a marked recommendation, author picks before the next wave.**

**Generation discipline (author-locked 2026-10-07):** technology options
vary on the *diffusion axes* — **who has it** (guild-locked / widespread /
lost / emerging), **what runs on it** (dependence — what breaks if it
vanishes), **the control point** (the scarce input or guarded knowledge that
decides who profits). Every option carries a concrete downstream effect
only that reading produces (what it does to prices, war, travel, craft).
When options collapse to different kinds of shiny, STOP and ask.

## The Two Open-Ended Rules (author-directed)

1. **Elements first, domains second.** The world's element palette is locked
   before any domain is asked — the elements are the ingredients every
   domain's answers draw from.
2. **A step ends only when the author says enough.** Element batches and
   domain batches keep coming — new options every wave — until the author
   declares the set complete. Never close a set on your own judgment.

## Step 0 — Inputs

- **Scope:** whole world / one civilization or kingdom / one domain deep-dive /
  a gap-fill (a chapter needs a mechanism the bible doesn't define).
- **Existing canon:** read `story-bible/world/technology.md` and the
  novel's `powers/` system cards first — the tree hangs on them, never contradicts.
- **Depth:** low / medium / full — how much internals the tree records.

## Wave Set A — Element Systems (batches until "enough")

Offer element systems in batches of ~3-4 per wave. Seed list (mix, modify,
add freely — the author can always name their own):

- Mundane engineering — craft, tools, machines; no magic
- Alchemy — transmutation, potions, powders, reagents
- Rune-craft / inscription — engraved or written effects
- Spell-craft (T3+) — aetheric working by spell professions
- Cultivation / essence-work — internal power techniques
- Golemry / construct-craft — tower-spawned or crafted constructs
- Mark-science — mark-linked tech, webs, sensing
- Herb/flora-craft — botanical products, brewing
- Beast-craft — tamed or used fauna
- Faith/rite-craft, blood-craft, dream-craft, others — author-defined

Each wave ends with "more elements or enough?" — keep offering until the
author says the palette is complete. For each picked element, one line of
provenance (who uses it, where it comes from) before moving on — an element
without an owner is a continuity bug.

## Wave Set B — Domains (batches until "enough")

Offer domains in batches of ~3-4 per wave. Seed list:

- Weapons & armor — what people fight with, craft tiers, enchanted gear
- Warfare & invasion — armies, siege, border-defense, war-assets
- Communication — signals, flares, webs, couriers, networks
- Transportation — land, beasts, wagons, water, air, gates
- Medicine & healing — herb-craft, alchemy, healers, plague response
- Research & scholarship — research towers, academies, who studies what
- Agriculture & food — crops, fade-adjacent farming, food security
- Construction & architecture — walls, buildings, materials
- Economy & currency — coin, trade goods, what's valuable and why
- Law & administration — ledgers, registries, courts, licenses
- Energy & resources — muscle, aether, essence, fade resources
- Daily life & craft — household goods, clothing, what the gutter touches

Each wave ends with "more domains or enough?" — keep offering until the
author says the set is complete.

## Wave Set C — Per-Domain Sub-Waves

For every domain the author kept, run its own waves (one question each,
3 options + recommendation, informed by the locked element palette):

1. **Baseline model** — how does this domain work at its core? (3+
   genuinely different models)
2. **Element expression** — which of the locked element systems power it,
   and how? (multi-select; skip elements that don't apply — say so)
3. **Tiers & control** — where the domain's tech sits on the tier ladder,
   who produces it (craft economy / tower / state / guild), who can access
   it (mark-gated? price-gated? open?), and what it **cannot** do — the
   limit is usually the story hook.

A domain is done when the author says so — keep asking inside the domain
if they want finer grain.

## Delegation (mandatory — no orphan tech)

When a wave names something needing its own card, invoke the owning skill
mid-process or queue it flagged:

- Named weapon / artifact / vehicle → `item-forge`
- War/transport beast → `creature-forge` (Part A/B)
- Plant/herb with tech use → `creature-forge` (Part C — flora)
- Producer / arsenal / academy / guild → `org-forge`
- Powered mechanism / flare system / construct → `ability-forge`
- Facility / workshop / post → `location-forge`
- Spell or technique → `ability-forge`

## Output

`story-bible/world/tech-tree.md`:

```markdown
# Tech Tree — [World/Realm name]
**Status:** LOCKED — [date]   **Scope:** [...]   **Depth:** [...]

## Element Systems (the locked palette, each with provenance)
## Domains
### [Domain]
- Baseline: [...]
- Powered by: [elements + how]
- Tiers & control: [...]
- Limits (can't do): [...]
- Delegated cards: [links]
## Open Questions
## Changelog
```

A domain that outgrows the master doc splits into `world/tech-tree/<domain>.md`.

## Rules

- **Elements before domains** — always (author-directed).
- **Batches until "enough"** — a set closes only on the author's word.
- **Concrete over complete** — three named mechanisms beat ten vague fields.
- **Canon-check every wave** — world/technology.md, the powers/ system
  cards, on-page chapters; contradictions stop and report.
- **Every element has an owner** — who uses it, where it comes from.
- **Every domain has a can't** — the limit is the story hook.
- **Catch-all** — "anything special you want to add?" → `unknown` if nothing.
