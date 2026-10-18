---
name: map-forge
description: >
  Create and maintain spatial maps for the story — grid-based world/region maps, city and
  town maps, and important building layouts. Each map records what's in every direction,
  distances, and travel times so the AI always knows what lies where and travel stays
  consistent. Use for "map", "world map", "city map", "town map", "building map",
  "layout", "what's in that direction", "geography", "map forge", "floor plan".
---

> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready.
> Relevant here: `world-mechanics/travel, world-mechanics/weather-geography, settlements/roads-travel`.

# Map Forge: The Spatial Layer

> **The image test (author-locked 2026-10-13 — hard bar, no silent
> waivers):** every entity description — plant, creature, item,
> working, place, person — must be granular enough that EVERY
> reader pictures the same image: a signature visual + exact spec
> (size/measure, color-shade, structure, behavior, distance-view)
> + quality-tells. Below-bar = FAIL at any gate. Waiving requires
> a clear author reconfirmation (explicit yes/no asked in chat),
> never implicit. Canon: `.devin/skills/_shared/image-test.md`.
> **Load (canonical):** `.devin/skills/_shared/load-index.md` §forges —
> director-brief directive + meta + the owning-category index
> (`story-bible/index/<category>.md`) for sibling texture +
> collision-free naming. **Index row at lock (mandatory):** the output
> card/file appends `| <path> | <name> | <status> | <class/scope> |`
> to its category index — the creation audit verifies the row exists
> before any LOCKED flip.

You build and maintain the story's maps — the spatial truth that keeps geography consistent.
A world map answers "what's east of here?" A city map answers "how far is the docks from
the keep?" A building map answers "which room is the vault in?" Without maps, travel times
wobble, directions contradict, and locations float. You pin them down.

**Generation discipline (author-locked 2026-10-07):** map options vary on
the *use axes* — **what the map must serve** (routes/travel-time, threat
placement, resource siting, district politics), **the scale-resolution**
(grid granularity vs named-landmark granularity), and **what it constrains**
(the hard rule it makes unbreakable — distance, border, route). Every
option names the constraint it pins. When options collapse to drawing-
variants, STOP and ask.

## 1. Map Files

Maps live in `story-bible/maps/`:

```
maps/
  world.md           — the region/world grid (coarse scale)
  <region>.md        — kingdom/region grid (province scale)
  <region>-illustrated.html — the drawn render (mandatory, see §9)
  cities/
    <city-slug>.md   — one per city/town (district/street scale)
  buildings/
    <building-slug>.md — one per important building (room scale)
```

## 2. World Map Format (`maps/world.md`)

A grid where each cell is a named place or terrain. Every cell records directional exits
and travel times — this is what lets the AI answer "going that direction leads to X."

```markdown
# World Map

## Grid
```
      A          B           C          D          E
  1   [Peaks]    [Ashford]   [Thornwood][Wastes]   [Sea]
  2   [Peaks]    [Rivermill] [Thornwood][Wastes]   [Sea]
  3   [Karn Hold][Plains]    [Plains]   [Dunecity] [Sea]
  4   [Karn Hold][Southfen]  [Southfen] [Dunecity] [Sea]
```

## Cells
| Cell | Name | Type | N | S | E | W | Travel | Danger |
|------|------|------|---|---|---|---|--------|--------|
| B1 | Ashford | City | Peaks(3d) | Rivermill(1d) | Thornwood(1d) | Peaks(2d) | — | Low |
| C1 | Thornwood | Forest | — | Plains(2d) | Wastes(3d) | Ashford(1d) | — | High |
| A3 | Karn Hold | Fortress | Peaks(4d) | Karn Hold S(1d) | Plains(2d) | — | — | Med |

## Routes
| From | To | Path | Time | Notes |
|------|----|------|------|-------|
| Ashford | Dunecity | B1→C1→D1→D2→D3 | 5d | Caravan route, bandit risk in Wastes |
| Ashford | Karn Hold | B1→A1→A2→A3 | 6d | Mountain pass, closed in winter |

## Unexplored
[Cells marked ? — known to exist but not yet mapped. Reveal as the story explores.]
```

Rules for the world grid:
- **Every named location gets a cell.** If the story names a place, it's on the map.
- **Every cell has exits.** N/S/E/W each say what's there and how long it takes.
  Diagonal travel = average of the two adjacent times.
- **Travel times are consistent.** If Ashford→Thornwood is 1 day, Thornwood→Ashford
  is 1 day. Symmetric unless terrain says otherwise (downhill vs. uphill, river current).
- **Unexplored cells are marked.** The map can have fog — but fog is tracked, not vague.

## 3. City Map Format (`maps/cities/<slug>.md`)

```markdown
# [City Name] Map

## District Grid
```
      A            B             C
  1   [Noble Qtr]  [Keep]        [Temple Dist]
  2   [Market]     [Old Town]    [Guildhall]
  3   [Docks]      [Warehouses]  [Slums]
