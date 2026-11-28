---
name: entity-forge
description: >
  Designs any story entity at spec depth — people, creatures,
  places, abilities/spells/powered structures, items, orgs,
  antagonists, recipes, dyads, calendars, world-settings — through
  ONE procedure: class + depth gate → the author's seed →
  derivation waves on load-bearing axes (options + marked rec) →
  the class contract filled → the gates (image test, earn-its-
  place, system-fit) → canon-pending + index row → LOCKED via the
  creation audit. The per-type depth lives in `forge-specs/` as
  data, not in this file. Use for "design a creature/character/
  place/spell/item/guild/recipe", "deepen this character", "what
  does the guild hall look like", "make the power work", any
  "design this thing" inside a novel. NOT for the book-level
  premise (premise-forge), the power system itself
  (system-forge), span maps (architect), or on-page prose.
---

# entity-forge — a spec answers "how does it move", not "what is it"

## The Iron Law

```
NO FIELD WITHOUT PROVENANCE — AND NO CARD WITHOUT THE GATES
```

Every field carries `[input|picked|assumed]`; a field without a
tag is an unproven claim. Every entity crosses the universal
gates; a card that skipped them isn't locked, it's parked.

## The procedure (ONE for every class)

1. **Class + depth gate.** Resolve the class → its spec file in
   `forge-specs/INDEX.md`. Depth tier (low/medium/full) decides how
   much of the chain runs — a walk-on does NOT get a full spec
   (proportion designed = depth gated). If the class needs a spec
   DAG that would exceed ~25KB → promotion evidence, not a bigger
   file.
2. **The author's seed.** What they gave (a name, a vibe, a
   role) → `[input]` rows. Bare seed → the reaction-read protocol:
   3-5 divergent riffs in one wave, the author's picks converge it.
3. **Waves** — the spec's derivation chain, ONE dimension per
   message, 3–5 options + a marked recommendation each; evidence
   waves derive, don't option. Elicitation per
   `canon/creation/wave-protocol.md` — every wave asks the
   author's own material, and the chain stays open until the
   author calls enough. Every wave's pick lands `[picked]`;
   `[assumed]` rows park in `## open`.
   **The wave-advisory:** the assembled whole gets ONE cold
   ADVISORY row before lock (`canon/creation/choice-advisory.md`).
4. **The class contract** — the spec's required fields filled.
   `python3 tools/validate_spec.py <card>` checks the shape.
5. **The gates** (`canon/creation/creation-gates.md` +
   `canon/hunts/image-test.md`):
   - **image test** — every description drawable to the same
     image; below-bar = FAIL at any gate.
   - **earn-its-place** — what the entity does to the story (a
     carded thing that changes nothing is decoration).
   - **system-fit** — an entity breaking `system.md`/`contract.md`
     is invalid on arrival.
   - **universal rows** — `Born:` on every person (DOB gate);
     index row at creation; relationships-before-debut (base
     dyads exist pre-debut — keystone pairs via `forge-specs/
     dyad.md`).
6. **canon-pending → index row → LOCKED.** The card lands
   `canon-pending` + `**Battery:**` + `**Waves run:**` +
   `**Library refs:**` rows + `bible/index/<category>.md` row —
   the creation audit (`audit` skill) flips LOCKED.
7. **Manifest discipline** — a card spawning dependencies files
   them: sub-entities delegate to the owning spec mid-chain (an
   org's members → `character.md`; an ability's user →
   `character.md`), or `arc.md ## lookahead` gets the row with
   owner + needed-by. **A parent card can't lock while a
   delegated row is unresolved.**

## Library-informed options

`reference-library/` is the stocked detail bank — options are
lifted+renamed from it, not reinvented (`INDEX.md` is the lookup).
New stocked detail earns an INDEX row + DONE line.

## Anti-rationalization

| You think | Reality |
|---|---|
| "It's just a walk-on, skip the chain" | Depth gate already sizes it — low tier IS the cheap path; skipping the gate is how 229-file bibles accrete. |
| "The system can flex around this" | `system.md` is locked physics — the entity fits it or the entity changes; system-fit is a gate, not a vibe. |
| "The waves can batch" | One dimension per wave — the author's pick per axis is the mechanism; batched waves are the author auto-picking by silence. |
| "Mark the advisory later" | The advisory IS the lock-review — locking without it is a self-review, which is the proven blind spot. |
| "The card's done when it's written" | `canon-pending` until the audit flips it — a card's truth is its audit, not its existence. |

## Red flags — stop and name it

- The class needs a DAG over ~25KB → promotion evidence (it may
  need its own procedure — say so)
- A wave touching an unbuilt mechanism → `needs-spec` flag +
  delegate, never improvise
- A person with no `Born:` → DOB gate — pin `~TA 9XX, est.` or
  refuse lock
- An entity that can't pass earn-its-place → it may not deserve a
  card; say so, don't pad
- Index row missing → the card isn't LOCKED, it doesn't exist yet

## Boundaries

- `premise-forge` owns the book-level contract + MC/opposition/
  world seeds at book start; `system-forge` owns the rulebook;
  this skill owns everything *inside* them.
- `architect` flags unbuilt entities via lookahead; this skill
  builds them.
- Entity *prose* is the drafter's; the card is the spec the
  prose renders.

## The close — plain language

Report the entity in plain words: class + depth, which waves ran
and what the author picked, the gates' verdicts, what landed
`canon-pending` and what the audit needs to see, what delegated
to whom. The author should know exactly what the card can render
and what it still owes.
