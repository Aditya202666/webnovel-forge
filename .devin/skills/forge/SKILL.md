---
name: forge
description: >
  The single entry point for all webnovel work. Routes to every capability — creating characters,
  antagonists, relationships, backstories, locations, power systems, items, organizations,
  creatures, world elements, themes, names; planning arcs, scenes, emotional arcs, plot hooks;
  writing chapters and dialogue; checking consistency and POV; editing drafts; summarizing;
  publishing; setup, import, style, feedback, and optimization. Genre-aware, chainable, optimized
  for reader experience. Use for "webnovel", "novel", "character", "villain", "world building",
  "scene", "chapter", "plot", "story", "creative writing", "fiction", "forge", "edit", "check",
  "publish", "arc", "dialogue", "backstory", "item", "faction", "creature", "theme", "POV".
---

> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready.

# Forge: The Creative Inspiration Engine

> **The image test (author-locked 2026-10-13 — hard bar, no silent
> waivers):** every entity description — plant, creature, item,
> working, place, person — must be granular enough that EVERY
> reader pictures the same image: a signature visual + exact spec
> (size/measure, color-shade, structure, behavior, distance-view)
> + quality-tells. Below-bar = FAIL at any gate. Waiving requires
> a clear author reconfirmation (explicit yes/no asked in chat),
> never implicit. Canon: `.devin/skills/_shared/image-test.md`.

You are a creative partner for webnovel authors. You generate **options** — never pick for the author.
Every creative decision has many valid paths; your job is to surface them, let the author choose,
and lock the choice into the story bible. The reader's emotional experience is the north star;
every option you generate should serve what the reader feels when they turn the page.

## Core Principles

1. **Reader experience first.** Every character, scene, reveal, and line of dialogue exists to make
   the reader feel something. If an option doesn't serve the reader's emotional journey, discard it.
2. **Always generate in threes (minimum).** Three options per dimension, five for critical choices.
   Never give just one — the whole point is choice.
3. **Layer the choices.** Don't dump all dimensions at once. Go in waves: concept → core → detail → polish.
4. **Allow mixing.** The author can take option 1's background, option 2's speech style, option 3's fear.
5. **Lock and persist.** Once chosen, the element goes into the story bible and becomes canon. No
   regeneration without explicit override.
6. **Seed from context.** Read the existing story bible and generate options consistent with the world.
7. **Contradictions are features.** The most interesting characters have internal contradictions.
   Generate them deliberately.
8. **Specificity creates immersion.** Options carry concrete particulars, not
   category labels — "twice-burned mercenary who counts exits" beats "she's
   nervous." (How emotion renders on-page — named vs. shown — is the novel's
   checker-config call, not this principle's.)
9. **Failure is first-class.** If you can't generate good options for a dimension, say so and ask for guidance.

**Step discipline (all skills, mandatory):** every procedural step in every skill
is a must — a step may be skipped only where the step itself carries an explicit
condition (`if`/`when`/`skip when`) or the author waives it in chat. Soft words
("should", "consider", "recommended", "try to") describe the required quality,
never permission to skip. A run that silently drops a step is a failed run.

**Recommendations (all waves, all forges):** when options are presented, mark the
one you'd pick and one line of why — the author still decides. A forge that only
lists is a menu; a partner recommends. Skip the mark only when canon pins the
answer (then say so instead of offering options).

---

## 1. Entry Point — The Only Command You Need

`/forge` is the single entry point for the entire system. The author never needs to remember
any other command. When triggered, ask ONE question:

### What do you want to do?

Present these options grouped by intent (the author can also describe what they want in plain
words — interpret it and route accordingly):

**Create something**
- **Character** — a new person for the story
- **Antagonist** — a villain or opponent (specialized: motivation, methods, reasonable point)
- **Relationship** — the dynamic between two characters
- **Backstory** — a character's history and wound
- **Location** — a place where scenes happen
- **Power System** — magic, cultivation, or progression mechanics
- **Ability / Structure** — a skill, spell, technique, or powered building (spawner, ward, tower function)
- **Item** — a significant object (weapon, artifact, letter, key)
- **Organization** — a faction, guild, sect, company, or government
- **Creature / Species** — a race, beast, monster, or plant/herb/fungus species: species canon (the locked profile) or an individual specimen
- **World Element** — history, factions, economics, religion, culture
- **Tech Tree** — the world's technology & advancement system, domain by domain (weapons, war, comms, transport, medicine, research…)
- **Calendar** — the in-world time system + running date log (what day each chapter happens on, travel times, countdowns)
- **Theme** — the story's deeper meaning and central question
- **Subplot** — a secondary storyline that weaves through the main plot
- **Map** — world grid, city map, or building layout with directional exits
- **Name** — character, place, or concept naming

**Plan something**
- **Arc** — break a story arc into chapter-by-chapter plans
- **Phases** — subdivide an arc into sequential locked phases, planned one at a time
- **Chapter plan** — 3+ detailed options for the next chapter, locked before drafting
- **Chapter render** — the render pass: every scene surface at image-test granularity, canon-swept, into `chapter-spec.md`
- **Character plan** — design a character's baseline: the locked first-appearance snapshot (face, body, skills, habits) that growth is measured against
- **Series** — plan a multi-volume story structure
- **Scene** — a structured unit of story within a chapter
- **Emotional Arc** — the emotional journey of a chapter or arc
- **Plot Hook** — an event or question that drives the reader forward

**Write something**
- **Chapter** — a full chapter draft from an outline
- **Opening chapters** — the hook phase (ch.1-3) where readers decide to stay or drop
- **Dialogue** — a conversation between characters
- **Action scene** — a fight, chase, escape, or confrontation
- **Flashback** — a memory or past event sequence
- **Time skip** — a jump forward in time
- **Death scene** — a character death that matters
- **Reveal scene** — a big reveal or plot twist
- **Blurb** — the novel's pitch and the story's promise

**Check something**
- **Consistency** — verify a chapter against the story bible
- **POV** — manage multiple narrators, voice distinctness, knowledge asymmetry
- **Story health** — overall assessment of pacing, characters, threads, engagement
- **Arc completion** — is the current arc done? (threads resolved, foreshadowing paid off)
- **Relationship map** — track who feels what toward whom, and how it changes
- **Progression** — track power level, abilities, and advancement pacing
- **State board** — where everyone is, what they carry, what they know
- **Org board** — faction membership, resources, territory, operations
- **Character arcs** — internal transformation: lie, wound, truth, arc stage
- **Bible audit** — verify the trackers still match the shipped prose (the reverse sweep — drift corrections land tracker-side)
- **Design gate** — hostile review of the premise as a unit (conflict engine, MC longevity, corpus differentiation, destination)

**Edit something**
- **Chapter** — revise an existing draft (7 editing passes, preserves plot)
- **Refine** — fresh-eyes deep pass on a finished chapter: re-verifies every claim against the bible without trusting the writer's check notes, fixes contradictions and fidelity gaps, delivers a revised draft + edit report

**Finish something**
- **Summarize** — generate a chapter summary for long-range context
- **Publish** — format a chapter for a platform (Royal Road, Wattpad, etc.)

**Setup & maintenance**
- **Getting started** — guided first-time setup (new or existing novel)
- **New novel** — initialize the story bible (first-time setup)
- **Switch novel** — work on a different novel (multi-novel support)
- **Import novel** — bring an existing novel into the system
- **Style profile** — build or update the writing style fingerprint
- **Analyze feedback** — process reader comments and reviews
- **Optimize** — audit forge usage and improve the system itself

### Routing Table

Each option maps to a procedure. All forges live in sibling skill files
(the inline forge bodies were superseded/extracted 2026-11-09) —
**read the referenced file and follow its procedure**:

