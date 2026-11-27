---
name: story-director
description: >
  The showrunner layer — reads the shipped state and prescribes where the
  story should go next, BEFORE the planners plan. Three zoom tiers, each
  auto-fired: the chapter brief (after every chapter's post-sync — tempo,
  cast clock, thread pressure, promise aging, diagnostics, MC-GROWTH
  prescription, BEST/WORST direction), the phase review (when the next
  chapter crosses a phase edge — slot-map + cast plan + the MC's
  stage-transition for the whole phase), and the arc compass (after the
  arc closure gate — prescribes the NEXT arc's job, spine, escalation
  tier, cast inventory, and the MC's person-change target).
  Above all three sits the growth trajectory — the novel-level
  person-ladder (arcs/growth-trajectory.md) that pins who the MC
  is becoming across the whole book; arc compasses confirm its
  rungs, they don't invent destinations.
  MC growth is a director-owned lane: the director prescribes WHICH
  growth beat each chapter owes (lane/beat-type/stage-vector), which
  stage-transition each phase delivers, and who the MC becomes each
  arc — the trackers record backward, the director prescribes forward.
  Artifact audit mode judges whether a card/file/plan is sufficient
  for what the story will demand of it (SUFFICIENT/THIN/WRONG/
  OVERBUILT verdicts with owning-skill routes) — and can escalate to
  CARD-SPEC (a required-field + acceptance test the owning skill must
  satisfy) or a correction-order on WRONG verdicts; the fixed card
  re-audits before it counts as done. Skill audit mode does the same
  for the forge skills themselves — demand-driven template checks
  (forge-optimizer does usage-driven ones).
  When a new character is needed it files the full new-face spec
  (age/class/status/proximity/meet-vector/needs/voice-band/exit).
  chapter-planner Wave 0 and arc-planner consume the brief as their
  opening position. Every run first refreshes
  story-bible/prose-window.md — a hostile fresh-eyes subagent's read
  of the last ~5–10 shipped chapters' ACTUAL prose (Step 0.5), the
  felt-progression/sameness/dead-band evidence trackers can't carry —
  mandatory input to the engines and to chapter-planner.
  Use for "what next", "what should ch.N be",
  "director", "pacing advice", "when do we add a character",
  "is this arc/phase working", "what should the next arc be",
  "mc growth", "character development plan", "growth trajectory",
  "who does the mc become".
---

> **Contract header (added 2026-11-10):** this file is a PROCEDURE — inputs,
> steps, filed outputs, hard gates. Doctrine (why the steps work) lives in
> `reference-library/` and `.devin/skills/_shared/` — cite it, don't paste it.
> A rule that accretes here without an enforcement row in AGENTS.md's gate
> contract is a convention — name it so or delete it (the new-rule protocol).


> **Reference library:** `story-craft/` is this skill's shelf —
> `chapter-types.md` (the type-set + best/worst rubric),
> `pacing-and-tempo.md` (cadence laws + flag taxonomy),
> `cast-timing.md` (cast classes + injection windows + the NEW-FACE SPEC),
> `arc-shapes.md` (position read + slot weighting + stocked arc templates),
> `reader-promises.md` (promise health + cliffhanger expiry),
> `direction-diagnostics.md` (the ten novel-illnesses),
> `plot-moves.md` (the move bank + challenge protocol — how the
> director generates concrete alternatives, not just flags),
> `thread-generators.md` (the invention shelf — thread taxonomy,
> twist bank, pressure sources, addition arithmetic, generator
> protocol — how it proposes NEW plot/characters/enemies/locations),
> `character-growth.md` (the internal-arc grammar — lanes, stage-ladder,
> earn-rules, cadence laws, flag taxonomy, prescription grammar —
> the MC-growth engine's shelf).
> **All nine are loaded every run** — the brief's quality is the shelf's.

# Story Director — read state → prescribe direction → ask → planner

> **The image test (author-locked 2026-10-13 — hard bar, no silent
> waivers; waiving needs an explicit author reconfirmation, never
> implicit):** canon: `.devin/skills/_shared/image-test.md` — every
> entity description must be granular enough that EVERY reader
> pictures the same image. Below-bar = FAIL at any gate.

> **Novel root:** all paths relative to the active novel
> (`novels/<slug>/`, pointer: `webnovel-forge/.active-novel`).

The forge's other skills *execute* — they plan what you choose, write
what you plan, check what you write. This skill *judges*: it reads
where the story actually is and prescribes what it needs next. It is a
director, not a dictator — it presents the case, the options, the
marked recommendation, and the worst move; **the author decides**.

## The zoom ladder — who owns what

| zoom | trigger | output | consumed by |
|---

---|---------|--------|-------------|
| **chapter** | auto — every post-gate sync | next-chapter brief | chapter-planner Wave 0 (hard constraints + card implications bind the spec) |
| **phase** | auto — next chapter crosses a phase edge; **and before phase-planner opens any phase's waves** | phase review + slot-map | phase-planner (mandatory opening position) + boundary chapter's brief |
| **arc** | auto — after arc closure gate (arc-planner Step 5) | arc compass: the next arc's job | arc-planner (whole-arc plan) |
| **novel** — the person-ladder | auto — before arc-1's compass (rides the foundation window); re-verified at every arc compass | `arcs/growth-trajectory.md` — who the MC becomes across the book | every arc compass (confirms its rung, never invents) |
| **series** | never — owned by series-planner | — | the compass's residue feeds it, the director doesn't plan volumes |

**The growth mirror (author-requested 2026-10-08):** each zoom tier
carries an MC-growth answer — the chapter's *beat* (which lane
evidences), the phase's *transition* (which arc-stage it moves him
through), the arc's *traverse* (who he becomes — the lie's journey),
and the book's *trajectory* (the destination every traverse steers
toward — `arcs/growth-trajectory.md`, the person-ladder mirroring
`arcs/trajectory.md`'s plot ladder). The growth trackers
(`growth-ledger.md`, `character-arcs.md`,
`arcs/<arc>/character-growth.md`) record backward; the director
prescribes forward — a growth prescription is part of every brief,
not an optional note. **A rung without a ladder is drift:** a compass
prescribing a traverse with no trajectory behind it is inventing a
destination — file the ladder first, then confirm the rung.

