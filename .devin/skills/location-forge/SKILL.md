---
name: location-forge
description: >
  Create a scene location for a webnovel — incremental chat waves, one
  dimension at a time. Covers every scale: room/interior, building, shop or
  post, camp/outpost, ruin, district corner, wilderness spot, dungeon space.
  Depth-tiered like every card: low = what a passerby knows, medium = what a
  regular knows, full = A-to-Z. Mandatory invoke whenever a chapter's
  entity-flesh check flags a place below needed depth. Use for "location",
  "place", "room", "interior", "building", "shop", "outpost", "site",
  "design a place", "location forge".
---

> **Design doctrine (added 2026-10-09):** load
> `reference-library/design/place-design.md` (live-there test, anchor
> detail, prospect–refuge, Lynch legibility, chokepoints, wear/evidence,
> second-visit rules — §10 battery is the assembly gate) and
> `reference-library/design/micro-detail.md` before Wave 1.
> **Directive gate (added 2026-10-09):** before Wave 1, read
> `story-bible/director-brief.md` for this entity's CARD-SPEC /
> card-implications row — a commissioned forge without its filed
> directive is off-process (escalate to story-director). The card
> writes `canon-pending` at lock; the director's creation audit flips
> it to LOCKED.
> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready.
> Relevant here: `architecture/, settlements/, sensory/environments`.

# Location Forge — Scene Places, Wave by Wave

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

Builds the places scenes happen in — from a single room to a border post to
a stretch of wilderness. Same wave pattern as every forge: **one dimension
per wave, 3 options, author picks before the next wave.** Cities and realms
go to `city-planner`; spatial grids and travel distances go to `map-forge`;
this skill owns everything in between — the scene-scale place.

**Generation discipline (author-locked 2026-10-07):** options vary on
the *scene-function* axes — what the place does in a scene (approach
visibility, cover/chokepoints, who controls it, what its sensory anchor
says), not three descriptions of the same room. Every option carries a
concrete detail only that reading produces + names which scene-beat it
serves. When a wave's options collapse to décor-variants, STOP and ask —
places are machines for scenes, not wallpaper.

## Depth gates (decide before Wave 1)

Ask the author (or the flag) which depth the story needs:

- **Low** — a place the POV visits once or twice: exterior/approach, dominant
  mood, function, the few props a scene touches. Waves 0–4, sketch depth.
- **Medium** — a recurring place the POV knows well: layout, rhythm, rules,
  keeper, props with states. All waves, standard depth.
- **Full** — a place whose internals matter on-page (a heist target, a home
  base, a dungeon): every wave exhaustive — exact layout, hidden features,
  security, secrets.

## The Waves

Run in order. Skip a wave only when the scale genuinely can't use it (a
forest clearing has no "staff" — say so, don't fake it). Every wave: 3
options + a recommendation + the why.

- **Wave 0 — Need** (not an option wave): what the scene needs from this
  place — who uses it in-story, what happens here, what the prose must be
  able to render. Sets the depth target.
- **Wave 1 — Concept:** 3 pitches — what it is, dominant mood, why the
  story needs it.
- **Wave 2 — Scale & type:** room / interior / building / shop / post /
  camp / outpost / ruin / district corner / wilderness spot / dungeon space —
  and its physical size in human terms (paces, carts, "one door").
- **Wave 3 — Physical layout:** approach and exterior; interior arrangement;
  **exits and routes** — every way in and out, including the unofficial ones
  (windows, beams, roof access); sightlines and choke points; where a scene
  can hide a body, a watcher, or a private talk.
- **Wave 4 — Function & rhythm:** what happens here, who uses it, the daily
  cycle — when it's empty vs. packed, who works it, what a passing stranger
  would see.
- **Wave 5 — Sensory profile:** sound (by time of day), smell, touch/air,
  light, color palette; day feel vs. night feel.
- **Wave 6 — Props & details:** the objects that live here — each named,
  placed, given a state (chalked board, cracked mirror, latched window).
  Props are what scenes touch — vague rooms produce vague scenes.
