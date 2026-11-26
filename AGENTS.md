# Webnovel Forge — Always-On Rules

This project is a skill-based fiction engine. These rules apply to **every** session
and **every** novel-related request — whether or not the user explicitly invokes
`/forge`. Slimmed 2026-11-10: doctrine bodies moved to `.devin/skills/_shared/`
(`author-directives.md`, `creation-gates.md`, `image-test.md`, `load-index.md`,
`choice-advisory.md`, `span-gate.md`) — the locks below cite their home file.

## Routing

- All novel work routes through `.devin/skills/forge/SKILL.md` — read it first for
  any story task (create, plan, write, check, edit, publish).
- The forge routes to sibling skills in `.devin/skills/<name>/SKILL.md` — when a
  task matches a skill, **read that file and follow its procedure**. Don't improvise
  a procedure that a skill already owns — even if the user didn't say "/forge".

## Step Discipline (mandatory by default)

Every procedural step in every skill is **mandatory** — skipped only where the step
carries an explicit condition (`if`/`when`/`skip when`) or the author waives it in
chat. Soft vocabulary never relaxes a step: "should"/"consider"/"recommended"
describe required output quality, not permission to skip. Planner waves are
mandatory too — the *option picked* is open; *the wave running* is not. A skill
run that silently drops a step is a failed run.

## Novel Root

- Novels live in `novels/<slug>/` (sibling of this engine directory); the active
  slug is `.active-novel`. `story-bible/`, `work/`, `exports/` resolve under it.
- `.active-novel` missing or the task ambiguous → ask which novel.

## Templates (author-ruled 2026-10-11)

Register templates live **engine-level** at `templates/<name>/` — shared, adopted
by name, never copied or modified per-novel. `story-bible/meta.md`'s
`**Template:**` row resolves `style.md`, `checks.conf`, `tics.conf`,
`_register-card.md`; novel deltas live in `work/tools/*.local.conf` and the
`style.md` pointer-stub. `checker-config.md` stays novel-local (it binds voice
fingerprints). **Register output off → flesh out the template, never fork it.**

## Chapter Discipline (non-negotiable)

**Before writing or editing any chapter** — run the pre-chapter load
(chapter-drafter Step 0; the canonical depth map is `load-index.md`):

- **contract.md** — the draft declares `PAYS:` rows against it.
- **`work/chapters/ch-NNN/chapter-spec.md`** + **`canon-pins.md`** — the spec and
  the distilled fact-layer (names/forms, numbers, dates, mechanics, pending-due,
  inherited state, armed lookahead, asserted facts, the direction row). **The
  trackers pins distill — state-board, pending-ledger, established-facts,
  lookahead, direction-ledger, narration-names, calendar/timeline,
  mechanics-ledger — resolve through the pins; open them only for sync-write
  or a thin pin.**
- **director-brief.md** (never waivable), **checker-config.md**, **style.md**,
  **chapter-shapes.md**, the last chapter's **`audit.md` TALLY** +
  **`prose-window.md` flags** + **`grades.md`** (when it has rows)
  (the `REPEAT-OFFENDERS:` watch-list).
- SKIM at row-depth per `load-index.md`: relationships, progression, arcs,
  habits-and-tells, pov/emotional maps, foreshadow/b-plots/callbacks, org-board,
  glossary, ledgers, last ~4 chapter-summaries, the touched cards.
- **`powers/` cards** (system novels): the system card + every ability/structure
  card the chapter touches — plus every lane/craft/society detail file the
  chapter surfaces (leveled NPC behavior, prices, rumours, casting, classes,
  kids' games — in a stratified world that's most social scenes).

**The load is DECLARED before drafting** — literal `PRE-LOAD: <files>` +
`SHAPE:` line (skeleton checked against chapter-shapes.md; never 2x running).
A chapter written without this load will contradict the bible.
**Inventory/audit/tally beats pin list membership in chapter-spec.md** so the
gate can diff membership drift.

