# forge-spec — system (power/tech — v1 power-system-forge + ability-forge + tech-forge)

## Purpose
A power system (or tech tree) with full breadth: the metaphor, the
economy, the ladder, the edge — AND every structure it runs gets its
own full-depth file. Compresses the power/ability/tech trio.

## Derivation chain (one wave per message; options + marked rec)

1. **Metaphor / premise** — what the system IS (the one-line truth:
   "cultivation is farming your own body", "the System is a job
   contract"). Everything derives from it.
2. **Source** — where power comes from; who controls the source.
3. **Currency + economy** — the cost medium, its scarcity, its
   exchange rate with the world (prices, hunger, lifespan).
4. **Advancement shape** — the ladder: stages/ranks, what a rank-up
   costs and changes, failure states of advancement.
5. **Gates** — what blocks advancement (talent, resources, knowledge,
   luck, permission) and who owns the gates.
6. **Access model** — who can have power (everyone / bloodline /
   bought / granted); the exclusion surface.
7. **Cost / counterplay grammar** — what using power costs, what
   beats it, the trade language.
8. **Failure states** — what goes wrong (backlash, corruption, debt,
   sealing) and what that looks like on a person.
9. **Aesthetic signature** — the render grammar: what power LOOKS
   like (light, texture, sound, motion) — the Blueprint Bar for the
   system.
10. **Lived lane** — capability at rest: daily-life tells, mimicry,
    status-display, how a powered person's day differs.
11. **World-integration** — who controls/excludes/profits; the
    institutions around the system.
12. **Power-society** — daily life by level, the desire-market, kids'
    dreams, rumour-geography, the band-economy.
13. **Ability instances** — every ability/structure the system runs,
    each via this spec's ability sub-chain: mechanics · cost &
    limits · signature render · provenance · progression/upkeep ·
    counterplay/vulnerability.
14. **Tech domains** (tech trees only) — element systems → domains →
    per-domain sub-waves; delegation mandatory (no orphan tech).
15. **Mortality span** — what time does to power: growth curves,
    peak ages, decline shapes, death states, lifespan effects.
    (v1's "time, age, decline, death" — a real axis, not garnish.)
16. **Interface asymmetry** — what a scan/status/panel reveals vs
    hides vs misleads; who can see what. Half the genre's plot
    engine.
17. **MC's edge + planted exploit** — the legal asymmetry,
    discoverable inside the rules, planted early enough to be
    found (S1 — no mid-crisis inventions).
18. **Ceiling + mystery-reserve + clarity map** — what the top
    looks like; what's deliberately unexplained; and per-mechanic
    reader-facing stance: understood / hinted / hidden (only
    `understood` may resolve a conflict — Sanderson 1).

## MANDATORY-BREADTH CONTRACT (v1 power-forge rule, carried)
Every power structure the system runs gets its own full-depth file
(abilities, structures, creatures, lanes, crafts, the society layer)
PLUS a filed instance manifest. "One card and a suggestion" is a
fail — the system is not locked until its breadth is commissioned.

## Theorycraft test (pre-lock, all six — v1's, carried)
1. Can a mid-tier character be built from the rules alone?
2. Can a writer derive a NEW ability from the grammar?
3. Does the economy hold (no infinite loops)?
4. Are there at least two failure states with on-page texture?
5. Does the metaphor survive contact with the world's economy?
6. Is the MC's edge specific (not "works harder")?

## Required fields (lock shape)
Metaphor · source · currency + economy · advancement ladder (stages +
cost + failure) · gates · access model · cost/counterplay grammar ·
failure states · aesthetic signature · lived lane · world-integration
· power-society · instance manifest (every structure → file).

## Gates
- Theorycraft test all six pass before lock.
- Breadth contract met (manifest complete).
- index row · canon-pending → creation audit flips LOCKED.

## Delegation map
- ability instances → this spec (ability sub-chain, same file or
  `abilities/<name>.md`).
- powered creatures → creature spec · powered items → item spec ·
  structures/orgs → org spec.
- tech domains → this spec's wave 14.

## Depth tiers
- low: metaphor + source + currency + ladder (a system that exists).
- medium: + access + cost + failure + aesthetic (a system that
  renders).
- full: + lived lane + world-integration + power-society + instance
  manifest (a system that runs the world).

## Lock output
`bible/powers/<system>.md` (or `world/tech/` for trees) + the
instance manifest; abilities in `powers/abilities/`.