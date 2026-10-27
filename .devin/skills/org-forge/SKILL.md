---
name: org-forge
description: >
  Create organizations, factions, guilds, sects, companies, governments,
  families, and alliances for a webnovel — incremental chat waves covering
  members, hierarchy, strong/weak points, bases and headquarters, resources,
  relations with other forces and cities, and management. Delegates to sibling
  skills for named members, structures, and locations. Use for "organization",
  "faction", "guild", "sect", "company", "government", "family", "alliance",
  "org forge".
---

> **Design doctrine (added 2026-10-09):** orgs are entities — load
> `reference-library/design/micro-detail.md` (the org's pins: insider
> name, ritual, wear-marks, its small mercy/cruelty) and borrow
> `reference-library/design/place-design.md` §2 (pressure doctrine —
> the org's one-sentence force on members) + `design/character-
> design.md` §3 (the org inside the cast web — whose opponent it is)
> when a wave shapes them.
> **Directive gate (added 2026-10-09):** before Wave 1, read
> `story-bible/director-brief.md` for this entity's CARD-SPEC /
> card-implications row — a commissioned forge without its filed
> directive is off-process (escalate to story-director). The card
> writes `canon-pending` at lock; the director's creation audit flips
> it to LOCKED.
> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready.
> Relevant here: `organizations/, economy/, org-craft/` —
> **load `org-craft/INDEX.md` always (added 2026-10-11)** and the
> domain file matching the org type (`sect-craft.md` ·
> `kingdom-craft.md` · `business-craft.md` · `army-craft.md` ·
> `city-craft.md` · `org-craft.md` for shared engine + 10
> specialist orgs). The scale ladder is a precondition table —
> the org's tier gates which systems must exist and which events
> it can emit; the seven universal organs are Wave 3/5/6's
> checklist; the subversion vectors answer Wave 5's "how it
> fails"; the lifecycle stage answers Wave 2's status.

# Organization Forge — Incremental Chat Waves

> **The image test (author-locked 2026-10-13 — hard bar, no silent
> waivers):** every entity description — plant, creature, item,
> working, place, person — must be granular enough that EVERY
> reader pictures the same image: a signature visual + exact spec
> (size/measure, color-shade, structure, behavior, distance-view)
> + quality-tells. Below-bar = FAIL at any gate. Waiving requires
> a clear author reconfirmation (explicit yes/no asked in chat),
> never implicit. Canon: `.devin/skills/_shared/image-test.md`.

> **Novel root:** all `story-bible/`, `work/`, and `exports/` paths are relative
> to the active novel in `novels/<slug>/` (pointer: `webnovel-forge/.active-novel`).
> **Load (canonical):** `.devin/skills/_shared/load-index.md` §forges —
> director-brief directive + meta + the owning-category index
> (`story-bible/index/<category>.md`) for sibling texture +
> collision-free naming. **Index row at lock (mandatory):** the output
> card/file appends `| <path> | <name> | <status> | <class/scope> |`
> to its category index — the creation audit verifies the row exists
> before any LOCKED flip.

Organizations create political tension, provide allies and enemies, and give
the world structure. Design them **incrementally in chat** — one domain per
wave, ~3 options each — the author steers; the card is written only at the end.

**Generation discipline (author-locked 2026-10-07):** an org is a *machine
for holding power* — options vary on the power axes: **power-source**
(what it controls — land, craft, legitimacy, violence, information),
**internal cohesion** (who can leave, what binds members — oath/profit/
belief/fear), **external pressure** (who it squeezes and who squeezes it),
**succession** (how leadership passes — the crack every org hides). Every
option carries a concrete organizational behavior only that reading
produces (how it collects dues, punishes defectors, answers a crisis).
When an org's options collapse to three costumes on the same guild, STOP
and ask.

Org types: guild · sect · kingdom/empire · company · military · secret
society · cult · academy · criminal org · rebellion · **family/clan** ·
council · **alliance** (multi-party pact — members are orgs, not people).

## Invocation rule — sub-domains delegate to their skills

When a wave reaches something with its own forge, **invoke that skill**:

| Org sub-area | Skill |
|---|---|
| Leader / key figures / power people | character-planner / antagonist-forge |
| Headquarters, bases, their layouts | map-forge / location-forge |
| Powered structures (wards, spawners) | ability-forge (structure scope) |
| The city it sits in (unbuilt) | city-planner |
| Signature techniques the org teaches | ability-forge |

An org card that names a guildmaster or a fortress must link real cards —
no orphan references.

## Wave 0 — Detail Level (always ask first)

The level is **knowledge depth** — how well the card knows the org:

- **Low** — street-level familiarity: the public face, what everyone knows;
  internals, ledgers, and real power unknown.
- **Medium** — close working knowledge: membership, ranks, bases, how it
  operates day-to-day — but not the books or the secrets.
- **Full** — A-to-Z: ledgers, real power map, internal factions, secrets,
  exactly what it can spend and field.

Choose by what the story will need to render — a critical org can stay low
if nobody ever sees inside it. Cards upgrade later via the remaining waves.
Every card records `**Detail level:** low|medium|full` (boundary grades like
`low–medium` allowed) — chapters check it (chapter-writer Step 0.5
flesh check + consistency-check).

## Waves

### Wave 1 — Concept
- Type, purpose (stated AND real), scale, what makes it interesting
- How it touches the protagonist (ally/enemy/employer/home/obstacle)

### Wave 2 — Identity & ideology
- Founding story; current status (rising/stable/declining/corrupt/
  transforming); public reputation vs reality
- Core belief; internal interpretations; what it opposes/tolerates/can't

### Wave 3 — Membership & hierarchy
- Members: how many, what quality, how recruited, who joins and why
- Leadership structure + ranks ladder + how one advances
- **Power people**: the leader, the real power (may differ), the key figure
  who could change everything (reformer/usurper/true believer) — invoke
  character-planner for the ones that matter
- Succession: what happens when leadership falls

### Wave 4 — Bases & footprint
- **Home country**: which realm it belongs to — or transnational/independent
- **Headquarters**: where, how big, what it's like
- Other bases/outposts — positions, sizes, what each is for — **including
  foreign branches** (orgs can hold bases and business in other countries)
- Territory held: land, routes, districts, information networks

### Wave 5 — Strengths & weaknesses
- **Strong points**: what it's genuinely good at (military, intel, trade,
  numbers, quality, reach)
- **Weak points**: where it fails (succession, corruption, thin cover,
  dependency, morale)
- How it actually *works* — the mechanism of the org day-to-day

### Wave 6 — Resources & Business (ITERATIVE — keep going until the author
says enough)

Offer resource/business dimensions **one at a time**, 3 options each, and
keep offering the next after every answer:
- Wealth & funding source (dues, contracts, trade, taxation, crime, patronage)
- Business model — what it actually sells/does for money
- Revenue streams — multiple lines or one pillar?
- Manpower — size, quality, recruitment pipeline
- Material assets — property, stock, equipment, powered structures
- Secrets/intelligence — what it knows that others don't
- International business — foreign contracts, cross-border trade, stakes in
  other realms' markets
- Running low on — the scarcity that shapes its choices
After each answer, offer the next remaining dimension.

### Wave 7 — External relations
- Allies / enemies / rivals / neutrals — **and their known strengths**
- Relations to **cities AND countries** it operates in (protected? tolerated?
  resented? does it defend its host? does its home realm tax/protect it?)
- International standing — how foreign powers see/treat it
- Secret dealings — the hidden layer
- Relationship to protagonist: first contact, wants, friction, possible
  alliance/conflict

### Wave 8 — Story integration & texture
- Role in the story (ally/enemy/obstacle/home/corrupt-system/wildcard)
- Conflict seeds: internal, external, protagonist-pull
- Immersion details: how members identify each other, daily life inside,
  what outsiders notice first, the org's "vibe"

### Wave 9 — Catch-all (always last)
- Ask the author: **"Anything special you want to add?"** — an open slot for
  quirks, secrets, signature details, or hooks no earlier wave covered.
- If nothing is provided, the card's Special field records `unknown` — an
  explicit gap to fill later, never a silent skip.

## Assembly & Coherence Audit

Assemble the full card in chat → confirm → **run the coherence audit before
locking**:

- **Strength ↔ weakness ↔ numbers**: claimed strengths must be affordable by
  the org's resources; a small poor org can't field elite battalions.
- **Bases ↔ resources**: every base costs upkeep; a declining org with many
  bases needs a reason (abandoned? hollow? looting them?).
- **Power ↔ host city**: a strong org in a weak city must state whether it
  defends the host — if it wouldn't, say that explicitly (that's a plot door,
  not a hole).
- **Relations ↔ footprint**: allies/enemies must make sense against where its
  bases sit and what it does.
- **Members ↔ hierarchy**: the headcount must fit the rank structure.
- **Designed, not assembled (battery — added 2026-10-09):** the insider
  name, a ritual, a wear-mark, and its small mercy/cruelty land on the
  card (micro-detail.md); the org's one-sentence force on members is
  stated (place-design.md §2); and a reader could tell this org from
  its genre's generic guild — the silhouette test at org scale. Each
  item PASS/FAIL; a FAIL re-waves the dimension. Record the verdict on
  the card's `**Battery:**` line.
- **Sub-entities**: every named person/place/structure links to a real card.

Lock to `story-bible/organizations/<slug>.md`, link from org-board.md and the
host city's card, and add a changelog line.

**Mechanical lock-check (mandatory — greps, not vibes):**
- **Name-collision** — grep the org's name + insider name + abbreviations
  against `index/organizations.md`, `narration-names.md`, and
  `glossary.md`. A hit is a rename decision in chat, never a silent ship.
- **Sub-entity links resolve** — every named person/place/structure on
  the card links a real card file, or an explicit `lookahead.md` row
  with owner + needed-by. "No orphan references" is verified by
  resolving the links, not asserted.
- **Required fields filled** — Card status / Detail level / Battery /
  Waves run / Library refs present with real values, not template
  brackets.
- **Index row landed** — `index/organizations.md` carries the card's
  row before the lock is reported.
- **Host-city link landed** — the host city's card links back; a host
  with no card gets flagged in chat, not silently skipped.

Then offer: "Send the card to the director's **creation audit**?" —
the LOCKED flip; an unaudited card stays `canon-pending`.

## Card Template

```markdown
# Organization: [Name]

**Card status:** canon-pending — [date] (flips to LOCKED on the
director's creation audit — an unaudited card is pending)
**Detail level:** [low|medium|full]
**Battery:** [PASS <date> — org battery (coherence audit's designed
half) · or the FAIL→re-waved record]
**Waves run:** [manifest — which waves ran / which canon pinned]
**Library refs:** [reference-library entries consulted — files +
sections — or `none stocked for <class>`]

## Identity
- Type / official purpose / real purpose / founded / status / reputation

## Ideology
- Core belief / interpretations / opposes / tolerates / can't tolerate

## Membership & Hierarchy
- Size & quality / recruitment / ranks / advancement / real power /
  key figures (linked cards) / succession

## Bases & Footprint
- HQ (position, size, nature) / other bases / territory held

## Strengths & Weaknesses
- Strong points / weak points / how it works day-to-day

## Resources
- Wealth / funding / manpower / assets / secrets / running low on

## External Relations
- Allies / enemies / rivals / neutrals / secret dealings /
  city relations / protagonist relationship

## Story Integration
- Role / conflict seeds / immersion details / vibe
- **Render block (Blueprint Bar):** the physical plant a scene
  touches — premises texture, uniforms/gear condition, paper-trail
  artifacts, how a transaction with them looks and feels on-page —
  plus the design pins (micro-detail.md): the insider name members
  use vs. outsiders · the recognition ritual only members know ·
  the org's wear-mark (the scandal that left a scar on the
  letterhead, the tradition nobody explains) · the one-sentence
  pressure it puts on members

## Special
- [anything no wave covered — quirks, secrets, hooks; `unknown` if none
  offered — fillable later]

## Changelog
- [date] created — incremental-wave design
```

## Rules

- Every org has internal conflict — a monolith is boring.
- Stated vs real purpose creates tension even when they match.
- The org has a "reasonable point" — members believe in it.
- Generate the person who could change everything.
- Its relationship to the protagonist creates friction.
- Immersion details are mandatory — the reader must feel the culture.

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