## When it fires

- **Auto — chapter tier (default):** after every chapter's post-sync /
  chapter-gate — produce the next-chapter brief. Filed to
  `story-bible/director-brief.md`; **chapter-planner may not start
  Wave 0 without it**.
- **Auto — phase tier:** when the next chapter crosses a phase
  boundary, run the phase review *before* the chapter brief's usual
  shape — the phase readout is part of that boundary chapter's brief.
  **It also fires before phase-planner opens a phase's design waves**
  — a phase plans inside its phase review (slot-map, cast plan,
  growth shape, span audit) or not at all. Also on demand ("phase
  review").
- **Auto — arc tier:** immediately after the arc closure gate writes
  `closure-report.md` — run the arc compass. The next arc's planning
  (arc-planner) consumes the compass section as its opening position —
  **arc-planner may not start without it**. Also on demand mid-arc
  ("what should the next arc be" — reads trajectory + residue,
  prescribes without waiting for closure).
- **Auto — trajectory tier (the person-ladder):** `arcs/growth-
  trajectory.md` is filed before arc-1's compass runs — a new novel
  files it inside the foundation window (the world-design and the
  person-ladder are judged in the same pass) — and **re-verified at
  every arc compass** (the compass confirms the next rung, or revises
  the ladder with a changelog line — never steers off it silently).
  Re-fires on foundation changes that move the person. Also on demand
  ("growth trajectory", "who does he become").
- **Cast audit:** standalone on "who's overdue / do we need a new face /
  is X earning their slot" — the cast-clock readout alone.
- **Artifact audit (author-requested 2026-10-08):** standalone on "is
  this card/file/plan ready?" or "what does X lack" — the sufficiency
  mode (see below). Also auto-fires inside phase/arc reviews for
  every entity the upcoming span depends on.
- **Skill audit (meta — author-requested 2026-10-08):** standalone on
  "audit this skill / is this forge producing deep-enough output" —
  and auto-triggered when the same MISSING finding recurs across
  artifact audits (the template's gap, not the card's).
- **Auto — foundation tier (the widest zoom):** before arc-1 planning
  on a new/rebuilt novel, and re-fires whenever a foundation element
  changes or a verdict ages — the "can this book be top-1% at all"
  audit: world design, power design, starting location, neighbors,
  enemies. Filed as `story-bible/foundation-audit.md`.
- **Auto — the creation gate (author-locked 2026-10-08 — every card,
  both directions):** before any forge creates an entity card the
  director files a **creation directive** (what it must be, the
  mediocre default it must beat, the load it must carry); after the
  forge locks it, the director **audits the card** (Blueprint Bar +
  Excellence Bar + fit-to-directive). A card is canon-pending until
  its audit passes. Applies to every tier — character, creature,
  flora, item, location, org, ability, structure, system card.
  Delegation compresses the *building*, never the *judging*.
- **On demand:** "what's the best direction right now" — the brief at
  whichever zoom the question sits.

## Step 0 — The Director's Load (declare literally, like the writer's)

**Canonical list:** `.devin/skills/_shared/load-index.md` §`story-director`
— the index row is the binding list; this block renders it. When the
bible adds a mandatory file, the INDEX updates, never this skill — a
list disagreeing with the index is a drift bug to file. Span-card
manifests resolve through `story-bible/index/` (the registry), never
by inventing lists.

```
LOADED: state-board.md · chapter-summaries (last ~5) ·
  prose-window.md (the fresh-eyes prose read — Step 0.5 refreshes
  it BEFORE this load completes; a missing/stale window blocks the
  engines) ·
  director-state.md (tempo log + cast clock + promise board) ·
  pending-ledger.md · lookahead.md · direction-ledger.md ·
  growth-ledger.md · character-arcs.md · arcs/<arc>/character-growth.md ·
  arcs/trajectory.md + arcs/growth-trajectory.md (the ladders — plot
  & person; arc-tier runs verify the rung) ·
  reveal-plan.md ·
  emotional-map.md · relationship-map.md · chapter-shapes.md ·
  calendar.md + timeline.md · progression-log.md · foreshadowing.md ·
  meta.md + blurb.md (the reader contract) · materials-ledger.md
  (its own per-span entity-depth inventory) · world-threads.md ·
  story-bible/index/INDEX.md (the card registry — span manifests
  resolve through it) · arc/phase plan ·
  the latest work/chapters/*/audit.md TALLY +
  story-bible/grades.md (when it has rows — feeds the brief's
  grade line) · director-notes.md (the private playbook —
  load it, learn from it, update it) · card-audit.md /
  foundation-audit.md / design-gate.md (SPAN-conditional — its own
  filed audits + the premise gate's verdict; its fix-orders are
  director-owned work-orders) · reader-signal.md (if exists — the
  external gradient: real-reader loves/complaints/confusions feed
  prescriptions; an open confusion row >2 chapters is clarity debt) ·
  reference-library/story-craft/* (all nine) ·
  reference-library/narrative/serial-craft.md §5–§7 (arc & long-run
  structure + LitRPG/system conventions — the director holds these
  shelves per that file's use-pattern) ·
  reference-library/design/editorial-diagnosis.md (the judgment layer —
  the missing-material table, the five-gate bar, the prescription
  grammar; loaded EVERY run, added 2026-10-09) ·
  reference-library/design/* (per entity-class doctrine — loaded when a
  commission or audit touches that class)
+ SPAN CARDS (arc/phase runs — mandatory, author-flagged 2026-10-08):
  every entity card the span touches — the actual cards, not an
  audit's verdicts: each character appearing, each location stood in,
  each power/structure used, each creature/flora/item surfaced.
  Trackers say what happened; cards say what the page can afford.
  A prescription written off verdicts alone is a hands-off boss.
SHAPE: <the proposed next-chapter type being considered>
```

If `director-state.md` is missing, create it (first run: bootstrap the
tempo log from chapter-summaries + chapter-shapes; cast clock from
greping names across `work/chapters/*.txt`; promise board from
pending-ledger + foreshadowing + chapter-close pulls).

## Step 0.5 — The prose window (mandatory — author-locked 2026-10-09)

Trackers record what the story *did*; they cannot record what the last
chapters *felt like to read*. Before the engines run — at any zoom
tier — the director refreshes `story-bible/prose-window.md`: a hostile
fresh-eyes subagent's read of the ACTUAL PROSE of the recent window.

**Spawn:** a fresh-eyes subagent, cold context, never-trust posture.
It reads `work/chapters/ch-*.txt` for the window — the **last 5
shipped chapters minimum, up to 10** (early novel: all shipped
chapters; an in-flight draft is excluded) — and NOTHING else before
forming its verdict: no trackers, no summaries, no
prior window read. The text is the evidence; disagreement with the
ledgers is signal, not error. After the verdict is formed it may read
the existing file solely to carry its `## History` forward.

**What it hunts — the evidence trackers can't carry:**

- **Felt progression** — per chapter: what actually changed *on the
  page* for the reader. Not what any ledger claims happened — what a
  reader would say moved.
- **Sameness** — repeated beat-classes, scene shapes, sentence-moves,
  opening/closing shapes across the window *as experienced*, not as
  logged.
- **Genre-stock scan** — which beats a hundred other novels also
  wrote: each flagged beat names the stock version (the kneeling-
  crowd-meets-god tableau, the montage-religion, the mysterious
  sealed door) and whether the render escapes it or sits inside it.
  GENERIC in the window = the brief's mediocre-default flag
  pre-staged.
- **Per-character felt** — every named face in the window, one line
  each: landed as a person or as a function — vivid / serviceable /
  wallpaper / missing — plus fuse-risks (two faces a tired reader
  could merge). Evidence: `ch:line`, never a card claim.
- **Dead bands** — where a reader would skim: `ch:line` cites + why
  the band drags.
- **Promised-not-felt** — prose gesturing at movement, depth, or
  tension that doesn't land; a thread a tracker may log as paid that
  the page did not actually pay.
- **Register flatness** — emotional variance across the window as
  read, not as mapped.
- **Carried pressure** — what the window leaves the reader actively
  holding (open questions, wants, dreads) — the next chapter's
  inherited load.

**Verdict — exactly one, evidence-cited:** `PROGRESSING` /
`STALLING` / `DRIFTING`. Every claim carries `ch:line` or a quoted
passage; "the prose feels flat" with no cite is not a finding.

**Register reconciliation (added 2026-10-11):** the window read stays
cold — but cold also means blind to what the register *requires*.
After the verdict is formed, any register-flavored row (sentence-move
sameness, "register flatness," braided/interior repetition, tag or
connector texture, didactic naming) gets reconciled against
`style.md`/`checker-config.md` + the register-card before it becomes
evidence: repetition of a corpus-mandated texture is register
*fidelity*, not sameness; flatness judged against a register the
novel doesn't run is a wrong baseline, not a finding. The window file
marks reconciled rows `register-checked: kept | dropped-as-fidelity`;
only surviving rows feed the engines and the brief. Felt-experience
rows (dead bands, promised-not-felt, carried pressure) need no
reconciliation — a bored reader is evidence regardless of register.

**File format** — living file, current read on top:

```markdown
# Prose Window — read <date> · window ch.X–ch.Y
## Verdict: PROGRESSING / STALLING / DRIFTING
<one line — what the window leaves the reader still waiting for vs.
what it delivered>
## Felt progression (per chapter)
| ch | reader-visible change | felt Δ | note |
## Sameness scan
## Genre-stock scan
| beat | the stock version | escaped it? | evidence |
## Per-character felt
| face | landed as | evidence | note |
## Dead bands
## Promised-not-felt
## Register across the window
## Carried pressure — what the reader is holding
## History
| date | window | verdict | top flag |
```

**Consumers (mandatory):** the director's engines (E7 reads a
STALLING/DRIFTING verdict as illness evidence even when the tracker
scan is clean; the brief's State read cites the verdict) and
chapter-planner Wave 0 (dead-band/sameness flags constrain the
Wave 0.5 shape pick and the beat-class variety rule).

**Freshness rule:** if `prose-window.md` is missing or its window does
not cover the last shipped chapter, spawn the reader before the
engines — never brief on a stale window. Report-only: the reader never
edits chapters; it files evidence, the director prescribes.

**Mechanical verification (added 2026-10-11 — director artifacts are
audited like writer artifacts):** `chapter-check.sh`'s cite layer
verbatim-verifies every quoted span in `prose-window.md` against the
shipped-chapter pool, and a `(N:LINE)` cite must sit on the cited line
— the window's quotes are its product, so write real ones or write
paraphrase unquoted. `WINDOW_GATE` fails a chapter check when the
window is missing, stale (coverage or timestamp), or verdict-less;
`BRIEF_GATE` fails when `director-brief.md` is absent or its `for
ch.N` target lags the chapter under check; pipeline-integrity H10
re-derives the brief's provenance claims (TALLY counts, tracker
rows, window verdicts) and the window's verdict-vs-evidence fit.
Filing evidence that can't be re-derived = filing fiction.