- **Wave 7 — Rules of the space:** how it's used and guarded — what's
  allowed, what's forbidden, who searches it, what's deliberately empty,
  what a reader should understand about *using* this place.
- **Wave 8 — Who holds it:** owner, keeper, staff, regulars — anyone needing
  a face delegates to `character-planner` (no orphan names).
- **Wave 9 — Trouble & texture:** conflict seeds / what can go wrong here;
  immersion micro-details — the defining sound, what a stranger notices
  first, what a local notices that a stranger misses. **Pin the anchor
  here** (place-design.md: one detail carrying place + history +
  feeling — the third stair that shrieks) and the wear-mark.

## Assemble → Lock

Assemble the full card in chat → confirm → **run the place-design
battery (`design/place-design.md` §10 — the header doctrine makes it
the assembly gate):** each item PASS/FAIL against the assembled card;
a FAIL re-waves the dimension, never footnotes it. Record the verdict
on the card's `**Battery:**` line.

**Mechanical lock-check (mandatory — greps, not vibes):**
- **Name-collision** — grep the place name + insider name against
  `index/locations.md`, `narration-names.md`, and `glossary.md`. A hit
  is a rename decision in chat, never a silent ship.
- **Who-holds-it resolves** — every named owner/keeper/staff/regular
  (Wave 8) links a real card or a `lookahead.md` row with owner +
  needed-by — the no-orphans rule, verified.
- **Required fields filled** — Card status / Knowledge depth / Battery /
  Waves run / Library refs present with real values; every `##` section
  of the card shape present (a room may answer a section in one line —
  it never omits it).
- **Index row landed** — `index/locations.md` carries the card's row
  before the lock is reported.

Write `story-bible/locations/<slug>.md` + changelog line; link from the
parent district/city card and `maps/` where mappable. Then offer:
"Send the card to the director's **creation audit**?" — the LOCKED
flip; an unaudited card stays `canon-pending`.

## Rules

- **Concrete over complete.** Three placed props beat ten vague impressions.
- **Exhaustive within scale.** The wave list is the checklist — a small room
  still gets layout, exits, rhythm, sensory, props, rules; it just answers
  them smaller.
- **Delegate depth.** Holders/keepers/regulars → character-planner; wards or
  powered features → ability-forge; resident creatures → creature-forge;
  maps/distances → map-forge. No orphan references.
- **Unfleshed mechanics stop the line** — if the place runs on a mechanism
  the bible doesn't define, flesh it first, don't assume it.
- **Card per place.** Output → `story-bible/locations/<slug>.md`, marked
  with its knowledge depth. One card per location; update with changelog
  lines, never silent overwrites.

## Card shape (scale-adaptive)

```markdown
# Location: [Name]
**Card status:** canon-pending — [date] (flips to LOCKED on the
director's creation audit — an unaudited card is pending)
**Knowledge depth: low | medium | full**
**Battery:** [PASS <date> — place-design.md §10 · or the
FAIL→re-waved record]
**Waves run:** [manifest — which waves ran / which canon pinned]
**Library refs:** [reference-library entries consulted — files +
sections — or `none stocked for <class>`]

## Where / What
## The Anchor — the one-thing-remembered pin (design/place-design.md
  R3–R4: one detail doing triple duty — place + history + feeling —
  the feature a cold reader names unprompted) + the insider name
  (what regulars call it) + the wear-mark (the damage with an
  implied event) + the 4am version (what's true when it's degraded)
## Layout & Exits
## Contents (props with states)
## Rhythm (empty vs. packed; who works it)
## Sensory — the render block (Blueprint Bar — the drawable spec:
  footprint + shape · height + per-floor heights · wall thickness +
  materials · surface colors inside AND out · openings inventory —
  doors/windows: count + position + size · internal layout order —
  what's behind the entry, where stairs run, columns/supports ·
  sightlines — what's visible from it / of it at distance · light ·
  sound floor · dominant smells · air/temperature · textures under
  hand · scale cues · the detail a stranger catches vs a local)
## Rules of the Space
## Who Holds It
## Trouble / Seeds
## Changelog
```

Big places (posts, buildings, ruins) expand each section; a room may answer
each in a line — but no section is silently skipped.