**No-abstraction rule (author-locked 2026-09-26 — hard gate; config-owned
scope):** the fault-classes (aphorism-enders, shape-of-a-feeling interiority,
category-comparison) are the gate; *which are armed, plus the named-emotion
verdict, lives in the novel's style.md + checker-config.md + checks.conf* —
a novel may waive/invert rows there. The nitpicker hunts whatever the config
arms, line-by-line; a failing chapter does not ship.

**Life-glimpses (author-locked 2026-09-26 — MANDATORY; convention
config-owned):** every 2–3 chapters carry a POV-switch scene — **≥3–4
paragraphs**, a complete moment in another character's head (their own weather,
sourced from their card — never MC-adjacent surveillance). Open fence carries
the owner's name — `*** <Name>'s POV ***`, bare `***` closes; an anonymous
owner takes a role-name. First paragraph anchors the location or the person;
"glimpse" never on-page. Cadence + fence convention pin in the novel's
checker-config — defaults hold where silent.

**After writing or editing any chapter** — run the post-chapter sync
(the update set lives in `load-index.md` §post-chapter-sync — merged bibles:
the five ledgers `time/state/people/plot/canon.md`, logical names resolve via
`work/tools/TRACKER_MAP`): every declared member dispositioned `stamped` /
`created` / `no-change` in `work/chapters/ch-NNN/sync.md` — then
**git-commit the novel tree** (a novel missing a repo gets inited by
`tools/novel-git-init.sh`). **Create missing files — a missing tracker is a
gap, not an exemption.** Row-based trackers keep detail for the **last 30
chapters**; older rows compact at phase end (or ~150 lines) into
`story-bible/archive/` — archive, never delete; living references exempt.
**Compaction precondition (2026-10-16):** rows compact only after a
**bible-audit** covers them — archived rows carry a
`covered by bible-audit-<id>` cite.

Then — after the writer reports and the author says go — the **chapter-gate**
(`.devin/skills/chapter-gate/SKILL.md` — author-locked 2026-10-04): the single
entry point for ALL verification — mechanical `chapter-check.sh`, then hostile
fresh-eyes subagents (consistency-check, prose-integrity, pipeline-integrity;
refiner/story-health/bible-audit on triggers). Findings consolidate into
`work/chapters/ch-NNN/audit.md` (TALLY at top; `audit/` was scratch). Every
finding resolves FIXED / KEEP-with-reason / FALSE-POSITIVE-with-evidence —
**"minor" is not a disposition** — and a recheck pass by an agent that did not
do the fixing must return zero new findings + zero regressions.

**After the gate, the chain runs straight to story-director:** a chapter
ships the moment its gate verdict lands (SHIPS / SHIPS-WITH-RESIDUE) —
no approval step, no parked state, no engine-side quality score
(2026-11-12). The only quality mark a chapter can carry is an
**AUTHOR-GRADE** the author files by chat (`grade ch.N <F…SSS>` → append
a row to `story-bible/grades.md`, confirm) — optional forever, never
asked for, never blocking. **Honesty note (2026-11-12):** there is no
engine-side quality score — AUTHOR-GRADE (when given) and, once
publishing, reader signal are the only truth. The director then files
`story-bible/director-brief.md` (next chapter's direction, tempo, cast clock,
progression budget, MC-growth prescription — growth is a director-owned lane
steered by `arcs/growth-trajectory.md`) which chapter-planner loads before
Wave 0 — and **asks** whether to plan, never auto-invoking.

**The prose window (author-locked 2026-10-09):** every director run first
spawns a hostile fresh-eyes subagent reading the ACTUAL PROSE of the last
~5–10 shipped chapters (no trackers, cold context) → `story-bible/
prose-window.md` (felt progression, sameness, dead bands, promised-not-felt,
PROGRESSING/STALLING/DRIFTING). **Mandatory for the director's engines AND
chapter-planner's Wave 0** — missing/stale blocks both.

**Pipeline parts — the flow asks between stages (author-locked 2026-10-14;
renderer folded into the planner's engine-cards 2026-11-10):**
four parts, no part auto-invokes the next:

1. **Direction** — director files `director-brief.md` → asks *"Plan the chapter?"*
2. **Planning** — chapter-planner (derive → ONE decision-table + concurrent
   plan-gate) locks `chapter-spec.md` (beats + per-scene pull-cards +
   engines + surface rows + Pull manifest — the reader-side layer is
   derived at the Pull Pass, 2026-11-11) → asks *"Write the chapter?"*
3. **Drafting** — chapter-drafter drafts, self-revises, syncs → asks
   *"Run the chapter-gate?"*
4. **Closeout** — gate → director, automatic → ends at the filed brief
   (the chapter is shipped on the gate verdict; Part 1's ask again).

A "yes" invokes the next part; anything else **stops and reports state** with
the resume line ("plan ch.N" / "write ch.N" / "gate ch.N"). A
declined handoff never softens a requirement — the ask moves the *when*, never
the *whether*. Internal gates (plan-gate, checkers) run without
asking; the same ask-rule binds the director's other zoom tiers (phase review
→ phase-planner, arc compass → arc-planner).

**Pre-authorization (v2.0, 2026-11-11 — documented opt-in):** the author may
say *"run ch.N through"* — plan→draft→gate→director execute unattended and
the run stops at the shipped report (gate verdict + brief filed)
with state filed; the plan still presents its decision-table when reached —
an unattended run waits there, it never self-picks. Same waiver discipline as
`PLAN: none` — the ask moves the *when*, never the *whether*.

**Run-log (author-locked 2026-11-11 — every chapter, every run-mode):** the
session appends a timestamped row to `work/chapters/ch-NNN/run-log.md` at
each phase transition — `RUN: <run-through | attended>` · `plan: presented
HH:MM → locked HH:MM` · `hostile-review: spawned → arrived` · `draft: start
→ filed` · `gate: mechanical → fan-out → last-ledger` · `recheck:
<in-context (N rows) | cold-spawn>` · `shipped: HH:MM (gate <verdict>)` ·
`asks-fired: N` · `incident: <mid-run event>`
for non-transition events (stale-copy stomps, config re-baselines,
recoveries). The receipt is how chapter-cost and audits measure the
pipeline — a skipped row is unmeasured time, and the gate advisories on
its absence. Closeout also appends the chapter's row to
`optimization/latency-ledger.md` (the forge-optimizer cheap scan —
engine-level, per-chapter).

**Phase-note (2026-11-11 — self-report, not evidence):** at each phase
boundary the session appends a `## phase-note — <planning|drafting|gate>`
block — **one per completed boundary, no silent drops** — five terse rows, no prose: `span: <real minutes, cited from the
timestamp rows / mtimes — never invented>` · `went-wrong: <what failed or
needed recovery>` · `hard/confusing: <which instruction, artifact, or load
was ambiguous or slow to resolve>` · `easier-if: <what the agent believes
would make the next run faster or clearer>` · `skipped/unloaded: <anything
it didn't load or couldn't run>`. This is the agent's own difficulty report
— feed for the next optimization round, not audit evidence: the log rows
carry the facts, the phase-note carries the friction.

