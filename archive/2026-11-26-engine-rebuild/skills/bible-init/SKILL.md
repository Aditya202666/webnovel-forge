---
name: bible-init
description: >
  Initialize the story bible for a new or existing webnovel. Sets up the directory structure,
  collects foundational metadata (genre, tone, themes, world concept), and creates starter
  templates. Run once at the start of a new project or when adopting an existing novel.
  Use for "initialize bible", "setup story", "new novel", "start project", "bible init".
---

> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready.

# Bible Init: Story Bible Initializer

> **Novel root:** all `story-bible/`, `work/`, and `exports/` paths are relative to the active novel in `novels/<slug>/` (pointer: `webnovel-forge/.active-novel`).

You set up the canonical reference for a webnovel. The story bible is the single source of truth
that all other skills reference. Without it, the forge, consistency checker, and chapter writer
have nothing to work with.

## 1. Prerequisites

Ask before proceeding:
- **New novel or existing?** (determines whether to create blank templates or import existing data)
- **Novel title** (working title is fine — slugify it for the folder name: lowercase,
  hyphens, no spaces. "Ash and Iron" → `ash-and-iron`)
- **Genre** (fantasy, litRPG, cultivation, romance, sci-fi, slice of life, mystery, horror, or mix)
- **Target audience** (webnovel platform, age range, content warnings if any)

## 1.5 Template pick (mandatory — added 2026-09-30)

Before creating directories: offer `templates/INDEX.md` — the pickable
design packs (style.md + checker-config.md + checks.conf + meta.md
pre-tuned per genre). The genre string from §1 maps to a template;
present matching templates + a "blank build" option. **A proven template
beats a blank build** — the author's first novel inherits 33+ chapters
of hard-won conventions instead of re-finding each failure. Adopt it
BY NAME — set `**Template:** <name>` in the scaffolded `meta.md`
(§3); the register bundle resolves engine-side, never copied. Only
the checker-config.md starter and the pointer-stub style.md land in
the novel (§2). Style-
builder's Mode B only runs when the author rejects every template.

## 2. Directory Structure

Novels live as siblings of the engine, under `novels/`. Create the following structure
inside `novels/<slug>/`:

```
novels/<slug>/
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
    calendar.md          — in-world time system + running date log (dates per chapter, travel, countdowns)
    foreshadowing.md     — ledger of planted setups and their payoffs
    style.md             — writing style fingerprint + per-character voice profiles
    arcs/                — arc outlines and beat sheets
    chapter-summaries/   — 3-5 sentence summary per chapter (for long-range context)
    reveal-plan.md       — what information is revealed when, and what is withheld
    emotional-map.md     — reader emotional journey across chapters
    growth-ledger.md     — the running micro-growth record (who grew, lane, evidence)
    relationship-map.md  — who feels what toward whom, updated per chapter
    state-board.md       — character locations, conditions, possessions, knowledge per chapter
    director-brief.md    — the director's filed prescriptions (chapter/phase/arc)
    director-notes.md    — the director's private playbook
    mechanics-ledger.md  — mechanism-knowledge tracking: what displays vs explains,
                           what the POV knows vs can't (novels with a mechanics/
                           system layer; delete for systems-free settings)
    progression-log.md   — power levels, abilities, advancement history per chapter
    org-board.md         — faction membership, resources, territory, operations per chapter
    character-arcs.md    — internal transformation: lie, wound, truth, arc stage per character
    blurb.md             — the novel's pitch + the story promise (north star)
    maps/                — spatial layer: world grid, city maps, building layouts
      world.md           — region grid with directional exits + travel times
      cities/            — one .md per city/town (district scale)
      buildings/         — one .md per important building (room scale)
    relationships/       — one .md per significant character relationship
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
    index/               — the card registry: INDEX.md master + one index file per
                           category dir above (characters.md, powers.md, creatures.md…)
                           + trackers.md (bible-root files). Every card carries a row
                           at creation; skills resolve "every X card" through it —
                           see AGENTS.md §The Index Layer + _shared/load-index.md
    chapter-shapes.md    — chapter skeleton log: opening/macro/closing shapes, no-repeat rules
    chapter-pipeline.md  — what upcoming chapters owe: planned beats, open threads, standing rules
    contract.md          — THE SHARED STEERING LAYER (author-ruled): locked
                           tags + reader contract + pacing sensibility + spine —
                           every role loads it; plans/briefs carry a
                           PAYS field declared against it
    narration-names.md   — POV vocabulary registry (what the page calls things)
    materials-ledger.md  — entity-depth manifest per planning span (director-owned)
    characters/habits-and-tells.md — per-character recurring habits/tells + reasons
    director-state.md    — tempo log · cast clock · promise board (director bootstrap)
    grades.md            — the author-issued grade ledger (append-only;
                           F…SSS ladder; the engine never assigns, never
                           asks, never blocks — empty is legal)
    lookahead.md         — far-horizon radar: what later chapters need, seeds due now, decision deadlines
    pending-ledger.md    — opened debts awaiting payoff: promised beats, items, threads
    established-facts.md — on-page asserted facts (habits, prior uses, claims) later chapters must honor
    direction-ledger.md  — per-chapter logged direction — nobody idles on-page
    callbacks.md         — planted details available for callback/echo
    world-threads.md     — world events advancing off-page between chapters
    health-reports/      — one .md per story-health report (+ bible-audit-*.md
                           reverse-audit files — phase-close + pre-compaction)
    prose-window.md      — created by story-director's Step 0.5 on first run (fresh-eyes prose read)
    waivers.md           — the waiver ledger: every machinery waiver is a W-NN
                           row (what, scope, author's reason, cost-note, expiry)
                           — `author-waived` claims cite W-NN (Waiver Discipline,
                           AGENTS.md; WAIVER_GATE enforces cites)
    reader-signal.md     — the external-signal tracker (feedback-analyzer owns it):
                           rolling loves/complaints/confusions/predictions with
                           counts + trends — consumed by director/planner
    design-gate.md       — created by design-gate at foundation lock + volume
                           boundaries (the premise verdict, append-history)
    archive/             — compacted tracker history (rolling window keeps last 30 ch live;
                           rows compact only after a covering bible-audit)
    checker-config.md    — checker conventions: dialogue/thought marks, POV, voice sources, gate profile
    session-logs/        — forge session logs (for the optimizer)
  work/
    chapters/            — chapter drafts (ch-N.txt — plain text only)
    feedback/            — raw reader-feedback drop dir (comments/reviews per batch;
                           feedback-analyzer consumes it into reader-signal.md)
    tools/               — chapter-check.sh (+ checks.local.conf/tics.local.conf
                           deltas under a template; checks.conf in legacy mode)
  exports/               — publish-formatted output
```

