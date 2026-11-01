---
name: refiner
description: >-
  Deep-refresh polish pass over a finished chapter — a second set of eyes that
  re-verifies every claim against the story bible WITHOUT trusting the writer's
  own check notes, fixes what it finds (contradictions, skill-fidelity gaps,
  internal self-contradictions, tics), and delivers a revised draft + edit
  report. Runs after the writer's checks are supposedly green; exists because
  the hand that wrote the chapter can't fully see it. Use for "refine chapter",
  "polish ch.N", "deep check", "second pass", "double-check the chapter",
  "fresh eyes".
---

> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready.
> **Mechanics basis (2026-10-07):** `narrative/` (scene/sequel, distance dial) +
> `prose-craft/` (line rules) + `language/voice-matrix.md` (register cells) — the
> refiner re-derives claims against ALL of them, not the writer's notes.
> **Knowledge basis:** the novel's `mechanics-ledger.md` (where it exists) —
> mechanism-claims re-derive against its status rows; an undiscovered
> mechanic asserted as fact is a re-verification FAIL, not a writer-note.

# Refiner — the fresh-eyes second pass

> **The image test (author-locked 2026-10-13 — hard bar, no silent
> waivers):** every entity description — plant, creature, item,
> working, place, person — must be granular enough that EVERY
> reader pictures the same image: a signature visual + exact spec
> (size/measure, color-shade, structure, behavior, distance-view)
> + quality-tells. Below-bar = FAIL at any gate. Waiving requires
> a clear author reconfirmation (explicit yes/no asked in chat),
> never implicit. Canon: `.devin/skills/_shared/image-test.md`.

## Execution contract (chapter-gate — author-locked 2026-10-04)

When run as part of a chapter audit, this checker executes as a
**hostile fresh-eyes subagent** spawned by `.devin/skills/chapter-gate/SKILL.md`:

- **Cold context** — no shared memory with the writer or other
  checkers; writer notes and prior PASSes are allegations, never
  evidence. (The refiner's core premise — the hand that wrote it can't
  see it — is exactly why it runs cold.)
- **Findings file mandatory** — every issue, however small, lands in
  `work/chapters/ch-NNN/audit/refiner.md` — schema:
  `id | line# | verbatim quote | rule | fix-direction` plus a
  `CHAPTER`/`BIBLE` tag per row. Nothing lives only in chat.
