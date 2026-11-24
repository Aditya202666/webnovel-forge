# webnovel-forge

A complete creative inspiration engine for webnovel writing. **One command — `/forge` — does
everything.** It asks what you want to do, routes to the right procedure, and chains to the
next step. You never need to remember another command.

## Quick Start

Open the project in your AI coding environment (Devin, Claude Code, etc.) — the
always-on rules in `AGENTS.md` load automatically and route all novel work through
the forge.

Then type `/forge` and tell it what you want to do — in plain words or by picking
from the menu.

## How It Works

```
/forge
  → "What do you want to do?"
  → You pick (or describe in plain words)
  → It routes to the right procedure and runs it
  → It suggests the next step and chains into it
  → Repeat until done
```

You can also just describe what you want: "make a villain", "fix this chapter", "check if this
is consistent", "plan the next arc" — the forge interprets and routes.

## What It Can Do

**Create:** characters, antagonists, relationships, backstories, locations, power systems,
abilities & powered structures (skills, spells, spawners, wards, tower functions), items,
organizations, creatures & species (races, beasts, monsters — canon or individual),
world elements, themes, subplots, maps (world grid, city, building), names

**Plan:** story arcs, arc phases (sequential locked phases), chapter plans, character
baselines (locked first-appearance snapshots), multi-volume series, scenes, emotional
arcs, plot hooks

**Write:** full chapters, opening chapters (hook phase), dialogue, action scenes, flashbacks,
time skips, death scenes, reveal scenes, the novel's blurb

**Check:** consistency against the story bible, POV management, story health, arc completion,
relationship map (who feels what toward whom), progression tracking (power levels and
advancement pacing), state board (locations, conditions, possessions, knowledge),
org board (faction membership, resources, territory, operations),
character arcs (lie, wound, truth, transformation stage)

**Edit:** chapter revision (7 passes, preserves plot)

**Finish:** chapter summaries, platform formatting (Royal Road, Wattpad, etc.)

**Setup:** guided onboarding, new novel initialization, existing novel import, style profile,
feedback analysis, self-optimization

## Architecture

`/forge` is the single entry point. It routes to internal procedures — the core forges are
routed through `.devin/skills/forge/SKILL.md` — the router reads intent and
points at the owning skill file. All forges and checkers live in their own
skill dirs. The author never interacts with the sub-skills directly.

```
.devin/skills/
  forge/SKILL.md              — the router + shared machinery (routing table,
                               novel root, bible structure, context budget,
                               reference library, chaining, output rules)

  Creation forges (loaded by forge on demand):
  character-forge/SKILL.md    — wave-driven character creation (extracted
                               from forge §3)
  antagonist-forge/SKILL.md   — villain creation
  relationship-forge/SKILL.md — character dynamics
  backstory-forge/SKILL.md    — character histories
  personality-forge/SKILL.md  — the psyche layer
  voice-forge/SKILL.md        — voice fingerprints
  item-forge/SKILL.md         — significant objects
  org-forge/SKILL.md          — factions and groups
  creature-forge/SKILL.md     — monsters and beasts
  theme-forge/SKILL.md        — thematic core
  action-forge/SKILL.md       — battle/action sequences
  world-forge/SKILL.md        — macro-frame world design
  power-system-forge/SKILL.md — the power/magic system itself
  ability-forge/SKILL.md      — skills, spells, powered structures (spawners, wards)
  tech-forge/SKILL.md         — technology trees
  location-forge/SKILL.md     — rooms → buildings → outposts
  city-planner/SKILL.md       — settlements
  map-forge/SKILL.md          — world grid, city maps, building layouts
  blurb-forge/SKILL.md        — the novel's pitch + story promise

  Writing & planning:
  chapter-drafter/SKILL.md    — full chapter drafting (engagement-first)
  chapter-drafter/writer-contract.md — the inherited canon contract + scene modules
  arc-planner/SKILL.md        — arc → chapter breakdown (owns the closure
                               gate — absorbed arc-completion)
  phase-planner/SKILL.md      — arc → sequential locked phases
  series-planner/SKILL.md     — multi-volume planning
  chapter-planner/SKILL.md    — chapter options → locked plan
  character-planner/SKILL.md  — character baseline → locked first-appearance snapshot
  chapter-editor/SKILL.md     — draft revision
  chapter-summarizer/SKILL.md — chapter summaries
  renderer/SKILL.md           — plan → scene-surface render pack

  Verification (inside chapter-gate):
  chapter-gate/SKILL.md       — single entry point for all checks
  consistency-check/SKILL.md  — bible cross-reference
  prose-integrity/SKILL.md    — the consolidated close-prose auditor
                               (nitpicker → dialogue → emotion passes,
                               three ledgers)
  nitpicker/SKILL.md          — canonical hunt spec (inside prose-integrity;
                               also standalone-callable)
  dialogue-check/SKILL.md     — canonical hunt spec (ditto)
  emotion-check/SKILL.md      — canonical hunt spec (ditto)
  pipeline-integrity/SKILL.md — artifact/process verification
  refiner/SKILL.md            — trigger-fired second pass
  story-health/SKILL.md       — holistic pass (boundary-gated: phase-close/
                               halfway/author-ask)
  bible-audit/SKILL.md        — reverse audit at phase close
  publish-prep/SKILL.md       — platform formatting

  Trackers & continuity:
  lookahead/SKILL.md          — 1–2 phases ahead radar
  calendar-forge/SKILL.md     — in-world clock
  relationship-tracker/SKILL.md — who feels what toward whom, per chapter
  progression-tracker/SKILL.md — power levels, abilities, advancement pacing
  state-tracker/SKILL.md      — locations, conditions, possessions, knowledge
  org-tracker/SKILL.md        — faction membership, resources, territory, operations
  character-arc-tracker/SKILL.md — lie, wound, truth, transformation stage per character
  story-director/SKILL.md     — showrunner: brief → plan → growth prescriptions
  story-scorer/SKILL.md       — shipped-chapter scoring (self-assessment;
                               AUTHOR-SCORE is the metric of record)
  feedback-analyzer/SKILL.md  — reader feedback analysis

  Setup & maintenance:
  bible-init/SKILL.md         — story bible setup
  onboarding/SKILL.md         — guided first-time setup
  style-builder/SKILL.md      — style fingerprint
  session-logger/SKILL.md     — session log format
  novel-import/SKILL.md       — existing novel import
  forge-optimizer/SKILL.md    — self-improvement engine
  design-gate/SKILL.md        — premise-level hostile gate
```