**Register fidelity (author-locked 2026-10-02):** when a novel's style.md cites
a reference text, the register is the CORPUS — the draft's sentences must be
able to sit next to its sentences. Before delivery: ≥3 reference paragraphs
against ≥3 draft paragraphs, every register-drift flag reconciled — a flagged
class is a revision flag even when every other gate passes.

**Hostile-audit posture (author-locked 2026-10-02; strengthened 2026-10-04):**
every checker runs as a fresh-eyes subagent under the chapter-gate — **never
trust the writer**. Claimed PASSes, runlogs, and reports are allegations to
re-derive. Assume ≥1 fault is hiding; borderline resolves to FLAG, not
forgiveness; every fault gets fixed or dispositioned with a written reason;
every PASS names the hunt that failed to break it.

**Character DOB hard gate (author-locked 2026-09-29):** every character card
MUST carry `Born:` (in-world TA year). On-page ages derive from `Born:` +
calendar.md's current date — never vibes. No exact age but a soft cue → pin
the estimate (`~TA 9XX, est.`) until contradicted. Ensemble/org/log files
carry `Born: n/a`.

**Calendar/timeline tracking (author-locked 2026-09-29):** every pipeline role
loads `calendar.md` + `timeline.md` (merged: `time.md` sections) and keeps them
current — the current in-world date drives all age/deadline math; a chapter
cannot contradict the chronology.

