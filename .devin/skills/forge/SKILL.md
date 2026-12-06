---
name: forge
description: >
  The entry point for all novel work — routes the request to the
  owning skill. Read this first for any story task: create,
  design, plan, write, check, audit, publish, continue.
---

# forge — the router

Novel work lives in `novels/<slug>/` (sibling of this engine).
All paths inside skill docs are novel-root relative unless they
name the engine (`canon/`, `forge-specs/`, `tools/`,
`reference-library/`, `templates/`).

## The skills — what owns what

| ask | skill |
|---|---|
| "run ch.N" · "continue" · "where are we" · "what's next" | `run-chapter` — reads `run-state.md`, routes, stamps |
| "next chapter" · "direction" · "sync ch.N" · "continuity" | `planner` — ledgers + sync + direction brief |
| "plan ch.N" · "sketch the chapter" | `chapter-planner` — spec + decision-table + plan-review |
| "write/draft/verify ch.N" | `chapter-drafter` — prose + verify + handoff + receipt |
| "design a character/creature/place/ability/item/org/recipe/dyad" | `entity-forge` — ONE procedure + `forge-specs/` DAGs |
| "power/magic/LitRPG system" · "design the progression" | `system-forge` — the rulebook (`system.md`) + breadth |
| "design my novel" · "premise" · "is this a book" | `premise-forge` — contract + seeds + gate + blurb |
| "plan the arc/phase" · "shape this stretch" | `architect` — book/arc/phase maps |
| "audit the bible" · "fresh-eyes the prose" · "lock this card" | `audit` — bible-audit · prose-window · card audits |
| "cost of the pipeline" · "optimize" | `optimize` — the self-measurement loop |
| "publish/export" | `publish` — platform formatting + launch package |
| "set/change the voice anchor" · "use this chapter as reference" | `canon/craft/anchor-method.md` — the ingest→derive→excerpt→echo→refresh procedure (not a skill; the procedure doc IS the owner) |

## The pipeline (one chapter)

```
planner: direction brief ──ask──▶ chapter-planner: spec+table ──ask──▶
chapter-drafter: draft+verify ──ask──▶ planner: sync ──ask──▶
run-chapter: shipped → next brief
```

Four parts, asks between (author-locked). A "yes" invokes the
next part; anything else stops with state + the resume line.
"Run ch.N through" = documented pre-authorization — unattended
until a decision-table or finding needs the author; it waits,
never self-picks.

## New novel

`premise-forge` (contract + gate) → `system-forge` (the rulebook,
if MECHANICS) → `entity-forge` (MC/opposition/cast at
spec-depth) → `architect` (book → arc → phase 1 maps) →
`planner` (init ledgers + first brief) → the chapter loop.
`tools/novel-init.sh <dir> --mechanics` builds the tree first.

## The canon

- `canon/` — the doctrine shelf: craft/ (how chapters work),
  hunts/ (what cold contexts hunt), creation/ (how things lock),
  schemas/ (what files look like). INDEX.md is the lookup.
- `forge-specs/` — per-type entity DAGs (the depth data).
- `reference-library/` — the stocked detail bank; check before
  inventing anything.
- `templates/` — register packs adopted by name via `meta.md`.
- `tools/` — the arithmetic layer; `tools/selftest/run.sh` is
  the engine's own verification.
