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
> waivers):** every entity description — plant, creature, item,
> working, place, person — must be granular enough that EVERY
> reader pictures the same image: a signature visual + exact spec
> (size/measure, color-shade, structure, behavior, distance-view)
> + quality-tells. Below-bar = FAIL at any gate. Waiving requires
> a clear author reconfirmation (explicit yes/no asked in chat),
> never implicit. Canon: `.devin/skills/_shared/image-test.md`.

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
| **chapter** | auto — every post-gate sync | next-chapter brief | chapter-planner Wave 0 · renderer Step 0 (hard constraints + card implications bind the render pack) |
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
  the latest work/chapters/*/score.md (the scorer's verdict —
  feeds the brief's score line) + story-bible/scores/phase-*.md
  at phase boundaries · director-notes.md (the private playbook —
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
forming its verdict: no trackers, no summaries, no score files, no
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
re-derives the brief's provenance claims (scorer concordance, TALLY
counts, tracker rows) and the window's verdict-vs-evidence fit.
Filing evidence that can't be re-derived = filing fiction.

## The engines (run all nine, in order)

**E1 — Tempo read.** Tag each shipped chapter with its type
(`chapter-types.md`) in the tempo log. Check the cadence laws:
three-in-row, spike-spike, hook cadence, cooldown-metabolism.
Emit flags (FLATLINE / NUMB / DRIFT / etc.).

**Pace dial (author-ruled 2026-10-10; hardened 2026-10-11):** read
each shipped chapter's `score.md` pinned `PACE: N/10` verdict —
**dial + evidence mix (P/1k · tex% · hrs/1k)** — into the tempo log
beside its type tag (the log row carries all three; a dial without
its mix is an assertion, not a reading). The dial (1–3 fast ·
4–6 webnovel · 7–9 slow burn · 10 slice-of-life) reads against
`contract.md`'s band (the band lives in the novel's contract —
never hardcode it here). A **band+1** read is rare-case only
(declared emotional chapter) — an undeclared band+1 = watch-flag
the brief carries a tempo-correction note; **two consecutive ≥
band+1 or any ≥ band+2 = PACE-FLAG** — the next brief's pace
prescription MUST name the up-tempo correction **in the scorer's
own units** (raise density to ≥X/1k · cut T-share below Y% · a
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
  supply source (a due thread pulled forward · a dormant card/
  specter activated — cast-clock cold rows are event-supply · an
  event-type from `reference-library/power-systems/conflict-
  taxonomy/` — the event bank: pick the TYPE by yield-class to fit
  the gap (a 2-ch gap takes a burst — heist, raid, storm; a 6-ch
  gap takes a sustained — siege, embargo, beast-tide), check its
  preconditions + system-shape gate, then file it on the event
  ledger · an edge-event from `reference-library/relationships/
  relationship-taxonomy/` — when the thin span is relation-shaped
  (a stalled bond, a droughted relation payout): pick by the
  selection table (deepening → shared-ordeal/earned-secret;
  stress → boundary-violation/temptation; a clock → public-
  private split; a break → switched-side/told-secret); the bond
  ladder's rung gates which types are legal · a comedic type from
  `reference-library/story-craft/comedy/` — when the span needs a
  breather-with-yield or a levity register: comic-quest is the
  inter-arc answer, farce accelerates, domestic delivers edges;
  the carried-pull law still applies · an org-event from
  `reference-library/org-craft/` (added 2026-10-11) — when the
  thin span is institution-shaped (the MC's org/sect/business/
  city/army must deliver): pick the domain file by org type
  (sect/kingdom/business/army/city, org-craft.md for the shared
  engine + specialist orgs), then the event by yield-class and
  **the scale-ladder tier** — a Tier-2 sect's supply is audits,
  promotion tournaments, and poaching raids, not succession wars;
  the domain file's event-yield table is the menu · a move-bank
  injection from
  `plot-moves.md` — beat-scale plays that complicate a scheduled
  event · a droughted currency paid) — never "add events," always
  WHICH event.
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
evidence + a prescription line.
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
**score line**: last chapter's story-scorer total + weakest front
(e.g. "ch.4 scored 81 — weakest: Character/22, Bond 3/5 — want
landed late"), which the direction options must disposition.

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
scorer-units — supply lever (more P-events) / pressure lever (a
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

## The score line + director-notes.md (the learning loop —
author-locked 2026-10-08)

The chapter-gate verifies *correctness*; story-scorer measures
*goodness*. The director sits where the two meet: every run it loads
the latest `work/chapters/*/score.md` (and `scores/phase-*.md` at
phase boundaries) and does three things with it:

1. **Disposition the weak fronts.** Any front scoring <65 or a
   dimension <3 lands in the brief — the next chapter's direction
   options must show which one compensates (a Bond/3 → the next
   chapter owes want-forward beats; a Payoff-rhythm/2 → the phase's
   candy cadence needs restructuring at the next boundary review).
   An undispositioned weak score is a dropped ball. The score file's
   `LOSS-ITEMIZATION`, `WATCH-FLAGS`, `Dim table`, and `DROP-RISK`
   blocks (scorer format v3.6+) are the sub-90 protocol's raw
   material — the scorer files the itemization, the director routes it.
2. **Maintain `story-bible/director-notes.md`** — the director's
   private notebook (never presented in chat, never canon — its
   working memory across runs). Append/refine, don't rewrite; every
   entry dated. Three living sections:
   ```markdown
   # Director's notebook — private working notes
   ## What works (the playbook)
   - <date>: <pattern prescribed> → <score effect observed> — e.g.
     "want landed by beat 2 in ch.5 → Bond 4→5 vs ch.1's 2"
   ## Score trends
   - <dimension>: ch1→chN trajectory — which dims keep recurring low
     (the systemic leak) vs which respond to prescription
   ## Calibration
   - <where the scorer disagreed with the gate/my own read — and who
     was right when the next chapter landed>
   ```
   The notebook is how prescriptions stop being guesses: over
   chapters it accumulates the causal map of *what actually raises
   scores in this novel* — which compensations worked, which mends
   moved nothing, which dimensions never respond to local fixes
   (those escalate to skill-audit findings).
3. **Escalate recurring weakness.** The same dimension weak across
   3+ chapters — or the same scorer-flagged family across **2** — is
   no longer a chapter problem: it's a pipeline problem. Name it in
   the notes and route it (planner wave gap → skill-audit, writer
   step gap → skill-audit, checker's blind spot → checker-config
   amendment). The sub-90 protocol below owns the filing mechanics.
4. **The prescription audit (added 2026-10-11 — the director checks
   its own orders were executed AND worth executing).** Per chapter,
   three reconciliations — the scorer produces the numbers; the
   director diffs them and owns the verdict:
   - **The pace three-way diff** — prescribed dial (last brief's
     `## Pace prescription`) → declared budget (chapter-spec.md's `**PACE:**`
     field) → measured mix (score.md's `PACE` line):
     *prescribed ≠ declared* = planner drift — the plan re-dialed
     without carrying the fix (name it to the planner);
     *declared ≠ measured* = delivery fault — the draft didn't render
     the counted budget (routes to the writer's standing
     constraints); *prescribed ≈ declared but measured off* = the
     prescription itself misjudged the material — director-notes gets
     the calibration row (the material check's supply estimate was
     off by N, and why).
   - **The `[P+]` delta check** — the prescribed irreversible vs the
     scorer's named delta: **delivered** / **substituted** (a
     different `[P+]` landed — fine, name the swap) / **absent**
     (a chapter shipped with no irreversible = the delta rule failed
     at every layer — a pipeline finding, not a footnote).
   - **Brief-fidelity spot-check** — did the chapter honor the
     brief's hard constraints, owed beats, declared currencies, and
     tempo profile? Each unhonored row names its layer (planner
     didn't carry / writer didn't deliver / brief over-prescribed).
     The scorer's contract table + plan-fidelity note are the
     evidence — the director reads them, it doesn't re-derive them.

