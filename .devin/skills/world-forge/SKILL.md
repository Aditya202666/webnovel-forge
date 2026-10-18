---
name: world-forge
description: >
  Design a world's macro-frame — the central pressure, scope, geography,
  power structure, economy, history layers, daily texture, factions, and
  where the protagonist sits inside it. Incremental chat waves; locks to
  story-bible/world/overview.md and delegates depth to city-planner,
  org-forge, tech-forge, map-forge. Use for "world", "worldbuilding",
  "design the world", "setting", "world forge".
---

> **Reference library:** `world/` shelves, `culture/`, `economy/`,
> `language/` before inventing — stocked entries are copy-ready.

# World Forge: The Macro-Frame

> **Novel root:** all `story-bible/`, `work/`, `exports/` paths are relative
> **Load (canonical):** `.devin/skills/_shared/load-index.md` §forges —
> director-brief directive + meta + the owning-category index
> (`story-bible/index/<category>.md`) for sibling texture +
> collision-free naming. **Index row at lock (mandatory):** the output
> card/file appends `| <path> | <name> | <status> | <class/scope> |`
> to its category index — the creation audit verifies the row exists
> before any LOCKED flip.
> to the active novel in `novels/<slug>/` (pointer: `webnovel-forge/.active-novel`).

The world is the pressure-machine the characters live inside — designed
*around the story's needs*, not as an encyclopedia. One question per wave,
options that genuinely differ, the author picks, the next wave builds on
the pick. Sub-elements that need real depth delegate mid-process (a city →
city-planner, a faction → org-forge, the tech ladder → tech-forge).

**Generation discipline (author-locked 2026-10-07):** world options vary on
the *difference axes* — **what's different from baseline Earth** (the rule),
**how deep the difference runs** (cosmetic → structural → everything),
**who profits/who bleeds** under the rule (every world-rule has winners and
losers — the loser-side is where plot lives). Every option carries the
concrete daily-life detail only that reading produces. When options collapse
to aesthetic variants, STOP and ask.

## Wave 0 — The seed

Load: meta.md (genre/promise), the author's one-line premise, any existing
world fragments. Ask what's already fixed — "is there an image you can't
let go of? (a city, a mark, a guild)". Options build around the seed.

**Wave protocol (author-locked 2026-09-30 — detail-accumulation):** every
wave presents *descriptive* options — each option reads as a short evocation
of the world/person, not a label ("options that sound like prose, not a
menu") — AND always asks the author for their own details: "what do you
see here? what would you add/change?" The author may pick an option, mix
options, or answer with their own description — which then becomes the
wave's pick and shapes every later wave. Detail accumulates round over
round; a wave that collects no author input beyond a click is a shallow
wave.

## The two phases (author-locked 2026-09-30 — inventory before design)

The world's premise is BUILT, not picked. The early waves only ask what
*exists* — element batches, multi-select, author may add their own — with
no definitions attached yet. Only after the inventory is locked do the
elements get designed, one wave each. Picking a "central pressure" before
the inventory exists puts the cart first: a world isn't a thesis with
props, it's parts that *become* a thesis.

### Phase A — Element inventory (batches until "enough")

Present batches of world-elements, ~4 per wave, multi-select + Other.
**Nothing is defined yet** — "dungeons: yes/no/maybe," not "what are
dungeons." Every wave must offer *fresh creative options* — never
re-skin the same four. Batches continue until the author says the
inventory is full:

- **Power/places:** living towers, dungeons, rifts/portals, ancient
  ruins, awakened sites, great trees, cities-on-something-alive,
  floating holds, undercities…
- **Systems/force:** a visible System (stats/screens), silent magic,
  marks/sigils, contracts/pacts, crafted channels, hereditary powers,
  stolen/taken powers, professions-as-powers…
- **Peoples/orders:** guilds, academies, noble houses, churches,
  clans/tribes, companies, orders-of-monsters, human-adjacent races…
- **Objects/resources:** named metals, Seeds/eggs, relics, currencies
  of power, food-of-power, marks you can buy, inheritance-objects…
- **Forces/events:** the apocalypse past/coming, the dead rising-ish,
  the wild walls, the fade-zones, the season-that-isn't…

The author may always answer with their own element; add it to the
inventory verbatim.

### Phase B — Element design (one wave per picked element)

For EACH element the inventory kept, run a design wave — 4+ options,
each a descriptive evocation (prose-feel, not a label) + the author's
own details always invited. The design wave's questions adapt to the
element — for dungeons: how they're born/used/shaped, who owns them,
what they yield; for a System: display form, class mechanism, what it
wants, what it can't see; for a faction: its hold, its want, its face.

**Sub-entity delegation:** elements needing real depth hand off mid-
process — a city → city-planner, an org → org-forge, the tech ladder →
tech-forge, a map → map-forge. The wave sketches the slot; the forge
fills it.

### Phase C — Assembly (the world becomes a thesis)

| # | Wave | The question |
|---|------|--------------|
| 1 | **The pressure** | NOW: what the assembled elements squeeze — the force the picked parts naturally generate (a debt-System + forgotten zones = class-war; a kind System + slots-that-don't-fit = loving leash). Offers 3-4 readings of the parts. |
| 2 | **Scope** | How much world the story touches. |
| 3 | **Geography/stage** | The spaces the plot plays on. |
| 4 | **Economy** | What people trade, who starves, what work looks like. |
| 5 | **History layers** | 2–3 usable pasts that still shape behavior. |
| 6 | **Daily texture** | Food, labor, shelter, fear, festival — the Tuesday the reader lives in. |
| 7 | **The unsaid** | What nobody talks about — taboo/secret the structure hides (feeds reveal-plan). |
| 8 | **The protagonist's slot** | Where the MC sits in the machine. |

## Lock

Assemble in chat → write `story-bible/world/overview.md` (the macro-frame
doc: pressure, scope, power, economy, history, texture, factions, unsaid,
MC's slot) + changelog. Sub-entities spawned during waves get named in the
doc + queued for their own forges (lookahead rows).

## Rules

- **Scope discipline** — build what the arc touches, name the rest.
  A continent drawn when the story lives in one city is wasted depth.
- **Pressure-first** — the world exists to press the characters, not to
  be described. Every wave answers "how does this squeeze someone?"
- **Texture is mandatory** — Wave 7 is not optional; a world without a
  Tuesday is a stage set.
- **Delegate depth** — the wave sketches; the owning forge fleshes. No
  orphaned factions/cities/systems.
- **The unsaid is canon** — what the world hides is plot fuel; log it to
  reveal-plan at lock.

## Chaining

After lock: (a) design the story's home city? → city-planner (b) the
power/progression system? → **power-system-forge** (c) the MC's slot →
character-planner (d) first arc → arc-planner.
