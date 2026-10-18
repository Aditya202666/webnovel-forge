---
name: creature-forge
description: >
  Create species and creatures for a webnovel — sentient races (elves, demi-humans),
  beasts, monsters, and flora (plants, herbs, fungi, trees), at two scopes: the
  species canon (the kind — locked reference profile) or an individual specimen
  (a specific creature/patch for a scene). Covers looks, build, temperament,
  behavior, powers, skills, habitat, society, threat mechanics — and for flora:
  appearance by part, size, environment, life cycle, uses, gathering, and
  economics. Built to create original iconic species, not generic fantasy
  filler. Use for "creature", "monster", "beast", "race", "species", "plant",
  "herb", "fungus", "tree", "flora", "new race", "bestiary", "creature forge",
  "design a monster".
---

> **Design doctrine (added 2026-10-09):** load
> `reference-library/design/creature-ability-design.md` (§3 — the
> creature battery + the design rules it checks) and
> `reference-library/design/micro-detail.md`
> (the pin-level doctrine — what the render block must carry so two
> writers draw the same creature) before Wave 1. The assembly runs the
> designed-vs-assembled battery, not just the Iconic Test — a creature
> that passes the Iconic Test but fails silhouette/ecology/
> behavioral-signature is still assembled.
> **Directive gate (added 2026-10-09):** before Wave 1, read
> `story-bible/director-brief.md` for this entity's CARD-SPEC /
> card-implications row — a commissioned forge without its filed
> directive is off-process (escalate to story-director). The card
> writes `canon-pending` at lock; the director's creation audit flips
> it to LOCKED.
> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready.
> Relevant here: `creatures/, flora/`.

# Creature Forge: Species & Individuals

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

**Generation discipline (author-locked 2026-10-07):** a creature is an
*ecological machine* first — options vary on **ecological role**
(predator/prey/symbiote/keystone/scavenger), **encounter-shape** (how a
scene meets it — ambush/stalk/display/migration), **use-value** (what the
world takes from it — hide/meat/component/danger), and **pressure it puts
on the story's locals** (who hunts it, who fears it, who profits). Every
option carries a concrete behavior only that reading produces. When
options collapse to three colors of monster, STOP and ask.

One forge, two scopes:

- **Species** — the *kind*: the race of demi-humans, the beast species hunters kill,
  the monster type that haunts the fade. Locked into the bible as the canonical
  reference every individual is drawn from.
- **Individual** — a *specimen*: the specific creature in a scene, with its own
  condition, quirks, and stats — always diffed against its species profile if one
  exists.

## Step 0 — Three Questions (always ask first)

**Scope:** species canon or individual specimen?

**Detail level:** how deeply the card knows the creature —
- **Low** — street-level familiarity: what it looks like, what it does
  publicly; internals unknown (no upkeep numbers, recipe, exact
  strength/weight). Daily interaction without personal knowledge.
- **Medium** — close working knowledge: capabilities, senses, behaviors,
  ranges observed over years — but not internals.
- **Full** — A-to-Z: upkeep, production recipe, exact stats, internals,
  secrets.

Choose by what the story must render — e.g., a city's golem garrison is
often **low–medium**: seen daily, fought rarely, never dissected. Cards
upgrade later via the remaining waves. Every card records `**Detail
level:** low|medium|full` (boundary grades allowed) — chapters check it
(chapter-writer Step 0.5 flesh check + consistency-check).

**Sub-category:**
- **Race** — a sentient people: elves, demi-humans, beastfolk, constructs. Culture,
  language, politics, a place in the world's order. Allies, citizens, enemies — or
  the MC's own kind.
- **Beast** — an animal-like species: huntable, tamable, part of the ecosystem.
  Watch-beasts, mounts, livestock — not evil, just animals with teeth.
- **Monster** — a threat-driven species: what hunts *you*. Defined by danger and
  the antagonist-fauna niche it fills.
- **Mixed/other** — sentient monsters, beast races, anything that doesn't fit
  cleanly. Build the hybrid.
- **Flora** — a plant, herb, fungus, tree, vine, or crop species: gathered,
  cultivated, medicinal, poisonous, trade goods, or fade-zone growths. Defined
  by environment, parts, and use-value rather than temperament or threat.
  Runs Part C; cards live in `story-bible/flora/`.