## Planner Pattern

Planner skills present options **incrementally in chat** — one dimension per
wave, 3–5 options each; the author picks/mixes/modifies per wave; every wave
carries a marked recommendation. Assemble the full result in chat for
confirmation, then lock to the bible. (Chapter-planner v2.0: the whole
spine + both dimension bundles present as ONE decision-table — every
row carries options + the planner's recommendation; a row unbundles on
author demand. The hostile plan-review spawns at presentation and reads
while the author picks.)

**The choice advisory (author-locked 2026-10-16; batched 2026-11-10):** every
locked plan/card/phase/arc/series artifact carries ONE `ADVISORY:` block from
a fresh-eyes subagent that did not generate it — a lock review of the
assembled whole. Author-escalations still get individual advisories. The
author's disposition records `advisory: followed / declined (<why>)` in the
locked artifact. Protocol: `_shared/choice-advisory.md`.

**Director-gated ladder (author-flagged 2026-10-08):** arc-planner needs the
arc compass; phase-planner needs the phase review; chapter-planner needs the
chapter brief — all filed by story-director. Prescription missing → run the
director first — never wave on sand.

**Entity rules:** sub-entities needing depth delegate to their owning skill
mid-process (no orphan references); **never write an entity card directly** —
every new entity goes through its owning skill's waves. A parent card can't
lock while a delegated sub-forge is unresolved. Cards lock `canon-pending`
with `**Battery:**` + `**Waves run:**` + `**Library refs:**` rows; only the
director's creation audit flips LOCKED; every card carries an `index/` row at
creation. **Relationships before debut (author-ruled 2026-10-17):** a card may
not debut without its base dyads (attachment · power-balance · stage +
agenda-toward + one unsaid topic) — keystone pairs get the full Dyad Spec via
relationship-forge; personality-forge runs first for med+ characters.

**Chapter-planner specifics:** Wave 0 loads owed beats / opening-from /
must-nots → derive the spine in order: shape → anchor → beat-by-beat
chain (therefore/but/meanwhile connectors, never and-then) → **Pull
Pass (the reader-side layer — CQUESTION, LOOP-SEED, K-MODE, per-scene
pull-cards, PULL-CURVE, OPENING-PULL, EXIT-STATE; underivable pull =
plan-gap, added 2026-11-11)** → Engine
Pass (every scene's engine card filled under the pull-cards; unfillable
= plan-gap) →
Constants pinned → the two dimension bundles → candidate `chapter-spec.md`
(STATUS: presented) → ONE decision-table + concurrent hostile review →
pick-deltas + dispositions in one pass → verify → `STATUS: locked`. A wave
touching an undefined mechanism stops and fleshes it
out first — and a wave whose pull can't be derived stops and fixes the
beat (the parallel rule). **The plan-gate is mandatory (author-locked 2026-10-05):** hostile
review → disposition → verify loop before a locked plan hands downstream;
edits after the gate re-run the gate on the delta. Planless drafting still
requires the director brief (`PLAN: none (author-waived, W-NN)`); the brief
itself is never waivable.

## Reference Library

`reference-library/` is a stocked bank of copy-ready detail — **check it
before inventing anything.** `INDEX.md` is the lookup; options presented to
the author should already be library-informed — stocked entries are lifted
and lightly renamed, not reinvented. New files get an INDEX row + DONE line.

