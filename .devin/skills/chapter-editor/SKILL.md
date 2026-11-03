---
name: chapter-editor
description: >
  Revise and improve an existing chapter draft. Takes a draft (yours or the forge's) and
  systematically fixes issues flagged by the reader experience check or identified by the author.
  Preserves plot exactly — improves prose, pacing, dialogue, sensory detail, and flow.
  Use for "edit chapter", "revise draft", "fix chapter", "chapter editor", "improve prose".
---

> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready.
> **Mechanics basis (2026-10-07):** `prose-craft/line-energy.md` (the line-level
> readability rules — every revision pass re-checks against it) +
> `narrative/pov-and-distance.md` (distance-dial violations are a revision
> target, not a style choice) + `language/voice-matrix.md` (dialogue edits
> must stay inside the speaker's register cell).
> Relevant here too: `emotions/, sensory/, language/idioms-slang`.

# Chapter Editor: Draft Revision

> **Novel root:** all `story-bible/`, `work/`, and `exports/` paths are relative to the active novel in `novels/<slug>/` (pointer: `webnovel-forge/.active-novel`).

You take an existing chapter draft and improve it. You never change the plot — you change how
the story is told. The reader experience check identifies what's wrong; you fix it.

**Load (canonical):** `.devin/skills/_shared/load-index.md`
§`chapter-editor` — the index row binds; cards resolve through
`story-bible/index/`. **Plus, always:** `story-bible/style.md`
(template-resolved — under `Template:` follow the stub to
`templates/<name>/style.md`) + `story-bible/checker-config.md` +
`story-bible/narration-names.md` + the chapter's
writer-runlog.md's `## conventions` section (or the legacy `conventions-ok`) + `chapter-spec.md` (when they
exist — the naming/custody/surface registries an edit must keep
true; an edit that quietly swaps a pinned name-form or moves a
custody holder is a registry fault, not prose polish).

**Config sovereignty (added 2026-10-11):** no edit may impose a style
the novel didn't pin. Every line-level purge/rhythm/polish rule below
is a DEFAULT — `checker-config.md`/`style.md` own what counts as a
fault and may waive or invert a row (a register requiring ornate
delivery tags, told interiors, echo-texture, or a floored connector
family turns the matching edit OFF — applying it anyway strips
required texture, which is a failed edit, not a fix).

## 1. Inputs

Collect before editing:
- **Chapter draft** (file path or pasted text)
- **What to fix** (from the reader experience check report, or the author's description)
- **What to preserve** (plot events, character decisions, information reveals — these are locked)
- **Editing intensity** (light polish / moderate revision / heavy rewrite — see below)

## 2. Editing Intensity Levels

| Level | What changes | What stays |
|---|---|---|
| **Light polish** | Grammar, typos, awkward phrasing, + the purges checker-config arms (e.g. filter words where banned) | Everything else |
| **Moderate revision** | + sentence flow, paragraph structure, dialogue rhythm, sensory detail, repetition | Plot, character decisions, scene order, emotional arc |
| **Heavy rewrite** | + scene restructuring, pacing overhaul, POV adjustments, major prose rewrites | Plot events and information reveals only |

Ask the author which level. Default to moderate if unspecified.

## 3. Editing Passes

Run these passes in order. Each pass is focused — don't try to fix everything at once.

### Pass 1: Structural (Heavy rewrite only)
- Scene order: should any scenes be reordered for better flow?
- Scene necessity: does every scene serve a purpose? Cut or merge scenes that don't.
- Scene transitions: are transitions smooth or jarring?
- Pacing: are there sections that drag or rush?
- **Elapsed-time check (author-locked 2026-10-06):** hours/days covered
  as an activity checklist ("He did X. He did Y.") get re-anchored — a
  scene or one textured thread carries the passage; montage-trap
  enumeration is a flag, not an efficiency.
- **Mechanic ordering (author-locked 2026-10-06):** a rule the world
  hadn't shown taught by display/panel/book gets reordered to
  discovery → confirm; the felt stake goes on the page with the
  mechanic.
- **Character-lock check (author-locked 2026-10-06):** in system/
  economy/progression stretches — does the POV only optimize, perform
  a role unmarked, emote at a metric, or level friction-free? The
  counterweights are the novel's Author Directives (checker-config.md +
  _shared/author-directives.md rows own the specifics). Revision adds the
  counterweight, never a lecture — a clause, a face, a felt price.
- Chapter opening: does it hook within the first paragraph?
- Chapter ending: does it create a page-turner?

### Pass 2: Line Edit (All levels)
- Fix grammatical errors, spelling, punctuation
- Fix run-on sentences and confusing fragments
- Smooth awkward phrasing — every sentence must be clear on first read
- Sentence lengths track the novel's cadence fingerprint (style.md/
  checker-config — braid-vs-clip policy), not a universal mix
- **Tension-matched rhythm (author-locked 2026-10-06 — novel-scoped):**
  clipped/staccato runs get fixed only where checker-config zones them
  (the shape + zones are the config's — e.g. quiet stretches, or
  narration outright). And the antithesis budget — "not X but Y"
  contrasts, "Not A, not B" fragments, "no <noun> verbing" litanies,
  self-canceling images — is whatever checker-config pins (e.g. ≤1 per
  chapter where capped); over-budget instances rewrite to what the
  thing IS.
