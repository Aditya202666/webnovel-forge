# forge-spec — recipe / crafted consumable (the crafting economy)

## Purpose
A potion, pill, formation-array, enchantment, cooked dish, forged
artifact — anything *made* from inputs through a process into a
yield, inside the world's economy. The genre's crafting surface:
a recipe that can't be priced, failed, or counterfeited is a
prop, not a system.

## Derivation chain (one wave per message, 3–5 options + marked rec)

1. **Product + class** — what it is and what family it belongs to
   (elixir / array / gear / dish / charm); which system lane
   governs it.
2. **Inputs** — the materials, quantities, grades, and WHERE they
   come from (source economy — a recipe with an impossible input
   is world-breaking).
3. **Process** — the making: skill required, tools, time,
   conditions, who can do it. The image test applies — the making
   must be drawable (a scene can render it).
4. **Yield + grades** — what comes out, in what quantity, at what
   quality bands (and what decides the band — skill, inputs,
   luck, environment).
5. **Cost** — the full price: inputs + process + failure risk +
   the maker's time, priced against the band-economy (what does
   one sell for, what does making one cost, who profits).
6. **Failure states** — how it goes wrong (botch, spoiled batch,
   backlash) and what the wrong version does — a recipe that
   can't fail has no stakes.
7. **Economy fit** — who makes it, who buys it, who controls the
   supply, who fakes it — the market rows (drives plot: scarcity,
   monopolies, counterfeit, theft).
8. **Story integration** — who wants it on-page and why; where
   it's been used (precedent); the discovery path for variants.

## Required fields (the card must carry — lock shape)

- **Product + class** · **inputs** (materials + source) ·
  **process** (skill/tools/time/conditions) · **yield + grades** ·
  **cost** (full price decomposition) · **failure states** (≥1) ·
  **economy rows** (makers/buyers/price/fakers) ·
  **numeric surface** (quantities/yields/prices register in
  mechanics.md rows where numbers bind) · **index/ row**

## Gates (beyond universal)

- Inputs source-able in-world · cost decomposed (no free yield) ·
  ≥1 failure state · a grade-band row (or an explicit "flat
  yield" row) · numeric surfaces registered.

## Delegation map

- Materials may need `item.md`/`creature.md` (a monster-part
  input is a creature question).
- The crafting skill itself → `ability.md` (brewing IS an
  ability — the recipe is its output).
- The market it lives in → `org.md`/`world-setting.md` rows.

## Depth tiers

- low: product + inputs + yield + cost (a named potion).
- medium: + process + grades + failure (a craftable thing).
- full: + economy + story integration + numeric surface (the
  recipe the plot runs on — a monopoly product, a heist target,
  the MC's signature make).

## Lock output

`bible/items/recipes/<name>.md` (or `bible/items/` for singular
crafts) — LOCKED only through the creation audit.
