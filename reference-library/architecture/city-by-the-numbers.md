# City by the Numbers — the quantitative layer

For writers and map-forge: the arithmetic that keeps scale honest.
Every number here is a real-world medieval/early-modern estimate —
liftable straight into a story bible, or scaled by feel.

**Render-line (the whole file in one image):** a city of ten
thousand souls = roughly 2,000 chimney-stacks in a ~60-hectare
wall-ring, ~2-3 km of wall with 5 gates, ~150 workshop-smokes,
one great bell that every street can hear, ~15-25 carts of grain
arriving every morning forever.

---

## PART 1 — POPULATION ↔ AREA ↔ WALL

### The density constants

- **Inside-wall density:** ~100-200 people per hectare is the
  medieval norm (4-10 households/ha at ~5/household). Crowded
  continental cities push 200+; a comfortable walled English
  town runs 80-120. Slum-packed cores can hit 300+ per ha in
  the rookery blocks — but city-wide, 100-200 holds.
- **Hectare conversion:** 1 ha ≈ 2.5 acres ≈ a square ~100m
  (~330ft) a side. A walled city of 60 ha is ~870m across —
  a 10-minute walk edge to edge.
- **Suburban spillover:** add 10-40% more people outside the
  walls in fringe suburbs (see `city-outskirts.md`) — a city
  reads bigger than its ring.

### The worked table

| Settlement | Population | Enclosed area | Wall length | Gates | Districts |
|---|---|---|---|---|---|
| Village | 100-500 | — | none | — | one street or one green |
| Small town | 1,000-3,000 | 10-25 ha | 0 (ditch) or ~1.5 km | 2-3 | high street + 2 lanes |
| Market town | 3,000-8,000 | 25-50 ha | ~1.5-2.5 km | 3-4 | 2-4 quarters |
| City | 8,000-25,000 | 50-150 ha | ~2.5-5 km | 4-6 | 4-7 districts |
| Great city | 25,000-80,000 | 150-500 ha | ~5-9 km | 6-12 | 7-12 districts |
| Metropolis | 80,000-200,000+ | 500-1,500 ha | ~9-15+ km | 10-20 | a world, not a place |

**The 10k example, drawn:** 10,000 people ≈ ~60 ha inside walls
≈ a wall ~2.7 km long ≈ 5 gates ≈ ~2,000 households ≈ ~2,000
chimney-stacks ≈ ~40 parish-scale streets. Walk it wall-to-wall
in 12 minutes at a normal pace; hear the cathedral bell anywhere.

**Renders per rung:**
- *1,500 people:* "a market-town one street deep — you can see
  fields from any doorstep; ~300 stacks, one church-bell."
- *10,000 people:* "a wall-ring you can walk in an hour — smoke-
  layer a finger thick above the roofs, five gate-towers."
- *50,000 people:* "a city you cannot see across — the skyline
  is a horizon of stacks and twelve towers; the smell arrives
  a mile before the wall."

### Wall-length ↔ defense math

- **Defended circuit:** ~1 defender per 2-3 yards of wall to hold
  it seriously — a 3 km wall needs ~1,100-1,600 men on the
  walkway, plus reserve. This is why big cities can't wall cheap:
  the wall's own perimeter demands a garrison the city must feed.
- **Towers:** mural towers every ~40-80m (bowshot overlap), a
  gate-tower per gate. A 3 km wall carries ~40-70 towers.
- **Wall cost intuition:** walls were a city's single largest
  capital expense — decades of tax, a legacy a mayor brags on.

---

## PART 2 — FEEDING THE CITY (the daily freight)

### Grain & food

- **Consumption:** ~1-1.5 lb (0.5-0.7 kg) grain-equivalent per
  person per day, plus meat/fish/dairy/greens/beer on top.
- **10k city:** ~10,000-15,000 lb grain daily ≈ **15-25 cartloads**
  through the gates *every day* (a good cart hauls ~600-1,000 lb
  over roads). In bad season, double it from stores.
- **Hinterland:** feeding 10k people needs ~15,000-25,000 acres
  (~60-100 km²) of cultivated land — a catchment circle ~5-6 km
  radius for a small city, and a metropolis eats a region (grain
  sails, oxen walk for weeks — the food footprint of a 200k city
  spans hundreds of miles by water).
