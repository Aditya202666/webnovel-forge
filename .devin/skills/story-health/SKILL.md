---
name: story-health
description: >
  Assess the overall health of a webnovel — pacing, character development, open threads,
  reader engagement, and story coherence. Reads the emotional map, foreshadowing ledger,
  reveal plan, and chapter summaries to give a holistic report. Use for "story health",
  "how is my story", "story checkup", "story assessment", "health check".
---

> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready.
> **Mechanics basis (2026-10-07):** `narrative/scene-and-tension.md` §3–5 —
> the arc-scale question-stack + promise-ledger health (threads paying,
> decaying, or dead) is a story-health signal, not a vibe.

# Story Health: Overall Story Assessment

## Execution contract (chapter-gate — author-locked 2026-10-04)

**Trigger-gated (2026-11-09):** no longer a routine every-chapter tail —
a routine holistic pass produced ~0.7 FIXEDs/chapter for a full context's
cost. Inside the gate it fires only on (a) phase-close (with bible-audit),
(b) the phase doc's `**Halfway chapter:**` field → drift-gate mode §2h,
(c) explicit author ask. Author-invoked standalone runs are unchanged.

When run as part of a chapter audit, this checker executes as a
**hostile fresh-eyes subagent** spawned by `.devin/skills/chapter-gate/SKILL.md`:

- **Cold context** — no shared memory with the writer or other
  checkers; writer notes and prior PASSes are allegations, never
  evidence.
- **Findings file mandatory** — findings land in
  `work/chapters/ch-NNN/audit/health.md` — schema:
  `id | line# | verbatim quote | rule | fix-direction` plus a
  `CHAPTER`/`BIBLE` tag per row (holistic items tag `BIBLE` and may
  quote a tracker row instead of a chapter line). Nothing lives only
  in chat.
- **No flag-only findings** — every row carries a fix-direction or a
  named decision for the author; "minor" is not a disposition.
- **Recheck happens** — a different agent re-verifies each row after
  fixes; the checker that filed a row never marks it fixed.
- **Independence** — never read another checker's audit file before
  filing yours; disagreement is signal.

> **Novel root:** all `story-bible/`, `work/`, and `exports/` paths are relative to the active novel in `novels/<slug>/` (pointer: `webnovel-forge/.active-novel`).

You read the story's tracking documents and give a holistic assessment of how the story is
doing. This is the "checkup" that catches problems before they become crises — pacing issues,
forgotten threads, character neglect, reader fatigue, and structural weaknesses.

