---
name: city-planner
description: >-
  Design a city (or town/settlement) for a webnovel through incremental chat
  waves — size, shape, position, surrounding forces in all 8 directions,
  defenses, population, districts, economy, resources, management, and
  relations. Sub-areas that need real depth (orgs, creatures, abilities,
  characters, locations) are delegated to their own skills mid-process. Use
  for "city", "town", "settlement", "capital", "plan a city", "city forge",
  "where does this happen".
---

> **Design doctrine (added 2026-10-09):** load
> `reference-library/design/place-design.md` before Wave 1 — §7
> (settlement realism: founding engine, constraint tradeoffs, gravity
> of wealth, flow-lines) feeds Waves 2/5/7, §3 (Lynch legibility) feeds
> districts, §4 (chokepoints/arena) feeds the story-seat wave; §10's
> battery is the coherence audit's designed-vs-assembled half. Pair
> with `reference-library/design/micro-detail.md` for each district's
> signature pins.
> **Directive gate (added 2026-10-09):** before Wave 1, read
> `story-bible/director-brief.md` for this entity's CARD-SPEC /
> card-implications row — a commissioned forge without its filed
> directive is off-process (escalate to story-director). The card
> writes `canon-pending` at lock; the director's creation audit flips
> it to LOCKED.
> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready.
> Relevant here: `settlements/, architecture/, economy/, organizations/,
> org-craft/` — **load `org-craft/city-craft.md` when the plan builds
> a living settlement rather than a backdrop (added 2026-10-11)**:
> the settlement scale-ladder gates which systems exist (a camp can't
> have ward politics; only a city supports a bought election), the
> hinterland rule (a city eats its surroundings — Wave 7's economy
> must name the food-shed), the faction grid (Wave 6's forces need
> lever + red line each), and the subversion vectors answer "where
> it's soft." Realm scope → `org-craft/kingdom-craft.md` (the state
> organs + legitimacy + succession mechanics are the realm card's
> machinery).

# Settlement & Realm Planner — Incremental Chat Waves

> **The image test (author-locked 2026-10-13 — hard bar, no silent
> waivers):** every entity description — plant, creature, item,
> working, place, person — must be granular enough that EVERY
> reader pictures the same image: a signature visual + exact spec
> (size/measure, color-shade, structure, behavior, distance-view)
> + quality-tells. Below-bar = FAIL at any gate. Waiving requires
> a clear author reconfirmation (explicit yes/no asked in chat),
> never implicit. Canon: `.devin/skills/_shared/image-test.md`.

> Covers **cities, towns, and settlements** AND **countries, kingdoms, realms**
> — same wave structure, scale-adjusted. First question is always scope.

> **Novel root:** all `story-bible/`, `work/`, and `exports/` paths are relative
> **Load (canonical):** `.devin/skills/_shared/load-index.md` §`city-planner` — the index row binds; sibling depth resolves via `index/locations.md` + `index/organizations.md`.
> to the active novel in `novels/<slug>/` (pointer: `webnovel-forge/.active-novel`).

A city is the largest composite object in the bible — it contains districts,
organizations, defenses, economy, and neighbors. Plan it **incrementally in
chat**, one domain per wave, 3 options each — the author steers; the file is
written only at the end.

**Generation discipline (author-locked 2026-10-07):** a city is a
*pressure-generator* — options vary on **what it survives on** (the
economic engine), **who holds the levers** (governance shape), **where
it's soft** (the siege-line / food-line / legitimacy crack the story
can push), **what it smells like** (the sensory-anchor the reader
carries). Every option carries a concrete street-level detail only that
reading produces. When options collapse to architecture-variants, STOP
and ask.

## Invocation rule — sub-domains delegate to their skills

When a wave reaches an area that has its own forge, **invoke that skill** to
build the sub-entity properly, then continue the city waves:

| City sub-area | Skill to invoke |
|---|---|
| Major organization/guild/family inside the city | org-forge |
| Named leader/manager/owner | character-planner / antagonist-forge |
| City defense structures, wards, spawn-kilns | ability-forge (structure scope) |
| Creature garrison / fauna | creature-forge |
| Signature location/district that needs depth | location-forge |
| Grid map of the city | map-forge (after the card locks) |

Never hand-wave a sub-entity the city depends on — a city card that names a
guild should link a real guild card.

## Wave 0 — Scope & Detail Level (always ask first)

**Scope:** settlement (city/town/outpost) or **realm** (country/kingdom/
territory)? A realm card works like a city card scaled up — its "districts"
are regions/cities, its "garrison" is the army, its economy is national.

**Belongs to:** every settlement belongs to a realm (or is independent —
a city-state, free city, frontier territory). If that realm has no card,
invoke this skill on it too — no orphan sovereignties.

The level is **knowledge depth** — how well the card knows the entity, the
way a person would know it:

- **Low** — street-level familiarity: daily interactions without personal
  knowledge. Looks, public behavior, common texture — internals unknown
  (no recipes, upkeep, exact numbers). A resident's surface knowledge.
- **Medium** — close working knowledge: years of exposure or a lot of
  information. Capabilities, behaviors, ranges, key figures — but not
  internals.
- **Full** — A-to-Z knowledge: internals, recipes, upkeep, exact numbers,
  secrets, provenance. Nothing on-page can surprise the card.