- **Render-line:** "Dawn queue at the east gate: twenty carts
  deep, wheat-sacks stacked head-high, flour-dust on the carters'
  shoulders like first snow."

### The fuel problem (bigger than food)

- **Firewood/charcoal:** a medieval city burns *more mass in fuel
  than food* — ~1-2 kg wood-equivalent per person per day for
  cooking, plus crafts (bakers, smiths, brewers, dyers, bathhouses
  are fuel-hogs: a bakehouse fires a ton-oven daily).
- **10k city:** ~10-20 tons fuel daily ≈ 30-60 cartloads — the
  fuel-trade is often the largest single freight in the city.
  The fuel-hinterland strips forests outward — fuel comes from
  further each decade, pricing the poor onto turf/coal.
- **Render-line:** "The wood-wharf at morning: cordwood stacked
  in walls taller than houses, the tally-men chanting loads,
  barge after barge low in the water to the gunwales."

### Water

- **Need:** ~5-15 liters per person/day for drink-and-cooking at
  the pre-modern minimum; a city wanting washing/brewing/mills
  needs far more. Wells + conduit + carriers.
- **The water-carrier math:** a carrier moves ~30-60 liters a trip
  — a 10k city needs thousands of trips daily = a small army of
  carriers, sellers, and queue-marshals.

---

## PART 3 — STREET CAPACITY & CROWDS

### Street throughput

- **Comfortable walking flow:** a street passes ~1,000-1,500
  people per foot of width per hour. A 20ft street moves
  ~20-30k/hour; a 4ft alley a few hundred.
- **Cart logic:** a cart needs ~6-7ft; a street under ~12ft
  can't pass two carts — the reason high streets run 20-40ft.

### Crowd density bands (people per square meter)

| Density | What it looks/feels like |
|---|---|
| ~0.5 | Loose crowd — walk freely, face visible |
| ~1 | Busy market — brush shoulders, pick your line |
| ~2 | Packed — elbows up, move with the flow, can still turn |
| ~3 | Crush begins — feet off-ground moments, hard to turn back |
| ~4-5 | Dangerous crush — can't fall (you'd never get up), breath compressed |
| ~6+ | Fatal-crush zone — compression asphyxia territory |

**Render-line (density 2):** "Elbows at shoulder-height on all
sides; you choose your line three steps ahead and the crowd
chooses whether to honor it."

### Procession & queue math

- A procession of 1,000 people in column-of-four needs ~250-300m
  of street — the procession's own length tells its size.
- A queue through a door: ~1 person per 2-3 seconds for
  inspection = ~20-30/minute; a gate checking papers bottles at
  ~1,200-1,800/hour — the morning-gate queue stacks fast.

---

## PART 4 — WATCH, GARRISON, OFFICIALS

- **Watch ratio:** ~1 watchman/constable per 300-500 inhabitants
  in a functioning medieval city — a 10k city fields ~20-35
  watchmen, mostly night-duty, unpaid-ish or stipended. The
  watch is thin and knows it — that's why they walk loud.
- **Garrison:** a defended city needs ~1 per 2-3 yd of wall
  (above); a peacetime citadel garrison can be 100-500 for a
  big city — a presence, not a defense.
- **Clergy:** ~1 per 100-300 people where the Church is thick
  (priests, monks, friars, clerks all counted — a 10k city has
  dozens to a hundred+).
- **Officials:** mayor + 12-24 council + a clerk-layer; a guild
  warden per craft (a 10k city has 20-60 guilds depending on
  fragmentation).

---

## PART 5 — WORKSHOP & TRADE INCIDENCE (per-capita)

Real-world incidence rules of thumb — the "does this town have
a smith?" ladder:

| Trade | Rough incidence | Note |
|---|---|---|
| Baker | ~1 per 300-500 | daily bread = universal |
| Alehouse/tavern | ~1 per 100-300 | more where licensing is loose |
| Smith (general) | ~1 per 400-1,000 | villages share one; a town has several |
| Carpenter/builder | ~1 per 300-600 | |
| Weaver/cloth | highly variable — 5-30% in a cloth-town | the city's export decides |
| Shoemaker | ~1 per 300-600 | shoes wear out |
| Tailor | ~1 per 500-1,000 | |
| Butcher | ~1 per 500-1,500 | regulated stalls — the shambles is one row |
| Priest/cleric | ~1 per 100-300 | |
| Physician | ~1 per 2,000-10,000 | most towns have a wise-woman instead |
| Lawyer/notary | ~1 per 1,500-5,000 | scales with administration |
| Goldsmith/moneyer | ~1 per 3,000-20,000 | only real cities |
| Bookseller/copyist | ~1 per 10,000+ | university cities distort this hard |
| Apothecary | ~1 per 5,000-15,000 | |
| Fuller/dyer | ~1 per 1,000-5,000 | cloth towns many, others few |
| Tanner | ~1 per 2,000-8,000 | always downstream/downwind |

