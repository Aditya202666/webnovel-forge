---
name: onboarding
description: >
  Guided first-time setup for new webnovel authors. Walks through the complete setup process —
  new novel or existing, genre selection, world building, character creation, and first chapter.
  Use for "onboarding", "getting started", "first time", "new user", "setup guide".
---

> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready.

# Onboarding: First-Time Setup

> **Novel root:** all `story-bible/`, `work/`, and `exports/` paths are relative to the active novel in `novels/<slug>/` (pointer: `webnovel-forge/.active-novel`).
> **Load (canonical):** `.devin/skills/_shared/load-index.md` §`onboarding` — once the bible exists, `index/INDEX.md` is the lookup layer for everything it created.

You guide a new user through their first session with the forge. The goal is to get them from
"I want to write a webnovel" to "I have a story bible and a plan for my first chapter" in one
guided flow.

## 1. Entry Point

When triggered, ask:

**"New novel, existing, or reboot?"**
- **New** — starting from scratch
- **Existing** — have chapters written, want to bring them into the system
- **Reboot** — redo an existing novel's canon from scratch (keep the story,
  rebuild the bible + world + cast with the current system)
- **Just exploring** — want to see what the forge can do

## 2. Path A: New Novel

### Step 1: Initialize the Bible
- Route to `bible-init` — set up the story bible
- Collect: title, **genre/tags** (drives the template pick), tone, themes,
  target audience
- bible-init's template step offers `templates/INDEX.md` — a proven pack
  inherits the hardened style/checker conventions

### Step 2: Build the World
- Route to world-forge — create the world concept
- Generate 3 world concepts → author picks
- Generate core dimensions → author picks
- Save to `story-bible/world/`

### Step 3: Create the Protagonist
- Route to Character Planner — lock the baseline first (face, body, skills, habits —
  the first-appearance snapshot growth is measured against)
- Then character-forge's card template + antagonist-forge fill the full card around the locked baseline
- Generate core dimensions → author picks
- Generate detail dimensions → author picks
- Generate growth arc → author picks
- Save to `story-bible/characters/`

### Step 4: Create the Antagonist
- Route to Character Planner — lock the antagonist's baseline
- Then Antagonist Forge — motivation, method, reasonable point → author picks
- Save to `story-bible/antagonists/`

### Step 5: Create a Key Location
- Route to Location Forge — create the starting location
- Generate 3 location concepts → author picks
- Generate core dimensions → author picks
- Save to `story-bible/locations/`

### Step 6: Define the Power System (if applicable)
- Route to Power System Forge — define magic/progression
- Generate 3 system concepts → author picks
- Generate progression structure → author picks
- Save to `story-bible/powers/`

### Step 7: Define the Theme
- Route to Theme Forge — define the central question
- Generate 3 central question options → author picks
- Generate thematic threads → author picks
- Save to `story-bible/themes.md`

### Step 8: Build the Style Profile
- **Skip if a template was adopted at bible-init** — the style
  bundle already resolves from `templates/<name>/`; write only the
  pointer-stub `style.md` + novel deltas.
- Otherwise route to Style Builder — define the writing style
- Mode B (define from scratch) — no existing chapters yet
- Save to `story-bible/style.md` (or adopt an engine template via `meta.md`
  `**Template:** <name>` — then the canonical style lives at `templates/<name>/style.md`
  and the novel file carries deltas only)

### Step 9: Plan the First Arc
- Route to Arc Planner — plan the first arc
- Generate arc structure → author picks
- Generate chapter breakdown → author reviews
- Save to `story-bible/arcs/`

### Step 9.5: Gate the Design (mandatory — added 2026-10-16)
- Route to **design-gate** — the premise gets its hostile pass before
  the first chapter is spent on it: conflict economics, MC-engine
  longevity, promise differentiation vs the corpus, register
  longevity, series destination, the premortem.
- LOCKS → proceed to Step 10. MEND-FIRST → fix-orders route back to
  the owning forges, the gate re-runs on the delta. RETHINK → back
  to the author with the evidence.
- An author override locks with a `warrant:` line + `waivers.md` row —
  the record survives even when the caution doesn't prevail.

