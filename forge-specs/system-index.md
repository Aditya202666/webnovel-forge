# forge-spec — system-index (the inter-entity taxonomy surface)

## Purpose
The registry surface that makes a system's breadth navigable:
tier lists, class indices, realm orders, craft catalogs,
faction-power maps — the *between-entities* canon the genre's
scale produces. A system with 30 abilities and no index is a
glossary, not a system.

## Derivation chain (one wave per message, 3–5 options + marked rec)

1. **Index scope** — which surface this covers (a lane's tiers,
   a class catalog, a realm order, a spell taxonomy, an org
   power-map).
2. **The axis** — what the index orders BY (power, cost, rarity,
   access, legality, threat). One index, one axis; a second axis
   is a second index.
3. **The tiers** — the bands and what defines membership per band
   (the boundary conditions a reader could apply).
4. **The members** — every entity that belongs, at its band —
   resolved against `bible/index/INDEX.md` (an index row whose
   entity has no card is a `needs-spec`; a card missing its index
   row is a coverage flag).
5. **The gaps** — named holes in the taxonomy (tiers with no
   member, expected-but-unseen classes) — the world's
   mystery-reserve at index scale.
6. **Reader-facing stance** — which bands are understood / hinted /
   hidden to the reader (the clarity map at taxonomy scale).

## Required fields (the card must carry — lock shape)

- **Scope** · **axis** (one) · **tier bands + boundary
  conditions** · **member rows** (entity → band → card cite) ·
  **gaps** (named holes) · **clarity stance** ·
  **index/ row** + members' card rows verified.

## Gates (beyond universal)

- One axis (a second axis = a second index) · boundary conditions
  testable · every member resolves to a card or a needs-spec flag ·
  the index itself indexed in `bible/index/INDEX.md`.

## Delegation map

- Members needing cards → their owning specs (ability/creature/
  org/etc.).
- The system it indexes → `system.md` manifest row.

## Depth tiers

- low: axis + bands + members (a quick power-chart).
- medium: + boundary conditions + gaps.
- full: + clarity stance + card-verified members (the catalog a
  long serial maintains).

## Lock output

`bible/powers/indexes/<name>.md` (or `bible/index/taxonomies/` for
cross-domain indices) — LOCKED only through the creation audit.