After creating the structure, write the slug to `webnovel-forge/.active-novel` so the
forge knows which novel is active. **Merged layout (2026-11-10):** the
tree above names logical trackers; a novel merged by
`tools/bible-merge.sh` folds the marked sources into five physical
ledgers (`time/state/people/plot/canon.md` sections) with
`work/tools/TRACKER_MAP` keeping the logical names binding. New novels
start flat; merge when the flat set becomes a sync burden, or merge at
init — `index/trackers.md` records which layout a novel runs.
Then scaffold the mechanical gate:

1. Install the gate as thin wrappers — do NOT copy the scripts. The engine
   copy is the single source of truth; a wrapper execs it so every novel
   gets gate fixes for free (a copied script drifts silently). Write
   `novels/<slug>/work/tools/chapter-check.sh` (`chmod +x` it):

   ```bash
   #!/bin/bash
   # Thin wrapper — the gate lives in the engine; novels get fixes for free.
   # FORGE_TOOLS_DIR keeps this novel's confs resolving from work/tools/.
   # Canonical path first; a renamed engine dir still resolves via glob.
   d="$(cd "$(dirname "$0")" && pwd)"
   eng="$d/../../../../webnovel-forge/tools/chapter-check.sh"
   [ -f "$eng" ] || eng=$(ls -d "$d"/../../../../*/tools/chapter-check.sh 2>/dev/null | head -1)
   [ -n "$eng" ] || { echo "chapter-check.sh not found under Projects/*/tools/" >&2; exit 1; }
   export FORGE_TOOLS_DIR="$d"
   exec bash "$eng" "$@"
   ```

   Write the identical `work/tools/gate-diff.sh` wrapper (same body, script
   name swapped — the gate's config-drift memory, resolves the same
   `**Template:**` row) and `chmod +x` it too.
2. EITHER adopt an engine template — set `**Template:** <name>` in `story-bible/meta.md`
   and the register bundle (checks.conf, tics.conf, style.md, `_register-card.md`)
   resolves from `webnovel-forge/templates/<name>/` (preferred; see templates/INDEX.md) —
   OR copy `webnovel-forge/tools/checks.conf.example` → `novels/<slug>/work/tools/checks.conf`
   and set it to the novel's conventions — dialogue mark, interiority mark, tense,
   floors, and which gates are on. Default config already enforces DOB + calendar +
   lookahead gates.