## Genesis & Templates

New novels start from `templates/` design packs (`INDEX.md` maps genre/tags →
template); bible-init Step 1.5 offers the pick. **Reboot path:** archive
`story-bible/` + `work/` under `archive/<date>-reboot/` (author confirms
first), re-init, rebuild canon by waves — the archive is research, never
merged wholesale. World design routes to `world-forge`.

## The Design Gate (author-locked 2026-10-16)

Every tier's output runs a hostile gate EXCEPT the premise itself —
`.devin/skills/design-gate/SKILL.md` closes that at **foundation lock** and
every **volume boundary** (conflict economics, MC-engine longevity,
differentiation, register longevity, premortem). Verdicts: LOCKS / MEND-FIRST
/ RETHINK → `story-bible/design-gate.md`; an overridden MEND-FIRST locks with
a `warrant:` line + waivers.md row.

## The Index Layer

- **`.devin/skills/_shared/load-index.md`** — the canonical role→files map;
  every skill's loads resolve from its row. New mandatory bible files go there
  once, never inside individual skills — a skill disagreeing with its row is a
  drift bug.
- **`story-bible/contract.md`** — locked tags + reader contract + pacing +
  spine; plans carry `PAYS:` rows.
- **`story-bible/index/`** — the card registry; "every card X touches"
  resolves THROUGH it; rows carry `status` (canon-pending vs LOCKED).
- **Merged ledgers (2026-11-10):** trackers live in five ledgers — the map
  table sits in `load-index.md` §merged-ledgers and resolves mechanically via
  `work/tools/TRACKER_MAP` (`resolve_tracker` in `tools/_forge-lib.sh`).

## The Bible Is Truth

- `story-bible/` is the single source of truth; a contradicting chapter is
  wrong — unless the bible is stale, then update the bible first.
- Never overwrite entries without confirmation; update with a changelog line.
- Reader experience is the north star — optimize for `meta.md`'s target reader.

## The Creation Gates

Blueprint Bar (every card carries a drawable spec), Excellence Bar (every
design element verdicts against its mediocre default — load-bearing may not
lock at GENERIC), Creation Gate (directive before, audit after), the Ladder
(every tier runs the full audit protocol — no skips), and the Freshness Rule
(canon changes propagate before consumption) — the full texts live in
`.devin/skills/_shared/creation-gates.md` and bind EVERY card and EVERY tier.

## Word Bans (author-locked 2026-10-13 — ALL novels)

- **"draught"** → write **"potion"**
- **"slight" family** → **"lean"** for builds, recast adverbs ("a little")

Armed via `work/tools/vocab-banned.txt` (`draughts?` + `slight\w*`).

## The Image Test (author-locked 2026-10-13 — hard bar, EVERYTHING)

Every described entity must be granular enough that **every reader pictures
the same image** — signature visual + exact spec + quality-tells. Below-bar =
FAIL at any gate. **No silent waivers** — the skill MUST stop and re-ask
explicitly. Criteria: `.devin/skills/_shared/image-test.md` — binds all
creation skills, writer/planner, director, checkers.

## The Freshness Rule & Universal Directives

- **Freshness Rule:** canon changes propagate before they're consumed — an
  audit finding a stale card files it WRONG, never works around it.
- **Universal Author Directives (author-locked 2026-10-03 — EVERY novel):**
  the 19 craft directives + the bridge/system master rule live in
  `.devin/skills/_shared/author-directives.md` — the checkers' hunt-spec
  numbers ("directive 15", "Pass 4") cite it. Fault-classes are universal;
  numeric caps inside directives are engine defaults the novel's
  checker-config may re-pin.

## Waiver Discipline (author-locked 2026-10-16 — ledgered, never waved)