The sub-category changes which dimensions matter: races need culture and society;
beasts need ecology and use-value; monsters need threat mechanics and weakness;
flora needs parts, environment, uses, and gathering mechanics.

---

# PART A — Species Scope (the canon)

## A1. Inputs

- **Sub-category** (from Step 0)
- **Role in the world** — ecosystem/order slot: apex predator, labor class, border
  sentinels, fading elder race, invasive species
- **Power-system relation** — how they interact with the world's mechanics (e.g.,
  can they bear marks? tower-grown signature species? do they sense allegiance
  energy?)
- **Scale of presence** — one specimen, a pack, a nation, a dying remnant
- **Author's seed** — ask: "What's fixed? A look, a power, a vibe, a role?"
- **Genre conventions** — what the target reader expects and where to subvert

## A2. Generate Options — Incremental Chat Waves

Options are presented **in chat, one dimension at a time** — slow and divided.
Never dump a full species profile for approval. Each wave: **3 short options**
(1-3 lines each) for a single dimension, **with one marked as recommended**
(your pick + one line of why — the author still decides). The author picks /
mixes / modifies / rejects; then generate the next wave **informed by every
pick so far**.

**Wave order (adapt to sub-category and author's seed — skip dimensions the
author already fixed):**

1. **Silhouette + core truth** — the one-line visual a reader recognizes
   instantly, and the biological/construct fact everything else follows from
2. **Body** — size, build, covering, coloring, within-species variation
3. **Temperament** — default disposition and its range
4. **Powers & skills** — what they do, at what strength, cost/limit. **Every
   picked ability is then forged via ability-forge** (incremental chat waves)
   into a card at `powers/abilities/<slug>.md` — or `powers/structures/`
   for tower functions — and linked from the species file. Creatures don't
   get orphaned powers.
5. **Behavior** — how they hunt, work, fight, flee, rest — observable patterns
6. **Sub-category specifics** — society/culture (race) · ecology/use-value/
   tamability (beast) · threat mechanics/territory/fear factor (monster) ·
   the hybrid answer (mixed)
7. **The contradiction** — reputation vs. reality
8. **Names** — self-name vs. what others call them; type/roster names; slang
9. **Story uses** — 3+ ways the species serves the plot
10. **Catch-all** — always the last wave: ask the author "Anything special you
    want to add?" — an open slot for quirks, secrets, signature details, or
    hooks no earlier wave covered. If nothing is provided, the card's Special
    field records `unknown` — an explicit gap to fill later, never a silent
    skip.