### Step 10: Write the First Chapter
- Route to chapter-planner → chapter-drafter (the parts
  ask at each boundary — "Render?" / "Write?")
- Write the chapter following chapter-spec.md (the merged plan + surfaces)
- Run the writer self-audit + four re-reads (chapter-drafter Step 4.5 + post-draft)
- Save to `work/chapters/ch-1/`

### Completion
```
✓ Story bible initialized
✓ World created
✓ Protagonist created
✓ Antagonist created
✓ Location created
✓ Power system defined (if applicable)
✓ Theme defined
✓ Style profile built
✓ First arc planned
✓ First chapter written

Your story is ready. What's next?
  (a) Write chapter 2 → chapter-drafter
  (b) Create another character → character-planner
  (c) Create another location → location-forge
  (d) Review the story bible → Story Health
```

## 3. Path B: Existing Novel

### Step 1: Import the Novel
- Route to Novel Import — read existing chapters
- Extract characters, locations, terms, timeline, style
- Generate chapter summaries
- Build the story bible from existing content

### Step 2: Review the Bible
- Show the author what was extracted
- Flag inconsistencies found during import
- Ask the author to flesh out stub entries

### Step 3: Fill the Gaps
- Route to character-planner — flesh out character stubs
- Route to location-forge — flesh out location stubs
- Route to power-system-forge — complete the power system
- Route to Theme Forge — define themes if not already present

### Step 4: Plan the Next Arc
- Route to Arc Planner — plan where the story goes next
- Use the imported story-so-far as the starting point

### Completion
```
✓ Novel imported — [N] chapters processed
✓ Story bible built — [N] characters, [N] locations, [N] terms
✓ Chapter summaries generated
✓ Style profile built from existing prose
✓ Inconsistencies flagged — [N] issues to review

Your story is in the system. What's next?
  (a) Review inconsistencies → Consistency Check
  (b) Plan the next arc → arc-planner
  (c) Write the next chapter → chapter-drafter
  (d) Flesh out character stubs → character-planner
```

## 3.5 Path C: Reboot (added 2026-09-30)

For "keep the story, redo the canon" — the novel gets re-founded with the
current system (templates, specs, restraint layer) instead of patched.

### Step 1: Archive
- `mkdir -p novels/<slug>/archive/<date>-reboot/`
- Move `story-bible/` and `work/` into it (exports stay — they're shipped)
- Confirm with the author FIRST — this is a big move; show what's being
  archived and what's kept

### Step 2: Re-init
- Fresh `bible-init` run — the template pick is the whole point (the old
  canon was built pre-hardening; the new one inherits it)
- Re-collect: genre/tags → template → meta skeleton → world/cast re-forge
- The archived bible is the *research file*, not the seed — rebuild by
  waves (world-forge → character chain → arc), porting decisions the
  author re-picks, not by copying files. Old prose stays in archive/ as
  the reference for shipped-scene evidence.

### Step 3: Re-run Path A steps 2–10
World → characters → system → theme → style (template may already carry
it) → arc → ch.1. Chapters re-write from the rebuilt canon — the archived
drafts are material to consult, never to merge wholesale.

## 4. Path D: Just Exploring

### Step 1: Show What the Forge Can Do
- Present the full capability list (from the routing table)
- Let the author pick something to try

### Step 2: Run a Sample
- Execute the chosen procedure on a sample/fictional story
- Show the output format
- Explain how it would work with their real story

### Step 3: Offer to Start
- "Want to set up your own story?" → Path A or B

## 5. Rules

- Always ask "new or existing" first — the paths are completely different
- For new novels, always build the world before the characters — characters need a world to live in
- For existing novels, always import before planning — the bible needs to reflect what's already written
- Don't skip the style profile — chapter-drafter needs it to match the author's voice
- Don't skip the theme — it's the story's compass; without it, the story drifts
- The first chapter should be written last — after the world, characters, and plan are in place
- If the author wants to skip a step, let them — but note what's missing and how it affects the output
- The goal is a working story bible, not a perfect one — the author can refine it over time