3. Write `story-bible/checker-config.md` — the human-readable conventions the checker
   skills load: dialogue/thought marks, speaker-tag style, POV + tense + narration
   mode, voice-fingerprint sources (habits-and-tells.md), register rules, and which
   gates are armed. Start from the defaults; tighten as the author locks rules.
5. Author `work/tools/sync-set.conf` **minimal** — list only the tracker
   files this novel actually carries (a no-power-system novel does not
   list `mechanics-ledger.md`; no orgs → no `org-board.md`). SYNC_GATE
   checks only what you list — a fat sync-set is a cannon aimed at a
   chicken. Rows can be added when a tracker is genuinely created.
6. Scaffold `story-bible/index/` — write `index/INDEX.md` (master
   table listing each index + the standing rules from AGENTS.md §The
   Index Layer: every card gets a row at creation, statuses stay true,
   skills consume never re-list, new dir → new index + INDEX row) + an
   empty index file per category dir the bible just created
   (`| file | name | status | class/scope |` header rows only) +
   `index/trackers.md` pre-seeded with the bible-root trackers created
   above. The index is the card registry every role resolves through —
   never ship a bible without it.
5. Seed `story-bible/contract.md` — the shared steering layer every
   role loads (locked tags + reader contract + pacing sensibility +
   spine). Fill the bracketed cells from the meta.md interview; the
   PAYS fields in plans/briefs measure against it. Skeleton:

   ```markdown
   # Story Contract — <novel title>

   **Born: n/a** (contract file) · **Status:** LOCKED — <date>

   ## The tags (platform contract — LOCKED verbatim)
   `<tag1> · <tag2> · …` — the advertisement; a chapter paying
   none drifts the shelf-identity.

   ## The reader contract
   - Reader: <who's here>
   - Experience promised: <the felt promise>
   - Core pleasure: <the engine of delight>
   - Tagline-law: <the one-line promise>

   ## The spine (non-negotiable)
   - <the unbreakable lanes — 3–5>

   ## The reader rhythm (sensibility — steering, not gate)
   - <cadence: how often the advertised pleasure must be felt>
   - <register: the tone contract>
   - <tempo band: quiet inside a chapter, cresting across the arc>

   ## The pace dial (author-ruled — declared pacing)
   1–10 dial declared per chapter's plan (higher = slower):
   1–3 fast · 4–6 webnovel · 7–9 slow burn · 10 slice-of-life.
   **This novel's band: <N–M>** — band+1 = rare-case only
   (declared emotional chapter, never two consecutive); ≥ band+2
   or ×2 consecutive band+1 = PACE-FLAG (structural — the next
   plan carries an up-tempo mechanism); ≥ band+3 adds a critical
   drop-flag. Evidenced by the prose-window's dead-band/sameness
   rows — never vibes.

   ## What decides what (role → how it steers)
   | Role | Steers by this contract how |
   |---|---|
   | blurb-forge | packages these tags/promise exactly |
   | story-director | prescribes direction that PAYS it |
   | chapter-planner | waves inside it; plan carries **PAYS:** rows |
   | chapter-drafter | renders it; PRE-LOAD re-declares PAYS |
   | checkers/refiner | police the register half |
   | arc/phase planners | hold the cadence |
   ```

6. For novels with a mechanics/system layer (LitRPG, progression,
   magic-system, tech-tree): seed `story-bible/mechanics-ledger.md` —
   the mechanism-knowledge tracker (rule 19). Header + the three laws +
   an empty ledger table; rows get added as the world's mechanics are
   designed. Skeleton:

   ```markdown
   # Mechanics Ledger — <novel title>
   > Born: n/a. The panel law (displays state, never explains
   > mechanism) · the discovery law (claims trace to VERIFIED/
   > SUSPECTED rows, book-canon, or framed hypothesis) · the creation
   > law (built by effort, never purchased). See _shared/author-directives.md directive 19.

   ## The ledger
   | Mechanic | Displays | Never says | True mechanism | Public model | POV's model | Status | Discovery plan |
   |---|---|---|---|---|---|---|---|
   ```

7. Seed `story-bible/grades.md` — the author-issued grade ledger
   (append-only; the engine never assigns, never asks, never blocks):

   ```markdown
   # Grades — author-issued only
   # Ladder (low→high): F · D · C · B · A · S · SS · SSS
   # The engine never grades, never asks, never requires a row.
   | ch | grade | date | note |
   |----|-------|------|------|
   ```

## 3. meta.md Template

