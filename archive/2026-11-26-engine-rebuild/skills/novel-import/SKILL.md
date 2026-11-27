---
name: novel-import
description: >
  Import an existing webnovel into the story bible system. Reads existing chapters, extracts
  characters, locations, terms, timeline, and style fingerprint, generates summaries, and
  populates the bible. Use for "import novel", "existing novel", "bring my story",
  "import chapters", "novel import".
---

> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready.

# Novel Import: Bringing Existing Work into the System

> **Novel root:** all `story-bible/`, `work/`, and `exports/` paths are relative to the active novel in `novels/<slug>/` (pointer: `webnovel-forge/.active-novel`).
> **Load (canonical):** `.devin/skills/_shared/load-index.md` §`novel-import` — adoption builds the novel's `story-bible/index/` set (INDEX.md + per-category files + trackers.md) as part of the import.

You take an existing webnovel and build the story bible from it. This is the bridge between
"I already have 50 chapters" and "I want to use the forge." The goal is to extract enough
structure that the forge, consistency checker, and chapter writer can work with the story.

## 1. Inputs

- **Chapter files** (directory containing chapter files, or a list of file paths)
- **Chapter order** (how to determine sequence — filename, metadata, or manual list)
- **Genre** (for genre-specific extraction)
- **What to extract** (everything, or specific categories)

## 2. Import Process

### Phase 1: Chapter Analysis

For each chapter (in order):
1. Read the full chapter text
2. Extract:
   - **Characters mentioned** (names, roles, descriptions, relationships)
   - **Locations mentioned** (names, descriptions, significance)
   - **Terms/terminology** (in-world words, titles, concepts)
   - **Timeline events** (what happened, when, references to past/future)
   - **Power system elements** (abilities used, rules mentioned, progression shown)
   - **Items/artifacts** (significant objects mentioned)
   - **Organizations** (factions, groups, institutions mentioned)
   - **Relationships** (character dynamics shown or referenced)
   - **Foreshadowing** (setups planted — things that seem like they'll matter later)
   - **Reveals** (information given to the reader)
   - **Emotional beats** (the chapter's emotional arc)
   - **Cliffhanger** (how the chapter ends)

### Phase 2: Bible Construction

After analyzing all chapters:

**Characters:**
- Create a stub entry for each character found
- Merge mentions across chapters (same character may be described differently)
- Flag inconsistencies (character described differently in different chapters)
- Identify POV characters (who narrates)
- Identify major vs. minor characters (by frequency and plot significance)

**Locations:**
- Create a stub entry for each location found
- Map relationships between locations (where they are relative to each other)
- Flag inconsistencies (location described differently in different chapters)

**Power System:**
- Reconstruct the system from usage (what abilities exist, what rules are implied)
- Identify the progression structure (levels, realms, tiers)
- Flag inconsistencies (rules that seem to change between chapters)

**World:**
- Extract world-building details (history, factions, economics, religion, culture)
- Create stub entries for organizations
- Flag inconsistencies (world details that contradict each other)

**Glossary:**
- Compile all in-world terms with definitions (from context)
- Flag terms used inconsistently

**Timeline:**
- Build the in-story chronology from chapter events
- Flag timeline inconsistencies (events that don't fit the established chronology)

**Foreshadowing:**
- Identify planted setups (things that seem like they'll matter)
- Identify payoffs (setups that were resolved)
- Flag overdue setups (planted long ago, no payoff in sight)

**Reveal Plan:**
- Map what the reader knows at each chapter
- Identify what's been revealed vs. what's still hidden
- Flag information that was revealed too early or too late

**Emotional Map:**
- Map the emotional journey across all chapters
- Identify the tension curve
- Flag fatigue points (too many consecutive high or low tension chapters)

**Style Profile:**
- Analyze prose patterns across all chapters
- Generate the style fingerprint (sentence length, dialogue ratio, vocabulary, etc.)
- Identify per-character voice profiles

### Phase 3: Summary Generation

For each chapter, generate a 3-5 sentence summary (using the chapter-summarizer format).
Save to `story-bible/chapter-summaries/ch-[N].md`.

### Phase 3.5: Index Build (mandatory — AGENTS.md §The Index Layer)

Once every card file exists, build `story-bible/index/` — `INDEX.md`
(master listing + standing rules) + one index file per populated
category dir + `index/trackers.md` for the bible-root trackers.
Every imported card gets its row at creation, same as a forged card —
a bible delivered without its registry is an orphan set.

### Phase 4: Story-So-Far Summary

Generate a 1-paragraph overview of the entire story up to the current chapter, plus:
- Key open threads
- Current emotional state
- What the reader is waiting for

## 3. Import Report

```markdown
# Novel Import Report

## Imported
- Chapters: [N]
- Total words: [N]
- Genre: [genre]

## Extracted
- Characters: [N] ([N] major, [N] minor, [N] POV)
- Locations: [N]
- Terms: [N]
- Organizations: [N]
- Items: [N]
- Power system elements: [N abilities, N rules, N tiers]

## Bible Created
- story-bible/meta.md — [created]
- story-bible/characters/ — [N entries]
- story-bible/locations/ — [N entries]
- story-bible/powers/ — [N entries]
- story-bible/world/ — [N entries]
- story-bible/glossary.md — [N terms]
- story-bible/timeline.md — [N events]
- story-bible/foreshadowing.md — [N planted, N paid off, N overdue]
- story-bible/reveal-plan.md — [N reveals mapped]
- story-bible/emotional-map.md — [N chapters mapped]
- story-bible/style.md — [fingerprint generated] (or a `**Template:**` row adopting
  an engine template + a delta stub — see `_shared/load-index.md` §style-bundle-resolution)
- story-bible/chapter-summaries/ — [N summaries]

## Inconsistencies Found
1. [Type]: [Description] — chapters [X, Y]
   - Recommendation: [fix / flag for review]

## Missing Information
- [Things that couldn't be extracted — need manual input]

## Recommended Next Steps
1. Review and flesh out character stubs → /forge → Character
2. Review and flesh out location stubs → /forge → Location
3. Review power system reconstruction → /forge → Power System
4. Address inconsistencies → /consistency-check
5. Plan the next arc → /arc-planner
```

## 4. Rules

- Always process chapters in order — the timeline depends on it
- Always create stub entries rather than full entries — the author fleshes them out with the forge (hand off — never invent)
- Always flag inconsistencies — don't silently resolve them
- Always generate the style fingerprint from actual prose — don't guess
- Always generate chapter summaries — they're the long-range context the AI needs
- Always generate the story-so-far summary — it's the highest-level context
- If the novel is very long (100+ chapters), process in batches and report progress
- If chapters are missing (gaps in numbering), flag it — the timeline may be incomplete
