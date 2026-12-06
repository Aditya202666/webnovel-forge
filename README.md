# webnovel-forge

A toolkit for writing long, serialized fantasy webnovels — LitRPG,
progression fantasy, cultivation, kingdom-builder, dungeon-core —
using an AI writing assistant.

## What this is

This repo is not a program you run. It is a collection of
instruction files (called **skills**) plus reference material
that teaches an AI coding assistant how to write a novel one
chapter at a time — the way serial fiction is actually published,
chapter by chapter on sites like Royal Road — without losing the
plot along the way.

The problem it solves: AI assistants are unreliable on very long
projects. By chapter 80 they forget what happened in chapter 12,
contradict the magic system, or give every character the same
voice. This engine fixes that by giving the assistant four things:

- **A memory system.** Every novel keeps its facts in small
  plain-text files, and every fact records which chapter it came
  from. Nothing is invented, and nothing can silently contradict
  an earlier chapter.
- **Fixed procedures.** Step-by-step instructions for designing
  the story, planning each chapter, writing it, and checking it —
  the same way every time, so quality doesn't depend on mood.
- **A detail library.** 240+ reference files covering everything
  from city layouts and sword types to potion recipes and
  emotional beats, so descriptions are grounded in concrete,
  consistent detail instead of improvisation.
- **Automated checks.** Scripts that verify measurable rules —
  chapter length, formatting, citation requirements, continuity
  markers — after every draft.

## How you use it

1. Open this folder in an AI coding assistant that reads
   `AGENTS.md` and skill folders — Devin, Windsurf, or similar.
2. Ask for what you want in plain English. `AGENTS.md` routes
   your request to the right skill automatically; you never need
   to know the skill names.

Things you can ask for:

| you say | what happens |
|---|---|
| "start a new novel" | creates the novel's folder and its own git repo, then guides you through premise → world → power system → characters → first arc |
| "design a character / creature / place / spell" | builds that one thing out to full detail, with your approval at each step |
| "plan chapter 5" | produces a detailed chapter plan for you to approve or adjust |
| "write chapter 5" | drafts the chapter, runs all checks, and records what changed |
| "sync chapter 5" | updates the tracking files after a chapter is written |
| "audit the bible" | a fresh-eyes review of the story's reference material for errors and drift |
| "export for Royal Road" | formats finished chapters for publishing |

## How a chapter gets written

Every chapter moves through four stages, and **you approve between
each one** — the assistant never runs ahead on its own:

1. **Direction** — a short brief on what this chapter is for and
   what it must accomplish.
2. **Plan** — a detailed plan: what happens, in what order, and
   what each scene must achieve. You approve or adjust it.
3. **Draft and check** — before writing, the assistant assembles
   a briefing of everything relevant to that chapter (who's
   present, what rules apply, what threads are open). It drafts
   the prose, then checks it twice: once with automated scripts,
   and once with two "fresh eyes" reviewers that have *not* seen
   the plan — one judges how the chapter reads, the other checks
   it against the story's established facts.
4. **Sync** — everything that changed (new characters, spent
   resources, opened or closed plot threads) is written back into
   the tracking files, so the next chapter starts from correct
   information.

If you say "run chapter 5 through", it does all four stages
without stopping — but it still pauses and asks you if it hits a
real decision or a problem it can't resolve alone.

## Starting a new novel

The typical order:

1. `tools/novel-init.sh` creates the novel's folder — and its own
   git repository, so every story is versioned from day one.
2. You pick a **template** — a ready-made style and voice pack.
   Six ship with the repo, built from real published webnovels
   and proven on finished drafts (light and dark progression
   fantasy, kingdom-building in several author styles).
3. The **premise** is designed and stress-tested: what the book
   is about, what the reader keeps coming back for, and whether
   the idea actually holds together.
4. The **power system** is written down as a rulebook — what
   magic costs, how characters advance, what can go wrong.
5. **Characters, places, factions, and items** are designed one
   at a time to full detail.
6. **The story shape** is mapped: the whole book's arc, then the
   current stretch of roughly ten chapters.
7. The chapter loop begins.

## What's inside

| folder | what's in it |
|---|---|
| `.devin/skills/` | the 12 skills — the actual instructions the assistant follows |
| `canon/` | the rulebooks: how chapters should work, what reviewers look for, how facts get locked in, and what every file should look like |
| `forge-specs/` | step-by-step design procedures for each kind of story element — what to decide, in what order, and what "done" looks like |
| `reference-library/` | 240+ files of concrete worldbuilding detail to draw from |
| `templates/` | six ready-made style packs for different genres and voices |
| `tools/` | novel setup, the per-chapter briefing compiler, the check battery, and the engine's self-tests — Python and bash, standard library only |
| `docs/` | engine notes and migration docs |

The skills at a glance:

| skill | what it does |
|---|---|
| `forge` | the router — sends your request to the right skill |
| `premise-forge` | designs and stress-tests the book's core idea |
| `system-forge` | writes the magic/progression rulebook |
| `entity-forge` | designs one character, place, or thing at a time |
| `architect` | maps the story's big shape: book → arc → ~10-chapter stretch |
| `planner` | keeps the continuity files current and writes the next-chapter brief |
| `chapter-planner` | turns the brief into a locked chapter plan |
| `chapter-drafter` | writes the prose and runs the checks |
| `run-chapter` | tracks which stage each chapter is at and what's next |
| `audit` | periodic fresh-eyes reviews of the story's files and prose |
| `publish` | formats finished chapters for posting sites |
| `optimize` | measures whether the process itself is efficient |

## A note on `novels/`

The engine is versioned in this repo; your novels are not — but
they don't need to be. `novels/` is gitignored because each novel
gets **its own git repository**: `tools/novel-init.sh` runs
`git init` inside the novel folder, so every story is versioned
independently of the engine and of other novels. (`work/` and
`tests/` are local-only too.)

## Requirements

- An AI coding assistant that reads `AGENTS.md` and `.devin/skills/`
  (Devin, Windsurf, or similar)
- Python 3 and bash, for the helper scripts — no third-party
  packages, no build step, no server
- That's it. Everything else is plain markdown.

## Where to read more

- `AGENTS.md` — the always-on rules the assistant follows
- `.devin/skills/forge/SKILL.md` — the map of every skill and when
  each one fires
- `canon/INDEX.md` — the full rulebook index
- `templates/INDEX.md` — the style packs and how to adopt one
- `reference-library/INDEX.md` — what's stocked in the detail
  library
- `tools/selftest/run.sh` — the engine's own verification: planted
  mistakes must be caught, clean text must pass

## Honest expectations

The checks catch mechanical problems — inconsistencies, broken
rules, continuity errors, readability issues. They cannot judge
whether a chapter is *good*. That call belongs to you (there's an
optional `grades.md` for your own scores) and, ultimately, to
your readers after publishing.