## Project Structure

The engine and your novels are separate. Novels live as siblings under `novels/` —
one folder per novel, fully self-contained and portable.

```
webnovel-forge/            — the engine
  AGENTS.md                — always-on rules (auto-loaded every session — Devin/agents)
  .devin/skills/          — all skill definitions
  .devin/workflows/        — common sequences
  reference-library/       — stocked copy-ready detail bank (INDEX.md = lookup)
  .active-novel            — pointer: which novel is active (created on first use)
  README.md
  TROUBLESHOOTING.md

novels/                    — your novels (sibling of the engine)
  <novel-slug>/            — e.g. ash-and-iron — one folder per novel
    story-bible/           — canonical reference
      meta.md              — genre, tone, themes, target reader, story promise
      characters/          — character cards
      locations/           — location cards
      powers/              — power system + abilities
      world/               — history, factions, economics, culture
      glossary.md          — terminology
      timeline.md          — chapter-by-chapter events
      foreshadowing.md     — planted setups and payoffs
      style.md             — style fingerprint + voice profiles
      arcs/                — arc outlines
      chapter-summaries/   — per-chapter summaries
      reveal-plan.md       — information reveal schedule
      emotional-map.md     — reader emotional journey
      relationship-map.md  — who feels what toward whom
      state-board.md       — locations, conditions, possessions, knowledge
      progression-log.md   — power levels and advancement history
      blurb.md             — the novel's pitch + story promise
      session-logs/        — forge session data (for the optimizer)
    work/
      chapters/            — chapter drafts
      tools/               — chapter-check.sh + checks.conf (per-novel gate config)
    exports/               — publish-formatted output
```

## Recommended Workflow

### First Time Setup
1. `/forge` → "New novel" — set up the story bible
2. `/forge` → "Style profile" — define your writing style
3. `/forge` → "World Element" — build your world
4. `/forge` → "Location" — create key locations
5. `/forge` → "Power System" — define magic/progression (if applicable)
6. `/forge` → "Character" — create your protagonist
7. `/forge` → "Antagonist" — create your antagonist
8. `/forge` → "Theme" — define your themes

### Per Arc
1. `/forge` → "Arc" — break the arc into chapters
2. `/forge` → "Scene" — plan key scenes
3. `/forge` → "Emotional Arc" — plan the emotional journey

### Per Chapter
1. `/forge` → "Chapter" — write the draft
2. `/forge` → "Consistency" — verify against the bible
3. `/forge` → "Chapter" (edit) — revise if needed
4. `/forge` → "Summarize" — generate the summary
5. `/forge` → "Publish" — format for your platform

### Ongoing
- Session logging runs automatically after each forge session
- `/forge` → "Optimize" every 5-10 sessions to improve the system
- `/forge` → "Analyze feedback" when you have reader comments
- `/forge` → "POV" when managing multiple narrators