```markdown
# Story Bible: [Novel Title]

## Identity
- Title: [working title]
- **Template:** [template name from §1.5, or `none` — drives the
  style-bundle resolution: `webnovel-forge/templates/<name>/`]
- Genre: [primary genre]
- Sub-genre: [secondary elements]
- Tone: [dark / light / balanced / gritty / whimsical / etc.]
- Themes: [2-3 core themes the story explores]
- Content warnings: [if any]

## Target Reader Profile
- Platform: [Royal Road / Wattpad / Kindle / etc.]
- Who they are: [the ideal reader — e.g., "progression fantasy readers who prefer clever
  MCs over strong MCs", "romance readers who want slow burn with real stakes"]
- Comparable titles: [2-3 successful novels this reader already loves]
- What they came for: [the core pleasure — e.g., "watching an underdog win through
  loopholes", "the slow burn payoff", "number go up satisfaction"]
- What bores them: [what makes this reader drop — e.g., "info-dumps", "passive MC",
  "filler chapters", "romance that stalls"]
- Deal-breakers: [what makes them quit instantly — e.g., "unearned power", "idiot plot",
  "betrayal of the premise"]

## Story Promise
- Experience promised: [what the reader will feel]
- Engine: [what generates the story chapter to chapter]
- Core pleasure: [the hit the reader came for]
- Delivery cadence: [how often the core pleasure must hit — e.g., "a clever win every
  3-5 chapters"]

## Forge Adaptations
[Adjustments to forge defaults for this novel — set after checking Capabilities & Limits.
E.g., "slice-of-life: cliffhanger rule relaxed, texture over hooks", "short serial: skip
org-board and maps". Leave empty if the genre is a strong area.]

## World Overview
- Premise: [1-2 sentence elevator pitch]
- World type: [primary world / secondary world / portal fantasy / urban fantasy / etc.]
- Magic/power level: [high / medium / low / none]
- Technology level: [medieval / industrial / modern / futuristic / mixed]
- Scope: [single city / kingdom / continent / world / multiverse]

## Story Overview
- Protagonist: [name, 1-sentence description]
- Central conflict: [what the story is fundamentally about]
- Arc structure: [planned number of arcs/volumes]
- Estimated length: [target chapter count or word count]

## Writing Style
- POV: [1st person / 3rd limited / 3rd omniscient / multiple]
- Tense: [past / present]
- Narrative distance: [close / medium / distant]
- Dialogue style: [heavy / moderate / light]
- Description style: [sparse / moderate / lush]

## Status
- Created: [date]
- Last updated: [date]
- Current chapter: [N]
- Current arc: [name/number]
```

## 4. Starter Templates