## The sub-90 protocol (author-locked 2026-10-09 — the score floor)

The scorer's bands say ≥85 is "excellent"; the author's bar is
**90**. A chapter filing below 90 — or dropping ≥5 points vs the
previous chapter regardless of absolute score — fires this protocol
automatically, inside the same session that produces the brief. No
band-drop gets shrugged as "chapter-type terrain."

1. **Loss itemization.** Every point under 90 gets an owner: which
   dim, which line-choice or design-choice, which upstream stage
   should have prevented it (planner wave / writer step / checker
   blind spot / scorer instrument gap). The notes' `Score trends`
   section carries the itemized table, not prose. **The 88 floor
   (author-locked 2026-10-09):** a score **<88 re-opens the chapter
   entirely** — revision, not disposition. The score file's
   LOSS-ITEMIZATION is the rework spec; the chapter cycles
   revise → gate-on-touched-surfaces → blind re-score until ≥88.
   The director's job on a redo: hold the canon stable (the revision
   may not break established facts to chase the number) and re-file
   the brief if the revision changes what ch.N+1 owes.
2. **The three-way split.** Every lost point classifies as:
   - **Structural debt** — a cost the chapter-type pays by design
     (a solo chapter's A5 cap). Legal only when bought *knowingly* —
     the brief names the spend at pick time — and never twice in a
     row for the same dim.
   - **Execution fault** — a choice that could have been otherwise
     under the same plan (the most-abstract kicker, the same-class
     enumeration). Routes to the writer's standing constraints.
   - **Tic accumulation** — per-instance legal, per-accumulation
     signal (four "shelf" filings; the genre-brain family). One
     sighting is a watch-note; **two = a pipeline-level fix this
     session** (writer's ban-list / never-words / checker-config /
     `tics.local.conf` novel delta — or `templates/<name>/tics.conf`
     when the corpus itself owns the cap) —
     no third-chapter wait.
3. **Mandatory routing.** Every finding answers at filing time:
   *what does this change permanently?* One-off → next-chapter
   constraint. Recurring execution → writer-skill amendment.
   Recurring design gap → planner-wave amendment. Blind spot →
   checker-config/tool amendment. Instrument fault → scorer-rubric
   amendment. An unrouted finding is a dropped ball.
4. **Promotion — the 95 mechanism.** The base rises by killing the
   recurring tax: dims parked at 4/5 forever, and patterns that only
   sometimes fire. Any prescription verified twice in the notes
   (numbers-spoken-derived-priced; concrete-last-beat) promotes into
   the writer's standing constraints at filing time — banked law,
   not per-chapter luck. The notes' playbook is the staging area;
   the skills are the destination.
5. **Regression clause.** A ≥5-point drop fires this protocol even
   if the total stays ≥90 — trajectory outranks level.

## Artifact-audit mode (the sufficiency lens)

Standalone ("audit this card", "is X deep enough for ch.N", "what does
this file lack") — and **auto-run inside phase/arc reviews** for every
entity the upcoming span depends on. The question the director answers
about any story artifact (character/org/creature/mechanics card, plan,
tracker section): **is this artifact sufficient for what the story will
demand of it?**

### The audit procedure

1. **Read the artifact's declared role** — its own carded function
   (e.g. "earth-baron: the arc's first villain — P3 reach → P4 robbery
   → P6 feud"). If it has no declared function, that's finding #1.
2. **Read the upcoming demand** — the lookahead rows, the arc/phase
   plan, the brief's direction: what scenes/roles will this artifact
   have to carry? Demand is cited per-scene, not vibes.
3. **Read the class standard** — what an artifact of this kind must
   carry at that zoom (a first-villain needs grievance + mechanism +
   counterplay + exit-shape; a war-mechanic needs costs + edge cases +
   counterplay; a P6-reveal creature needs its pre-reveal signature
   designed). Shelf-informed, never improvised.
4. **Verdict** — one of four, with evidence:
   - **SUFFICIENT** — it can carry the demand; name what it covers.
   - **THIN** — exists but below needed depth; **name the missing
     fields** and the scene that needs each (`MISSING <field> — needed
     because <scene> requires <capability>`).
   - **WRONG** — contradicts the story's needs or the locked canon;
     name the contradiction + the corrected shape.
   - **OVERBUILT** — depth where thinness is correct (a whisper-entity
     carrying a full card wastes the wave-budget; "thin is fine" is a
     verdict, not a mercy-grade).

5. **Route the fix** — every gap names its owning skill (`character-
   planner`, `org-forge`, `ability-forge`…) so the prescription is a
   job ticket, not a complaint. A THIN verdict without an owner is a
   flag without a fix — never allowed.

### Escalation — the director commands, the forge executes

Two escalation levels when an audit matters:

- **CARD-SPEC (THIN → required-field order):** beyond naming gaps,
  the director can file a requirement spec — the field-set the card
  must carry + the acceptance tests it must pass for its upcoming
  role (`CARD-SPEC collum-ward.md: must-carry [force-projection
  model, reach-shape, escalation ceiling]; acceptance [P4 robbery
  scene plannable without new invention]`). The owning skill fills
  it (compressed waves under delegation; author picks otherwise).
  **The fixed card re-audits** — a spec satisfied on paper but
  still failing the demand is reopened, not waved through.
- **Correction-order (WRONG → redesign):** a WRONG verdict issues a
  corrected shape (`the card's X is wrong because <contradiction>;
  the corrected shape is <Y>`). The owning skill redesigns to it;
  the director re-verifies. The director never silently edits an
  entity card itself (the forge owns the file) — it *prescribes*
  the shape, the forge *makes* it, the audit *verifies* it.

### The design-gate invocation (added 2026-10-16)

The director **invokes** `design-gate` — it never grades it. Fires:
at foundation completion (the onboarding Path-A seam, before arc-1
commits) and at each volume boundary (a series-plan volume open or
the arc-compass crossing into a new volume). The gate's verdict file
is `story-bible/design-gate.md`; MEND-FIRST fix-orders are
director-owned work orders — they cascade into the brief's Card
implications or CARD-SPEC rows like any other demand. An author
overridden MEND-FIRST locks with `warrant:` + a `waivers.md` row.

### Direction-cascade (the other half of command)

Every locked direction implies a card-layer. The brief's `## Card
implications` section enumerates what the picked direction *requires*
of the artifact layer — cards to update, cards to create, fields to
deepen — so "the plot moves here for the next N chapters" is never
filed without its materials-order. Same at phase/arc zoom: a phase
review's entity-list IS the cascade (every entity the span needs,
audited); the arc compass carries the arc-scale cascade (new systems,
new cast-classes, new mechanics the arc's direction will demand).

### Output

```markdown
## Artifact audit — <file> (for <upcoming need>)

Verdict: SUFFICIENT / THIN / WRONG / OVERBUILT

| Field/section | Demand it must carry | State | Route |
|---|---|---|---|
| … | ch.13's negotiation scene needs his leverage model | MISSING | world-rules → feudal-law card |

CARD-SPEC (if issued): <required fields + acceptance tests>
```

Auto-run rule inside reviews: at every phase/arc boundary the director
audits the entity-list the next span depends on and appends the audit
table to the phase review — **a span never launches on an unaudited
cast+mechanics list.**

## Skill-audit mode (the meta lens — the skills themselves get audited)

Standalone ("audit <skill>", "is <forge> producing deep-enough cards",
"why do audits keep finding the same gap") — and **auto-triggered when
a MISSING finding recurs** across artifact audits (one gap is a card's
fault; the *same* gap on three cards is the template's fault).

forge-optimizer owns *usage*-evidence (what authors pick/reject across
sessions); this mode owns *demand*-evidence (what stories keep needing
that the skill's procedure/template can't produce). Complementary
lenses on the same skills.

### The audit procedure

1. **Read the skill's output contract** — its card template / wave
   procedure / required sections (what it *must* produce).
2. **Read the accumulated demand-evidence** — the audit findings, the
   story's carded examples, the fields scenes keep needing.
3. **Compare** — does the template carry the demanded fields? Do the
   waves force the thinking that produces them?
4. **Verdict:**
   - **SUFFICIENT** — the skill's output carries what the demand asks.
   - **FIELD-GAP** — the template lacks a needed field (evidence:
     recurring MISSING on its outputs). Prescription: the field to
     add + why.
   - **PROCEDURE-GAP** — the field exists but the waves never force
     the thinking that fills it well (shallow option-menus, a wave
     that's skippable by convention). Prescription: the wave/step to
     fix.
   - **DEPTH-CEILING** — the skill's detail-tiering can't reach the
     depth the demand needs (a "medium" card that can't hold a
     first-villain's machinery). Prescription: the tier/section to
     extend.
5. **Route** — skill changes route to forge-optimizer for
   implementation; under author delegation the director may prescribe
   the diff directly (the optimizer still logs it as engine change).

Output: `## Skill audit — <skill-file>` with the same verdict table
(field → demanded → present/missing → prescription). A skill-audit
finding feeds back to the affected cards: a FIELD-GAP re-opens the
audit loop on every card the template produced.

## Phase-review mode (the bigger lens)

At a phase boundary (or "phase review"):

- Arc position audit: which arc-shapes.md beat is due/overdue
  (midpoint? all-is-lost? escalation check vs last phase peak —
  REGRESSION flag if this peak lands softer).
- Phase retrospective: did the closing phase's promises pay?
  tempo distribution healthy? cast debuts reinforced?
- The next phase's slot-map: which slots carry which owed threads;
  where the phase's midpoint turn and peak land.
- **The phase event ledger (added 2026-10-11 — the counted span
  budget):** a table of every owed event in the span — `event · type
  (turn / payment / reveal / irreversible / debut) · owed-by chapter
  · supplying lane (thread / card / currency / event-type /
  edge-event / comedy-type / move-bank)` — totalled
  vs chapter count. Coverage verdict: **covered / PHASE-THIN** (more
  chapters than events — the supply sources named per gap) **/
  PHASE-STUFFED** (more events than chapters — re-spine or extend
  now). This ledger is what E1's per-chapter phase-debt read diffs
  against at every run.
- Cast plan for the phase: debuts scheduled to windows, specter-
  shadows assigned, sunsets marked.
- **Growth shape (the phase's MC-transformation target):** who
  enters the phase vs who exits — which arc-stage(s) the phase
  traverses, the **evidence-budget** (what must land to earn it —
  e.g. "the Crack needs two honesty-costing failures before the
  stage can move"), and which lanes the phase carries vs rests.
  Sourced from `character-growth.md`'s earn-rules + the arc's
  designed targets — which descend from the trajectory's rung for
  this arc: a phase's stage-transition is a ladder-step, never a
  free invention.
- Output: same brief format + a `## Phase review` section (with the
  growth shape inside it); filed as `director-brief.md` with the
  phase flag. **Plus the materials manifest** — file/refresh the
  span's section in `story-bible/materials-ledger.md`: every entity
  the phase will touch, each with its render-block state (per
  _shared/creation-gates.md's Blueprint Bar), the demand it must carry, owning
  skill, and deadline. phase-planner may not open Wave 1 until the
  manifest is filed — the review's research IS the manifest, not a
  summary of it. **Every manifest entity also lands in
  `lookahead.md` at filing time** (needed-by = its first scheduled
  chapter per the slot-map; status = the audit verdict), so the
  phase-lock handshake reconciles a staged ledger instead of
  discovering demands fresh.
- **Plus the quality pass (Excellence Bar — author-flagged
  2026-10-08):** for each load-bearing element in the span — the
  phase's spine-shape, its peak beat, debuting faces, key entities —
  name **the mediocre default** (the genre's average version), verdict
  it DISTINCTIVE / SERVICEABLE / GENERIC / WEAK, and attach a
  fix-lane to anything below the bar. A review that finds everything
  fine is a failed review: the director names the span's weakest
  element every time. **Every verdict carries a mend or a ceiling-
  note** — risks get brainstormed fixes, not flags; passing elements
  get "what would make this world-class." The same pass rides the
  arc-compass (per arc-shape and spine) and the chapter brief (a
  one-line "most likely to read generic" flag per prescription).

## Arc-compass mode (the widest zoom)

Fires after the arc closure gate (arc-planner Step 5). The closure
report reads backward; the compass reads forward — **what the next arc
is *for***. Same author-pick contract, bigger stakes.

**Inputs beyond the usual load:** `arcs/<arc>/closure-report.md` (the
carried-forward list is the spine of what the next arc owes), the
full tempo log + promise board across the arc, cast inventory, the
arc-skeleton position read (`arc-shapes.md` — which book-level beat
the NEXT arc occupies: is this the ~25% first-opposition arc, the
~50% midpoint arc, the escalation band?), `arcs/trajectory.md` +
`arcs/growth-trajectory.md` (the band + the rung the next arc
occupies — the person-change is confirmed from the ladder, not
invented; a missing ladder is a NO-TRAJECTORY flag: file it before
the compass prescribes), and series-planner's volume
notes if any exist.

**The compass must answer:**

1. **The arc's job** — one sentence: what changes irreversibly by its
   end (the arc's question + the answer-shape). Not plot — direction.
   **The arc event ledger (added 2026-10-11):** the arc's owed beats
   counted — the skeleton's required positions (midpoint turn, peak,
   closer, per-phase `[P+]` anchors, the arc's irreversible) each
   assigned to a phase-slot → the arc-level PHASE-THIN/STUFFED
   verdict: an arc that can't fill its phases thins; an arc whose
   owed beats overflow the phase-map stuffs. The next arc's compass
   inherits the ledger's carried-forward rows.
   **The person-question rides inside it:** who the MC is at arc-start
   vs arc-end — the stage-traverse owed (entered Crack, exits
   Transformation), the lie's journey, the lane-wise targets. The
   arc's plot-job and person-job are one sentence apart and must
   agree. The traverse is confirmed against
   `arcs/growth-trajectory.md`'s rung for this arc — if the story
   needs a different person-change, the compass revises the ladder
   first (changelog line); steering off it silently is
   TRAJECTORY-DRIFT.
2. **Spine threads** — which carried-forward rows + aged promises
   become this arc's engine (max ~3 spines; more = the arc has no
   center). Which stay parked, and *why the delay is safe*.
3. **Escalation tier** — what this arc costs that the last didn't
   (stakes axis: scale / cost / intimacy / irreversibility — escalate
   ≥1, never regress; `arc-shapes.md` §escalation law).
4. **Cast inventory** — promotions (texture→agent→bond), debuts owed
   (with rough windows), sunsets/deaths marked, specters that must
   walk on-page this arc.
5. **Register shape** — the arc's dominant register vs the last arc's
   (a war arc after a village arc; a grief arc after triumph — the
   contrast IS the renewal).
6. **The phase skeleton** — how many phases, roughly what each phase's
   job is (phase-planner details it — the compass only sets the
   skeleton's outline).
7. **BEST / WORST next-arc** — the strongest direction for the whole
   movement + the direction that would damage the book (e.g.
   "another discovery arc while two threats stand unpaid" or
   "a war arc before the cast can carry one").
8. **Options** — 3–5 arc-shapes with the marked recommendation; the
   author picks the direction, then arc-planner plans inside it.
   **Canon-vs-surface split first (added 2026-10-09):** before
   presenting options, declare which layer is locked canon — the
   world-motion (wars, clocks, promises already locked in the bible)
   versus the real option surface (the MC-facing arc-shape). Options
   offered over locked canon are fake waves that stall the compass on
   a canon-pin wall; reopening a canon row is a separate author
   ruling, never an option line.

Filed as a `## Arc compass` section on `director-brief.md`, dated and
locked like the chapter briefs.

## Growth-trajectory mode (the person-ladder — the widest person-zoom)

`arcs/trajectory.md` pins the plot's escalation direction; this mode
pins the **person's** — who the MC becomes across the whole book.
Without it every arc compass invents "who he becomes" from local
residue, and the book's person drifts the way a plot without its
ladder sprawls. Filed as `story-bible/arcs/growth-trajectory.md` —
sibling of the plot ladder, loose by the same design (bands, not
commitments: rungs may split, merge, or reorder as the book grows;
the ladder fixes the *direction of becoming*).

**Fires:** before arc-1's compass (a new novel files it inside the
foundation window — the world and the person are judged in the same
pass) · re-verified at every arc compass · on foundation changes
that move the person · on demand ("growth trajectory", "who does he
become").

**Inputs beyond the usual load:** the MC's character card +
personality spec + backstory (the starting person — lie/wound/want/
need are *sourced*, never invented) · `arcs/trajectory.md` (the
scale bands the rungs ride — a village band can't hold a kingdom-
scale becoming) · `meta.md` + `blurb.md` (the reader contract — the
destination must be the person the promise was selling) · genre
expectations (a revenge-plot destination differs from a healing-
plot's) · the tracker stack for mid-flight filings (where he
actually *is*, not where a plan says).

**The trajectory must answer:**

1. **The endpoints** — who he is on page one vs who the book's last
   chapter leaves him as (lie/wound/want/need at both ends; the final
   truth the last traverse installs).
2. **The rungs** — per arc: the lie he enters on, the stage-range the
   arc traverses (enter Crack, exit Transformation), the shifted lie
   or new truth he exits on. **The exit-lie of arc N is the entry-lie
   of arc N+1** — a traverse that hands nothing off is a person-reset,
   not a ladder.
3. **The scale-pairing** — each rung mapped to its `arcs/trajectory.md`
   band; person-change and scale-change must agree.
4. **The relapse plan** — which arc carries the big relapse or the
   declared stall, so setbacks are load-bearing by design, not
   discovered by accident.
5. **BEST / WORST destination** — the strongest person this book could
   build + the destination that would betray the premise (e.g. "he
   ends as the thing the book promised to burn down").
6. **Options** — 3–5 destination + ladder shapes with the marked
   recommendation; the author picks, the ladder locks.

**Consumption contract:** every arc compass takes its person-change
target from the matching rung — it confirms, deepens, or revises
(with a changelog line) — and never invents a destination the ladder
doesn't reach toward. Multi-POV novels carry one `## <Name>` ladder-
section per arc-bearing POV; the MC's ladder is mandatory, others
only where their person arcs.

## Foundation-audit mode (the widest zoom — the novel itself)

Fires before arc-1 planning on a new/rebuilt novel; re-fires when a
foundation element changes or a verdict ages. This is the "can this
book be top-1% at all" audit — the director reads the foundation
cards **cover to cover** and judges the *designs*, not their
existence.

**The mandatory questions:**

1. **World design** — is the world's design *good for this novel*?
   What does it do that the genre's average world doesn't; what's
   the mediocre version it must avoid becoming; does its mystery-
   reserve have a payment schedule?
2. **Power design** — is the system's design good? Where does its
   dopamine live; is the counterplay grammar real; can it carry
   the planned chapter-count without running out of legible rungs?
3. **Starting location** — is the first map right? Does it force
   the novel's premise to matter on page one; is it distinctive or
   the genre's stock opening; does it need changes?
4. **Neighbors** — the ring of pressures around the start: is the
   set right (each ring a different *kind* of threat)? Missing
   rings? Redundant ones?
5. **Enemies** — the escalation ladder: does it escalate in *kind*
   (commerce → law → force → nature → history), not just intensity?
   Where's the person-shaped antagonist — if absent, is that a
   choice or a hole?
6. **The verdict** — can this foundation produce a top-1% novel?
   Answered as an argument, not a wish: the strongest three assets,
   the weakest three, **the one thing that must change before the
   book deserves the claim.**
7. **The elevation (mandatory tail — tier-scoped)** — even a passing
   foundation gets the next-level pass *at world scope*: world-rules,
   mechanics, world-entities, neighbor-rings, leak-channels for the
   mystery-reserve. A village character is never a foundation
   elevation — that's the arc/phase tier's lane (_shared/creation-gates.md bar #8).
   Nothing files "done" without its next move.

Per-element verdicts use the Excellence Bar (name the mediocre
default; DISTINCTIVE / SERVICEABLE / GENERIC / WEAK; fix-lanes on
anything below bar). A foundation audit that finds everything fine
is a failed audit.

Filed as `story-bible/foundation-audit.md` (a novel-level artifact —
not a span file); the brief references it. Re-run on demand and on
foundation changes.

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
