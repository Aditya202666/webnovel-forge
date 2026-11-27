# forge-spec — creature (species canon + individuals — v1 creature-forge)

## Purpose
Sentient races, beasts, monsters, and flora — species canon (the
locked reference profile) or a specific individual/patch for a
scene.

## Derivation chain (one wave per message; options + marked rec)
1. **Three questions first** (v1's step 0): sentient or beast?
   individual or species? what role in the story?
2. **Taxonomy & names** — what it's called, its kind, its kin.
3. **Appearance** — the drawable spec (render block).
4. **Temperament & behavior** — how it thinks/acts; threat mechanics.
5. **Powers & skills** — what it can do (delegates to system spec's
   ability grammar when powered).
6. **Society / Ecology / Threat** — per kind: culture (sentient) ·
   habitat+food-chain (beast) · territory+threat rating (monster) ·
   flora: parts, size, environment, life cycle, uses, gathering,
   economics.
7. **The Iconic Test** (v1's, carried): could a reader describe it
   in one memorable sentence? No → it's generic filler, redesign.

## Required fields
Taxonomy · appearance (render) · temperament · powers · the kind's
society/ecology/threat section · `index/` row.

## Gates
- Iconic Test passes before lock.
- Powered creatures carry their mechanics via the system grammar
  (no self-invented power rules).
- index row · canon-pending → audit LOCKED.

## Delegation map
- abilities → system spec · individuals-as-characters → character
  spec (a named creature who speaks has a character card).

## Depth tiers
- low: appearance + threat (a monster that can appear).
- medium: + temperament + powers + ecology.
- full: + society (sentient) / full ecology + economics (flora).

## Lock output
`bible/creatures/<name>.md` (flora: `flora/`).