If the author brings a detailed spec (e.g., "humanoid golems, three types,
weak because the mix is non-compatible"), don't re-offer what's fixed — start
the waves at the first open dimension and design around their spec.

## A3. The Iconic Test

Original doesn't mean exotic — it means **memorable and coherent**. The
assembled result must pass:

- **One strong silhouette** — recognizable in a single image
- **One biological truth** — the physical fact everything else follows from
  (hollow bones → fragile but flighted; markless → unreadable → feared)
- **One cultural/behavioral signature** — the thing they *do* that no one else does
- **One contradiction** — the gap between reputation and reality (goblins are
  vermin — and the best mechanics alive)
- **Fits the world** — shaped by *this* world's rules (towers, marks, the fade),
  not a species that could exist anywhere

If the assembled species reads as "elf but blue" or "dragon but smaller," it
fails — reopen the wave that made it generic.

## A4. Assemble & Confirm

When all waves are picked, assemble the complete profile **in chat** — one
consolidated block covering every dimension — **then run the
designed-vs-assembled battery (creature-ability-design.md §3 —
mandatory before confirm):** silhouette/shape language · one
biological truth the design follows from · impossible pin balanced by
mundane anchors · habitat→diet→body→behavior chain · telegraphed
threat with readable counterplay. Each item gets PASS/FAIL on the
assembled profile — a FAIL re-waves that dimension, it doesn't get
excused. Then ask for a final confirm or adjustment, and record the
verdict on the card's `**Battery:**` line.

## A5. Lock & Store

On the author's pick/mix/modify, write the canonical entry:

- **Races** → `story-bible/races/<slug>.md`
- **Beasts & monsters** → `story-bible/creatures/<slug>.md`

```markdown
# [Race|Beast|Monster]: [Name]

**Status:** canon-pending — [date] (flips to LOCKED when the
director's creation audit passes — an unaudited card is pending)
**Detail level:** [low | medium | full]
**Battery:** [PASS <date> — creature-ability-design.md §3 · or the
FAIL→re-waved record]
**Waves run:** [manifest — which waves ran / which canon pinned]
**Library refs:** [reference-library entries consulted — files +
sections — or `none stocked for <class>`]
**Sub-category:** [race / beast / monster]

## Taxonomy & Names
[self-name vs. what others call them; variants/subspecies]

## Appearance
[the silhouette + full physical description + within-species variation
— plus the design pins (micro-detail.md): the impossible pin · the
mundane pin · the arrival cue (detected before seen: sound/smell) ·
the physical trace it leaves in the world · the involuntary tell]

## Temperament & Behavior
[disposition, observable patterns, how they hunt/work/fight/flee]

## Powers & Skills
[abilities, strength, costs, limits — with power-system interaction.
Each named ability links its locked card: `powers/abilities/<slug>.md`]

## [Society & Culture | Ecology & Use | Threat & Territory]
[sub-category-specific section]

## The Contradiction
[reputation vs. reality]

## Story Uses
[how this species serves the plot]

## Individuals on Page
[named/known individuals, if any — link to character cards]

## Special
[anything no wave covered — quirks, secrets, hooks; `unknown` if none
offered — fillable later]

## Changelog
- [date] created — locked baseline
```

Update `glossary.md` with the species name + terms it introduces. If it has
territory, note it in `maps/`.

---

# PART B — Individual Scope (a specimen for the page)

An individual is drawn from its species canon — check `races/` and `creatures/` for
a locked profile first. If one exists, the individual inherits it and only the
*variation* gets designed (this one's scar, age, temperament quirk, condition). If
none exists and the individual will recur, offer to lock the species first (Part A).

## B1. Wave 1: Creature Concept

Generate **3 creature concepts**, each covering:
- What it is (species, appearance, size — inherited or new)
- What role it plays (threat, ally, resource, mystery, background)
- What makes *this one* interesting (unique behavior, condition, history)
- How it affects the story (encounter type, plot relevance)

**Creature types:**
- **Predator** — hunts for food (territorial, pack or solitary, ambush or pursuit)
- **Guardian** — protects something (territory, treasure, person, secret)
- **Parasite** — feeds on something (host, energy, emotion, magic)
- **Symbiote** — lives with something (mutual benefit, dependency, bond)
- **Apex** — top of the food chain (rare, powerful, feared, respected)
- **Swarm** — dangerous in numbers (individually weak, collectively deadly)
- **Construct** — created, not born (golem, undead, artificial, summoned)
- **Spirit** — non-physical entity (ghost, elemental, fae, demon)
- **Hybrid** — combination of types (chimera, corrupted, evolved)
- **Domesticated** — tamed or bonded (mount, companion, livestock, weapon)

## B2. Wave 2: Core Dimensions

### Physical Description (generate 3 options)
- Size (relative to human — tiny, small, human-sized, large, massive, colossal)
- Appearance (body plan, covering, color, distinguishing features)
- Sensory details (sound it makes, smell, how it moves, what its presence feels like)
- What people notice first (the feature that defines it)
- How it looks when calm vs. threatened vs. attacking
- **Variation from species canon** — scars, age, size, condition, mutation

### Behavior (generate 3 options)
- Temperament (aggressive, defensive, curious, indifferent, territorial, playful, cunning)
- Social structure (solitary, pair, pack, herd, colony, hive)
- Activity pattern (nocturnal, diurnal, crepuscular, seasonal, triggered)
- Hunting/feeding behavior (ambush, pursuit, trap, scavenging, grazing, parasitic)
- Reaction to humans (flee, ignore, observe, threaten, attack, approach, bond)

### Habitat (generate 3 options)
- Where it lives (terrain, climate, specific location type)
- Territory size (how much space it needs)
- How it shapes its environment (nests, marks territory, alters landscape)
- What it competes with (other creatures for the same niche)
- What it coexists with (symbiotic or neutral relationships)

### Threat Assessment (generate 3 options)
- Danger level (harmless, nuisance, dangerous, deadly, catastrophic)
- What makes it dangerous (strength, speed, venom, numbers, intelligence, ability)
- What makes it vulnerable (weakness, blind spot, dependency, fear)
- How to survive an encounter (fight, flee, hide, negotiate, distract, outsmart)
- What happens if you kill it (consequences — ecological, social, magical)

## B3. Wave 3: Story Integration

### Role in the Story (generate 3 options)
- **Obstacle** — blocks the protagonist's path (must be fought, avoided, or outsmarted)
- **Resource** — provides something valuable (materials, food, information, transport)
- **Ally** — bonds with the protagonist (companion, mount, guardian)
- **Mystery** — its existence raises questions (where did it come from? What does it want?)
- **Symbol** — represents something (the wilderness, corruption, the world's danger)
- **Catalyst** — its appearance changes the story (migration, invasion, awakening)
- **Background** — part of the world's texture (not a plot element, but adds immersion)

### Ecological Role (generate 3 options)
- What it eats (its place in the food chain)
- What eats it (its predators — or lack thereof)
- How it affects the environment (pollinator, scavenger, apex regulator, invasive)
- What happens if it's removed (ecological consequence — matters for world consistency)
- How it interacts with the power system (does it use magic? Is it affected by it?)

### Encounter Design (generate 3 options)
- How the protagonist first encounters it (stumbles on it, hunts it, is hunted by it, hears about it)
- What the encounter teaches (about the world, about the protagonist, about the creature)
- How the encounter escalates (if it does — not every encounter should be a fight)
- What the reader should feel during the encounter (fear, wonder, sympathy, disgust, awe)

## B4. Genre-Specific Dimensions

**Fantasy**
- Magical properties (innate magic, magical resistance, magical origin)
- Relationship to the magic system (uses it, is affected by it, is immune to it)
- Sentience level (animal, semi-sentient, fully sentient, alien intelligence)

**LitRPG / Progression**
- Monster type (normal, elite, boss, raid boss, world boss)
- Level/difficulty rating (what level party should face it)
- Drops/rewards (what it provides when defeated — materials, experience, items)
- Spawn conditions (where and when it appears — dungeon, field, event)

**Cultivation**
- Spirit beast grade (mortal, earth, heaven, immortal, divine)
- Bloodline (what lineage it carries — affects potential and abilities)
- Taming potential (can it be bonded? What does it require?)
- Core/essence (what it provides for cultivation — beast core, blood essence)

**Sci-Fi**
- Origin (natural evolution, engineered, alien, mutated, artificial)
- Intelligence level (animal, proto-sentient, sentient, superintelligent)
- Technology interaction (how it responds to tech — vulnerable, immune, attracted)

## B4b. Catch-all (always last)

Ask the author: **"Anything special you want to add?"** — an open slot for
quirks, secrets, signature details, or hooks no earlier wave covered. If
nothing is provided, the card's Special field records `unknown` — an
explicit gap to fill later, never a silent skip.

## B5. Individual Card Template

```markdown
# Creature: [Name or designation]

## Identity
- Species: [link to locked species profile, or "unique/undocumented"]
- Type: [predator / guardian / parasite / symbiote / apex / swarm / construct / spirit / hybrid / domesticated]
- First appearance: Chapter X
- Status: [active / dead / extinct / endangered / unknown / legendary]

## Physical
- Size:
- Appearance:
- Variation from species canon:
- Sensory details (the render block — Blueprint Bar: exact
  dimensions + proportions · coloration-by-part · movement
  signature · sound · smell · what its presence feels like at ten
  paces):
- Design pins (micro-detail.md): [the impossible pin · the mundane
  pin · detected-before-seen cue · the involuntary tell under
  stress · the trace it leaves · locals call it / scholars call it]
- First thing noticed:
- Calm vs. threatened vs. attacking:

## Behavior
- Temperament:
- Social structure:
- Activity pattern:
- Hunting/feeding:
- Reaction to humans:

## Habitat
- Location:
- Territory:
- Environmental impact:
- Competitors:
- Coexisting species:

## Threat Assessment
- Danger level:
- Dangerous because:
- Vulnerable because:
- How to survive:
- Kill consequences:

## Story Integration
- Role:
- Ecological role:
- Encounter design:
- Reader experience:

## Genre-Specific
- [loaded from genre dimensions]

## Special
- [anything no wave covered — quirks, secrets, hooks; `unknown` if none
  offered — fillable later]

## Changelog
- [Ch.X] created
```

Save individuals to `story-bible/creatures/<slug>.md` (or `characters/` if it's a
named sentient individual — a named demi-human is a character, not a creature).

---

# PART C — Flora Species (plants, herbs, fungi, trees, vines, crops)

Plants are species by nature — the canon card is the *kind*; an individual
specimen (a specific patch, a named ancient tree, a cultivated variant) is
drawn from it and only the variation is designed, same as Part B. Same
detail levels (low/medium/full) and the same catch-all rule apply.

## C1. Inputs

- **Kind** — herb / fungus / shrub / tree / aquatic / parasitic / vine / crop
- **Role in the world** — gather-economy staple, profession reagent, poison,
  weed, luxury crop, sacred plant, fade-zone flora
- **Power-system relation** — does it interact with marks, towers, or the
  fade? (sensible to Seers? feeds on essence? glows under tithe-light?)
- **Author's seed** — what's fixed? a look, a use, a habitat, a vibe
- **Existing mentions** — grep chapters + glossary for names already on-page
  (a plant a character named as a cover story is still canon — the card must
  honor what the page showed)

## C2. Waves — Incremental Chat (3 options each, skip what canon fixes)

1. **Silhouette + core truth** — the one-line visual a reader recognizes
   instantly, and the biological fact everything else follows from
   ("grows only in fade-thin air" → faintly luminous, feeds on essence,
   worthless to cook)
2. **Appearance in splits** — each part gets its own option-set where the
   kind has it: flower/fruit · leaf/frond · stem/stalk · root/tuber ·
   cap/gills (fungi) · bark (trees) — look, color, texture, smell. Plus
   within-species variation: wild vs. cultivated, seasonal states, young
   vs. mature.
3. **Size & habit** — scale reference (thumbnail → hand → knee → man →
   canopy), spread, density/patch habit, how a gatherer spots a stand
4. **Environment** — biome, soil, light, moisture, depth/altitude;
   tower/fade relation (needs fade-thin air? grows on god-remains?
   mark-sensible?)
5. **Life cycle** — season, growth speed, propagation (seed/spore/cutting),
   lifespan, harvest window
6. **Uses** — edible / medicinal / alchemical / poisonous / fiber-craft /
   ritual / trade; processing (raw, dried, brewed, distilled); who uses it
   and for what
7. **Gathering & danger** — harvest method, tools, technique, time of day;
   what protects it (thorns, toxin, lookalike species, guardian creatures,
   fade exposure); mishandling risk
8. **Economics & rarity** — price tier, who controls supply, overharvest
   pressure, guild vs. black-market channels
9. **The contradiction** — reputation vs. reality (a "weed" that's the key
   reagent; a "healing herb" that addicts; cheap filler that's secretly
   rare)
10. **Names** — common / trade / slang / scholarly; lookalike species
11. **Story uses** — 3+ ways it serves the plot
12. **Catch-all** — always last: "Anything special you want to add?" If
    nothing is provided, the card's Special field records `unknown`.

## C3. The Iconic Test (flora variant)

- **One strong visual** — recognizable in a single image
- **One biological truth** — the fact everything else follows from
- **One signature use or behavior** — the thing no other plant does
- **One contradiction** — the gap between reputation and reality
- **Fits the world** — shaped by towers, marks, and the fade — not a daisy
  with a fantasy name

## C4. Assemble & Lock

Assemble the full profile in chat for confirmation — **running the
flora battery first (mandatory):** the Iconic Test (C3) + the ecology
chain (habitat → survival pressure → form → use-value → who gathers it
and why) + economics (price/availability follow from the card's facts,
not a number invented at shop time). FAIL = re-wave the dimension.
Record the verdict on the card's `**Battery:**` line — then lock.

`story-bible/flora/<slug>.md`

```markdown
# Flora: [Name]

**Status:** canon-pending — [date] (flips to LOCKED on the director's
creation audit)
**Kind:** [herb / fungus / shrub / tree / aquatic / parasitic / vine / crop]
**Tier:** [T1 mundane (no aether) / T2 potent-but-mundane / T3 aether begins / higher if defined]
**Detail level:** [low / medium / full]
**Battery:** [PASS <date> — flora battery (Iconic Test + ecology
chain + economics) · or the FAIL→re-waved record]
**Waves run:** [manifest — which waves ran / which canon pinned]
**Library refs:** [reference-library entries consulted — files +
sections — or `none stocked for <class>`]

## Taxonomy & Names
[common / trade / slang / scholarly names; lookalike species]

## Appearance (by part)
- Flower/fruit:
- Leaf/frond:
- Stem/stalk:
- Root/tuber:
- [Cap/gills:] (fungi)  [Bark:] (trees)
- Variation: [wild vs. cultivated, seasonal, young vs. mature]

## Size & Growth
- Mature size: [scale reference]
- Patch/density habit:
- Life cycle: [season, growth speed, propagation, harvest window]

## Environment
- Biome/habitat:
- Soil / light / moisture:
- Tower/fade relation: [essence needs, mark-sense, god-remains growth]

## Uses
- Primary use: [edible / medicinal / alchemical / poisonous / craft / ritual / trade]
- Processing: [raw / dried / brewed / distilled]
- Users: [who gathers, buys, needs it]
- Value tier: [price, who controls supply]

## Gathering & Danger
- Harvest method:
- Protections: [thorns / toxin / lookalikes / guardians / fade exposure]
- Mishandling risk:

## Power-System Interaction
- [essence/tithe relation, mark-sense visibility, effect on Paths/skills]

## The Contradiction
[reputation vs. reality]

## Story Uses
[how it serves the plot]

## Special
[`unknown` if none offered — fillable later]

## Changelog
- [date] created — locked baseline
```

Update `glossary.md` with the plant's names and terms. If it's habitat-bound,
note it on `maps/` (which biome/zone it grows in).

---

## Chaining

After creation, suggest:
- (a) "Plan a chapter where it appears?" → chapter-planner
- (b) "Create a character who hunts/bonds with it?" → character-planner (baseline first)
- (c) "Create a location where it lives?" → location-forge
- (d) "Map its territory?" → map-forge
- (e) "Plan the arc where it matters?" → phase-planner

## Rules

- **Ask scope + sub-category first.** Species canon and individuals are different
  deliverables; race, beast, and monster are different designs.
- **Species options live in chat, one dimension per wave** — 3 short options per
  dimension, next wave built on prior picks. Individual creation also runs in chat.
- **Creature powers route through ability-forge.** Any named ability/skill a
  species has gets a locked card in `powers/abilities/` (or `powers/structures/`
  for tower-produced functions), designed via the same incremental waves and
  linked from the species file. No orphan powers.
- **Iconic or nothing.** Every species option passes the Iconic Test — silhouette,
  biological truth, signature, contradiction, world-fit.
- **Individuals diff against canon.** A specimen that contradicts its locked species
  profile is a continuity bug — flag it or explain the variation.
- **Every creature belongs in the ecosystem** — not just a monster for the
  protagonist to fight.
- **Behavior is consistent** — animals act on instinct, not malice (unless sentient).
- **The encounter teaches something** — about the world, the character, or the
  creature itself.
- **Not every encounter is a fight** — observation, avoidance, and negotiation are
  often more interesting.
- **Vulnerability beats strength** — a creature with no weakness is boring.
- **Sentient creatures have a perspective** — what do they want? What do they think
  of humans?

## Emotion-bank sourcing (author-locked 2026-09-26)
- Emotional signatures/palettes pull from `emotions/emotion-types/*`
  (~800 renders — family-love, guilt/betrayal, drive, teen registers,
  states+mixes, etc.) — do NOT invent emotional vocabulary when a bank
  file covers it. Each character's signature tell + expression bank +
  edge emotion-palettes must be sourced, then tweaked for the person.
- **Alignment check (HARD-WIRED):** emotions must fit GOALS × LIVED
  EXPERIENCE × AGE — a gutter kid's fear ≠ a noble's; a handler's guilt
  ≠ a mother's; a teen's feelings run hot and unnamed. Fails an axis →
  rebuild.

- **Backstory/founding-story sourcing (author-locked 2026-09-26):**
  any backstory, shared-history edge, or founding-myth pulls its
  emotional TYPE from characters/backstories-and-interiority.md —
  full cards ≥2-para + internal-thought, med ≥1-para + thought.