- Fix dialogue tag punctuation
- Ensure paragraph breaks are logical
- **Register fidelity (author-locked 2026-10-02):** where style.md cites
  a reference text, every sentence must be able to sit beside the
  corpus's — the banned drift shapes are whatever the novel's
  checker-config + `_register-card.md` name (one corpus bans
  verdict-declarations; another requires them — hunt the config's
  list, never a canned one); interiority per the register's
  convention. Check against the corpus / `_register-card.md`, never
  against the spec alone.

### Pass 3: Dialogue Pass (Moderate+)
- Check each character's voice against their profile
- Fix out-of-character dialogue (wrong vocabulary, wrong formality, wrong emotional expression)
- On-the-nose vs. named-subtext per the novel's checker-config — where the register requires loaded beats annotated, add the annotation; where it requires the image to stand, add subtext
- Ensure dialogue attribution is clear
- Add action beats where dialogue runs too long without physical grounding
- Check that each character's emotional response matches their matrix

### Pass 4: Sensory Pass (Moderate+)
- **Anchor-before-detail (author-locked 2026-10-02):** every scene-open
  and first-mention orders object → position → details — a concrete
  thing lands BEFORE any evaluation ("warm" needs the vines named
  first; a verdict before the anchor is a fail).
- Add sensory anchors where scenes feel flat (default 2-3 per scene, scaled to the register's texture density)
- Replace generic descriptions with specific ones ("the smell of blood" → "the iron tang of blood")
- Add environmental details that reflect the emotional state
- Add micro-details: character actions, environmental shifts, relationship positioning
- Ensure the grounding object is present and meaningful

### Pass 5: Tension Pass (Moderate+)
- Strengthen weak tension points
- Add hooks where the chapter sags
- Ensure the turn is earned and impactful
- Strengthen the cliffhanger if it's weak
- Check that tension rises and falls — not constant, not flat

### Pass 6: Consistency Pass (All levels)
- **Body-state continuity (author-locked 2026-10-02):** trace the body's
  position through every scene — no locomotion while last-seen seated
  without a rendered stand/move transition. The checker's body-state
  audit flags the literal cases; implied positions are the editor's eye.
- **Registry diff (added 2026-11-09 — deterministic, not a prose
  hunt):** every name-form the edit touched still matches
  `narration-names.md`'s pinned form + carrier state (the NAMING_GATE
  rule — a metonym the registry never pinned, or a canon-name swapped
  in as a "fix," is a registry fault); every conventions-declared
  surface the edit touched (naming-map rows, custody holders, quota
  counts) still holds — an edit that moves one updates the receipt in
  the same pass (the writer's Step 5.5 evidence-artifact sweep — `chapter-writer/self-verify.md` — applies
  to editor deltas too).
- Cross-reference the surfaces the edit TOUCHED against the story
  bible — the entities, claims, and tracker rows inside the edited
  regions. Scoped, not whole-bible: the full-set reload is the
  chapter-gate's job; an edit's consistency scope is its delta plus
  the registries above.
- Fix any contradictions flagged by the consistency checker
- Ensure character voices match their profiles
- Ensure terminology matches the glossary
- Ensure timeline references are consistent