- **No flag-only findings** — every row carries a fix-direction; it
  resolves to `FIXED`, `KEEP` (deliberate + reason), or
  `FALSE-POSITIVE` (named evidence why the rule doesn't apply).
  "Minor" is not a disposition.
- **Recheck happens** — a different agent re-verifies each row after
  fixes and re-hunts the edited regions; the checker that filed a row
  never marks it fixed, and the fixer never marks it verified.
- **Independence** — never read another checker's audit file before
  filing yours; disagreement is signal.

> **Novel root:** all `story-bible/`, `work/`, and `exports/` paths are relative
> to the active novel in `novels/<slug>/` (pointer: `webnovel-forge/.active-novel`).

The writer already ran self-revision, reader-experience checks, and the
nitpicker. The draft claims to be clean. **Do not believe it.** The refiner's
job is to re-derive the truth independently — the writer's notes say what they
*checked*, not what they *missed*. This skill exists because the ch.1 pass
found three hard contradictions inside a draft whose own notes read "all
checks green."

## When It Runs

- On author request: "refine ch.1", "polish this", "give it a second pass",
  "is it really consistent?"
- Optionally before publish-prep, when the chapter is about to be locked.
- NOT a replacement for the write-time passes — it's the audit layer above
  them. If the chapter has never had its writer-side checks, say so and route
  back to chapter-writer first.

## The One Rule

**Fresh eyes, no trust.** Never rely on the chapter's writer-runlog.md / compliance
report / claimed fixes. Re-run the checks yourself. The notes are evidence of
intent, not of correctness. (Posture upgraded 2026-10-02 to the shared
hostile-verification standard: assume ≥1 fault is hiding; hunt what could
be wrong; borderline = FLAG — the author decides severity, you don't
forgive; report the hunt, not just the verdict.)

## Step 0: Setup

1. Read `.active-novel` → resolve `novels/<slug>/`.
2. Locate the live draft: `work/chapters/ch-NNN.txt` (chapter-output
   convention). The `work/chapters/ch-NNN/` folder holds chapter-spec.md, writer-runlog.md,
   edit-report.md.
3. **Snapshot before touching anything:** copy the live draft to
   `work/chapters/ch-NNN/draft-vN.txt` (N = next version number). Verify the
   copy (checksum or diff) before editing the live file.
4. Read the plan and notes — as *claims to verify*, not as truth.

## Step 1: Cold read

Read the whole chapter once, pencil down. Note first-read snags: lines you
had to re-read, moments that felt off, numbers that didn't match earlier
numbers. These gut-level flags often survive the formal passes — write them
down before the analysis drowns them.

## Step 2: Scoped bible reload

**Canonical list:** `.devin/skills/_shared/load-index.md` §`refiner` —
the index row binds; cards resolve through `story-bible/index/`.

Load the bible for exactly what the chapter touches — never the whole thing:

- **Every named character on-page:** `characters/<name>.md` (physical details,
  speech, emotional matrix) + `relationships/<name>.md` (edge values,
  palettes, unsaid topics, touch registers, agendas, soft-side pairings).
- **Every skill invoked or passive-active:** `powers/abilities/<skill>.md` +
  `powers/panel-conventions.md` (stage-fidelity ladders, signature phrasing).
- **Every location visited:** `locations/<name>.md` + relevant `maps/` cells
  (heights, distances, directions, layouts).
- **Every item/prop that matters:** `items/<name>.md`.
- **Trackers:** state-board, relationship-map, progression-log, timeline,
  **calendar.md (in-world date — all age/deadline math derives from it),**
  calendar, ledger, glossary, reveal-plan, foreshadowing, emotional-map,
  character-arcs, pov-map, chapter-pipeline, chapter-shapes, b-plots,
  callbacks, org-board, **pending-ledger, established-facts,
  habits-and-tells, direction-ledger, lookahead, world-threads** (2026-09-27 —
  the bugs live where the reload list didn't look).
  **Post-merge (2026-11-10):** these live in the five ledgers — resolve
  via `work/tools/TRACKER_MAP`; `canon-pins.md` is the touch-index
  (what the chapter surfaces), never the evidence — facts verify
  against the ledger sections, not the producer's distillate.
- **The rules:** `style.md` in full (template-resolved — follow the
  stub to `templates/<name>/style.md`) — the numbered rules are hard gates.
- `meta.md` + `blurb.md` for genre/promise sanity.

## Step 2.5: Orchestrated check passes (merged 2026-09-30)

Before the claim hunt, re-run the named checker skills **fresh** — the
refiner orchestrates them and owns the verdicts; the writer's claimed
greens are inherited evidence only:

- **consistency-check** — canon/state/knowledge/timeline per its SKILL.md
- **dialogue-check** — voice/subtext/agenda against Voice Specs +
  never-words + swap test
- **emotion-check** — depth/axes/glimpse/POV register
- **nitpicker** — the line-level micro pass (its 3-round method)
- **register fidelity (2026-10-02)** — where style.md cites a
  reference corpus: set ≥3 draft paragraphs beside ≥3 corpus
  paragraphs at line level; reconcile the checker's register-drift,
  scene-anchor, body-state, phenomenon-gravity, and devotion flags
  (they're advisories — the refiner owns the verdict). The corpus
  decides, never the spec.

Record each pass's actual output as evidence in the report — never quote
the writer-runlog.md claim. THEN the claim hunt below runs — its job is what the
named checks' framings *miss* (claim-level math, internal
self-consistency, bible-vs-bible wobbles, fidelity silence).

## Step 3: Claim extraction

Go through the draft and list every **checkable claim** — the stuff that can
be true or false:

- Numbers: distances, heights, durations, counts, coin amounts, dates, ages,
  times ("three hours of dark," "five kilometers," "twelve meters").
- Physical facts: eye color, build, handedness, what's worn/carried/hidden.
- Mechanics: what a skill does, what it can't do, what it should have done
  here.
- Terminology: every in-world term vs. the glossary's exact spelling/meaning.
- Statements about the world: procedures, prices, social rules, history.
- Claims characters make about each other: who knows what, edge-appropriate
  warmth.
- The chapter's own internal consistency: the same fact stated twice must
  agree (this is how "a month of answers" vs. "two months of answers"
  slipped through a "green" check).

## Step 4: Cross-reference — the hunt

For each claim, check against the bible AND against the chapter itself.
The categories below are where finished drafts actually fail:

### 4a. External contradictions (draft vs. bible)
- Measurements and geography (wall heights, distances, directions).
- Physical descriptions vs. character/creature/location cards.
- Terminology misuse (a "body lane" described as candle shops; a "slight"
  golem called tall).
- Mechanics: mark placement, panel fields, currency, gate procedures,
  skill costs and limits.
- Timeline math vs. calendar/timeline rows.
- Relationship states vs. edge values — a +12 edge acting like +60, an
  unsaid topic spoken without cause.

### 4b. Internal self-contradictions (draft vs. itself)
- Same quantity stated differently in two places.
- A character knowing something at scene 6 they learned at scene 7.
- Props appearing/disappearing between scenes.
- Sequence errors: an exit described with entry choreography.

### 4c. Skill fidelity — the subtle killer
Not just "did displayed skills match their stage" — but:
- **Passive skills that should have fired and didn't.** If a sense/instinct
  skill is always-on, ask at every danger beat: should it have pulled? A
  patrol three strides away qualifying for a held-breath pull is exactly
  what the card promises. Silence where the skill should speak IS a
  contradiction.
- Readouts, progress formats, and description lines matching
  `powers/panel-conventions.md` conventions.
- No skill producing output above its stage (overreach) or below it
  (undersell).

### 4d. Knowledge discipline
- POV character knows only what state-board's Knows list allows.
- No character referencing events that haven't happened.
- Reveal-plan discipline: withheld information stays withheld; planted
  teases are fine as teases (a named-but-unexplained "wall of twenty" can
  be a plant — check the reveal plan before flagging).

### 4e. The post-2026-09-27 gates (spot-check all)
The writer's stack claims these passed — re-verify independently:
- **Scene-clock:** every scene's light/activity vs the chapter's hour;
  glimpses share the host's clock (a glimpse that loses its host
  scene's hour = bug).
- **Fence-name = narrator:** each `*** X's POV ***` block's interiority
  belongs to the named character (the wrong-name-on-the-fence class).
- **Residue-bridge:** the opening acknowledges the prior chapter's
  closing state.
- **Resource audit:** every spend has a ledger row; every gain got one
  at sync; ordinals/tallies derive from the ledger not prose-memory.
- **Trait-quota:** named entities carry concrete traits at first render.
- **Comparison-abstraction:** `just like how` / `like the whole` class —
  zero where checker-config arms the ban (a didactic register may keep
  category-comparison; follow the config).
- **World-threads:** the plan's declared surfaces actually surface —
  the promised world-motion is on-page.
- **POV significance:** every POV block changed something (emotion/
  decision/action/mystery) — observational-only = flag.

### 4f. Bible wobbles (bible vs. bible)
Two canon files disagreeing with each other (e.g., a session log saying
"blank left palm" while the system card says back-of-hand). **Never silently
pick a side in the draft and never edit the bible to match the draft
without confirmation** — flag it, recommend the resolution, let the author
stamp it.

## Step 5: Polish layer

Only after correctness is settled — polish the prose, surgical and small.
The broad line-level pass is **nitpicker's job** (Step 2.5 ran it) — the
refiner's polish adds only what nitpicker doesn't own:

- **Echo hunting:** uncommon words or constructions repeated within close
  range (same rare metaphor twice in a chapter; a signature abstraction
  like "X took him" running 4×; identical image-families for the same
  entity).
- **Capped constructions:** re-run against the resolved `tics.conf`
  caps (template + `tics.local.conf`) — the caps
  count *fresh* constructions, and a draft at cap on three tics is one
  edit away from a flag.
- **Banned patterns:** whatever the novel's `checker-config.md`/`style.md`
  names — there is no default ban-list. The config owns each verdict and
  may invert it (a novel that waived named emotions still bans mood-label
  *drift* but keeps plain emotion-naming; a novel that floors a connector
  family or ornate tags keeps them — polish TOWARD the pinned register,
  never toward a generic one).
- **Named-generic-emotion count** and body-word density — the check tool
  measures these (emotion count is info-only where naming is legal);
  run it before AND after edits.
- Do NOT re-architect scenes, do NOT touch the plot, emotional arc, reveal
  timing, or cliffhanger type. If the problem is structural, say so and
  route to chapter-editor's heavy-rewrite level or back to the planner —
  that decision belongs to the author.

## Step 6: Apply fixes

- Edit the live `ch-NNN.txt` in place (it's the platform-ready artifact).
- Fix class by class, each with a reason tied to a bible reference.
- **When the draft contradicts the bible: the draft is wrong.** Unless the
  bible is stale — then flag for the author, propose the bible update with
  a changelog line, never apply it silently.
- Ambiguous-not-wrong items go in the report's "flagged, not changed"
  section — the author decides.

## Step 7: Verify the work

- Re-run `work/tools/chapter-check.sh` on the edited draft; paste the
  measured counts.
- Grep the edited file for each change to confirm it landed (and that no
  edit broke a neighboring line).
- Sanity check: every fix preserved the scene's beat — a consistency fix
  that costs the moment it lives in is a bad fix; find the cheaper wording.

## Step 8: Report

Write `work/chapters/ch-NNN/edit-report.md` (or append a version section if
one exists):

```markdown
# Edit Report: Chapter [N]
## Pass: refine (post-green second pass)
## Changes made — each with: what → why (bible ref)
## Before/After — 2-3 key passages
## Word count delta
## Measured counts (chapter-check.sh output)
## Flagged, not changed — possible issues, bible wobbles, judgment calls
## Verdict
```

Then report in chat, grouped by severity:
1. **Definite contradictions** — found + fixed (with bible refs).
2. **Fidelity/polish** — what was improved and why.
3. **Flagged for author** — bible wobbles, possible issues, judgment calls
   kept (each with a recommendation).
4. **Verdict** — consistent / minor issues / needs author decision on X.

## Step 9: Sync + log

- If any fix changed a fact a tracker recorded (a number, a term, an edge
  rendering), update the affected tracker line with a changelog note —
  most refiner fixes are draft-side and need no tracker movement.
- If the chapter-spec.md status line mentions the draft state, keep it accurate.
- Write a session log to `story-bible/session-logs/` — what was caught,
  what the first pass missed and why, what was flagged — the optimizer
  learns from what slipped through.
- Chain prompt per forge §15: offer publish-prep / next-chapter planning /
  the flagged bible fixes.

## Failure Modes

- **Rubber-stamping.** If you re-check and find nothing, say what you
  actually checked — "clean" without evidence is the disease this skill
  exists to cure.
- **Scope creep.** Fixing prose is fine; restructuring scenes is not. When
  in doubt, flag and ask.
- **Bible edits without consent.** The refiner's only bible writes are
  changelog lines on flags the author approved — never silent canon
  changes.
- **Trusting the notes.** writer-runlog.md says what was checked; it is not proof.
  A chapter that passed five checks can still be wrong about the wall.

## Pending-ledger integration (mandatory)
- Read `story-bible/pending-ledger.md` + `story-bible/established-facts.md` + `story-bible/characters/habits-and-tells.md` alongside chapter-pipeline when
  loading a chapter's owed items; mark paid/opened items in post-
  chapter sync. Refiner/consistency-check: verify the draft addressed
  its ledger rows or consciously deferred them.

## DOB audit (author-locked 2026-09-29)
Every character card must carry `Born:`; refiner verifies on-page ages equal
Born→calendar-date math. A card missing `Born:` = the refiner stops and the
card gets its date pinned (soft cues → estimates) before the pass continues.