Create empty starter files for each directory — including
`story-bible/waivers.md` (header + empty W-NN table per the AGENTS.md
Waiver Discipline schema) and `story-bible/reader-signal.md` (header +
empty section tables per feedback-analyzer §3.5's schema):

### characters/_template.md
```markdown
# Character: [Name]

## Identity
- Aliases:
- Age:
- Origin:
- Occupation:
- First appearance: Chapter X
- Status: alive / dead / missing / unknown

## Core
- Temperament:
- Surface desire:
- Deep desire:
- Surface fear:
- Deep fear:
- Moral line:
- Surprise line (will cross):

## Personality
- Traits:
- Contradictions:
- Likes:
- Dislikes:
- Pet peeves:

## Speech Style
- Formality:
- Sentence length:
- Vocabulary:
- Catchphrases:
- How they address others:

## Emotional Response Matrix
- Anger:
- Joy:
- Sadness:
- Fear:
- Love:
- Embarrassment:
- Grief:
- Betrayal:
- Guilt:
- Loneliness:

## Physical
- Build:
- Distinguishing features:
- Clothing style:
- Body language:
- Self-perception vs. others' perception:

## Relationships
- How they make friends:
- How they show trust:
- Conflict style:
- Attachment style:

## Growth Arc
- Arc type:
- Starting wound:
- Catalyst:
- Lesson:
- Ending:
- Key moment:

## Genre-Specific
- [loaded from genre dimensions]

## Changelog
- [Ch.X] created
```

### locations/_template.md
```markdown
# Location: [Name]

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

## Conflict Seeds
1. ...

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

### foreshadowing.md
```markdown
# Foreshadowing Ledger

## Planted (not yet paid off)
| ID | Planted in | What was planted | How it was planted | Target payoff | Payoff chapter | Status |
|----|-----------|-----------------|-------------------|---------------|---------------|--------|

## Paid off
| ID | Planted in | Paid off in | What was planted | How it paid off | Reader impact |
|----|-----------|------------|-----------------|----------------|--------------|

## Overdue (planted but no payoff in sight)
| ID | Planted in | What was planted | Chapters since | Risk |
|----|-----------|-----------------|----------------|------|
```

### reveal-plan.md
```markdown
# Reveal Plan

## What the Reader Knows (as of Chapter X)
- [Fact 1] — revealed in Ch. Y

## What the Reader Doesn't Know (planned reveals)
| Reveal | Target chapter | Type | Currently planted? | Dramatic irony potential |
|--------|--------------|------|-------------------|------------------------|

## What Characters Know That the Reader Doesn't (suspense)
| Character | Knows | Reader learns when | Tension type |
|-----------|-------|-------------------|--------------|

## What the Reader Knows That Characters Don't (dramatic irony)
| Reader knows | Characters don't | Reader learns when | Characters learn when |
|-------------|-------------------|-------------------|----------------------|
```

### emotional-map.md
```markdown
# Emotional Map

## Chapter-by-Chapter
| Ch | Opening emotion | Key beats | Turn | Closing emotion | Tension (1-10) | Intensity trend |
|----|----------------|----------|------|-----------------|----------------|-----------------|

## Fatigue Analysis
- Last 5 chapters average tension: [X]
- Trend: [rising/falling/stable]
- Recommendation: [breather needed / raise stakes / maintain]
```

### timeline.md
```markdown
# Timeline

## In-Story Chronology
| Chapter | In-story date/time | Duration covered | Key events | Parallel threads |
|---------|-------------------|-----------------|-----------|-----------------|
```

### calendar.md
```markdown
# Calendar — [World/realm]

## Definition (locked when calendar-forge runs)
- Era/reckoning: TBD — run calendar-forge
- Year / Week / Day structure: TBD
- Markers: TBD

## Current In-World Date
- TBD

## Chapter Date Log
| Ch | In-world date(s) | Time passed | Notes |
|----|------------------|-------------|-------|

## Travel Ledger | ## Live Countdowns
```

### glossary.md
```markdown
# Glossary

## Terms
| Term | Pronunciation | Meaning | First used | Notes |
|------|--------------|---------|-----------|-------|

## Names
| Name | Type | Pronunciation | Meaning/origin | First used |
|------|------|--------------|---------------|-----------|
```

### style.md
```markdown
# Style Profile

## Narrative Style
- POV: [1st / 3rd limited / 3rd omniscient / multiple]
- Tense: [past / present]
- Narrative distance: [close / medium / distant]

## Prose Fingerprint
- Average sentence length: [N words]
- Sentence length distribution: [short % / medium % / long %]
- Average paragraph length: [N sentences]
- Dialogue-to-narration ratio: [X:Y]
- Vocabulary level: [simple / moderate / complex / literary]
- Metaphor/simile frequency: [rare / occasional / frequent]
- Adverb usage: [minimal / moderate / heavy]

## Chapter Structure
- Typical opening: [cold open / sensory / emotional / question / time-skip / contrast]
- Typical ending: [cliffhanger type]
- Average chapter length: [N words]
- Scene breaks per chapter: [average N]

## Character Voice Profiles
### [Character Name]
- Speech pattern:
- Vocabulary:
- Verbal tics:
- Emotional expression style:
```

## 5. For Existing Novels

If the author has an existing novel:
1. Ask for the chapter files or a directory containing them
2. Read each chapter and extract:
   - Characters mentioned (create stub entries)
   - Locations mentioned (create stub entries)
   - Terms/terminology (add to glossary)
   - Timeline events (add to timeline)
   - Style fingerprint (analyze prose patterns)
3. Generate chapter summaries for each chapter
4. Populate the reveal plan based on what's been revealed so far
5. Flag any inconsistencies found during extraction
6. Report what was extracted and what needs manual review

## 6. Output

After initialization, report:
```
✓ Story bible initialized at story-bible/
✓ meta.md created with [genre] / [tone] / [themes]
✓ [N] starter templates created
✓ [For existing novels: N chapters imported, N characters found, N locations found]

Next steps:
  (a) Build your style profile → /style-builder
  (b) Create your first character → /forge → Character
  (c) Create your first location → /forge → Location
  (d) Define your power system → /forge → Power System
```

## 7. Rules

- Never overwrite an existing story-bible/ directory without explicit confirmation
- If a story-bible/ already exists, ask: "Bible exists. Reinitialize (loses data) or update?"
- For existing novels, always create stub entries rather than full entries — the author should
  flesh them out with the forge
- Always create the _template.md files so the author has a reference for manual entries
- Always populate meta.md with the collected information — don't leave it blank