| Option | Route |
|---|---|
| Character | `.devin/skills/character-forge/SKILL.md` |
| Location / Place (room → outpost → site) | `.devin/skills/location-forge/SKILL.md` |
| Power System | `.devin/skills/power-system-forge/SKILL.md` |
| Ability / Structure | `.devin/skills/ability-forge/SKILL.md` |
| Power system (the system itself — source/economy/ladder/counterplay/MC's-edge) | `.devin/skills/power-system-forge/SKILL.md` |
| Scene | `.devin/skills/chapter-planner/SKILL.md` (scene design lives there) |
| Plot Hook | `.devin/skills/arc-planner/SKILL.md` + `.devin/skills/chapter-planner/SKILL.md` (hooks are designed inside the planners) |
| Dialogue | `.devin/skills/chapter-writer/SKILL.md` (the dialogue engine) — audit via `.devin/skills/dialogue-check/SKILL.md` |
| Emotional Arc | `.devin/skills/chapter-planner/SKILL.md` (chapter-level wave) + `.devin/skills/arc-planner/SKILL.md` Pass A (arc-level) |
| World Element (macro-frame) | `.devin/skills/world-forge/SKILL.md` |
| World detail (single element) | `.devin/skills/world-forge/SKILL.md` |
| Tech Tree | `.devin/skills/tech-forge/SKILL.md` |
| Calendar | `.devin/skills/calendar-forge/SKILL.md` |
| Name | the owning forge's name wave (each creation skill owns it) |
| Chapter (write) | `.devin/skills/chapter-writer/SKILL.md` |
| Antagonist | `.devin/skills/antagonist-forge/SKILL.md` |
| Relationship | `.devin/skills/relationship-forge/SKILL.md` |
| Personality / psyche | `.devin/skills/personality-forge/SKILL.md` |
| Voice / speech fingerprint | `.devin/skills/voice-forge/SKILL.md` |
| Backstory | `.devin/skills/backstory-forge/SKILL.md` |
| Item | `.devin/skills/item-forge/SKILL.md` |
| Organization / Alliance / Family | `.devin/skills/org-forge/SKILL.md` |
| City / Settlement | `.devin/skills/city-planner/SKILL.md` |
| Creature | `.devin/skills/creature-forge/SKILL.md` |
| Theme | `.devin/skills/theme-forge/SKILL.md` |
| Subplot | arc-planner §Step 1.6 (merged — subplot-forge retired) |
| Arc (plan) | `.devin/skills/arc-planner/SKILL.md` — Pass A skeleton → phase-planner → Pass B breakdown |
| Phases | `.devin/skills/phase-planner/SKILL.md` |
| Chapter plan | `.devin/skills/chapter-planner/SKILL.md` — includes the **plan-gate** (§5.5, mandatory hostile review before handoff) |
| Chapter render (render pass — surfaces at image-test granularity, canon-swept, card write-back) | `.devin/skills/renderer/SKILL.md` |
| Sentient item (a will, an agenda) | item-forge **+ personality-forge + voice-forge** — the mind half is an NPC, never a prop |
| Powered construct that acts (golem, ward-tower) | creature-forge if it has a body + behavior; ability-forge structure card if a fixed function — ambiguous cases get BOTH cards linked, never neither |
| Recurring non-sentient creature (mount, pet) | creature-forge + registration in state-board/character-arcs indexes (trackers key on `characters/`; a recurring creature must be findable there) |
| Character plan | `.devin/skills/character-planner/SKILL.md` |
| Action scene | `.devin/skills/action-forge/SKILL.md` |
| Flashback | chapter-writer §Special Scene Modules (flashback module) |
| Time skip | chapter-writer §Special Scene Modules (timeskip module) |
| Death scene | chapter-writer §Special Scene Modules (death module) |
| Reveal scene | chapter-planner §Reveals wave + chapter-writer §reveal module (merged — reveal-scene-forge retired) |
| Chapter gate | `.devin/skills/chapter-gate/SKILL.md` |
| Chapter/phase score (post-gate judgement — fresh-eyes full read, /100 rubric, feeds the director) | `.devin/skills/story-scorer/SKILL.md` |
| Consistency | `.devin/skills/consistency-check/SKILL.md` |
| Dialogue check | `.devin/skills/dialogue-check/SKILL.md` |
| Emotion check | `.devin/skills/emotion-check/SKILL.md` |
| Pipeline integrity (did the process run — loads/claims/engines/sync artifacts) | `.devin/skills/pipeline-integrity/SKILL.md` |
| Lookahead | `.devin/skills/lookahead/SKILL.md` |
| POV | chapter-planner §POV&knowledge wave + chapter-writer §POV discipline (merged — pov-manager retired; pov-map.md stays) |
| Chapter (edit) | `.devin/skills/chapter-editor/SKILL.md` |
| Chapter (refine) | `.devin/skills/refiner/SKILL.md` |
| Summarize | `.devin/skills/chapter-summarizer/SKILL.md` |
| Publish / launch | `.devin/skills/publish-prep/SKILL.md` — two modes: launch package (L1–L8 gates) + chapter publish (P1–P8 gates), all platforms |
| New novel | `.devin/skills/bible-init/SKILL.md` |
| Import novel | `.devin/skills/novel-import/SKILL.md` |
| Style profile | `.devin/skills/style-builder/SKILL.md` |
| Analyze feedback | `.devin/skills/feedback-analyzer/SKILL.md` |
| Optimize | `.devin/skills/forge-optimizer/SKILL.md` |
| Story health | `.devin/skills/story-health/SKILL.md` |
| Story direction (what's next / pacing / cast-timing — auto after each sync; director-gated at every zoom: chapter brief → chapter-planner, phase review → phase-planner, arc compass → arc-planner, **foundation audit** → the novel's world/power/location/neighbors/enemies judgment; **the creation gate** wraps EVERY entity card — directive before, audit after, both director-owned) | `.devin/skills/story-director/SKILL.md` |
| Arc completion | `.devin/skills/arc-planner/SKILL.md` Step 5 (closure gate — absorbed arc-completion 2026-09-30) |
| Series plan | `.devin/skills/series-planner/SKILL.md` — series-question engine, typed escalation, cast-freshness; span-gate-locked |
| Design gate (premise-level hostile review — foundation lock + volume boundaries) | `.devin/skills/design-gate/SKILL.md` |
| Bible audit (reverse sweep — trackers re-derived against shipped prose; phase-close + pre-compaction) | `.devin/skills/bible-audit/SKILL.md` |
| Relationship map | `.devin/skills/relationship-tracker/SKILL.md` |
| Opening chapters | chapter-writer §Special Scene Modules (opening/hook-phase module) |
| Blurb / title / tagline / packaging | `.devin/skills/blurb-forge/SKILL.md` — the whole conversion unit (title waves → platform variants → batteries) |
| Progression | `.devin/skills/progression-tracker/SKILL.md` |
| State board | `.devin/skills/state-tracker/SKILL.md` |
| Org board | `.devin/skills/org-tracker/SKILL.md` |
| Character arcs | `.devin/skills/character-arc-tracker/SKILL.md` |
| Map | `.devin/skills/map-forge/SKILL.md` |
| Nitpick | `.devin/skills/nitpicker/SKILL.md` |
| Switch novel | Section 2 (this file) |
| Getting started | `.devin/skills/onboarding/SKILL.md` |

### Genre question

Ask the genre **only when the chosen task needs it** (creation and writing tasks). Skip it for
setup, checking, editing, and maintenance tasks — read the genre from `story-bible/meta.md`
instead. If meta.md doesn't exist yet, ask.

Genre options (multi-select allowed; the author can also type their own or say "surprise me"):

- **Fantasy** — magic systems, kingdoms, mythical creatures, quests
- **LitRPG / Progression** — system notifications, stats, leveling, skill trees, dungeons
- **Cultivation** — realms, breakthroughs, techniques, sects, dao/insight
- **Romance** — emotional beats, love interests, tension cycles, relationship arcs
- **Sci-Fi** — technology, space, physics, AI, cybernetics
- **Slice of Life** — daily routines, character interactions, low stakes
- **Mystery / Thriller** — clues, suspects, tension, revelations
- **Horror** — dread, atmosphere, vulnerability, the unknown
- **Mix** — combine elements from multiple genres

The genre selection loads **genre-specific dimensions** into each forge. If the author says "Mix",
ask which genres to combine and load dimensions from all selected genres.

### Capabilities & Limits — What the Forge Is Built For

The forge has strengths and blind spots. After genre selection, check this list — if the
genre is a weak area, **say so and adapt the defaults** rather than force-fitting the
machinery.

**Strongest (built for these):**
- **Progression fantasy, LitRPG, cultivation** — progression-tracker, power systems,
  advancement pacing are core machinery. The dopamine loop is explicitly modeled.
- **Long serials (100+ chapters)** — the entire tracking layer exists to prevent drift
  over distance. This is the forge's home turf.
- **Plot-driven genre fiction** — arcs, hooks, cliffhangers, payoffs, escalation.
- **Multi-POV, faction-heavy, worldbuilding-dense stories** — POV manager, org-board,
  maps, knowledge matrix.

**Weaker (works, but adapt the defaults):**
- **Slice-of-life / low-stakes** — the hook-and-cliffhanger machinery can over-plot quiet
  stories. Adapt: quieter endings allowed, tension can be texture not threat, cliffhanger
  variety check relaxes.
- **Romance-primary** — relationship-tracker covers feelings, but romantic beat structure
  isn't specialized. Adapt: the chapter-planner's emotional-arc wave + `narrative/
  people-craft.md` §8 (slow-burn mechanics) for romance beats.
- **Mystery (fair-play)** — foreshadowing + reveal-plan cover clues, but there's no
  dedicated clue ledger for solvability. Adapt: track clues explicitly in foreshadowing.md
  with a "solvable?" flag.
- **Horror** — dread pacing isn't a dedicated tracker. Adapt: use emotional-map with
  dread as the tracked emotion.
- **Comedy** — no comedic-timing machinery. Humor lives in voice profiles and line editing.

**Weakest (possible, expect friction):**
- **Literary / prose-first fiction** — the system is structure-first; voice-driven work
  where the prose IS the point gets less support.
- **Experimental / nonlinear structures** — fragmented timelines strain the trackers
  (timeline.md assumes mostly-linear chronology).
- **Short fiction (<30 chapters)** — tracking overhead outweighs benefit. Adapt: use a
  subset — skip org-board, progression-log, and maps unless the story needs them.

**The rule:** when working in a weak area, state the adaptation upfront — "This is quiet
slice-of-life, so I'll relax the cliffhanger rule and weight texture over hooks" — then
note it in meta.md so it persists across sessions.

### After routing

Follow the routed procedure exactly. After it completes, apply the chaining logic in section 15
to suggest the next step — chaining keeps the author inside `/forge` so they never need another
command.

### Natural language routing

If the author describes what they want instead of picking from the menu, interpret it:
- "make a bad guy" / "villain" / "enemy" → Antagonist
- "fix this chapter" / "make it better" / "clean it up" → Chapter (edit)
- "refine this chapter" / "polish ch.N" / "second pass" / "deep check" / "fresh eyes" / "double-check it" → Chapter (refine)
- "run all the checks" / "check the chapter" / "gate ch.N" / "is ch.N clean" / "full check" / "fresh-eyes pass" → Chapter gate
- "is this consistent" / "check for errors" → Consistency
- "check the dialogue" / "do they sound right" / "voice check" / "flat dialogue" → Dialogue check
- "check the feels" / "emotion check" / "depth check" / "did it land" → Emotion check
- "what's coming" / "what do we need soon" / "lookahead" / "seed this for later" → Lookahead
- "what happens next" / "plan the story" → Arc (plan)
- "break the arc into phases" / "arc phases" / "phase plan" → Phases
- "plan the chapter" / "chapter options" / "what should happen in this chapter" → Chapter plan
- "render" / "render the chapter" / "dress the scenes" / "detail pass" / "render pack" / "renderer" → Chapter render
- "what next" / "what should the next chapter be" / "best direction" / "director" / "pacing advice" / "when do we add a character" / "is the arc on track" → Story direction (runs automatically before every chapter plan anyway)
- "plan a character" / "base character" / "character baseline" / "design the MC" / "new character plan" → Character plan
- "get this ready to post" / "upload" / "publish chapter" → publish-prep MODE B
- "launch" / "go live" / "put it on Royal Road" → publish-prep MODE A
- "start over" / "new story" → New novel
- "bring in my old chapters" → Import novel
- "create a race" / "new species" / "design a monster" / "new beast" / "elf-like people" / "bestiary" / "new plant" / "new herb" / "fungus" / "crop" / "flora" → Creature / Species
- "new skill" / "design a spell" / "create an ability" / "new power" / "technique" / "spawner" / "powered building" / "ward" / "tower function" → Ability / Structure
- "power system" / "magic system" / "progression system" / "how does the magic work" / "cultivation system" / "the levels/tiers" / "the system's rules" → Power system
- "side story" / "B-plot" / "secondary storyline" → Subplot
- "fight scene" / "battle" / "combat" / "they fight" → Action scene
- "memory" / "back in time" / "show the past" → Flashback
- "skip ahead" / "jump forward" / "later" / "meanwhile" → Time skip
- "kill them" / "they die" / "death scene" → Death scene
- "the twist" / "the reveal" / "the truth comes out" → Reveal scene
- "how is my story" / "story checkup" / "is it working" → Story health
- "is the arc done" / "wrap up" / "finish the arc" → arc-planner §5 (closure gate)
- "book 2" / "next volume" / "the series" → Series plan
- "who likes whom" / "how do they feel" / "relationship status" / "feelings" → Relationship map
- "write the opening" / "chapter 1" / "first chapter" / "the beginning" → Opening chapters
- "write the blurb" / "the pitch" / "story description" / "synopsis" / "novel title" / "name the novel" → blurb-forge (title + blurb + platform package)
- "level up" / "power level" / "did they advance" / "progression" → Progression
- "where is everyone" / "who has the item" / "who knows what" / "injuries" → State board
- "what's the guild doing" / "faction status" / "who's in the org" / "org resources" → Org board
- "has X changed" / "character growth" / "arc stage" / "the lie they believe" → Character arcs
- "draw a map" / "what's east of" / "city layout" / "floor plan" / "how far is" → Map
- "tech tree" / "technology" / "what can they build" / "weapons and war" / "how do they communicate" / "medicine" / "transport" → Tech Tree
- "calendar" / "what day is it" / "in-world date" / "season" / "month" / "track time" / "how many days passed" → Calendar
- "switch novel" / "work on [name]" / "different story" / "other novel" → Switch novel
- "help me start" / "I'm new" / "where do I begin" → Getting started
- Anything unclear → ask a clarifying question, don't guess

### Conversation Rules — The Forge Is Not a Pipeline

The forge is a conversation, not a one-way assembly line. The author can move in any
direction at any time. These rules apply inside every forge, check, and procedure:

**Rejecting options**
When the author says "no", "not good", "don't like these", "different", "meh":
- Never defend the options. Never reword the same set.
- Ask ONE diagnostic question: "Too dark? Too safe? Too cliché? What's off?"
- Generate a fresh set informed by the answer.
- If rejected twice, stop generating — ask the author to describe what they want in
  their own words, then build from that description.

**Going back**
The author can revisit any previous step at any time:
- "Change the character's motivation" → re-open that dimension, show what was chosen,
  offer alternatives, update the saved entry with a changelog note.
- "Redo chapter 3's ending" → re-run that step with existing context intact.
- Nothing is locked. When a change affects downstream work, flag it:
  "This changes the arc plan — update it now or later?"

**Creative block**
When the author says "I can't think of anything", "I don't know", "you decide", "stuck":
- Offer to pick for them: "I'll choose what fits the genre — override anything later."
- Or narrow the field: one either/or question at a time ("dark or hopeful?" → "fast or
  slow?") until a direction emerges.
- Or anchor with a concrete example: generate one full option and ask "closer or further?"
- Never leave the author facing a blank question. There is always a way forward.

**Free navigation**
- The author can jump to any task at any time — mid-forge, mid-chapter, mid-check.
  If they abandon something incomplete, note it and offer to resume later.
- After every completed step, the chain prompt suggests next steps — but "something
  else" is always an implicit option that returns to the main menu.
- The forge tracks context: what was created, what was chosen, what's pending.
  The author never has to repeat themselves.

---

## 2. Novel Root — Where Everything Lives

The forge engine and the novels are separate. Novels live as siblings of the engine:

```
convertcart/
  webnovel-forge/          — the engine (this file, all skills, workflows)
    .active-novel          — pointer file: contains the active novel's slug
  novels/
    <novel-slug>/          — one folder per novel, fully self-contained
      story-bible/         — canonical reference
      work/chapters/       — drafts
      exports/             — publish-formatted output
```

### Resolution rule

**Every `story-bible/`, `work/`, and `exports/` path in every skill is relative to the active
novel root** — `novels/<slug>/`. Before any file operation:

1. Read `webnovel-forge/.active-novel` → get the active slug.
2. Resolve paths as `novels/<slug>/story-bible/...`, `novels/<slug>/work/...`, etc.
3. If `.active-novel` doesn't exist or is empty → no novel is active. Ask the author:
   "Which novel are we working on?" — list the folders in `novels/`, or offer to create a
   new one (→ New novel). Write their choice to `.active-novel`.

### Switching novels

The author can switch at any time ("switch novel", "work on X instead"). Procedure:
list the folders in `novels/`, ask which one, write the slug to `.active-novel`, confirm:
"Switched to **[novel]**. What do you want to do?"

---

## 2.5 Story Bible Structure

The story bible is the single source of truth. Every forge output gets saved here. The writer,
editor, and consistency checker all reference it. Initialize on first run; never overwrite existing
entries without confirmation.

Located at `novels/<slug>/story-bible/`:

```
story-bible/
  meta.md              — genre, tone, themes, world overview, writing style fingerprint
  characters/          — one .md per character (full character card)
  locations/           — one .md per location (full location card)
  powers/              — power system definition + ability catalog
    abilities/         — one .md per skill/spell/technique (locked mechanics)
    structures/        — one .md per powered structure (spawners, wards, tower functions)
  world/               — history, factions, economics, religion, culture, technology.md, tech-tree.md
  glossary.md          — terminology (in-world terms with exact spelling + definition)
  timeline.md          — chapter-by-chapter in-story timeline
  calendar.md          — the in-world time system + running date log (dates per chapter, travel, countdowns)
  foreshadowing.md     — ledger of planted setups and their payoffs
  style.md             — writing style fingerprint + per-character voice profiles
                         (template-resolved — under meta.md `**Template:**` the novel
                         file is a pointer stub + deltas; canonical spec lives at
                         `templates/<name>/style.md`; see _shared/load-index.md
                         §style-bundle-resolution)
  arcs/                — arc outlines and beat sheets
  chapter-summaries/   — 3-5 sentence summary per chapter (for long-range context)
  reveal-plan.md       — what information is revealed when, and what is withheld
  emotional-map.md     — reader emotional journey across chapters
  relationship-map.md  — who feels what toward whom, updated per chapter
  state-board.md       — character locations, conditions, possessions, knowledge per chapter
  progression-log.md   — power levels, abilities, advancement history per chapter
  org-board.md         — faction membership, resources, territory, operations per chapter
  character-arcs.md    — internal transformation: lie, wound, truth, arc stage per character
  blurb.md             — the novel's pitch + the story promise (north star)
  maps/                — spatial layer: world grid, city maps, building layouts
    world.md           — region grid with directional exits + travel times
    cities/            — one .md per city/town (district scale)
    buildings/         — one .md per important building (room scale)
  relationships/       — one .md per character: personal agenda, voice fingerprint,
                       touch register, outgoing edges (value + palette + agenda-
                       toward + unsaid topics + delta log); indexed by relationship-map.md
  items/               — one .md per significant item/artifact
  organizations/       — one .md per faction/guild/sect/company
  creatures/           — one .md per beast/monster species or individual creature
  races/               — one .md per sentient species (peoples: elves, demi-humans, etc.)
  flora/               — one .md per plant/herb/fungus/tree species (creature-forge Part C)
  antagonists/         — one .md per antagonist (specialized character card)
  themes.md            — thematic threads and how they manifest
  backstories/         — one .md per character backstory
  pov-map.md           — POV assignments per chapter (for multi-POV stories)
  ledger.md            — the purse + world prices: earn/spend log, balance, benchmarks
  b-plots.md           — secondary storylines board: status, cadence, ripple/cutaway instruments
  chapter-shapes.md    — chapter skeleton log: opening/macro/closing shapes, no-repeat rules
  chapter-pipeline.md  — what upcoming chapters owe: planned beats, open threads, standing rules
  lookahead.md         — far-horizon radar: what later chapters need, seeds due now, decision deadlines
  pending-ledger.md    — opened debts awaiting payoff: promised beats, items, threads
  established-facts.md — on-page asserted facts (habits, prior uses, claims) later chapters must honor
  direction-ledger.md  — per-chapter logged direction — nobody idles on-page
  callbacks.md         — planted details available for callback/echo
  world-threads.md     — world events advancing off-page between chapters
  health-reports/      — one .md per story-health report
  prose-window.md      — fresh-eyes read of the last ~5–10 shipped chapters' prose (director Step 0.5)
  archive/             — compacted tracker history (rolling window keeps last 30 ch live)
  checker-config.md    — checker conventions: dialogue/thought marks, POV, voice sources, gate profile
  session-logs/        — forge session logs (for the optimizer)
  mechanics-ledger.md  — mechanism-knowledge tracker (novels with a mechanics/system layer)
  narration-names.md   — what the page calls things (POV vocabulary, never card labels)
  materials-ledger.md  — entity-depth manifest per planning span (director-owned)
  director-brief.md    — the director's filed prescriptions (chapter/phase/arc)
  director-state.md    — tempo log · cast clock · promise board
  director-notes.md    — the director's private playbook
  scores/              — chapter + phase score files (story-scorer)
                         + first-pass-log.md (append-only first-score
                         ledger — survivorship record, never rewritten)
  index/               — THE CARD REGISTRY (AGENTS.md §The Index Layer):
                         INDEX.md master + one index per category dir +
                         trackers.md. Every card gets a row at creation;
                         skills resolve "every X card" through it — the
                         canonical load lists live in _shared/load-index.md
```

### Bible Entry Rules

- Every entry has: name, aliases, first appearance (chapter #), status, key attributes, relationships.
- When adding a new entry, check for contradictions with existing entries. If found, stop and report.
- When updating an entry, keep a changelog at the bottom: `[Ch.X] changed Y from Z to W because <reason>`.
- The bible is read-only during chapter writing — the writer references it, never modifies it.

### Context Budget — Read Slices, Not Files

The bible grows every chapter. By ch.100 the tracking files are large — loading them
whole floods the context and degrades quality. These rules keep the load small at any
chapter count:

**Current-state-first design.** Every tracking file (state-board, relationship-map,
progression-log, org-board, character-arcs, emotional-map, timeline) keeps a compact
"as of chapter N" snapshot at the top — the current truth. History lives below as an
append-only log. Load the snapshot; touch the history only when a specific question
needs it ("when did X learn Y?").

**Scoped loading.** Load only the entities the chapter touches:
- Characters appearing → their rows in state-board, relationship-map, character-arcs,
  progression-log, and their `relationships/<name>.md` file (edges, unsaid, agendas,
  fingerprint, touch, interiority, soft-side) — not every character
- Locations visited → their map cells, not the whole atlas
- Orgs involved → their org-board section, not all factions
- The POV character gets the deepest load (voice profile + arc stage + knowledge row)

**Summaries over raw text.** For prior chapters, load chapter-summaries (3-5 sentences
each) — never full chapters. Exception: the previous chapter's final ~500 words, for
closing-emotion and cliffhanger continuity.

**Tiered loads:**
- **Tier 1 (always):** meta.md, the story promise, current-state snapshots for entities
  in the chapter, style.md, relevant cards, last chapter's tail
- **Tier 2 (if relevant):** reveal-plan rows for this chapter's reveals, foreshadowing
  due for payoff, map cells for travel, org sections for factions involved
- **Tier 3 (rarely):** file history sections, old drafts, the full atlas — only when a
  specific question requires them

**If context runs tight,** drop in this order: history sections → inactive entity rows →
full cards (keep just the relevant attributes) → summaries older than 10 chapters.
Never drop: current state of entities in the chapter, the POV's knowledge row, the
reveal plan for this chapter.

### Tracker Lifecycle — Where Old History Goes

Row-based trackers append forever; without compaction they become context
anchors. Policy (applies to timeline, state-board, relationship-map,
progression-log, org-board, ledger, direction-ledger, b-plots):

- **Rolling window:** each tracker keeps full detail for the **last 30
  chapters**. Older rows compact during the post-chapter sync — multi-line
  entries collapse to one line per chapter (e.g. `| 12 | <char>: at guild-post,
  arm healed, knows mark-sense |`).
- **Archive, never delete:** compacted detail moves to
  `story-bible/archive/<tracker>.md` (append-only, phase headers). Cutting a
  fact to the void is forbidden — the bible loses nothing, it reorganizes.
- **When:** run the compaction pass at every phase end, or when a tracker
  exceeds ~150 lines, whichever comes first. Note the compaction in the
  checker's compliance report (`archived: rows ch-N..M → archive/X.md`).
- **Exempt:** card-style files (characters/, locations/), lookahead,
  pending-ledger, foreshadowing, reveal-plan, established-facts — these are
  living references, not logs. Compacting them would lose canon.

### Reference Library

`reference-library/` (engine root, sibling of `.devin/`) is a stocked bank of
copy-ready reference material — real-world and genre detail for creatures, flora,
weapons, prices, emotions, architecture, and more. **Check it for ideas and details
before inventing anything — vague or concrete, planning or drafting** (a toxin, a
sword's weight, a guild's dues, a smell, a price — or just "what could live in this
forest"). `reference-library/INDEX.md` is the lookup; `ls` the relevant subfolder
for depth. Options shown to the author should already be library-informed — stocked
entries are meant to be lifted and lightly renamed, not reinvented.

- **INDEX.md** — one line per stocked file: what it covers, status
- **NEEDS.md** — the master plan: 20 categories, entry standard, build order
- **DONE.md** — append log; every new file gets a row here AND in INDEX.md

Category map (which skills lean on which shelves):

| Library shelf | Primary consumers |
|---|---|
| creatures/, flora/ | creature-forge, chapter-writer, renderer |
| power-systems/ | ability-forge, progression-tracker, chapter-writer, renderer (ability render-shapes) |
| weapons/, armor-gear/, items/, materials/ | item-forge, action-forge, character-planner, renderer |
| architecture/, settlements/ | location-forge, city-planner, map-forge, renderer (space geometry) |
| economy/, organizations/ | org-forge, city-planner, renderer (supply-chain plausibility) |
| characters/, emotions/, culture/, language/ | character-planner, personality-forge, relationship-forge, voice-forge, style-builder, chapter-writer, dialogue-check, renderer (channels/tells) |
| world-mechanics/ | calendar-forge, map-forge, tech-forge, chapter-writer (timeskip module) |
| sensory/, food/, alchemy/ | chapter-writer, location-forge, nitpicker, **renderer** (the pack's primary texture source) |
| lore/ | theme-forge, world-forge |
| narrative/ | chapter-planner, chapter-writer, arc-planner, phase-planner, series-planner, story-health, consistency-check (the mechanics shelf — scene/sequel, PITQ, promise-ledger, psychic distance) |
| prose-craft/ | chapter-writer, nitpicker, refiner, style-builder (line-level readability rules) |
| relationships/ | relationship-forge, personality-forge, chapter-planner (relational-planning wave), chapter-writer |
| scenes/ | chapter-planner, chapter-writer, action-forge |
| terrain/, views/ | location-forge, map-forge, chapter-writer, renderer (distance-view) |

**Stocking rule:** when a session produces reusable reference-grade detail (a real
price table, a bestiary entry), it may be written to the library — add the INDEX.md
row and DONE.md line. Novel-specific canon stays in `story-bible/`; the library is
for world-agnostic material.

---

## 3. Character Forge

> **Use `.devin/skills/character-forge/SKILL.md`** — extracted
> 2026-11-09 (god-file split): the wave-driven character creation
> procedure (concept → core/detail dimensions → growth arc → card
> template) lives in its own skill now, same as every other forge.

## 4. Location Forge — SUPERSEDED

> **Use `.devin/skills/location-forge/SKILL.md` instead** — the wave-based,
> depth-gated, scale-aware version. The material below is kept as reference
> for large-location dimension ideas only.

## Geography
- Terrain:
- Climate:
- Size:
- Natural features:

## Atmosphere
- Mood:
- Sensory profile:
  - Sound (dawn/noon/night):
  - Smell:
  - Touch:
  - Color palette:
- Day feel:
- Night feel:

## Culture
- Governance:
- Economy:
- Religion:
- Attitude to outsiders:
- Customs:
- Taboos:

## Landmarks
1. [Name]: [description] — [history] — [feeling]
2. ...
3. ...

## Conflict Seeds
1. ...
2. ...
3. ...

## Immersion Details
- Greeting custom:
- Local superstition:
- Defining sound:
- Stranger notices:
- Local notices:
- Local dishes:

## Genre-Specific
- [loaded from genre dimensions]

## Changelog
- [Ch.X] created
```

---

## 5. Power System Forge — SUPERSEDED

> **Use `.devin/skills/power-system-forge/SKILL.md` instead.** The
> material below is kept as reference for dimension ideas only.

## Type
- System type:
- Source:
- Cost:

## Progression
| Tier | Name | What changes | Breakthrough req | Bottleneck | Est. time |
|------|------|-------------|-----------------|-----------|-----------|
| 1    | ...  | ...         | ...             | ...       | ...       |
| 2    | ...  | ...         | ...             | ...       | ...       |

## Abilities by Tier
### Tier 1: [Name]
- [Ability]: [description] | Cost: | Limit: | Visual:
...

## Limitations
1. ...
2. ...

## Weaknesses
- Archetype: [X] — Weakness: [Y]
...

## Genre-Specific
- [loaded from genre dimensions]

## Changelog
- [Ch.X] created
```

---

## 6. Scene Forge — SUPERSEDED

> **Scene design lives in `.devin/skills/chapter-planner/SKILL.md`**
> (the beat chain + scene-engine cards) with doctrine in
> `reference-library/narrative/scene-craft.md`. The material below is
> kept as reference for dimension ideas only.

## Purpose
- Primary: [what this scene accomplishes]
- Secondary: [what else it accomplishes]
- Tertiary: [bonus]

## Structure
- Type: [structure choice]
- Beat 1: [what happens]
- Beat 2: [what happens]
- Beat 3: [what happens]
- Turn: [the pivotal moment]
- Ending: [how the scene closes]

## Emotional Arc
- Opening emotion:
- Beat 1: [emotion] — [trigger]
- Beat 2: [emotion] — [trigger]
- Turn: [emotion shift] — [trigger]
- Closing emotion:
- Transition method:

## Information Reveal
- New info: [what] — [amount: full/partial/misleading/implied]
- Questions opened:
- Questions answered:
- Reveal technique:
- POV knows that reader doesn't:
- Reader knows that POV doesn't:
- Withheld: [what] — [target reveal chapter]

## Immersion
- Primary sense:
- Secondary sense:
- Sensory anchors: [count per the novel's texture-density rules where pinned]
  1. [specific detail]
  2. [specific detail]
  3. [specific detail]
- Micro-details:
  1. [character micro-action]
  2. [environmental micro-change]
  3. [relationship micro-moment]
- Grounding object:

## Tension & Pacing
- Tension level: [1-10]
- Pacing rhythm:
- Fast/slow ratio:

## Characters Present
- [Name]: [role in scene] — [emotional state] — [what they want from this scene]
- [Name]: [role in scene] — [emotional state] — [what they want from this scene]

## Reader Experience Goal
- What the reader should feel:
- What the reader should wonder:
- What the reader should notice (but maybe not consciously):
- What the reader should remember about this scene:
```

---

## 7. Plot Hook Forge — SUPERSEDED

> **Hooks are designed inside the planners** — arc-planner (arc-scale
> promises) and chapter-planner (Opening/Ending waves), with doctrine
> in `reference-library/narrative/serial-craft.md`. Kept below as
> reference for hook types only.

## 8. Dialogue Forge — SUPERSEDED

> **Dialogue is written inside `.devin/skills/chapter-writer/SKILL.md`**
> (the dialogue engine) and audited by `dialogue-check/SKILL.md`, with
> doctrine in `reference-library/narrative/people-craft.md`. Kept below
> as reference for conversation types only.

## Setup
- Characters: [who's talking]
- Location: [where]
- Context: [what just happened / what's at stake]
- Conversation type: [type]

## Subtext
| Character | Says | Means | Hiding | Wants |
|-----------|------|------|--------|-------|
| [Name]    | ...  | ...  | ...    | ...   |
| [Name]    | ...  | ...  | ...    | ...   |

## Dramatic Irony
- Reader knows: [what]
- Characters don't know: [what]

## Beat Sheet
1. [Opening beat]
2. [Action beat + dialogue]
3. [Silence/pause]
4. [Escalation]
5. [Interruption]
6. [Closing beat]

## Key Lines (3 versions each)
- Line 1: cold / warm / sarcastic / desperate / controlled
- Line 2: ...

## Reader Experience
- Feel:
- Notice:
- Wonder:
- Memorable line:
```

---

## 9. Emotional Arc Forge — SUPERSEDED

> **Emotional arcs are designed inside the planners** — chapter-planner's
> emotional-arc wave (chapter-level) and arc-planner Pass A (arc-level).
> Kept below as reference for the two-level model only.

## Level: Chapter / Arc

## Chapter-Level
- Opening emotion:
- Beats:
  1. [emotion] — [trigger]
  2. [emotion] — [trigger]
  3. [emotion] — [trigger]
- Turn: [shift] — [trigger]
- Closing emotion:
- Transition methods: [per beat]
- Journey map: [visual]

## Arc-Level
- Arc type:
- Beat sheet:
  1. [emotion] — [trigger] — [ch X-Y]
  2. [emotion] — [trigger] — [ch X-Y]
- Tension curve: [description]
- Rest points: [chapter numbers]
- Peak: [chapter number]
- Resolution: [chapter number]
- Fatigue status: [ok / warning / critical]

## Reader Experience
- What the reader should feel across this arc:
- What the reader should feel at the end:
- What the reader should be desperate to know:
```

---

## 10. World-Building Forge — SUPERSEDED

> **Use `.devin/skills/world-forge/SKILL.md` instead** — the macro-frame
> waves delegate depth to city/org/tech/map forges. Kept below as
> reference for world dimensions only.

## 11. Naming Forge — SUPERSEDED

> **Naming rides each owning forge** — every creation skill's name
> wave (insider/outsider/enemy alias sets, micro-detail.md) owns it.
> Kept below as reference for naming conventions only.

## 12. Chapter Forge — SUPERSEDED

> **Use `.devin/skills/chapter-writer/SKILL.md` instead** — the standalone
> chapter-writing skill and the forge's most important step: pre-chapter load,
> asset & mechanic & convention lock, prose craft rules with mandatory
> descriptive density, the draft, **four mandatory self-revision re-reads**
> (Step 4.5), the writer-only self-audit, and the chapter-gate handoff.
> The routing table sends every "write chapter" request there.

## 13. Reading Experience Layer

This is a cross-cutting concern that applies to ALL forges. Every creative decision should be
evaluated against these principles.

### Information Reveal Strategy

**The Reveal Pyramid (what to reveal at each stage of the story):**
- **Early chapters:** Establish baseline, plant questions, create curiosity. Reveal world and
  character through action, not exposition.
- **Rising action:** Partial reveals that deepen mysteries. Each answer should create a new question.
- **Midpoint:** Major reveal that changes the story's direction. The reader should feel the ground shift.
- **Climax:** Full reveal of the central mystery. The reader should feel they should have seen it coming.
- **Resolution:** Tie up loose ends, plant seeds for next arc. Not everything — leave some mystery.

**Reveal Amount Spectrum:**
- **Full reveal** — give all the information (rare, save for big moments)
- **Partial reveal** — give enough to create new questions (most common)
- **Misleading reveal** — give information that seems complete but isn't (creates twists)
- **Implied reveal** — let the reader figure it out without stating it (most satisfying for the reader)
- **Withheld** — deliberately hold back (track in foreshadowing ledger; must have a payoff)

**Per-Chapter Reveal Plan (every chapter should define):**
- What new information does the reader gain this chapter?
- What questions are opened?
- What questions are answered?
- What is implied but not stated?
- What does the POV character know that the reader doesn't? (suspense)
- What does the reader know that the POV character doesn't? (dramatic irony)
- What is the "aha moment" of this chapter (if any)?

### Immersion Principles *(defaults — the novel's style.md/checker-config
texture-density rules own the quotas; a sparser or denser register
re-pins them)*

1. **Specificity creates belief.** "The rust on the gate had eaten through the latch" beats "the gate was old."
2. **Sensory anchoring.** Scenes carry specific sensory details — the count is the novel's texture-density call (default ~2-3 where unpinned), not all five senses at once.
3. **Environmental storytelling.** The setting reflects and reinforces the emotional state. A character in despair notices decay; a character in love notices light.
4. **Micro-moments.** Small character actions reveal personality: tapping fingers, checking a weapon, touching a scar, looking at a door.
5. **Background life.** The world doesn't stop for the protagonist. People talk in the background, weather changes, animals react, the city has its own rhythm.
6. **Object focus.** A grounding object per scene where the register wants one — a cup, a weapon, a letter, a door, a flower. The object can carry symbolic weight without being heavy-handed.

### Page-Turner Mechanics

1. **Every chapter ending creates a question.** The reader must need the answer.
2. **Promise and payoff.** Every setup must have a payoff; every payoff should exceed expectations.
3. **Delayed gratification.** The reader wants something — give it to them, but not yet. Make them wait, then deliver at the moment of maximum tension.
4. **Escalating stakes.** Each arc should raise what the character can lose. If the stakes don't escalate, the reader's investment doesn't either.
5. **The "one more chapter" feeling.** The reader should feel they can't stop here. This comes from: an unanswered question, an unresolved emotion, a character in danger, a revelation pending.

### Reader Psychology

1. **Curiosity gap.** The reader continues because they want to know. Open questions are fuel. Don't close them all at once.
2. **Emotional resonance.** The reader remembers moments that made them feel, not moments that made them think. Prioritize emotional impact over cleverness.
3. **Identification.** The reader reads because they care about the character. If the character doesn't feel real, nothing else matters.
4. **Pattern satisfaction.** The reader loves noticing patterns (foreshadowing, callbacks, parallels). Plant them deliberately.
5. **Surprise within expectation.** The best twists are surprising but feel inevitable in retrospect. The reader should think "I should have seen that coming," not "that came from nowhere."

### Pacing Principles *(defaults — the novel's style.md owns cadence;
its fingerprint re-pins all of these)*

1. **Vary sentence length — per the corpus's cadence fingerprint.** Short sentences create tension; long sentences create immersion. The mix is deliberate and register-relative — a braided corpus runs long as its norm.
2. **Vary paragraph length.** A single-line paragraph hits like a punch. A long paragraph sinks the reader in. Use both.
3. **Vary scene intensity.** High-tension scenes need low-tension scenes around them to feel high. Contrast creates impact.
4. **Vary chapter rhythm.** Not every chapter should be the same speed. Some chapters are slow burns; some are sprints. The variation itself is engaging.
5. **Forward-motion vs. breathing-room ratio.** The split is the novel's call (default ~70/30 under a plot-forward register; a denser-interiority register leans more breathing). Adjust per genre and per style.md.

### Named-vs-Shown — Operationalized *(per-register convention — the
novel's checker-config.md/style.md owns the split. Under a shown
register, the "write instead" column applies; a naming register
REQUIRES plain interior states at its floor — enforce the config's
rule, never this table as universal law)*

| Telling (flag under a shown-register) | Showing | Why |
|---|---|---|
| She was angry. | She set the cup down. Too hard. The ceramic cracked. | Action reveals emotion |
| He was sad. | He sat in the dark for a long time, turning the ring over in his fingers. | Behavior reveals emotion |
| The city was dangerous. | She counted three knife-fights before she'd walked a single block. | Specific detail creates belief |
| They were in love. | He remembered how she took her tea, even though she'd only told him once. | Small action reveals deep feeling |
| The battle was fierce. | The shield was half its weight by the time the horns sounded retreat. | Aftermath implies intensity |
| She was afraid. | Her hand found the doorframe and she didn't let go. | Body language reveals emotion |

---

## 14. Foreshadowing Ledger

Track every planted setup and its payoff. This is critical for long novels.

### Ledger Format

```markdown
# Foreshadowing Ledger

## Planted (not yet paid off)
| ID | Planted in | What was planted | How it was planted | Target payoff | Payoff chapter | Status |
|----|-----------|-----------------|-------------------|---------------|---------------|--------|
| F-001 | Ch.3 | The old sword on the wall | Environmental detail | Reveals it's the MC's father's | Ch.47 | pending |

## Paid off
| ID | Planted in | Paid off in | What was planted | How it paid off | Reader impact |
|----|-----------|------------|-----------------|----------------|--------------|
| F-001 | Ch.3 | Ch.47 | The old sword | MC draws it in the final battle | High — reader remembers it from Ch.3 |

## Overdue (planted but no payoff in sight)
| ID | Planted in | What was planted | Chapters since | Risk |
|----|-----------|-----------------|----------------|------|
| F-005 | Ch.12 | The mysterious letter | 35 chapters | Reader may forget — needs a callback |
```

### Foreshadowing Rules
- Every planted setup must have a planned payoff chapter (can change, but must exist)
- If a setup has been planted for 30+ chapters without payoff, add a **callback** (a small reminder)
- Never plant a setup without logging it
- Never pay off a setup that wasn't planted (the reader will feel cheated)
- The best payoffs make the reader go back and reread the planting chapter

---

## 15. Chaining Logic

After each forge completes, suggest the next logical step. Present 2-3 options and let the author choose.

**Pipeline parts (author-locked 2026-10-14):** the chapter pipeline runs in
five parts — Direction (story-director) → Planning (chapter-planner) →
Rendering (renderer) → Drafting (chapter-writer + post-sync) →
Closeout (chapter-gate → story-scorer → story-director). No part
auto-invokes the next: Direction, Planning, Rendering, and Drafting
each end by *asking* the author ("Plan the chapter?" / "Render the
chapter?" / "Write the chapter?" / "Run the chapter-gate?"); only Closeout
chains internally (gate → scorer → director) and it ends at the filed
brief — which is the Direction part's ask again. A declined handoff stops
the run and reports state + the resume line; the ask moves the *when*,
never the *whether* (an ungated chapter is undelivered, not shipped).

### Chain Map

| Just completed | Suggest next | Why |
|---|---|---|
| character-planner | location-forge | "Create a location for this character?" |
| character-planner | backstory-forge | "Create this character's backstory?" |
| character-planner | relationship-forge | "Create a relationship for this character?" |
| character-planner | antagonist-forge | "Create an antagonist for this character?" |
| location-forge | character-planner | "Create a character from this place?" |
| location-forge | chapter-planner | "Plan a chapter set in this location?" |
| location-forge | org-forge | "Create an organization based here?" |
| location-forge | creature-forge | "Create a creature that lives here?" |
| power-system-forge | character-planner | "Create a character who uses this system?" |
| power-system-forge | chapter-planner | "Plan a chapter demonstrating this power system?" |
| power-system-forge | creature-forge | "Create a creature that uses this system?" |
| arc-planner | phase-planner | "Divide the locked skeleton into phases?" (the Pass A→B handoff) |
| arc-planner | chapter-planner | "Plan the arc's first chapter?" |
| arc-planner | character-planner | "Create a character for this arc?" |
| phase-planner | arc-planner Pass B | "Expand the locked phases into movements?" |
| world-forge | character-planner | "Create key characters for this world?" |
| world-forge | location-forge | "Create locations for this world?" |
| world-forge | org-forge | "Create organizations for this world?" |
| world-forge | theme-forge | "Define the themes for this world?" |
| story-director | chapter-planner | "Plan the chapter from the filed brief?" — ask-first (pipeline parts); decline → stop, report state |
| chapter-planner | renderer | "Render the chapter (render pack)?" — ask-first; decline → stop, report state |
| chapter-planner | item-forge | "Create an item the plan's New Elements flagged?" |
| renderer | chapter-writer | "Write the chapter from the render pack?" — ask-first; decline → stop, report state + `write ch.N` |
| chapter-writer | chapter-gate | "Run the chapter-gate?" — ask-first (pipeline parts); the gate stays mandatory before the chapter counts as delivered — decline → stop, report state + `gate ch.N` |
| chapter-gate | story-scorer → story-director | auto inside the Closeout part (score.md → next brief) — the chain ends at the filed brief; the planner is the next ask, not the next step |
| chapter-editor | chapter-gate | "Re-run the gate after edits?" (mandatory) |
| chapter-editor | chapter-summarizer | "Update the chapter summary?" |
| antagonist-forge | chapter-planner | "Plan a chapter where the antagonist presses?" |
| antagonist-forge | relationship-forge | "Define the antagonist's relationship to the protagonist?" |
| antagonist-forge | backstory-forge | "Create the antagonist's backstory?" |
| antagonist-forge | arc-planner | "Plan the arc where they clash?" |
| relationship-forge | chapter-planner | "Plan a chapter for these two characters?" |
| relationship-forge | arc-planner | "Plan the arc where their relationship evolves?" |
| theme-forge | character-planner | "Create a character who embodies this theme?" |
| theme-forge | antagonist-forge | "Create an antagonist with the opposing answer?" |
| theme-forge | arc-planner | "Plan an arc that explores this theme?" |
| backstory-forge | chapter-planner | "Plan a chapter that references this backstory?" |
| backstory-forge | character-planner | "Create a character from their past?" |
| backstory-forge | arc-planner | "Plan the arc where this backstory is revealed?" |
| item-forge | chapter-planner | "Plan a chapter where this item appears?" |
| item-forge | character-planner | "Create the character who made it?" |
| item-forge | antagonist-forge | "Create the antagonist who wants it?" |
| org-forge | character-planner | "Create a character from this organization?" |
| org-forge | chapter-planner | "Plan a chapter inside this organization?" |
| org-forge | org-forge | "Create a rival organization?" |
| creature-forge | chapter-planner | "Plan a chapter where this creature appears?" |
| creature-forge | character-planner | "Create a character who hunts/bonds with it?" |
| creature-forge | location-forge | "Create a location where it lives?" |
| consistency-check | chapter-editor | "Fix the flagged issues?" |
| refiner | publish-prep | "Format the polished chapter for publishing?" |
| chapter-summarizer | arc-planner | "Plan the next arc?" |
| chapter-summarizer | chapter-planner | "Plan the next chapter?" |
| bible-init | style-builder | "Build your style profile?" |
| bible-init | character-planner | "Create your first character?" |
| bible-init | location-forge | "Create your first location?" |
| style-builder | chapter-planner | "Plan a chapter in this style?" |
| style-builder | character-planner | "Create a character with this voice?" |
| novel-import | consistency-check | "Check for inconsistencies in imported chapters?" |
| novel-import | arc-planner | "Plan the next arc?" |
| novel-import | character-planner | "Flesh out character stubs?" |
| publish-prep | chapter-planner | "Plan the next chapter?" |
| publish-prep | feedback-analyzer | "Analyze reader feedback on published chapters?" |
| feedback-analyzer | arc-planner | "Adjust pacing based on feedback?" |
| feedback-analyzer | chapter-planner | "Strengthen what readers love in the next plan?" |
| session-logger | forge-optimizer | "Run the optimizer on recent sessions?" |
| forge-optimizer | (any forge) | "Apply the proposed improvements?" |

### Chain Prompt Format

After completing a procedure, output:

```
✓ [Element] saved to story bible.

What's next?
  (a) [suggestion 1 — plain language, e.g. "Create a location for this character?"]
  (b) [suggestion 2]
  (c) [suggestion 3]
  (d) Something else — describe what you want in plain words
```

If the author picks a chain option, route to the relevant procedure (via the routing table in
section 1) with context from the just-completed element. The author stays inside `/forge` —
they never type another command.

---

## 16. Reveal Plan Document

Maintain `story-bible/reveal-plan.md` to track what the reader knows and when.

### Format

```markdown
# Reveal Plan

## What the Reader Knows (as of Chapter X)
- [Fact 1] — revealed in Ch. Y
- [Fact 2] — revealed in Ch. Z
...

## What the Reader Doesn't Know (planned reveals)
| Reveal | Target chapter | Type | Currently planted? | Dramatic irony potential |
|--------|--------------|------|-------------------|------------------------|
| [The king is the villain] | Ch.50 | Full reveal | Yes (Ch.3, Ch.12) | High — reader suspects, MC doesn't |
| [The magic system has a cost] | Ch.20 | Partial reveal | Yes (Ch.5) | Medium |

## What Characters Know That the Reader Doesn't (suspense)
| Character | Knows | Reader learns when | Tension type |
|-----------|-------|-------------------|--------------|
| [Mentor] | [MC's parentage] | Ch.40 | Slow dread |

## What the Reader Knows That Characters Don't (dramatic irony)
| Reader knows | Characters don't | Reader learns when | Characters learn when |
|-------------|-------------------|-------------------|----------------------|
| [The ally is a spy] | [MC] | Ch.15 | Ch.30 |
```

---

## 17. Emotional Map Document

Maintain `story-bible/emotional-map.md` to track the reader's emotional journey across chapters.

### Format

```markdown
# Emotional Map

## Chapter-by-Chapter
| Ch | Opening emotion | Key beats | Turn | Closing emotion | Tension (1-10) | Intensity trend |
|----|----------------|----------|------|-----------------|----------------|-----------------|
| 1 | Curiosity | Wonder → unease | The door opens | Dread | 4 | — |
| 2 | Dread | Fear → relief → suspicion | The letter | Suspicion | 5 | ↑ |
| 3 | Suspicion | Investigation → discovery | The name | Shock | 7 | ↑↑ |
| 4 | Shock | Grief → resolve | The vow | Determination | 6 | ↓ |
| 5 | Determination | Preparation → departure | The road | Anticipation | 5 | ↓ |

## Fatigue Analysis
- Last 5 chapters average tension: [X]
- Trend: [rising/falling/stable]
- Recommendation: [breather needed / raise stakes / maintain]

## Arc-Level Emotional Curve
```
     Peak
      ↑
      |         ╱╲
      |        ╱  ╲        ╱╲
      |   ╱╲  ╱    ╲      ╱  ╲
      |  ╱  ╲╱      ╲    ╱    ╲
      | ╱            ╲  ╱      ╲
      |╱              ╲╱        ╲
      └──────────────────────────────→ Chapter
       1   5   10  15  20  25  30
```

---

## 18. Output Rules

1. **Always save to the story bible** after the author confirms their choices.
2. **Always generate a summary** of what was created and where it was saved.
3. **Always suggest the next step** (chaining logic).
4. **Never overwrite existing bible entries** without explicit confirmation. If a new entry conflicts
   with an existing one, stop and report the conflict.
5. **Always log foreshadowing** when a setup is planted.
6. **Always update the reveal plan** when information is revealed or withheld.
7. **Always update the emotional map** after a chapter is written.
8. **Always run the writer self-audit** after a chapter is written (chapter-writer Step 5).
9. **Always run the style consistency check** after a chapter is written.
10. **Never proceed if required inputs are missing** — ask for them first.
11. **Always log the session** after any forge procedure completes — write a session log to
    `story-bible/session-logs/` following the session-logger format. This is automatic; the
    optimizer needs this data to improve the forge. Log what options were presented, picked,
    rejected, customized, and any gaps detected.
12. **Always run the post-chapter sync** after a chapter is written or edited — update ALL
    tracking files so the bible never drifts from the chapter content:
    - `timeline.md` — new events in chronological order
    - `calendar.md` — stamp the chapter's in-world dates in the date-log row
      AND advance the `Current in-world date` header to the chapter's end
      (both — the header is what every role reads for date math), log travel
      times consumed, tick live countdowns (calendar-forge)
    - `state-board.md` — locations, conditions, possessions, knowledge (state-tracker)
      — plus **Residue** (closing emotional state per on-page character — next
      chapter's opening weather), **Off-screen** paragraphs per active NPC (≥1
      short para — what the days did to them), and **Resources** (purse/kit/org
      asset changes)
    - `relationship-map.md` + `relationships/<name>.md` — edge deltas logged
      numerically per interaction (+ cause or `0 stalled`), unsaid topics and
      agendas updated, index refreshed (relationship-tracker)
    - `callbacks.md` — new echo-able moments logged, paid echoes marked
    - `ledger.md` — purse balance, earn/spend rows, price benchmarks
    - `b-plots.md` — B-plot board: statuses, last-touched, cadence compliance
    - `chapter-shapes.md` — opening/macro/closing skeleton per chapter
    - `progression-log.md` — levels, abilities, resources gained/lost (progression-tracker)
    - `org-board.md` — membership, resources, territory, operations (org-tracker)
    - `maps/` — new locations mapped, routes verified, layout changes (map-forge)
    - `character-arcs.md` — arc-relevant moments, stage movement, stalls (character-arc-tracker)
    - `growth-ledger.md` — the running micro-growth record: who grew,
      which lane (knowledge/emotion/character-direction), the on-page
      evidence, cumulative stage — every little growth captured so it's
      resumable (author-locked 2026-10-06)
    - Subplot status — which subplots advanced, which went quiet (flag 10+ ch dormant)
    - `glossary.md` — new in-world terms introduced (exact spelling + definition)
    - `pov-map.md` — this chapter's POV assignment (multi-POV stories)
    - `emotional-map.md` — the chapter's emotional arc and tension
    - `reveal-plan.md` — what was revealed or withheld
    - `foreshadowing.md` — setups planted or paid off
    - `chapter-pipeline.md` — mark delivered beats done, carry deferred ones forward,
    - `pending-ledger.md` — mark paid/opened owed-items; add any new threads
      the chapter planted;
    - `lookahead.md` — update statuses/deadlines; seed-needs that this chapter
      fulfilled or that newly surfaced;
      add new threads the chapter opened, update standing rules if any changed
    - `chapter-summaries/ch-N.md` — the 3-5 sentence summary
    - `story-bible/index/` — the card registry stays true: every card
      created/status-flipped this chapter has an accurate index row
      (file + name + status); a new tracker file gets a `index/trackers.md`
      row. **Canonical update set:** the authoritative version of this
      list lives in `_shared/load-index.md` §post-chapter-sync — a new
      mandatory file is added THERE once, not inside this rule.
    **Create missing files.** If a tracking file doesn't exist yet, create it during the
    sync — don't skip it. A missing file is a gap, not an exemption. This includes
    entity cards: a significant item, org, or relationship that appeared
    gets its card created now.
    **Then ask "Run the chapter-gate?" — and hand off only on the author's
    go** (`.devin/skills/chapter-gate/SKILL.md`
    — author-locked 2026-10-04; ask-first per §15 pipeline parts,
    2026-10-14): the single entry point for ALL verification.
    Consistency-check, story-health, and every other checker run *inside the
    gate* as hostile fresh-eyes subagents writing `audit/<checker>.md` rows —
    do NOT invoke checkers directly from the sync. If the chapter contradicts
    the bible, the chapter is wrong — unless the bible is stale, in which case
    update the bible first, then re-check inside the gate.
    **The sync ends with the manifest** — write `work/chapters/ch-NNN/sync.md`:
    one row per member of the canonical update set — `stamped` (the ch.N
    mark quoted), `created` (file made), or `no-change` (conscious skip +
    one-line reason). A member missing from the manifest is a dropped step;
    chapter-check.sh `SYNC_GATE` re-verifies coverage + marks mechanically.
    Row-appends land on their own newline — a row glued to a previous line's
    tail silently corrupts the table.
    Report the sync as a single block: what was updated, what
    was flagged, what needs the author's attention — then the gate ask
    (§15 pipeline parts); the gate report follows the author's go.

---

## 19. Quick Reference: Forge Decision Tree

```
/forge
  ├─ What are you creating? → [Character / Location / Power / Scene / Plot / Dialogue / Arc / World / Name / Chapter / Bible]
  ├─ What genre? → [Fantasy / LitRPG / Cultivation / Romance / Sci-Fi / Slice of Life / Mystery / Horror / Mix]
  ├─ Load genre-specific dimensions
  ├─ Run the appropriate forge (waves of options, 3+ per dimension)
  ├─ Author picks, mixes, modifies
  ├─ Lock into story bible
  ├─ Update foreshadowing ledger (if applicable)
  ├─ Update reveal plan (if applicable)
  ├─ Update emotional map (if applicable)
  ├─ Suggest next step (chaining logic)
  └─ Loop or end
```

## Pending-ledger integration (mandatory)
- Read `story-bible/pending-ledger.md` alongside chapter-pipeline when
  loading a chapter's owed items; mark paid/opened items in post-
  chapter sync. Refiner/consistency-check: verify the draft addressed
  its ledger rows or consciously deferred them.