**Rule of thumb:** a village of 300 supports a smith, a mill,
a church, and an alehouse — not a baker, not a butcher. Trade
granularity *is* the town-size readout.

**Render-line (the trade-ladder drawn):** "A 500-soul village:
one forge-smoke, one mill, one steeple, one ale-bush on a pole —
and no shopfronts at all, only doors that open if you knock."

---

## PART 6 — MOVING THROUGH A CITY (time math)

- **Walking inside walls:** ~3 mph empty — but crowds cut it.
  A mile across a city = ~20-30 min realistic (market hour slower
  on the high street, dawn faster).
- **Cross-city times:** 10k city edge-to-edge ~10-15 min; 50k
  ~25-40 min; 200k metropolis an hour-plus — "the far side of
  town" is a real excuse for a character to be gone all morning.
- **Loaded cart through a city:** half walking speed — gates,
  toll-stops, crush. The drover's day is measured in gates.
- **Message speed inside a city:** a running boy crosses a 10k
  city in ~10 min; rumor crosses it in an hour (rumor outruns
  the boy — it rides every tongue going the same way).
- **The gate delay:** morning toll-queue adds 10-60 min for
  freight; walkers slip through faster.

---

## PART 7 — SKYLINE & VISIBILITY MATH

- **Building heights:** houses 2-4 storeys (~8-14m); a townhouse
  3-4; churches 15-30m at the tower; a great cathedral spire
  45-90m (the one thing taller than everything by 3-5x — its
  dominance IS the skyline).
- **Sightlines from a wall-walk/tower:** flat land ~10-15 miles
  to the horizon from a 30m tower — a watchtower sees an army a
  day away; the cathedral spire is visible ~10 miles out (it's
  the city's landmark-return beacon).
- **Smoke visibility:** the city's smoke-layer visible ~5-15
  miles (a brown band over the skyline — the "city smudge" the
  traveler reads); on a still winter morning it hangs and
  concentrates (fuel-smog is medieval, not modern).
- **Light at night:** a pre-modern city emits almost no light —
  the smithy-glow, the bakehouse ember-line, rich windows; the
  "glow on the horizon" is faint — mostly a city at night is a
  *sound* (dogs, bells) and a *smell* (smoke-bank) more than a
  sight.
- **Bell audibility:** a great bell carries ~2-5 miles in still
  air — one bell CAN rule a 10k city's ears; a parish bell is
  a quarter-mile instrument.

**Render-line (the skyline equation):** "From the hill at two
miles: the wall a grey stitch-line, the spire a finger above it,
smoke unspooling off three hundred stacks into one flat brown
banner leaning east."

---

## PART 8 — QUICK LIFT-OUTS (steal these numbers)

- 10k city: ~60 ha, ~2.7 km wall, 5 gates, ~2,000 houses,
  ~40 streets, ~25 watchmen, ~30-100 clergy, ~30 bakers,
  ~30-100 alehouses, ~15-25 grain-carts and ~30-60 fuel-loads
  daily, ~12 min wall-to-wall on foot.
- A rich city spends its surplus in stone: count dressed-stone
  facades to read wealth. A poor city builds in timber and mud.
- One hearth ≈ one family ≈ ~5 souls — household-count = chimney-
  count = population ÷ 5.
- A city can support ~1 guild per ~150-500 people — count the
  guilds to size the town.
- The smell reaches ~1-3 miles downwind; the smoke-band visible
  ~5-15 miles; the bells ~2-5 miles. A city announces itself in
  this order: smell/smoke → skyline → sound → wall.

**Cross-ref:** `city-design.md` (the why), `city-layouts.md` (the
shape), `district-design.md` (the quarters), `city-outskirts.md`
(the fringe), `settlements/settlement-patterns.md` (the regional
network these numbers sit in).