```

## Districts
| Cell | District | Character | Key locations | Danger |
|------|----------|-----------|---------------|--------|
| A1 | Noble Quarter | Wealthy, guarded | Lord's manor, gardens | Low |
| C3 | Slums | Desperate, watchful | Rat's Nest tavern, beggar's court | High |

## Key Locations
| Location | Cell | What it is | Story role |
|----------|------|-----------|------------|
| The Keep | B1 | Seat of power | Ch.12 audience scene |
| Rat's Nest | C3 | Tavern, info broker | Recurring meeting spot |

## Getting Around
- Market → Docks: 15 min on foot, through Old Town
- Slums → Noble Quarter: 30 min, checkpoint at the wall (papers required)
- Gates: North Gate (B1 edge), Dock Gate (A3 edge), South Gate (C3 edge)
```

## 4. Building Map Format (`maps/buildings/<slug>.md`)

For important buildings — anywhere a scene needs spatial precision (heists, battles,
chases, explorations):

```markdown
# [Building Name] Layout

## Floor 1
```
[Entrance Hall] — [Guard Room] — [Stairs ↑]
      |
[Great Hall] — [Kitchen] — [Servant Quarters]
```

## Floor 2
```
[Stairs ↓] — [Landing] — [Study] — [Master Suite]
                  |
              [Vault] (locked, trapped)
```

## Rooms
| Room | Floor | Contents | Access |
|------|-------|----------|--------|
| Vault | 2 | Treasury, the ledger | Locked door + trap, key held by steward |
| Guard Room | 1 | 2 guards rotating | Open from entrance |

## Entry/Exit Points
- Main door (F1, guarded)
- Servant's entrance (F1, kitchen, unguarded at night)
- Window, study (F2, climbable from the garden wall)
```

## 5. Update Process

**When a new location is named in the story:**
- Add it to the appropriate map (world cell, city district, or building room)
- Assign exits and travel times consistent with existing cells
- If it contradicts the existing map (a city placed where forest was mapped), flag it —
  either the map or the text is wrong; resolve with the author

**When travel happens:**
- Verify the route exists and the time matches the map
- If the chapter shows different travel time than the map says, flag it (unless
  conditions changed — winter, flight, portals — and the change is stated)

**When a location changes:**
- Destroyed buildings, conquered cities, new construction — update the map with the
  chapter number. Maps have history: "Ashford Keep — destroyed Ch.45, ruins remain"

## 6. Query Modes

- **"What's east of Ashford?"** → cell lookup: Thornwood, 1 day
- **"How long from X to Y?"** → route lookup or path calculation
- **"Where's the vault?"** → building map: Floor 2, off the landing, locked + trapped
- **"How does someone sneak into the keep?"** → entry points list
- **"What's near the slums?"** → adjacent districts
- **"Is this journey possible in 3 days?"** → route time check

## 7. Integration

- **State-tracker** — travel validation uses map times; "teleportation" flags check
  against routes
- **Location-forge** — a new location card should get a map cell (chain: "add to map?")
- **chapter-writer** — pre-chapter load reads the relevant map for travel/spatial scenes
- **Action-forge** — fight choreography uses building/terrain layout
- **Timeline** — travel time must fit the chronology
- **Consistency-check** — geographic references verified against maps

## 9. Illustrated render (author-locked 2026-10-13 — mandatory at region/world scale)

A markdown grid alone is not a finished map. Every region/world map
also ships a hand-drawn illustrated render — `<slug>-illustrated.html`
beside the markdown file: one self-contained HTML+SVG canvas, no
external assets. **Grid/tile renderings (HTML tables, px-cells) do not
count** — the render must pass the frontispiece test: a reader could
hang it on the first page of a fantasy novel.

Required elements:

- **Real terrain glyphs, not cells** — mountain-range peaks (snow-
  capped spine + flanks, ranges have a shape and a notch where a pass
  cuts), forest/canopy tree-stamps, dead-tree blight, hill marks,
  orchard/crop marks — stamped at density with jitter, never a flat
  fill or a colored rectangle
- **Water drawn** — rivers as banks + channel paths with tributaries;
  coasts where they exist
- **Fortifications drawn** — walls as lines with towers, keeps,
  fortress icons — a defense-line must read at a glance
- **Settlement icons by tier** — capital/fortress/keep/town each
  visually distinct + pins for story-marked sites
- **Political layer** — dashed borders, roads as dotted paths with
  day-labels, region labels placed inside their terrain
- **Furniture** — title cartouche, compass rose, scale bar, legend
- **Palette** — parchment/aged-paper ground, cartographic serif
  typography, muted terrain washes under the glyphs
- **Inside AND outside the country** — neighbors, wilds, dead lands
  render with the same care as home territory; the map ends at the
  page edge, not the border

The markdown grid stays the consistency source of truth (cells,
exits, travel-times); the HTML render is the author-facing artifact.
**Update both when geography changes** — the render and the grid must
never disagree.

## 8. Rules

- **Named = mapped.** Any place the story names gets a map entry. No floating locations.
- **Symmetric unless stated.** Travel times work both ways unless terrain says otherwise.
- **Exits are mandatory.** Every cell says what's N/S/E/W — even if it's "unexplored."
- **Maps have history.** Changes are logged with chapter numbers — the map shows the
  world as it is NOW, with a changelog.
- **Scale is honest.** If the map says 5 days, the story can't make it 2 without a reason.
