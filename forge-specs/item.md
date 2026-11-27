# forge-spec — item (significant objects — v1 item-forge)

## Purpose
Weapons, relics, letters, keys, objects that carry story weight.

## Derivation chain (one wave per message; 3 options + marked rec)
1. **Concept** — the one-line object.
2. **Physical description** — the drawable spec.
3. **History** — where it came from, what it's been through.
4. **Significance** — why it matters to whom.
5. **Powers & properties** — if applicable (via system grammar when
   powered).
6. **Who wants it** — the claimant map (delegates to character
   spec).
7. **Story integration** — role in the plot · foreshadowing
   potential · emotional resonance.

## Required fields
Physical (render) · history · significance · who-wants-it ·
`index/` row. Powers row when applicable.

## Gates
- index row · canon-pending → audit LOCKED.
- Powered items carry mechanics via the system grammar.
- Who-wants-it names at least one claimant who will act (an object
   nobody wants is a prop, not an item).

## Delegation map
- powered properties → system spec · claimants → character spec ·
  location it lives in → place spec.

## Depth tiers
- low: physical + significance (a prop with weight).
- medium: + history + who-wants-it.
- full: + powers + story integration.

## Lock output
`bible/items/<name>.md`.