## The engines (run all nine, in order)

**E1 — Tempo read.** Tag each shipped chapter with its type
(`chapter-types.md`) in the tempo log. Check the cadence laws:
three-in-row, spike-spike, hook cadence, cooldown-metabolism.
Emit flags (FLATLINE / NUMB / DRIFT / etc.).

**Pace dial (author-ruled 2026-10-10; re-sourced 2026-11-12):** read
each shipped chapter's declared `**PACE:**` dial (from its
chapter-spec — a declaration; nothing measures it numerically
post-hoc) beside the prose-window's evidence (dead bands, sameness)
— into the tempo log
beside its type tag. The dial (1–3 fast ·
4–6 webnovel · 7–9 slow burn · 10 slice-of-life) reads against
`contract.md`'s band (the band lives in the novel's contract —
never hardcode it here). A **band+1** read is rare-case only
(declared emotional chapter) — an undeclared band+1 = watch-flag
the brief carries a tempo-correction note; **two consecutive ≥
band+1 or any ≥ band+2 = PACE-FLAG** — the next brief's pace
prescription MUST name the up-tempo correction **in measured-mix
units** (raise density to ≥X/1k · cut T-share below Y% · a
moved-up deadline as the event-supply, not a mood) the same way a
starved-tag streak forces a paying chapter; ≥ band+3 adds a
critical drop-flag. Under-band is informational; a streak of
far-under-band pulse chapters earns the same cooldown check the
cadence laws run.