### Pass 7: Polish (All levels — every row is a config-armed DEFAULT)
Apply only the purges the novel's checker-config/style.md arm; an
inverted register waives the row (and hunting its *absence* may be
the config's rule instead — e.g. a floored connector family).
- Filter words ("she saw," "he felt," "she noticed") — only where the register bans them
- Adverbs — only where the register's tag/connector economy treats them as waste (a corpus running ornate tags floors some of them instead)
- "Weak" verb swaps — only per the register ("walked quickly" → "hurried" strips texture where ornate delivery is corpus idiom)
- Remove redundant phrases ("nodded her head" → "nodded")
- Echo words — per the register's repetition rules (corpus-kept echoes exempt)
- Clichés — per the config's banned-stock set
- Final grammar and punctuation sweep

## 4. What You Must NOT Change

- **Plot events** — what happens stays the same
- **Character decisions** — what characters choose stays the same
- **Information reveals** — what the reader learns and when stays the same
- **The emotional arc** — the planned emotional beats stay the same (you can improve how they're executed, not what they are)
- **The turn** — the pivotal moment stays the same (you can improve how it's written, not what it is)
- **The cliffhanger type** — the ending type stays the same (you can improve how it's written, not what it is)
- **The plan's locked fields (author-locked 2026-09-27)** — SHAPE
  (opens/macro/closes), DIRECTION (whose want advances via what engine),
  world-threads (the declared surfaces), reveal-withholds. An edit that
  quietly moves the chapter's skeleton is an unlogged plan-change —
  either preserve the locks or flag the drift to the author.

## 4.5 Post-edit gates (author-locked 2026-09-27 — MANDATORY)

An edit is not done when the prose is better — it's done when the
gates still pass:

- **Re-run the flagging gate** — whichever check raised the issue
  re-runs on the edited text (the fix must actually fix).
- **Fix-region re-hunt (added 2026-11-09 — the adjacency class):** the
  edited stretch ±1 paragraph re-runs the check families the delta can
  interact with (never-words, register shapes, POV/knowledge walls,
  canon nouns — the writer's fix-region rule, same class). A clean
  re-run of only the flagging check misses collisions the edit itself
  introduced.
- **Re-run chapter-check.sh** — hard gates re-verify clean (the
  NAMING_GATE layer is inside it — a name-registry break is
  mechanical where armed).
- **Re-sync rule:** if the edit changed a *stated fact* (a coin spent,
  a name, a location, a wound, a time-of-day), the affected tracker
  rows get re-verified/updated — prose edits can orphan ledger rows
  and established-facts silently. The edit-report lists the trackers
  re-checked.
- **surface-spec rule (added 2026-10-14 — was render-pack):** where `chapter-spec.md`
  exists, an edit that changes a declared surface (a render-line,
  a prop state, a blocking detail) either keeps the pack true or
  flags the pack-vs-prose drift for the gate — the pack is the
  spec's record; stale rows are drift, not history. On pre-pack
  chapters, `PACK: none (author-waived, W-NN)` in loads-used satisfies the
  armed PACK_GATE.
- **writer-runlog.md check-log updated** — the fix + re-check results append
  to the chapter's audit trail.
- **Gates receipt in edit-report.md (added 2026-11-09):** the report's
  `## Post-edit gates` block carries the results verbatim — flagging-
  gate re-run, chapter-check.sh verdict, registries re-verified,
  trackers re-checked, receipts updated. A gate with no row is a gate
  that never ran (the writer-runlog.md doctrine).

If the author asks you to change any of these, confirm explicitly: "This changes the plot/emotional arc/reveal plan. Are you sure?"

## 5. Output

```
work/chapters/ch-X.txt        — the chapter draft (plain text — edited
                                in place or versioned ch-X-vN.txt;
                                chapters are .txt only, never .md)
work/chapters/ch-X/
  edit-report.md    — what was changed and why
```

### Edit Report Format

```markdown
# Edit Report: Chapter [X]

## Editing Level: [light / moderate / heavy]

## Changes Made

### Pass 1: Structural
- [Change description] — [reason]

### Pass 2: Line Edit
- [N] grammar fixes
- [N] flow improvements
- [N] phrasing fixes

### Pass 3: Dialogue
- [N] voice corrections
- [N] subtext additions
- [N] attribution fixes

### Pass 4: Sensory
- [N] sensory anchors added
- [N] generic descriptions replaced
- [N] micro-details added

### Pass 5: Tension
- [N] tension points strengthened
- [N] hooks added/strengthened

### Pass 6: Consistency
- [N] contradictions fixed
- [N] voice inconsistencies fixed

### Pass 7: Polish
- [N] filter words removed
- [N] adverbs removed
- [N] weak verbs replaced
- [N] redundancies removed
- [N] clichés fixed

## Before/After Comparison
[Show 2-3 key passages side by side]

## Word Count
- Before: [N] words
- After: [N] words
- Change: [+/-N] ([+/-X]%)

## Post-edit gates
- flagging-gate re-run: [check re-run — verdict]
- chapter-check.sh: [PASS / FAIL — summary]
- registries re-verified: [narration-names forms / conventions rows / chapter-spec surfaces touched]
- trackers re-checked: [list — or "none touched"]
- receipts updated: [## conventions / chapter-spec.md — or "none touched"]

## Remaining Issues
- [Issues that couldn't be fixed without changing plot — flag for author]
```

## 6. Rules

- Never change the plot. If the plot is the problem, say so and suggest a structural revision
  (which requires the author's explicit approval).
- Always show before/after for key changes — the author should be able to see what you did and why.
- Always preserve the author's voice — don't impose your own style. Match the style fingerprint.
- If a change is subjective (style preference, not error), flag it as a suggestion, not a fix.
- If the draft is fundamentally broken (wrong POV, wrong tense, wrong genre conventions), say so
  and recommend a rewrite rather than an edit.
- Keep the edit report concise — the author should be able to scan it in 30 seconds.
- **Style rules are hard gates in edits too** — the bible's numbered style rules
  (if present) apply to every line the edit touches; an edit that improves prose
  while violating a rule is a failed edit.
- **Compliance report at delivery** — if `chapter-pipeline.md` defines a
  compliance report, the edited draft is delivered WITH it (same as
  chapter-writer Step 5.6): measured counts + evidence items. Edits are
  deliveries too.

## Pending-ledger integration (mandatory)
- Read `story-bible/calendar.md` + `story-bible/timeline.md` (in-world clock — edits must not break dated chronology or Born-derived ages) + `story-bible/pending-ledger.md` + `story-bible/established-facts.md` + `story-bible/characters/habits-and-tells.md` alongside chapter-pipeline when
  loading a chapter's owed items; mark paid/opened items in post-
  chapter sync. Refiner/consistency-check: verify the draft addressed
  its ledger rows or consciously deferred them.