Choose by **what the story will need to render**, not how important the
entity is — a critical entity can stay low if nobody ever learns its
internals. A card can be **upgraded later** by running the remaining waves.
Every card records `**Detail level:** low|medium|full` (boundary grades like
`low–medium` allowed when coverage is uneven) — chapters check it
(chapter-writer Step 0.5 flesh check + consistency-check).

## Waves

### Wave 1 — Identity
- Name (offer 3–5 name candidates first if unnamed)
- **Country/sovereign**: which realm it belongs to — or independence
  (city-state, free city, contested territory)
- Type & scale: outpost / town / city / capital — population band
- Shape & silhouette: walled circle, riverside sprawl, cliff-carved, etc.
- Immediate environment: what the land right around it is (fade edge, river,
  pass, farmland, waste)

### Wave 2 — Map position & neighbors
- Position on the world map (region, relative to known powers)
- **The 8 directions** — N/NE/E/SE/S/SW/W/NW: what lies each way — terrain,
  travel time, and *what force or feature* holds that direction (neighbor
  cities, hostile territory, resources, ruins, the fade)
- Strategic meaning of the position (why the city is HERE)

### Wave 3 — Friends & enemies
- Allies / trade partners / vassals / overlord — with current relation state
- Enemies / rivals / watchers — with current relation state
- **Known strengths of each** (the city's intelligence-level view, not
  omniscient truth)

### Wave 4 — Defenses & military
- Walls/gates/wards/structures (ability-forge if powered)
- Garrison: size, composition, command (creatures → creature-forge)
- Militia/army: who fights, how many, how good
- What the defense is actually built *for* (the threat it was designed against)

### Wave 5 — Population & districts
- Population: count, composition (species, classes, marks)
- **Districts**: list them; for each — where in the city, what it's for, who
  lives/works there, its feel
- Which districts are strong/weak, safe/dangerous, rich/poor

### Wave 6 — Forces inside the city
- Major forces (guilds, houses, temples, the holder's seat, crime) — invoke
  org-forge for each major one
- Minor forces (watch, minor guilds, gangs)
- Power map: who actually runs the city vs who officially does

### Wave 7 — Economy & Business (ITERATIVE — keep going until the author
says enough)

Present economy dimensions **one at a time**, 3 options each, and keep
offering the next dimension after every answer — don't stop early:
- Output/exports (what it makes and sells)
- Imports/dependencies (what it can't live without)
- Currency & wealth level (coin, aether coin, barter tiers; who holds money)
- Trade partners & routes (who buys, who sells, overland/river/contract)
- Key industries & guilds (which orgs own which trades — invoke org-forge)
- Labor & class structure (who works, who profits, who's squeezed)
- Current situation: boom, stagnation, war-economy, decline — and why
- Resources: what the land/tower/people produce
- Shadow economy: smuggling, intel trade, black markets, favor economies
- International business: cross-border contracts, foreign stakes, embargoes
After each answer, offer the next remaining dimension.

### Wave 8 — Owners & management
- Who owns/rules it (holder, council, guild compact, occupying power)
- How it's actually managed day-to-day
- Succession/stability: what happens if the owner falls

### Wave 9 — Story seat (optional but recommended)
- What the city is FOR in this story (home, goal, trap, battlefield)
- The texture readers should carry away

### Wave 10 — Catch-all (always last)
- Ask the author: **"Anything special you want to add?"** — an open slot for
  quirks, secrets, signature details, or hooks no earlier wave covered.
- If nothing is provided, the card's Special field records `unknown` — an
  explicit gap to fill later, never a silent skip.

## Assembly & Coherence Audit

Assemble the full city card in chat → confirm → **run the coherence audit
before locking**:

- **Economy ↔ resources**: a rich city needs a source; a poor city holding
  rich resources needs a reason (embargo, occupation, corruption, recent
  collapse). Mismatch without justification = flag.
- **Power ↔ posture**: a "weak" city hosting strong orgs must say whether
  those orgs defend it — and if they wouldn't, say that explicitly.
- **Defense ↔ threat**: the garrison size must make sense against the
  enemies named in wave 3; a frontier city can't have parade troops.
- **Population ↔ districts ↔ economy**: the districts must house the
  people and produce the output claimed.
- **Neighbors ↔ relations**: the 8-directions map must agree with the
  friends/enemies list — a "peaceful neighbor" can't sit on the side the
  army faces.
- **Sub-entities**: every named org/character/structure links to a real
  card — no orphan references.
- **Designed-vs-assembled (design/place-design.md §10 — added
  2026-10-09)**: the founding sentence ("this city exists because ___")
  is answerable · each district carries its one-adjective + sensory
  hook · a landmark is visible from most of the map · the wealth
  gradient follows slope/wind/water · the one-sentence pressure is
  named ("in this city, ___") · ≥1 chokepoint generates scenes · a
  place-gun is planted (the locked shrine, the covered well).

Lock to `story-bible/locations/<slug>.md` (or `world/` per bible structure),
link it from the world map and the org-board, and run **map-forge** for the
grid map if the city will be walked often.

**Card header requirement:** every city card opens with this block —
`**Card status:** canon-pending <date>` (flips to LOCKED on the
director's creation audit) · `**Detail level:** low|medium|full` (the
chapter check keys its depth bar off this) · `**Battery:** <verdict +
date>` (the §10 battery verdict, recorded) · `**Waves run:** <manifest>`
· `**Library refs:**` <entries consulted or `none stocked for <class>`>.
(The coherence audit runs at full and medium; at low, run only the
economy↔resources sanity line.)
