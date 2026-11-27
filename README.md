# webnovel-forge

A skill-based engine for writing detailed, systemic, world-rich
fantasy/RPG webnovels — LitRPG, progression, cultivation,
kingdom-builder, dungeon-core, and the heavy-fantasy lanes where
the world runs on rules.

The engine keeps a novel's entire memory in bounded, cited
ledgers; compiles each chapter's working set into a pack;
designs entities at spec depth through wave-based gates; and
verifies drafts with a mechanical battery plus cold reader
contexts that never saw the plan.

## Quick start

Open this repo in an AI coding environment — `AGENTS.md` loads
automatically and routes novel work through `/forge`.

**New novel:** `/forge` → "start a novel" — `tools/novel-init.sh`
builds the tree; `premise-forge` → `system-forge` → `entity-forge`
→ `architect` → `planner` set it up, then the chapter loop runs.

**Existing novel:** `/forge` → "run ch.N" / "continue" —
`run-chapter` reads the run-state ledger and routes the next
stage.

## The skills

| skill | owns |
|---|---|
| `forge` | routing — the entry point |
| `run-chapter` | the run-state ledger + next-skill routing |
| `planner` | continuity state, sync, direction briefs, boundaries |
| `chapter-planner` | chapter spec + decision-table + plan-review |
| `chapter-drafter` | prose + verify + handoff + receipt |
| `premise-forge` | book contract + MC/opposition/world seeds + gate |
| `system-forge` | the power-system rulebook (`system.md`) + breadth |
| `entity-forge` | any entity at spec depth (ONE procedure + spec DAGs) |
| `architect` | book/arc/phase span maps |
| `audit` | periodic hostile reads (bible-audit, prose-window, cards) |
| `optimize` | the engine's cost/finding measurement loop |
| `publish` | platform export + launch package |

## The shelves

- `canon/` — doctrine: `craft/` (how chapters work), `hunts/`
  (what cold contexts hunt), `creation/` (how things lock),
  `schemas/` (what files look like). `INDEX.md` is the lookup.
- `forge-specs/` — per-type entity derivation DAGs (the depth,
  as data).
- `reference-library/` — 233-file stocked detail bank; check it
  before inventing anything.
- `templates/` — register packs adopted by name.
- `tools/` — the arithmetic layer (`check.sh`, `pack.py`,
  `mechanics_check.py`, `sync_check.py`, `progress_check.py`,
  `counts.py`, `legality.py`, `validate_spec.py`, `cite_check.py`,
  `novel-init.sh`, `TRACKER_MAP`, `selftest/`).

## The model, in one paragraph

A novel lives in `novels/<slug>/` — ledgers at root
(`state.md`, `people.md`, `plot.md`, `mechanics.md`,
`progression.md`, `arc.md`, `log.md` + the cold shelves), cards in
`bible/`, plans in `plans/`, chapter work in `work/ch-NNN/`,
shipped prose in `chapters/`. Every ledger row carries a cite;
bounds have named cold paths; the pack compiles from state;
verification is mechanical + cold-read; findings disposition.
Quality marks are the author's (`grades.md`) or the readers' —
never the engine's self-report.

The pre-2026-11-26 engine is preserved at `archive/`.