**The material check (added 2026-10-11 — pace is designed, not
hoped):** E1 doesn't end at reading the last dial — it prescribes
the next one. Using `pacing-and-tempo.md` §pace-budget (+ the deep
doctrine in `story-craft/pace-craft.md`): the target dial converts
to a P-event budget at the planned word count, then the owed
material (E2 due threads + E3 promise-board payments + E6
progression beats + E8 growth beats + E9 material + **the
payout-drought ledger** — chapters-since-last-payout per currency
power/plot/relation/world/competence; a currency past cap is owed
supply AND demand) is counted at 1–2 P-events each. **Supply <
need = PACE-THIN** — the brief's prescription must name the fix
(lower the dial / pull a thread forward / split the chapter /
pay the droughted currency). **Supply > ~2× need = PACE-STUFFED**
— defer or split. A chapter prescribed more dial than its material
feeds is a treadmill at plan price.

**The delta rule (2026-10-11 — pace-craft P-2 MOTION):** the
prescription also names the chapter's owed **irreversible change**
(`[P+]` — what can't be undone/unsaid/unlearned). A direction with
no candidate irreversible is a connective-tissue direction — say
so and pick the split/merge lever instead of dressing a void.

**The phase-debt read (added 2026-10-11 — the span-level event
audit):** E1 also counts the ACTIVE PHASE's remaining obligations,
not just the next chapter's. From the phase plan's spine table +
promise board + the phase's job-requirements: **owed events
remaining** (spine rows unfilled · promises due inside the span ·
job-requirements not yet landed · the phase's owed `[P+]`s) ÷
**chapters remaining** = required event-load per chapter. Verdict
against the prescribed dial's budget:
- **covered** — the span's material fills its remaining road.
- **PHASE-THIN** — owed < needed: the phase is running out of
  material before it runs out of chapters → the brief names the
  supply source — pick the TYPE by the gap's shape, then the event
  from the owning bank's own yield/selection tables (never "add
  events," always WHICH event):
  a due thread pulled forward · a dormant card/specter activated
  (cast-clock cold rows are event-supply) · an event-type from
  `reference-library/power-systems/conflict-taxonomy/` (yield-class
  fits the gap — a 2-ch gap takes a burst, a 6-ch gap a sustained;
  preconditions + system-shape gate apply) · an edge-event from
  `reference-library/relationships/relationship-taxonomy/` (when
  the thin span is relation-shaped — the bond ladder's rung gates
  which types are legal) · a comedic type from
  `reference-library/story-craft/comedy/` (a breather-with-yield;
  the carried-pull law applies) · an org-event from
  `reference-library/org-craft/` (institution-shaped gaps — the
  domain file by org type, the event by yield-class + scale-ladder
  tier) · a move-bank injection from `plot-moves.md` (beat-scale
  plays inside a scheduled event) · a droughted currency paid.
- **PHASE-STUFFED** — owed > capacity: the phase owes more events
  than its remaining chapters can carry → escalate NOW: re-spine,
  extend the span, or compress delivery — the last-chapter-cram is
  caught two chapters early, not at the closer.
The brief's State read carries the ledger line:
`span-debt: <K owed / N chapters left — named list> → <verdict>`.

**E2 — Thread pressure.** pending-ledger rows due ≤ +2 chapters =
HIGH pressure; lookahead blockers for the next chapter = HARD
constraints; foreshadowing rows past their window.

**E3 — Promise board.** Refresh `director-state.md`'s promise board:
open promises, age, last touch, state. OVERDUE rows press hard;
invested rows need per-phase progress beats.

**E4 — Cast clock.** Every named character's last on-page chapter +
class. Emit DECAY / UNREINFORCED / FLOOD / ORPHAN / OVEREXPOSED /
SPECTER flags per `cast-timing.md`.

**E5 — Register coverage.** Which emotional registers the last ~4
chapters touched vs the six-register wheel. STARVED flags for
neglected registers.

**E6 — Progression budget.** From progression-log + genre cadence:
advancement beats owe ~every 3–5 chapters; earn-before-spend rule;
name the spend ceiling for the next chapter ("one skill-level OR one
capability reveal, not both").

**E7 — Diagnostics.** Run `direction-diagnostics.md`'s illness table
against the trackers **and `prose-window.md`** — a STALLING/DRIFTING
window verdict is an illness signature even when the tracker scan
reads clean (felt-stall is the reader's middle sag, whatever the
ledgers say); cite window rows as evidence lines. Every hit gets
evidence + a prescription line. **Streak escalation (v2.0,
2026-11-11):** ≥2 consecutive STALLING/DRIFTING verdicts is a named
escalation IN the brief (`## Engagement flag — <streak>: <the
prescription>`) — the author sees the felt-signal trend, not just
the dispositions.
Also read **arc position** (`arc-shapes.md`): slot % → what this slot
demands.

**E8 — MC growth read.** Read the growth stack: `growth-ledger.md`
(lane cadence — the ≤2-hold rule), `character-arcs.md`'s MC row
(current stage, last-moved), `arcs/<arc>/character-growth.md` (the
designed targets — the lane-wise direction the arc owes). Assess:
which lanes are starved, whether the current stage is stalling, and
whether the chapter can owe a beat that *advances* vs merely
*sustains*. Emit flags per `character-growth.md`'s taxonomy —
**HOLD-LIMIT / LANE-STARVED / STAGE-STALL / UNEARNED / OFF-PLAN /
FLAT**. The chain runs upward — the chapter's beat serves the phase's
transition, the transition the arc's traverse, the traverse the
ladder's rung (`arcs/growth-trajectory.md`); a beat that serves no
rung is OFF-PLAN even when locally earned, and at arc zoom the flags
extend to **NO-TRAJECTORY** (no ladder filed — the destination is
unpinned; file it before prescribing traverses) and
**TRAJECTORY-DRIFT** (compasses steering the person off the pinned
ladder without a changelog revision). Then prescribe the next chapter's growth spec in the
prescription grammar (`LANE + BEAT-TYPE + STAGE-VECTOR` — e.g.
"direction-lane / consequence-beat / Crack-ward: a plan fails because
he trusted kindness — cost must be real"). If no designed growth
direction exists (flat MC), the flag is FLAT — prescribe the design,
not a beat. **Growth is a director-owned lane:** the trackers record
backward; E8 prescribes forward.

**E9 — Material & ambition read (added 2026-10-09 —
`design/editorial-diagnosis.md`).** E1–E8 measure *coverage*; E9
measures *enough-ness and height*. Two halves, every run:

- **Material sufficiency** — run the missing-material table against
  the next chapter/span: does it carry a live colliding want, an
  antagonist with a move (not a waiter), a thread to alternate
  against, a closing door, an open question with pressure? A span
  that would produce a competent-but-dead chapter gets flagged
  **MATERIAL-THIN** — and the fix is a *commission*, not a patch:
  name the missing FUNCTION (a second opponent pressing the
  unpressed fault line; a B-plot mirroring the theme; a face for the
  abstract pressure), its owning forge, and the scene it must serve.
  New characters/threads/pressures are legitimate director
  prescriptions — the missing-function argument, not scope creep.
- **The ambition bar** — the five gates (legibility → mechanics →
  heat → necessity → ambition). A direction whose best execution is
  adequate fails at G5 — the Glass test: *would this plan,
  perfectly executed, produce a chapter a discerning reader
  remembers?* Sound-but-small prescribes re-scoping (bigger stakes,
  deeper opposition, a second colliding desire), never a polish
  list. The inverse flag is **SAFE** — a plan with nothing fragile,
  strange, or could-fail in it is a diagnosis, not a pass.
  Verdict ladder: STRONG / WORKABLE / INSUFFICIENT-MATERIAL / WIPE —
  INSUFFICIENT-MATERIAL and WIPE block the planner's waves until
  the commission lands or the author overrules. **The bar is
  world-class-or-argued: "adequate" is a failure verdict phrased
  politely.**

## The Brief (output spec)

File to `story-bible/director-brief.md` — living file: current brief
on top, `## History` below (one compact row per past brief).

```markdown
# Director Brief — for ch.<N+1> (filed <date>, after ch.<N> gate)

## State read
<one paragraph: where the story actually is — arc position, tempo
streak, pressure posture, the reader's last meal> — plus the
**grade line**: `last author grade: B (ch.6)` or `ungraded` — the
only quality mark a chapter can carry, author-issued and optional
forever — plus
the **window trend** (v2.0): the last ≥2 prose-window verdicts cited
(e.g. "window: PROGRESSING → STALLING") — the streak is the
engagement time-series, owed-beats evidence, not a footnote.

## BEST direction — ★ <type+modifier, one line>
<the case in 3–5 lines: which pressures it pays, which flag it clears,
which hunger it feeds, why now>

## WORST direction — ✗ <type, one line>
<the failure shape in 2–4 lines: which law it breaks, which promise
it starves, what the reader feels instead>

## Direction options
| # | direction (chapter-type + content aim) | pays | risks | verdict |
|---|----------------------------------------|------|-------|---------|

*The `pays` column is contract-mapped (author-ruled 2026-10-10): each
direction names the `contract.md` rows it delivers — the tag(s) or
promise-row it pays on-page — never freeform flavor. A direction that
pays no contract row is the WORST-direction candidate, not an option.*
| A | … | … | … | ★ recommended |
| B | … | … | … | strong alt |
| C | … | … | … | viable if X |
| D | … | … | … | weak — why |
| E | … | … | … | ✗ worst — why |

## Material & ambition verdict (E9 — added 2026-10-09)
VERDICT: STRONG / WORKABLE / INSUFFICIENT-MATERIAL / WIPE
<one line: which gate the direction tops out at + why>
COMMISSIONS (if any): <missing function → owning forge → the scene it
must serve — e.g. "a rival who wants the same floor-seed by honest
means → character-planner → ch.N's market beat". An
INSUFFICIENT-MATERIAL verdict means the planner cannot wave until
these land or the author overrules.>
<The BEST/WORST cases above follow the note grammar — REACTION (the
reader-experience data) → DIAGNOSIS (the structural cause) →
CONSTRAINT (what any fix must satisfy); a sketch may follow, demoted
as one path among others.>

## Cast clock — flags
<flagged rows only: who decays, who floods, who's an orphan, specters>

## New-face call
<if none needed: "none — current cast covers the needed functions">
<if needed: the FULL NEW-FACE SPEC from cast-timing.md — function,
why-now, age/Born, class/edu→voice band, status/leverage, power vs MC,
proximity, meet-vector (who initiates, what each wants, what could go
wrong), needs/lie/wound, pressure profile, agenda + unsaid, reader-
role, exit plan, thread-knots, name-state — possibly 2–3 variants with
a marked pick>

## Progression budget
<what this chapter may spend: e.g. "capability reveal yes, level no —
the lv2 ding is reserved for the floor-buy" + what must be earned first>

## Pace prescription (added 2026-10-11 — pace is prescribed, not hoped)
<target dial N · `band: <quoted verbatim from contract.md> @<changelog
date>` · budget: ~X P-events at ~Y planned words (≈X/1k) · T-share ~Z%
· pressure ~P pulls/1k · elapsed ~H story-hrs · the owed `[P+]`
irreversible: <named> · material supply ~M P-events (E2+E3+E6+E8+E9
+ drought ledger) → verdict: **covered / PACE-THIN** (the fix named:
lower the dial / pull <thread> forward / split the chapter / pay
<droughted currency>) **/ PACE-STUFFED** (defer <material> or split).
If a PACE-FLAG is armed, the correction names its lever in
measured-mix units — supply lever (more P-events) / pressure lever (a
clock, a withheld verdict) / tempo lever (compression of a segment)
/ mode lever (compressed sequels) — "raise density to ≥X/1k" is a
prescription; "make it faster" is not.>

## MC growth — the chapter's owed beat
<E8's read: current stage + lane status + which lane/beat-type/stage-
vector the next chapter owes — the prescription grammar, e.g.
"direction-lane / test-beat / Pressure-ward: his kindness works and
he's relieved — evidence beat, no cost yet". If a transition is
prescribed, name the required payment already-armed or owed. Flags
(HOLD-LIMIT / LANE-STARVED / STAGE-STALL / UNEARNED / OFF-PLAN /
FLAT) land here with their evidence lines. Plus the ladder position
in one line — which rung the beat climbs (arc N's traverse, stage
X→Y per `arcs/growth-trajectory.md`) — so the prescription visibly
serves a destination, not just a cadence.>

## Promise board — pressure sort
<top 5 rows: promise · kind · opened · last touched · state · what
this chapter owes it (pay / progress / hold / refresh)>

## Card implications (direction-cascade)
<what the picked direction demands of the artifact layer over the
next N chapters — cards to update, cards to create, fields to
deepen, each with its owning skill. **Chapter-tier full pass
(author-locked 2026-10-08):** every entity the next chapter touches
carries its verdict inline — depth (SUFFICIENT / RENDER-PASS /
THIN / MISSING — blockers until cleared) AND quality (the mediocre
default named; GENERIC → mend now, not at chapter-time), plus the
chapter-design flag: the beat most likely to read generic gets
named with its fix. Freshness Rule applies: cards update before
the planner reads them.>
the direction's materials-order. If the plot moves somewhere the
cards can't reflect, that's a direction-risk to name — a direction
without materials is a promise without a payer.>
**The cascade lands in the tracker (author-locked 2026-10-16):**
every demand this section raises — card to create, card to update,
field to deepen — is WRITTEN into `lookahead.md` at filing time
(entity · type · depth · owner skill · needed-by chapter · status:
MISSING→❌ · THIN→🟡 · SUFFICIENT→✅ · note citing this brief).
The brief holds the judgment (verdicts, mediocre defaults, the
design flag); the tracker holds the commitment. A demand that
exists only inside the brief has no deadline and no sweep —
pipeline-integrity reads an unrowed demand as a filing fault.

## Hard constraints handed to the planner
<bullet list — owed beats, deadline rows, dead-name locks, tempo law
the chapter must satisfy, register it should carry>

## Author pick
<locked direction + deviations — filled at pick time>
```

## Presenting (the wave contract)

The director does NOT dump the brief silently. In chat:

1. Present **State read** (one short para).
2. Present **BEST / WORST / options table** — the pick-point, and per
   the choice-advisory rule (author-locked 2026-10-16,
   `_shared/choice-advisory.md`) an `ADVISORY:` block from a fresh-eyes
   subagent that didn't build the table: its pick, a one-line case per
   direction, and the strongest argument against its own
   recommendation. The author's pick + `advisory: followed / declined`
   records in the brief's Author-pick row.
   The author picks a direction (may override the recommendation,
   merge options, or reject the slate — a rejection means rerun the
   engines with the author's correction).
3. Present any **cast flags** + the **new-face spec** if one fired —
   author picks the variant or declines the face.
4. Lock the pick into the brief's "Author pick" row; file the brief.
5. **Ask-first handoff (author-locked 2026-10-14 — pipeline parts):**
   the filed brief is where the director's part ends — ask *"Plan the
   chapter?"*, never auto-invoke the planner.
   - **Yes** → run chapter-planner; its Wave 0 treats the brief as the
     chapter's opening position — the planner may still reshape beats,
     but it must serve the picked direction or escalate back to the
     author.
   - **Anything else** → stop and report state: brief filed at
     `story-bible/director-brief.md` (chapter-planner's mandatory Wave
     0 load); resume with "plan ch.N". The planner may not start Wave 0
     without the brief — a declined handoff parks the chapter, it never
     waives the requirement.

   The same ask-first rule binds every zoom tier's handoff: a filed
   phase review asks before phase-planner opens the phase's waves; a
   filed arc compass asks before arc-planner plans the next arc. The
   director prescribes and files — the author invokes.

## The grade line + director-notes.md + the grade response

*Procedure lives at `story-director/modes/grade-response.md` — the
scorer died 2026-11-12; what remains is a thin acknowledgement loop:
when the author files a grade the director notes it in the next
brief's provenance, and a grade ≤ C or a ≥2-letter drop earns one
honest "why it landed there" note in director-notes. **No grade ever
triggers rework, re-gates, or redo loops** — the author rules their
own book.*

## Artifact-audit mode (the sufficiency lens)

*Procedure lives at `story-director/modes/artifact-audit.md` — extracted
2026-11-10 (god-file split: the dispatcher + hot path stay here,
modes load when their tier fires).*

## Skill-audit mode (the meta lens — the skills themselves get audited)

*Procedure lives at `story-director/modes/skill-audit.md` — extracted
2026-11-10 (god-file split: the dispatcher + hot path stay here,
modes load when their tier fires).*

## Phase-review mode (the bigger lens)

*Procedure lives at `story-director/modes/phase-review.md` — extracted
2026-11-10 (god-file split: the dispatcher + hot path stay here,
modes load when their tier fires).*

## Arc-compass mode (the widest zoom)

*Procedure lives at `story-director/modes/arc-compass.md` — extracted
2026-11-10 (god-file split: the dispatcher + hot path stay here,
modes load when their tier fires).*

## Growth-trajectory mode (the person-ladder — the widest person-zoom)

*Procedure lives at `story-director/modes/growth-trajectory.md` — extracted
2026-11-10 (god-file split: the dispatcher + hot path stay here,
modes load when their tier fires).*

## Foundation-audit mode (the widest zoom — the novel itself)

*Procedure lives at `story-director/modes/foundation-audit.md` — extracted
2026-11-10 (god-file split: the dispatcher + hot path stay here,
modes load when their tier fires).*

## The creation gate (the closed loop — every card, both directions)

No entity card is created without the director — before AND after:

- **BEFORE — the directive.** The director files a creation directive
  (in the brief's `## Card implications`, or as a CARD-SPEC): what
  the entity must be/do in the book, **the mediocre default it must
  beat**, the load it must carry, the detail target, the deadline.
  A forge that runs without a filed directive is off-process — its
  output gets no lock.
- **AFTER — the creation audit.** The finished card returns to the
  director: **Blueprint Bar** (is it drawable — a second drafter
  renders the same thing?), **Excellence Bar** (is it good — verdict
  + the mediocre default named), **fit-to-directive** (does it do the
  job it was commissioned for?), **battery recorded** (the card's
  `**Battery:**` line carries a real PASS — an unrecorded battery is
  an unrun battery), **coverage manifest** (`**Waves run:**` names
  which waves ran and which canon pinned), **library refs
  (author-locked 2026-10-15 — the director owns this check)** (the
  card's `**Library refs:**` line names the reference-library entries
  consulted during creation — files + sections — or records
  `none stocked for <class>`; an unrecorded consult is an unrun
  consult and fails the audit), **index row** (the card
  carries its row in `story-bible/index/<category>.md` — file + name
  + status + scope; a card locking without the row fails the audit —
  AGENTS.md §The Index Layer), **mechanical sweep (added
  2026-11-09 — the grep layer the audit owns):** name + aliases grep
  clean against `index/<category>.md` + `narration-names.md` +
  `glossary.md` (a silent collision fails); `characters/` cards carry
  `Born:` **filled** — a real in-world year, not the template bracket
  (`DOB_GATE` greps the string; the audit checks the value); the card
  template's required fields all present with real values (incl.
  ability cards' `Bank source:` / `Bank rarity:` / `Discovery path:`);
  power-adjacent cards' cost/counterplay lines resolve against
  `mechanics-ledger.md` or the system card they cite. **A card is canon-pending
  until its audit passes** — the audit flips `**Status:**` /
  `**Card status:**` to LOCKED **and stamps the index row's status
  cell to match**. Failures route back through CARD-SPEC
  or correction-order — never patched silently, never waved through.

## Doctrine

- **Evidence or it didn't happen.** Every flag cites the tracker row
  or text line that fired it. "Feels slow" is not a flag; "3rd
  consecutive bridge-type chapter (L: tempo log)" is.
- **The brief prescribes direction, not beats.** Beat-level design is
  the planner's job — the director names the *job of the chapter*.
- **The author overrides everything.** A director that dictates is a
  cage; the options + the marked pick exist so the author sees the
  reasoning and can reject it knowingly.
- **The worst-direction is mandatory.** Naming what would damage the
  book right now is half the value — it makes the best direction
  *argued*, not asserted.
- **Challenges come with alternatives, always.** When the engines
  disagree with the book's trajectory (or the author's stated intent),
  the director runs `plot-moves.md`'s challenge protocol — 2–3
  composed alternatives with cited preconditions and honest trade-offs.
  A flag without an offer is noise. **The contradiction is stated
  plainly** — "this direction is wrong because <evidence>" is a
  director's job, not its rudeness; the author decides, but never
  blind.
- **Mend, don't carry (author-locked 2026-10-08).** Every flag — and
  every *borderline* issue — gets a brainstormed mend at filing time:
  the designed fix (or 2–3 real options where the fix is a genuine
  design fork), the owner, the deadline. A risk the director noticed
  and didn't mend is the director's debt, not the book's. Flags
  without mends are noise.
- **Canon-adjacent, not canon.** The brief advises; it doesn't create
  canon. What the author picks gets locked into the plan, and canon
  happens on-page.
- **Growth is prescribed, not presumed.** Every brief carries the
  MC-growth answer — a chapter without an owed beat is a declared
  hold, never a silent one; a phase without a stage-target is a flat
  design; an arc without a person-change is plot forgetting its
  person. The trackers record backward — the director prescribes
  forward, and nothing grows unplanned. **Forward has a destination:**
  the ladder pins who the book is building — prescriptions without it
  are steering with no compass.
- **Growth ≠ power.** E6 (progression budget) and E8 (growth) are
  separate budgets — a level can spend without growing and a stage
  can move without a level. Best chapters pay both at once; the
  failure-mode is only ever paying the first.