Every machinery waiver lands in `story-bible/waivers.md` as a numbered row
BEFORE it's honored: `W-NN | date | what | scope | reason | cost-note |
expires`. Rules: **cost before acceptance** (the skill states what the waived
step protects first); **repeat-waiver escalation** (2× consecutive → filed
cost-review before a third); **cited, not claimed** (every `author-waived`
string cites its `W-NN` — `WAIVER_GATE` fails on uncited); **pipeline-integrity
owns the audit**; **standing waivers expire** at each phase close.

## Session Logging

After each non-chapter forge session, write `story-bible/session-logs/` —
what ran, created, picked, pending (chapters log to `run-log.md` instead).
The optimizer's feed is the run-log + `latency-ledger.md`, not these.

## Lookahead Ledger (mandatory phase-boundary check)

`lookahead.md` (merged: `plot.md` section) tracks what the story needs 1–2
phases early — cards, canon locks, library coverage, decision points.

- **Phase START:** refresh rows for the opened phase AND the next; flag
  ❌/thin rows; raise decision points early.
- **Phase END:** reconcile rows into `## Reconciliation log`.
- **Overpreparedness doctrine:** build one depth-tier deeper than needed —
  cards are cheaper to have than to need.
- **Flag, don't smudge:** an overlapping/vague power marks 🔶/TBD, never
  ships silent.

## Gate contract

Which "non-negotiable" rules are actually enforced, and by what. A rule not in
this table is a **convention** — followed by procedure, honestly labeled —
NOT a silent guarantee.

| Rule | Enforcement |
|------|-------------|
| Character `Born:` field on every card | `DOB_GATE` — `chapter-check.sh` fails |
| Calendar date-row per chapter | `CALENDAR_GATE` |
| `post-ch.N` header currency | `CAL_HEADER_GATE` |
| Every sync-set member dispositioned | `SYNC_GATE` + `sync-set.conf` |
| Prev chapter's chain artifacts (audit.md + brief covering ch.N) | `CHAIN_GATE` |
| Render pack present or cited waiver | `PACK_GATE` + `WAIVER_GATE` |
| `author-waived` claims cite a live W-NN row | `WAIVER_GATE` + `waivers.md` |
| Declared loads resolve on disk (novel+engine only) | `LOADS_PATH_GATE` |
| Quoted evidence resolves verbatim | `CITE_GATE` |
| `used-at "quoted span"` resolves inside the loaded file | `USEDCITE_GATE` |
| loads-used declaration fields | `DECL_GATE` |
| writer-runlog.md notes/rereads/claims blocks | `NOTES_/REREADS_/CLAIMS_GATE` |
| writer-runlog.md conventions + beats receipts | `CONV_/BEATS_GATE` |
| chapter-spec.md world-threads / plan-self-audit receipt | `WORLD_THREADS_GATE` / `PLAN_AUDIT_GATE` |
| canon-pins.md present + New Elements covered | `PIN_GATE` |
| plan-check.sh ran + clean | `PLAN_CHECK_GATE` |
| Hostile plan-review receipt with verdict | `PLAN_HOSTILE_GATE` |
| Lookahead past-due rows | `LOOKAHEAD_SWEEP` |
| Prose-window exists, covers last shipped, fresh | `WINDOW_GATE` |
| Director-brief `for ch.N` current | `BRIEF_GATE` |
| POV-glimpse cadence (rolling N chapters) | `GLIMPSE_WINDOW` |
| Gate-arming files can't silently drift | `gate-diff.sh` baseline |
| Chapter refs `ch.N`; filenames `ch-NNN` | `tools/_forge-lib.sh` |

**Convention (procedure-enforced):** option-wave quality, emotional depth,
voice naturalness, scene engines, every subjective hunt the hostile subagents
own — and every rule an author adds that doesn't declare a check here.

**New-rule protocol (locked):** adding a gate / mandatory artifact / tracker
requires (a) a selftest fixture that fails without it, (b) the enforcement
mechanism named — or it files as convention, (c) a removal condition. No
third silent layer.