**Load (canonical):** `.devin/skills/_shared/load-index.md`
§`story-health` — the index row is the binding list ("read all
tracking documents" renders from it, not from memory); cards resolve
through `story-bible/index/`.

## 1. Inputs

- **Current chapter** (where the story is now)
- **What to assess** (everything, or specific areas — pacing, characters, threads, engagement)
- **Story bible** (read all tracking documents)

## 2. Assessment Categories

### 2a. Pacing Health

Read `story-bible/emotional-map.md` and `story-bible/chapter-summaries/`:

- **Tension curve** — is tension rising and falling appropriately? Or is it flat/exhausting?
- **Rest points** — are there enough breathing room chapters? (default: no more than 3 consecutive high-tension chapters — the novel's contract/pace band re-pins)
- **Hook density** — does every chapter end with a hook per the novel's ending rules? (a register that ends flat intentionally is exempt) Are there chapters that end flat against the pinned rule?
- **Pacing variety** — do chapters vary in speed? (not all fast, not all slow) — read the pace dial: pull the declared `**PACE:**` dial from the last ~5 chapter-specs + the prose-window's dead-band/sameness rows vs the novel's contract band — consecutive ≥band+1s or any ≥band+2 = drifted out of band
- **Arc pacing** — is the current arc moving at the right speed? (not dragging, not rushing)

**Red flags:**
- Consecutive high-tension chapters past the novel's pinned run-limit (default 3 — reader fatigue)
- 3+ consecutive low-tension chapters (reader boredom)
- Chapters that end without a hook where the novel's ending rules require one
- An arc that's been running too long without a climax

### 2b. Character Health

Read `story-bible/characters/` and `story-bible/chapter-summaries/`:

- **Screen time** — is each major character getting enough chapters? (check pov-map.md)
- **Emotional intensity (author-locked 2026-09-27 — MANDATORY,
  novel-scoped):** the phase runs at the intensity floor the novel's
  style.md/checker-config pins (e.g. hot-as-norm; a measured register
  pins its own bar). A phase where the temperature drifts habitually
  under the pinned floor (multiple unflagged under-floor chapters) =
  flag; a chapter under floor must have been planned as the phase's
  breath-point.
- **Direction (author-locked 2026-09-27 — MANDATORY):** read `story-bible/direction-ledger.md` — every main character's logged direction must be *served* by their page-time this phase. Flag: a main whose scenes idle (present but not striving); a main whose actions contradict their logged want without the drift being a written beat; any phase where the MC never states what he is building toward = failed phase.
- **Development** — is each character growing? Or are they static?
- **Consistency** — are characters acting consistently with their established traits?
- **Neglect** — has any major character disappeared for too long? (rule: no major character should be absent for 10+ chapters without explanation)
- **Antagonist clock** — what is the antagonist doing off-screen? Check state-board last-seen
  and org-board operations. An antagonist with an active goal who hasn't acted (on-screen or
  referenced) in 15+ chapters is a frozen threat — the story loses tension. Either show their
  move, reference their off-screen action, or explain the dormancy.
- **New character integration** — are new characters being properly introduced and developed?

**Red flags:**
- A major character hasn't appeared in 10+ chapters
- The antagonist hasn't acted or been referenced in 15+ chapters (frozen threat)
- A character's behavior contradicts their established traits without explanation
- A character hasn't grown or changed in 20+ chapters
- Too many characters introduced too quickly (reader can't keep track)

### 2c. Thread Health

Read `story-bible/foreshadowing.md` and `story-bible/reveal-plan.md`:

- **Open threads** — how many plot threads are currently open? (too many = reader can't track)
- **Overdue threads** — how many threads have been open for 30+ chapters without payoff?
- **Forgotten threads** — threads that haven't been mentioned in 20+ chapters (reader may have forgotten)
- **Thread resolution rate** — are threads being resolved at a reasonable pace?
- **New thread rate** — are new threads being opened faster than old ones are being resolved?

**Red flags:**
- More than 10 open threads (reader can't track them all)
- Threads open for 30+ chapters without payoff (reader may have forgotten or lost interest)
- Threads that haven't been mentioned in 20+ chapters (needs a callback)
- New threads opening faster than old ones resolving (accumulating debt)

### 2d. Reader Engagement Health

Read `story-bible/emotional-map.md` and `story-bible/chapter-summaries/`:

- **Emotional variety** — are consecutive chapters providing different emotional experiences?
- **Memorable moments** — does each chapter have at least one moment the reader will remember?
- **Cliffhanger strength** — are chapter endings creating genuine page-turner moments?
- **Information flow** — is the reader learning new things at a good rate? (not too fast, not too slow)
- **Reader questions** — are there enough open questions to keep the reader curious?

**Red flags:**
- Multiple consecutive chapters with the same emotional register (monotony)
- Chapters without a memorable moment (forgettable)
- Weak or missing cliffhangers where the novel's ending rules require them (no reason to continue)
- Information overload (too many reveals too fast) or information drought (too few reveals)

### 2e. Structural Health

Read `story-bible/arcs/` and `story-bible/timeline.md`:

- **Arc structure** — does each arc have a clear beginning, middle, and end?
- **Arc transitions** — are transitions between arcs smooth? (not jarring, not confusing)
- **Timeline consistency** — does the in-story timeline make sense?
- **World consistency** — are world details consistent across chapters?
- **POV consistency** — are POV assignments clear and consistent?

**Red flags:**
- An arc without a clear climax or resolution
- A jarring transition between arcs (reader feels lost)
- Timeline inconsistencies (events that don't fit the established chronology)
- World details that contradict each other

### 2f. Bible Completeness

The bible drifts silently — files that were never created look identical to files that
are up to date. Check for absence, not just accuracy:

- **Placeholder fields** — scan meta.md for `[to be defined]`, `[pending]`, `TBD`.
  A placeholder surviving 5+ chapters is a decision being avoided (e.g., an undefined
  story promise means chapters are written without a north star).
- **Missing tracking files** — every file in the bible structure must exist once its
  content exists on-page: relationship-map.md once two characters interact, org-board.md
  once a faction acts, maps/ once geography matters, items/ once a significant object
  appears, blurb.md once the premise is set.
- **Uncarded recurring elements** — a named character, item, org, or location appearing
  in 2+ chapters without a bible card is a consistency risk. Grep chapter summaries for
  recurring names, cross-check against the bible directories.
- **Stale status fields** — meta.md's "last updated" / "current chapter" / "current arc"
  should match reality.

**Red flags:**
- meta.md placeholders older than 5 chapters
- A recurring named entity with no card
- A tracking file absent when its content clearly exists on-page
- blurb.md missing after ch.3 (the story promise must exist before the hook phase ends)

### 2g. Theme Health

Read `story-bible/themes.md` and `story-bible/chapter-summaries/`:

- **Theme presence** — is the central question being explored? Or has it been forgotten?
- **Theme consistency** — are thematic threads being maintained? Or have they been dropped?
- **Theme evolution** — is the protagonist's relationship to the theme changing?
- **Theme integration** — are themes emerging from the story, not imposed on it?

**Red flags:**
- The central question hasn't been touched in 10+ chapters
- A thematic thread was introduced but never developed
- The protagonist's relationship to the theme hasn't changed in 20+ chapters

### 2h. Mid-Phase Drift Gate (triggered mode — author-locked 2026-09-27, wired 2026-10-09)

**Trigger:** the chapter-gate fires this mode when the shipped chapter
number equals the active phase doc's `**Halfway chapter:**` field
(`arcs/<arc-slug>/phase-NN.md`, located via `chapter-pipeline.md`'s
chapter→phase mapping). It runs inside the normal health audit — the
verdict lands in `audit/health.md` rows tagged `BIBLE` and is echoed
into the phase doc as a `## Drift gate — ch.NN` note.

**Audit (all four checks mandatory):**

- **Exit reachability** — is the phase's `## Exit State` still
  reachable from drafted reality? Check the state-table item by item:
  planned gains arrived, planned losses happened, planned knowledge
  states hold, positions/possessions on track.
- **Reveal schedule** — are the phase doc's `## Reveals & Setups`
  declarations still on schedule inside the phase's chapter range?
  A reveal due in the back half with its setup still unplanted = flag.
- **Shape-spread** — does the phase's shape-map intent still hold for
  its remaining chapters (any macro-form already at its budget cap)?
- **Direction check** — each main character's phase-direction row
  (direction-ledger): striving or stalled this half-phase?

**Verdicts (exactly one, written + dispositioned):**
- **on-course** — continue.
- **drifted** — the exit is still reachable but the line wandered;
  the next chapter-planner runs must re-aim — file the re-aim note in
  the phase doc AND as a brief-line the director must carry into the
  next chapter brief.
- **broken** — the exit state is unreachable → unlock the phase and
  re-plan it (phase-planner Core Loop step "re-plan on fresh canon");
  flag all downstream phases per phase-planner Rules §6. A broken
  phase discovered at halfway is cheaper than one discovered at the
  closer — never soften a broken verdict to protect the plan.

## 3. Health Report

**Persistence:** save every report to `story-bible/health-reports/ch-NNN.md`
(the chapter the story just reached). chapter-planner reads the latest report
in its mandatory pre-planning load — the Top 3 Priorities and flagged issues
feed Wave 0's owed-beats list. Always write the file, even when the report is
delivered in chat.

```markdown
# Story Health Report — Chapter [X]

## Overall Health: [Excellent / Good / Fair / Poor / Critical]

## Pacing: [verdict — Excellent / Good / Fair / Poor / Critical]
- Tension curve: [assessment]
- Rest points: [assessment]
- Hook density: [assessment]
- Pacing variety: [assessment]
- Arc pacing: [assessment]
- Issues: [list]
- Recommendations: [list]

## Characters: [verdict — Excellent / Good / Fair / Poor / Critical]
- Screen time: [assessment]
- Development: [assessment]
- Consistency: [assessment]
- Neglect: [assessment]
- Issues: [list]
- Recommendations: [list]

## Threads: [verdict — Excellent / Good / Fair / Poor / Critical]
- Open threads: [N] — [healthy / too many]
- Overdue threads: [N] — [healthy / concerning]
- Forgotten threads: [N] — [healthy / concerning]
- Resolution rate: [assessment]
- Issues: [list]
- Recommendations: [list]

## Reader Engagement: [verdict — Excellent / Good / Fair / Poor / Critical]
- Emotional variety: [assessment]
- Memorable moments: [assessment]
- Cliffhanger strength: [assessment]
- Information flow: [assessment]
- Issues: [list]
- Recommendations: [list]

## Structure: [verdict — Excellent / Good / Fair / Poor / Critical]
- Arc structure: [assessment]
- Arc transitions: [assessment]
- Timeline: [assessment]
- World consistency: [assessment]
- POV consistency: [assessment]
- Issues: [list]
- Recommendations: [list]

## Theme: [verdict — Excellent / Good / Fair / Poor / Critical]
- Theme presence: [assessment]
- Theme consistency: [assessment]
- Theme evolution: [assessment]
- Theme integration: [assessment]
- Issues: [list]
- Recommendations: [list]

## Top 3 Priorities
1. [Most urgent issue] — [recommended action]
2. [Second most urgent] — [recommended action]
3. [Third most urgent] — [recommended action]

## What's Working Well
- [Strength 1]
- [Strength 2]
- [Strength 3]
```

## 4. Chaining

After health assessment, suggest:
- (a) "Fix the top priority issue?" → route to the relevant skill
- (b) "Plan the next arc to address pacing issues?" → arc-planner
- (c) "Check a specific chapter for consistency?" → Consistency Check
- (d) "Run the optimizer to improve the forge?" → Forge Optimizer

## 5. Rules

- Always read the tracking documents — don't guess about story health
- Always prioritize issues by reader impact — what affects the reader most is most urgent
- Always note what's working well — the author needs to know what to keep doing
- Always give actionable recommendations — "fix pacing" is useless; "add a rest chapter after Ch.47" is actionable
- If the story is healthy, say so — don't invent problems to seem useful
- If the story is in trouble, be honest — sugarcoating doesn't help the author
- Track health over time — a single report is a snapshot; trends are the real signal
