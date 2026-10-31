# Webnovel Forge — Always-On Rules

This project is a skill-based fiction engine. These rules apply to **every** session
and **every** novel-related request — whether or not the user explicitly invokes
`/forge`.

## Routing

- All novel work routes through `.devin/skills/forge/SKILL.md` — read it first for
  any story task (create, plan, write, check, edit, publish).
- The forge routes to sibling skills in `.devin/skills/<name>/SKILL.md` — when a
  task matches a skill, **read that file and follow its procedure**. Don't improvise
  a procedure that a skill already owns.
- If the user's request maps to a skill (write a chapter, create a character, check
  consistency, plan an arc), load the skill — even if they didn't say "/forge".

## Step Discipline (mandatory by default)

Every procedural step in every skill is **mandatory** — a step may be skipped
only where the step itself carries an explicit condition (`if`/`when`/`skip
when`) or the author waives it in chat. Soft vocabulary never relaxes a step:
"should", "consider", "recommended", "try to" inside a step describe the
required quality of the output, not permission to skip it. Planner waves are
mandatory too — the *option the author picks* is open; *the wave running* is
not. A skill run that silently drops a step is a failed run.

## Novel Root

- Novels live in `novels/<slug>/` (sibling of this engine directory).
- The active novel's slug is in `.active-novel`. All `story-bible/`, `work/`, and
  `exports/` paths resolve under `novels/<slug>/`.
- If `.active-novel` is missing or the task is ambiguous, ask which novel.

## Templates (author-ruled 2026-10-11)

Register templates live **engine-level** at `templates/<name>/` — shared,
adopted by name, never copied or modified per-novel. A novel's
`story-bible/meta.md` `**Template:** <name>` row resolves the style
bundle: `style.md`, `checks.conf`, `tics.conf`, `_register-card.md`
all load from the template dir; novel deltas live in
`work/tools/checks.local.conf` / `tics.local.conf` and a pointer-stub
`story-bible/style.md`. `checker-config.md` stays novel-local (it binds
character voice fingerprints; templates ship a starter copy). Novels
with no `Template:` row resolve everything local (legacy). **If a
novel's register output is off, flesh out the template — never fork
it.** Resolution table: `.devin/skills/_shared/load-index.md`
§style-bundle-resolution; template catalog: `templates/INDEX.md`.

## Chapter Discipline (non-negotiable)

**Before writing or editing any chapter** — run the pre-chapter load
(chapter-writer, Step 0): **contract.md** (the shared steering layer —
the draft declares `PAYS:` rows against it), state-board, relationship-map, progression-log, reveal-plan,
chapter-pipeline, **pending-ledger**, **established-facts**, **characters/habits-and-tells**,
**lookahead**, **direction-ledger** (every chapter advances a logged
direction; nobody idles on-page), **mechanics-ledger** (novels with a
mechanics/system layer — mechanism-knowledge is ledger-bound, rule 19),
**powers/ cards** (novels with a system layer — the system card +
every ability/structure card the chapter touches; the locked cost-
model/counterplay binds every power beat; **plus every lane/craft/
society detail file the chapter surfaces** — a leveled NPC's behavior,
prices/wages, status reads, rumours, casting, classes, kids' games;
in a stratified world that's most social scenes — the society/lane
files are touched *by definition* when non-MC powered people or
power-priced texture is on-page),
character-arcs, the last ~4 chapter
summaries, relevant entity cards, **`work/chapters/ch-NNN/chapter-spec.md`**
(the renderer's surface spec — the draft renders its declared
surfaces; it never re-invents them), **the last chapter's `audit/TALLY.md`
+ `score.md`** (the repeat-offender watch — last chapter's top
finding-classes get named counters in `REPEAT-OFFENDERS:`; a class
that recurs unaddressed is a pipeline failure, not a chapter fault),
**calendar.md + timeline.md**
(the in-world clock is a tracked artifact — every scene's date must
sit inside the log's chronology; time-jumps get dated rows).
**The load must be DECLARED before drafting** — a literal file-read list
(`PRE-LOAD: <files>`), not a claim — plus a `SHAPE:` line (opens/macro/
closes, checked against chapter-shapes.md; closing skeleton never 2x
running). A chapter written without this load will contradict the bible.
**Inventory/audit/tally beats pin list membership in chapter-spec.md**
(the lacks/knows/wants the frame will hold — a named list, not a vibe)
so the gate can diff membership drift instead of re-deriving intent.

**No-abstraction rule (author-locked 2026-09-26 — hard gate; scope is
config-owned):** the abstraction fault-classes — aphorism-enders,
shape-of-a-feeling interiority, category-comparison — are the gate;
*which of them are armed, plus the named-emotion verdict, lives in the
novel's `style.md` + `checker-config.md` + `checks.conf`.* A novel may
waive or invert rows there (waived by author 2026-10-01 for a
named-emotion restyle: naming became permitted — the other armed rows
stay live per that novel's config). The nitpicker hunts whatever the
novel's config arms, line-by-line; a failing chapter does not ship.

**Life-glimpses (author-locked 2026-09-26 — MANDATORY; convention is
config-owned):** every 2–3 chapters carry a POV-switch scene — **at
least 3–4 paragraphs**, a complete moment in another character's head
(their own weather, sourced from their card — never MC-adjacent
surveillance). **Format default:** the open fence carries the owner's
name — `*** <Name>'s POV ***` — and a bare `***` line closes it; an
anonymous owner takes a role-name (`*** the watcher's POV ***`). The
first paragraph still must establish the location or the person
(anchor-object, place-detail, voice-tell). The word "glimpse" never
on-page. The world breathes around the MC. **The cadence and fence
convention are the novel's `checker-config.md`'s where it pins them —
a novel may re-pin or waive the format there; the defaults above hold
where it's silent.**

**After writing or editing any chapter** — run the post-chapter sync (forge output
rule 12): update timeline, state-board, relationship-map (+ relationships/ files),
progression-log, org-board, maps, character-arcs, glossary, pov-map, emotional-map,
reveal-plan, foreshadowing, b-plots, ledger, callbacks, chapter-pipeline,
**pending-ledger** (paid/opened items), **mechanics-ledger** (novels
with a mechanics layer — status flips per rule 19), **growth-ledger** (micro-growth
beats: who grew, which lane, the evidence, cumulative stage —
author-locked 2026-10-06), **established-facts** (any asserted habit/prior-use the chapter claims — log or trace it),
**action-beats** (load-bearing physical actions must render at sequence length —
  approach/micro-beats/cost/result; ≥3–4 paragraphs is the default — the
  novel's checker-config re-pins; compressed majors = rewrite;
  the checker's beats-ok file reconciles each flagged candidate), **lookahead** (statuses/deadlines),
**calendar.md + timeline.md** (every chapter stamps its in-world date row —
  checker hard-fails without one), and write
the chapter summary — then **git-commit the novel tree**
(`git add -A && git commit -m "ch-NNN: <title> — post-gate sync"`;
the canon lives in a git repo — any novel missing one gets inited by
`tools/novel-git-init.sh`). **Create missing
files — a missing tracker is a gap, not an exemption.** Row-based trackers keep
full detail for the **last 30 chapters**; older rows compact at phase end (or
~150 lines) into `story-bible/archive/<tracker>.md` — archive, never delete;
living references (cards, lookahead, pending-ledger, foreshadowing, reveal-plan,
established-facts) are exempt. **Compaction precondition (added
2026-10-16):** rows may compact only after a **bible-audit**
(`.devin/skills/bible-audit/SKILL.md` — the reverse sweep: trackers
re-derived against shipped prose, fired at every phase close inside
chapter-gate) covers them — archived rows carry a
`covered by bible-audit-<id>` cite. Compaction without a covering
audit bakes ledger drift permanently. Then — **after the writer reports and the
author says go** (pipeline parts, below) — the **chapter-gate**
(`.devin/skills/chapter-gate/SKILL.md` — author-locked 2026-10-04): the
single entry point for ALL verification. It runs
`work/tools/chapter-check.sh` (the mechanical gate, armed per the
novel's `checks.conf`), then fans **consistency-check, prose-integrity
(one hostile close-reader running the nitpicker → dialogue → emotion
passes — files all three ledgers), and pipeline-integrity** out to
independent hostile fresh-eyes subagents (+ **refiner** on trigger, +
**story-health** + **bible-audit** on phase-boundary/halfway triggers
only) — each writing its findings to
`work/chapters/ch-NNN/audit/<checker>.md`. Every finding resolves to
FIXED / KEEP-with-reason / FALSE-POSITIVE-with-evidence — **nothing is
flag-only; "minor" is not a disposition** — and a recheck pass by an
agent that did not do the fixing must return zero new findings and
zero regressions before the chapter counts as done. Checkers read the
novel's markup + register conventions from
`story-bible/checker-config.md`. **After a chapter clears the gate,
the chain runs story-scorer → story-director:** the **scorer**
(`.devin/skills/story-scorer/SKILL.md` — fresh-eyes subagent, reads
the whole chapter) files `work/chapters/ch-NNN/score.md` — a /100
judgement across character/story/design/prose/overall fronts with
evidence cites and the weakest-3 named; at a phase close it also
files `story-bible/scores/phase-NN.md` (re-reads the whole phase
chapter by chapter). **Author-locked 2026-10-09 — the 88 floor:** a
chapter scoring **below 88 does not ship** — it returns to revision
against the score file's LOSS-ITEMIZATION/WATCH-FLAGS/weakest-3,
re-verifies through the gate on touched surfaces, and re-scores until
**≥90** (the author's bar — a redo landing 88–89 has not cleared it).
88–89 and the sub-90 band fire the director's learning protocol;
sub-88 is redo, not disposition. **Honesty note (2026-11-09):** the
/100 is the engine scoring its own output — a self-assessment
tripwire for failures, not proof of quality. The metric of record is
the `AUTHOR-SCORE:` row on the score file (the author's own rating)
and, once publishing, real reader signal. The floor's job is catching
regressions, not certifying excellence. Then the **story-director**
(`.devin/skills/story-director/SKILL.md` —
auto-fires post-sync) reads the score into its brief and maintains
`story-bible/director-notes.md` — its private playbook of what
prescriptions actually raise scores: it files `story-bible/director-brief.md` — the
next chapter's prescribed direction, tempo flags, cast clock,
progression budget, and **MC-growth prescription** (which lane/beat/
stage-vector the chapter owes — growth is a director-owned lane:
trackers record backward, the director prescribes forward — all of it
steered by `arcs/growth-trajectory.md`, the novel-level person-ladder
the director files and every arc compass confirms a rung from) — which
**chapter-planner must load before Wave 0**. **The chain pauses here:**
the planner is a new part — the director ends by *asking* whether to
plan the chapter, never auto-invoking (pipeline parts, below).
**The prose window (author-locked 2026-10-09):** before its engines
run, every director run spawns a hostile fresh-eyes subagent that
reads the ACTUAL PROSE of the last ~5–10 shipped chapters
(`work/chapters/ch-*.txt` — no trackers, no summaries, cold context)
and files `story-bible/prose-window.md`: per-chapter felt
progression, per-character felt reads, sameness, genre-stock flags,
dead bands, promised-not-felt moments, register flatness, carried
pressure, and a PROGRESSING / STALLING / DRIFTING verdict. **Mandatory load for the director's engines AND
chapter-planner's Wave 0** — a missing or stale window (not covering
the last shipped chapter) blocks both; never wave on a stale window.

**Pipeline parts — the flow asks between stages (author-locked
2026-10-14):** the chapter pipeline runs as five parts, and no part
auto-invokes the next — each part's last step is a plain ask in chat:

1. **Direction** — story-director (auto inside the gate tail, or on
   demand) files `director-brief.md` → asks *"Plan the chapter?"*
2. **Planning** — chapter-planner (waves → plan-gate) locks
   `chapter-spec.md` → asks *"Render the chapter?"*
3. **Rendering** — renderer renders every scene surface to
   image-test granularity, verifies it against canon + prior renders,
   writes durable detail back into cards → files
   `work/chapters/ch-NNN/chapter-spec.md` → asks *"Write the chapter?"*
   (author-locked 2026-10-14 — the render pass exists so the draft
   composes instead of conjuring; an explicit author waiver may skip
   it, recorded `PACK: none (author-waived, W-NN)` in loads-used —
   the writer's Step 0.5 flesh-check then stands at full weight)
4. **Drafting** — chapter-writer drafts, self-revises, runs the
   post-chapter sync → asks *"Run the chapter-gate?"*
5. **Closeout** — chapter-gate → story-scorer → story-director runs as
   one automatic part (verdict → score.md → next brief) → ends at the
   filed brief, which is Part 1's ask again.

A "yes" invokes the next part with the completed part's context.
Anything else **stops the run and reports state** — what's filed,
what's pending, and the resume line ("plan ch.N" / "render ch.N" /
"write ch.N" / "gate ch.N"). A declined handoff never softens a
requirement: an ungated chapter is *undelivered* (not shipped), an
unwritten chapter unstarted — the ask moves the *when*, never the
*whether*. Internal gates stay internal: the plan-gate inside
Planning, the pack audit inside Rendering, and the checkers inside
Closeout run without asking — the asks sit at the four part
boundaries only (Direction→Planning→Rendering→Drafting→Closeout:
four handoffs among five parts). The same rule binds the director's other
zoom tiers: a filed phase review asks before phase-planner, a filed
arc compass asks before arc-planner — the director prescribes and
files; the author invokes.

**Register fidelity (author-locked 2026-10-02):** when a novel's
style.md cites a reference text, the register is the CORPUS, not the
spec — a spec that says "copy X" means the draft's sentences must be
able to sit next to X's sentences. Before delivery: read ≥3 reference
paragraphs against ≥3 draft paragraphs at line level; reconcile every
register-drift flag in the compliance report. Drift-classes are
whatever the novel's checker-config/register-card names (e.g.
verdict-declarations, withhold-flips, lyric similes, narration-only
interiority, em-dash cascades under one corpus — another corpus
*requires* narrator verdicts and its drift-classes differ) — a flagged
class is a revision flag even when every other gate passes. (ch.1 v5
of am-i-the-only-one shipped the first corpus's drift under a clean
spec-run and the author had to catch it by eye.)

**Hostile-audit posture (author-locked 2026-10-02; strengthened
2026-10-04):** every checker (nitpicker, consistency-check,
dialogue-check, emotion-check, refiner, and any future audit role)
runs hostile verification as a **fresh-eyes subagent under the
chapter-gate** — **never trust the writer**. Claimed PASSes, writer-runlog.md,
and compliance reports are allegations to re-derive, not evidence.
Assume ≥1 fault is hiding and hunt it; check how a thing could be
broken, not whether it looks right; borderline resolves to FLAG, not
forgiveness; **every fault found gets fixed or dispositioned with a
written reason** — a flag is a fix not yet done, not a severity the
checker waives (only verified false-positives survive as
flagged-and-argued, and they get re-argued at recheck). Every PASS
must name the hunt that failed to break it.

**Character DOB hard gate (author-locked 2026-09-29):** every character
card MUST carry a `Born:` field (in-world TA year). Ages on-page derive
from `Born:` + calendar.md's current in-world date — never from vibes.
chapter-check.sh fails the chapter if any card lacks `Born:`. **Guess-rule:**
when no exact age is stated but a soft cue exists ("about 50", "middle-aged"),
pin the estimate as real (`~TA 9XX, est.`) until an on-page fact contradicts
it — then the card updates with a changelog line. Ensemble/org/log files
carry `Born: n/a` so the gate still reads them.

**Calendar/timeline tracking (author-locked 2026-09-29):** every role in the
pipeline — planner, writer, editor, refiner, all checkers — loads
`calendar.md` + `timeline.md` and keeps them current. The current in-world
date drives all age math and deadline math ("eleven days to intake" means
eleven dated days). A chapter cannot contradict the log's chronology.

## Planner Pattern

The planner skills (chapter-planner, phase-planner, character-planner, city-planner,
location-forge, ability-forge, creature-forge) present options **incrementally in chat** — one
dimension per wave, 3 options each (5 options in chapter-planner — anchor,
beats, and chapter dimensions alike). The author picks / mixes /
modifies per wave; each wave builds on prior picks. Every wave carries a marked
recommendation (the planner's pick + one line of why) — the author still decides.
Assemble the full result in chat for confirmation, then lock to the bible.

**The choice advisory (author-locked 2026-10-16 — mandatory on every
presented option-set):** the recommending hand must not be the
generating hand. Every wave, option-set, and author-escalation carries
an `ADVISORY:` block from a fresh-eyes subagent that **did not
generate the options** — recommended pick, a one-line case per option,
and the strongest argument against its own recommendation, cited to
evidence (contract rows, director brief, prose-window flags, trackers).
The author's pick records `advisory: followed / declined (<why>)` in
the locked artifact. Protocol + batching rules:
`.devin/skills/_shared/choice-advisory.md`. This binds every
wave-presenting skill — planners, forges, and the four pipeline-part
asks alike.

The planner ladder is **director-gated at every zoom** (author-flagged
2026-10-08): **arc-planner** may not plan an arc without the filed **arc
compass**; **phase-planner** may not open a phase's waves without the
director's **phase review** for that phase; **chapter-planner** may not
start Wave 0 without the **chapter brief** — all filed to
`story-bible/director-brief.md` by story-director. If the tier's
prescription is missing, run story-director first — never wave on sand.

Sub-entities that need real depth delegate to their own skills mid-process (a city's
guild → org-forge, a character's skill → ability-forge, a scene's place →
location-forge) — no orphan references. The pre-chapter entity-flesh check
invokes them **mandatorily** when a card sits below needed depth. **Never write
an entity card directly** — not even a stub. Every new entity goes through its
owning skill's wave process (compressed waves allowed at low depth, but the
author picks the waves' options).
Skills go domain-by-domain in batches until "enough"; levels are a separate pass
after the kit is set. Creature/character powers each get a locked ability-forge
card linked from the owner file — no orphan powers. **Lock ordering
(added 2026-10-09):** a parent card may not lock while a delegated
sub-forge is unresolved — pending delegations are lookahead rows with
owner+deadline, not shipped canon. **Card status (added 2026-10-09):**
every entity card writes `canon-pending` at lock and carries
`**Battery:**` + `**Waves run:**` lines; only the director's creation
audit flips it to LOCKED. **Index row (added 2026-10-10):** every card
also carries a row in `story-bible/index/<category>.md` at creation —
the creating forge writes it; the creation audit verifies it exists
(file + name + status + scope) before the LOCKED flip. **Library refs
(author-locked 2026-10-15):** every entity card carries a
`**Library refs:**` line naming the reference-library entries
consulted during creation (files + sections — or `none stocked for
<class>`; an honest "none" is a documented answer, never a skip). Every
creation skill loads the library before inventing; the consult is
receipted or it didn't happen — the **director owns the check** inside
the creation audit, and a card without the line stays canon-pending.

**Relationships before debut (author-ruled 2026-10-17):** a character
card may not debut on-page — or be depended on by a locked plan —
without its **base dyads** built. A relationally-naked card is a
THIN finding exactly like a missing render block: the entity-flesh
check flags it and the creation audit verifies the rows exist at
the debut-boundary. A base dyad per meaningful pairing the debut
will touch = the fixed axes (attachment pairing · power-balance ·
stage) + agenda-toward + at least one unsaid topic, derived from
both cards and written to `relationships/<name>.md` (mirrored in
the counterpart's file) + a `relationship-map.md` row. Keystone
pairs (the ones carrying the arc) get the full Dyad Spec via
relationship-forge — bids/repairs/conflict/asymmetry/arc-shape.
Ordering: med+ characters chain **personality-forge first**
(dyads derive from two specs — relationship-forge defers without
them); a pair still missing a spec ships the base from card-fields
marked `provisional — full Dyad Spec owed at <name>'s spec`. New
mid-book debuts obey the same rule before their first scene.

Chapter-planner specifics: Wave 0 loads owed beats / opening-from / must-nots;
Wave 0.5 picks the chapter's shape (macro-form + content-type mix, checked against
chapter-shapes.md — no repeated skeletons); Wave 1 picks the anchor (who opens,
where); then a beat-by-beat chain (who → where → talk/move/act/react/reveal/describe
+ content-type → result → then-what, each transition carrying a therefore/but/
meanwhile connector — never and-then) until the spine is done; then the
**Engine Pass** (Wave 2.5 — every scene's engine card filled: want/friction-axes/
escalation/turn/cost/question/charge; unfillable fields = plan-gap, fix the chain
at plan price) and **Constants** pinned in the plan; then chapter-dimension
waves (skill displays → panel displays → reveals → new elements → emotional arc →
theme touch → B-plot touches → special scenes → ending). Waves are skipped only
when canon pins the answer. If a wave or beat touches a mechanism whose process isn't defined in
the bible (how a skill advances, what a panel displays, how a contract pays),
stop and flesh it out first — never assume it mid-plan or mid-draft. Picks assemble into `work/chapters/ch-NNN/chapter-spec.md` and lock.

**The plan-gate is mandatory (author-locked 2026-10-05):** before a locked plan
hands downstream (renderer → chapter-writer), it runs the hostile review → disposition → verify loop
(chapter-planner §5.5) — separate fresh-eyes subagents, nothing flag-only, capped
at 3 iterations before author escalation. A plan edited after the gate re-runs
the gate on the delta. Planless drafting (an explicit author waiver) still
requires the director brief — recorded as `PLAN: none (author-waived, W-NN)` in
loads-used; the brief itself is never waivable.

## Reference Library

`reference-library/` (engine root) is a stocked bank of copy-ready detail —
creatures, flora, weapons, prices, emotions, architecture, sensory banks, and more.
**Check it for ideas and details before inventing anything — vague or concrete,
planning or drafting.** `reference-library/INDEX.md` is the lookup; `ls` the relevant
subfolder for depth. Options presented to the author should already be
library-informed; stocked entries are meant to be lifted and lightly renamed, not
reinvented. Each SKILL.md names its relevant shelves under a "Reference library"
line; the full category map lives in forge §2.5. New reference-grade files get an
INDEX.md row + DONE.md line. Novel-specific canon stays in `story-bible/` — the
library is world-agnostic.

## Genesis & Templates

New novels start from `webnovel-forge/templates/` — pickable design packs
(`INDEX.md` maps genre/tags → template: style.md + checker-config.md +
checks.conf + meta.md pre-tuned). bible-init's Step 1.5 offers the pick;
a proven template beats a blank build. **Reboot path:** onboarding Path C —
archive `story-bible/` + `work/` under `archive/<date>-reboot/` (author
confirms first), re-init from a template, rebuild canon by waves; the
archived bible is research, never merged wholesale. World design routes
to `world-forge` (macro-frame waves; delegates to city/org/tech/map
forges for depth).

## The Design Gate (author-locked 2026-10-16 — the premise gets gated too)

Every tier's output runs a hostile gate EXCEPT the biggest decision of
all — the premise itself. `.devin/skills/design-gate/SKILL.md` closes
that: independent fresh-eyes subagents audit the premise as a unit —
conflict-generation economics, MC-engine longevity, promise
differentiation vs the stocked corpus, register longevity, series
destination, the premortem — at **foundation lock** (before arc-1's
outline commits) and at every **volume boundary**. Verdicts: LOCKS /
MEND-FIRST (fix-orders route to owning forges) / RETHINK. Files to
`story-bible/design-gate.md`; a MEND-FIRST the author overrides locks
with a `warrant:` line + a `waivers.md` row. Sibling to the
foundation-audit (which audits design *elements*; this gates the
design *as a premise*) — both run.

## The Index Layer (added 2026-10-10 — single source of truth)

Two indexes keep every role's file-lists canonical instead of copied:

- **`.devin/skills/_shared/load-index.md`** — the engine-side
  role→files map. Every skill's Step-0/pre-run load resolves from its
  row (a skill's doc carries the pointer, never a re-listed stack).
  **When a new mandatory bible file is created, it goes in the
  load-index once — never inside individual skills.** A skill whose
  declared load disagrees with its index row is a drift bug: file it,
  don't fork the skill.
- **`story-bible/contract.md`** — the shared steering layer (added
  2026-10-10): locked tags + reader contract + pacing sensibility +
  spine. Every steering role loads it; **plans carry `**PAYS:**`
  rows, briefs map direction-options to contract rows, score.md
  files a Contract delivery table, and pipeline-integrity's H4.5
  audits declared-vs-delivered** — the promise becomes a measured
  artifact, not a posture.
- **`story-bible/index/`** — the novel-side card registry
  (`index/INDEX.md` master + per-category files: characters, powers,
  creatures, flora, items, locations, organizations, races,
  antagonists, relationships, backstories, world, arcs, maps,
  trackers, session-logs). "Every card the chapter/span touches"
  resolves THROUGH the index — skills never invent card lists; the
  index rows carry `status` so canon-pending vs LOCKED reads at
  load-time.
- **Amendment rules:** new mandatory file → load-index rows for its
  consumers. New card → index row (part of the card-status gate).
  New category dir → new `index/<category>.md` + INDEX.md row +
  load-index note. New role/skill → new row in the load-index.
  pipeline-integrity + verification sweeps own the drift check.

## The Bible Is Truth

- `story-bible/` is the single source of truth. If a chapter contradicts it, the
  chapter is wrong — unless the bible is stale, in which case update the bible first.
- Never overwrite existing bible entries without confirmation; update with a
  changelog line (`[Ch.X] changed Y from Z to W because <reason>`).
- Reader experience is the north star — every creative decision optimizes for the
  target reader in `meta.md`.

## The Blueprint Bar (author-flagged 2026-10-08 — EVERY card)

Every entity card must carry a **drawable spec** — the measurable,
renderable surface a drafter can write from without inventing and a
reader could sketch from consistently. "A grey stone tower" fails;
"30m tapered shaft, pale grey-green stone shot with root-veins,
windows a slow helix up the south face" passes. A card that only
records function/meaning is THIN — two drafters would draw different
things, and chapters contradict each other on physical facts.

The spec lives in each card's **render block** (a named section or the
entity-type's physical/sensory block), scaled to detail level — but
never zero: even low-depth cards carry 3–5 pinned measurable facts.

Per entity type, the render block must answer at minimum:

- **Location:** footprint + shape · height + per-floor heights · wall
  thickness/materials · surface colors (inside AND out) · openings
  inventory (doors/windows — count + position + size) · internal
  layout order (what's behind the entry, where stairs run, columns/
  supports) · sightlines (what's visible from/to it) · sensory floor
  (light, sound, smell, air)
- **Character:** height + build · exact colors (eyes/skin/hair) ·
  distinguishing features (scars, marks, posture, gait) · clothing
  condition · gesture inventory · the body-detail people remember
- **Item:** dimensions + weight + balance · materials + colors ·
  wear-pattern · sound/behavior in use
- **Creature/flora:** dimensions + proportions · coloration-by-part ·
  movement signature · sound + smell · states (idle/threatened/fed)
- **Ability:** use-picture (per level-band if the render changes) ·
  effort texture on the wielder · failure visuals · bystander view
- **Org/faction:** the physical plant a scene touches — premises
  texture, uniforms/gear condition, paper-trail artifacts

**The test:** pick any fact a second drafter could get wrong (how tall,
what color, which side the stair is on) — if the card doesn't answer
it, the card fails the bar. Missing specs are a THIN finding at any
artifact audit; the entity-flesh check must demand them before a
chapter depends on the card. **Render blocks are canon** — once
locked, prose must agree with them.

## The Excellence Bar (author-flagged 2026-10-08 — design, not prose)

Completeness is not quality. A card can be fully drawable and still be
the mediocre thing a hundred novels already did. Every design element —
arc-shape, phase spine, entity, mechanic, signature beat — must pass a
**judgment gate**, not just an existence gate:

1. **Name the mediocre default.** What does the genre's average version
   of this element look like? State it in one line — the comparison is
   mandatory, not optional.
2. **Verdict it honestly:** `DISTINCTIVE` (only this novel would do
   this) / `SERVICEABLE` (competent, genre-expected — fine for
   background texture, not for load-bearing beats) / `GENERIC` (the
   mediocre default in a reskin — fails) / `WEAK` (actively hurts —
   fails).
3. **Load-bearing elements may not lock at GENERIC.** Anything a
   phase's spine, a signature beat, or a named entity's hook rests on
   must be DISTINCTIVE — or consciously-chosen SERVICEABLE with the
   reason written down.
4. **The director is a hostile editor, never a yes-man.** A review
   that finds everything fine is a failed review — every prescription
   names the weakest element in the span and either fixes it or defends
   it. Disagreeing with the author's instinct is allowed; the
   recommendation must be *argued* — "the author might like it" is not
   an argument.
5. **"Better" has a direction — and risks get mended, not carried.**
   A GENERIC verdict comes with the fix-lane — the sharper, more
   specific, more honest version (or a route to its owning skill).
   Every risk and *borderline* issue an audit surfaces gets a
   brainstormed mend at filing time: designed fixes, owners,
   deadlines. A noticed risk left unmended is the director's debt,
   not the book's.
6. **Who decides:** the director argues the verdict; the author rules.
   Nothing locks at GENERIC unless the author picks it with eyes open.
7. **World-class is the bar, not "good enough."** Even DISTINCTIVE
   elements get the ceiling question: what would the world-class
   version of this do that this one doesn't? The delta is filed per
   element — a design nobody pushes upward is a design standing
   still.
8. **The elevation pass is mandatory — and tier-scoped.** Every
   audit ends with the next-level pass for ITS tier:
   - **Foundation** lifts world/mechanics/systems and world-entities
     (the draft's leaks, the tower-mind law, a neighbor-ring, a
     seed-economy — never one named villager).
   - **Arc** lifts arc-spanning structure, threads, and cast
     (a spine-thread, a hinge-shape, a recurring face).
   - **Phase** lifts that phase's material (its turn, its texture,
     its closer).
   - **Chapter** lifts that chapter's beats and register (the
     set-piece, the moment that must land).
   - **Entity** lifts that entity's card (render, function,
     counterplay).
   A lift belongs to the tier that owns it — a village character
   is never a foundation elevation; a world-mechanic is never a
   chapter's. Nothing files "done" without its next move.

## The Creation Gate (author-locked 2026-10-08 — EVERY card)

Every entity card wraps in director authority, both directions:
- **Directive before** — the director files what the entity must be,
  the mediocre default it must beat, the load it must carry (in the
  brief's Card implications, or a CARD-SPEC). A forge run without a
  filed directive is off-process; its output gets no lock.
- **Audit after** — the finished card returns to the director:
  Blueprint Bar (drawable?) + Excellence Bar (good? mediocre default
  named) + fit-to-directive (does it do the job it was commissioned
  for?). Canon-pending until it passes — failures route back through
  CARD-SPEC or correction-order, never silently patched.

Delegation compresses the building, never the judging. This applies
to every entity tier — character, creature, flora, item, location,
org, ability, structure, system card — and at every planning tier:
foundation (world/power/location/neighbors/enemies) → arc → phase →
chapter → entity.

## Word Bans (author-locked 2026-10-13 — ALL novels)

- **"draught"** — banned; write **"potion"**
- **"slight" family** (slight/slightly/slightest) — banned; write
  **"lean"** for builds, recast adverb-uses ("a little", "a touch")

Mechanically armed in every novel's `work/tools/vocab-banned.txt`
(patterns `draughts?` + `slight\w*` — the chapter-check vocabulary
ceiling fails on any hit); writers, editors, checkers, and the
nitpicker apply the ban even where a file hasn't been seeded yet.

## The Image Test (author-locked 2026-10-13 — hard bar, EVERYTHING)

Every described entity — plant, creature, item, working, place,
person — must be granular enough that **every reader pictures the
same image**: a signature visual + exact spec (size/measure,
color-shade, structure, behavior, distance-view) + quality-tells.
**Below-bar = FAIL** at any gate — creation batteries, the chapter
gate, scoring, audits — fixed or dispositioned, never flag-only.
**No silent waivers:** if the author asks to waive or soften the
bar for a case, the skill MUST stop and re-ask explicitly (a plain
yes/no in chat) before proceeding; implicit waiving is a
process-fault. Canon + the pass-criteria:
`.devin/skills/_shared/image-test.md`. Binds all creation skills,
renderer (the pack IS the test's input), chapter-writer/planner,
story-director, scorer, and checkers.

## The Freshness Rule (author-locked 2026-10-08)

Canon changes propagate **before** they're consumed. Whenever
direction changes at any tier — a mend adopted, an arc relocked, a
mechanic adjusted — the entity cards it touches update **first**;
downstream audits, manifests, and planners must never read stale
cards. An audit that finds a card contradicting locked direction
files it WRONG, not "works around." Fresh cards are the audit's
*input*, not its output. A ledger row marked RENDER-PASS or MISSING
is a work-order — clearing it is the job, not bookkeeping.

## The Ladder Is Mandatory (author-locked 2026-10-08 — no skips)

Every tier runs the full audit protocol — read the actual cards
upstream and downstream, depth verdicts, quality verdicts with the
mediocre default named, mends designed at filing time, and the
elevation pass. Foundation → arc → phase → **chapter** → entity.
No tier is exempt; "the chapter is small" is not a reason to skip
the pass. A brief, review, or card that skips a step is invalid —
filed void, not patched later.

**Every audit files a detailed artifact — an audit that exists only
in chat is an audit that didn't happen.** The artifacts:
`foundation-audit.md` (foundation) · `director-brief.md ## Arc
compass` (arc — includes its quality pass, mends, and **elevation
list**) · `materials-ledger.md` span section (phase — manifest +
quality pass + gate results + phase-design verdict + **elevation
list**) · `director-brief.md` chapter brief (chapter — card
implications verdicts + the generic-risk flag + chapter-level
elevation line) · the card's own changelog + the ledger's
creation-gate results (entity). Every artifact must contain: what
was read, the verdicts with mediocre-defaults named, the mends
designed, and the elevation pass — **four parts, every time, in
writing.**

## Universal Author Directives (author-locked 2026-10-03 — EVERY novel)

These hold for every novel in the engine regardless of setting — the
pattern-level rules distilled from revision. Novel-specific instances
live in each novel's `checker-config.md` "Author Directives"; these
are the families the checkers audit (dialogue-check #10,
consistency-check Pass 4, emotion-check §1.5, nitpicker, writer 4.7).

**Scope note (added 2026-10-11):** the fault-classes here are universal
craft — an unfelt stimulus, a patch-note mechanic, a checklist
montage, a metric-stake, a calcified mask fail under any register.
The *numeric caps and render conventions inside individual directives*
(e.g. the antithesis count in #14, the zone list in #13, the
interiority-mark form in #16) are engine defaults the novel's
`checker-config.md` may re-pin for its own register — the directive
still fires; it fires on the novel's numbers and shapes. Where the
config is silent, the defaults below stand.

1. **Social-distance consistency** — every speaker's manner matches
   their actual relation (worshipper→deferential, equal→casual,
   superior→condescending, enemy→pressing); deference/hierarchy
   renders BEHAVIORALLY (bows, eyes, titles, apologies), never as a
   mood-summary; nobody speaks above their station unless the scene
   marks it as deliberate audacity.
2. **Register fidelity** — every voice matches its class, education,
   and age: uneducated ≠ polished clauses, child ≠ adult analysis.
3. **Economic/logistic plausibility** — every offered/carried/worn/
   eaten thing survives the local reality: who could make, buy, grow,
   or carry it; what the space can hold; what the terrain produces.
   Nothing that needs an invisible supply chain.
4. **Earned emotion** — feelings trace to the POV's lived in-story
   experience. Backstory/body-history gives physical states, not
   grief about unlived time. A reborn/amnesiac/day-old POV can't
   mourn what it never experienced.
5. **Character-true pressure** — under pressure a character does
   what THEIR spec says (silence, babble, calculation) — never the
   generic "stammered explanation" default.
6. **Explanation proportionality** — the world's frame decides what
   gets explained: systems/mechanics carry their fields (cost,
   limit, description); wonders/graces carry effect without
   arithmetic. No vague mechanics; no itemized miracles.
7. **Beats land on bodies** — every stimulus with weight gets a
   rendered reaction on someone; nothing load-bearing passes unfelt.
8. **Legibility over cleverness** — a line a tired reader reads
   twice gets rewritten simpler, more literal, more sincere.
9. **Frame fidelity (locked 2026-10-04 — generalized from ch.5 line-
   flags)** — the prose stays inside the story's frame: (a) similes/
   terms in narration come from the world's pool (each novel's
   checker-config names its anachronism-classes — a modern term is
   drift in fantasy, a fantasy term is drift in sci-fi); (b) info
   lands where the scene needs it, not where the writer had it;
   (c) artifacts exist as objects, not delivery-devices — a book
   teaches the world broadly, not just the scene's cargo;
   (d) repetition must escalate — the second beat adds detail/
   stakes/turn, an echo burns the repetition budget.
10. **Reader-model fidelity (locked 2026-10-05 — generalized from a
    ch.7 gate escape)** — the reader's accumulated model, not the
    bible's, is the referent-test: (a) a reference resolves only to
    what has been rendered on-page — canon-true is necessary, not
    sufficient (an entity carded but never shown is not a referent;
    reference-before-gloss = flag; a novel with a narration-names
    registry extends its unlock model to concept-references);
    (b) **concern-register fidelity** — narration/interiority assigns
    weight (lack, worry, grievance, dread) only to what the POV
    counts as weight, per the bible's own filing (direction-ledger
    wants, emotional-map edge registers, pending debts): a curiosity
    or deferred want rendered with grievance-weight = flag, and a
    real lack shrugged off = flag — the audit runs both ways.
    Lists/audits/tallies are the mechanical special case: every
    member must satisfy the frame's declared category ("what he
    lacked" → lacks only).
11. **Scene over summary — the montage trap (locked 2026-10-06 —
    generalized from ch.7 author notes)** — elapsed time renders as
    anchored scene or textured compression, never an activity
    checklist: "The first day he re-read… He sorted… He hauled…"
    item-per-line enumeration drains the momentum a scene keeps.
    Compression still carries one running thread of texture (weather,
    body, place, what the POV keeps doing while waiting); a stretch
    that reads like a to-do list = flag. (Mechanical proxy: the
    montage audit.)
12. **Mechanics arrive experientially (locked 2026-10-06)** — a
    mechanic the POV hasn't met is discovered through doing — test,
    observe, feel the effect — and a display/panel/book confirms or
    prices it *after*; system text never teaches first ("watch the
    shoot break soil in seconds, then `[T1 Growth x20]`," never
    "the panel laid it out flat"). (b) Every mechanics beat carries
    its felt stake — seeds planted because of the thin wrists, the
    pool counted while eating their bread: a mechanic toured without
    motive reads as a patch note = flag.
13. **Rhythm matched to tension (locked 2026-10-06)** — sentence
    length is the tension instrument: short/fragmented buys urgency
    and lands impact; waiting/thinking/routine runs legato — clauses
    joined (and/but/as/while, participial phrases), length varied.
    Three short sentences in a row inside a low-tension stretch spend
    the impact budget = flag — combine two. Ultra-short is reserved
    for spikes and realizations. (Mechanical proxy: the staccato
    audit.)
14. **Antithesis is rationed (locked 2026-10-06)** — "not X but Y"
    contrasts, "Not A, not B" fragments, "no <noun> verbing"
    litanies, self-canceling images ("awake in a body already
    awake"): ≤1 per chapter total. The default says what the thing
    IS; a narrator who keeps telling you what things aren't reads as
    the author correcting himself — and ages the POV's voice up.
    (Mechanical proxy: the antithesis count.)
15. **Optimization vs humanity — the project-manager trap (locked
    2026-10-06 — generalized from author notes on progression
    chapters)** — in system/economy/progression stretches, the POV
    who only calculates (rates, yields, optimal allocation) reads as
    a project manager, and project managers don't have arcs. Every
    optimization stretch needs a human counterweight: a
    mathematically-wrong choice made for a humanly-right reason
    (spending the hoarded pool on a kid's scraped knee), or the
    math-vs-humanity conflict rendered on-page. KPI-thinking with
    neither = flag.
16. **Persona-mask chafe (locked 2026-10-06)** — when the POV
    performs a role they aren't (god/lord/leader/expert/impostor),
    each external performance pairs with an interiority mark of the
    real, vulnerable self underneath. The mask chafes or it
    calcifies — and the reader forgets who's inside it. Consecutive
    role-beats with no interiority mark = flag. (The mark is a
    flicker, not a meltdown — one honest clause suffices.)
17. **Macro collapses to micro (locked 2026-10-06)** — collective
    stakes carry emotion only through a named face or visceral
    detail: "feeding the village" is a spreadsheet goal; "enough to
    stop the kid staring at her empty bowl" is a stake. An
    emotional beat whose object is a metric (the population, the
    residents, the pool, the kingdom) = flag.
18. **Progression carries weight (locked 2026-10-06)** — every
    power-up (level, rank, breakthrough, promotion, new ability,
    new tool) extracts a cost, alienation, hard truth, or sacrifice
    alongside the gain — pure-positive dings are patch notes, not
    arc beats. The gain may stay net-good; the weight is what makes
    it development instead of bookkeeping.

19. **Mechanism-knowledge is ledger-bound — epistemic-leakage
    law (locked 2026-10-07)** — the POV may only claim a mechanism
    (how X works, what X costs, where X comes from) that traces to:
    (a) the novel's `mechanics-ledger.md` VERIFIED/SUSPECTED row,
    (b) the book-canon's public model, or (c) framed hypothesis/
    ignorance/anomaly. Displays/interfaces show *state* (labels,
    numbers, costs) but never explain *cause* — knowing-that ≠
    knowing-how; a UI can't transmit mechanism. Undiscovered
    mechanics may still *affect* scenes as anomalies ("the sprouts
    came up too fast" legal; "the saturated air made them fast" =
    leakage). Built things are **built** (design + effort + time +
    comprehension), never purchased — a bare-minimum cost buys a
    bare-minimum result, never the finished thing. The ledger is
    the tracker: pre-chapter load reads it; post-chapter sync
    stamps status flips (UNDISCOVERED→HYPOTHESIS→VERIFIED); the
    consistency checker audits mechanism-claims against it.

**Bridge/system chapters — the master rule (locked 2026-10-06):**
when a chapter's spine is waiting, farming, economy, or system
management, the System provides the plot and the character's flaws
and fears provide the story. The planner must name the chapter's
Optimization-vs-Humanity conflict (what the math says / what the
humanity says / where they collide) before it locks; the writer
must render it; the checkers hunt all four patterns (15–18). A
calm, optimized, fully-accepting POV inside a system chapter is a
locked character — the chapter may be quiet, the person may not.

## Waiver Discipline (author-locked 2026-10-16 — waivers are ledgered, never waved)

Every machinery waiver — a skipped render pass, a planless draft, an
image-test softening, a deferred card, a gate step bypassed — is a
real decision with a real cost, and it lands in
`story-bible/waivers.md` as a numbered row **before** it's honored:

```
| W-NN | <date> | what was waived | scope: one-shot|standing | reason (author's words) | cost-note (what historically breaks — cite gap-log/director-notes evidence where it exists) | expires (standing waivers re-confirm each phase) |
```

Rules:

- **Cost before acceptance** — the skill taking the waiver must state
  what the waived step protects *before* accepting it ("waiving the
  render pass removes the canon sweep + Touch-Manifest; ch-6's 230
  findings include what it caught"). A bare "skip it" with no stated
  reason is declined once and re-asked with the cost on the table.
- **Repeat-waiver escalation** — the same machinery waived 2×
  consecutively triggers a filed cost-review (the ledger's own rows +
  any escape evidence) before a third is accepted. Waiving the same
  thing forever is a policy change wearing a waiver's clothes.
- **Cited, not claimed** — every `author-waived` string anywhere
  (loads-used, chapter-spec.md, render-pack headers, writer-runlog.md) must cite its
  `W-NN` row. An uncited waiver is an unrecorded one — the mechanical
  gate's `WAIVER_GATE` fails on it.
- **pipeline-integrity owns the audit** — H11 verifies every claimed
  waiver resolves to a live, unexpired ledger row.
- **Standing waivers expire** at each phase close — re-confirm or
  lapse; an expired waiver still claimed is a finding.

## Session Logging

After each forge session, write a session log to `story-bible/session-logs/`
(following session-logger format) — what was created, chosen, rejected, and learned.
This feeds the forge-optimizer.

## Lookahead Ledger (mandatory phase-boundary check)

`story-bible/lookahead.md` tracks **what the story will need 1–2 phases before
it needs it** — required entity cards, canon/lore locks, reference-library
coverage, author decision points, and deliverables-by-chapter.

- **At every phase START:** refresh the rows for the phase just opened AND the
  next one (always 2 ahead); gap-scan and flag ❌/thin rows to the author;
  raise decision points early — never discover a need at drafting time.
- **At every phase END:** reconcile each row (used-as-planned / improvised /
  deferred / dropped / missed) into `## Reconciliation log` — expected vs
  actual — and feed friction notes to the session log + forge-optimizer.
- **Check it during chapter planning too** — a chapter that needs an entity
  not yet built is a gap this file should have caught.
- **Overpreparedness doctrine (author-locked 2026-09-25):** always build one
  depth-tier deeper than the immediate need — a "low" entity gets a med card,
  a "med" gets a full. Cards are cheaper to have and not need than to need
  and not have. Being overprepared is the default, not the exception.
- **Flag, don't smudge (author-locked 2026-09-25):** if a skill/power/ability
  would overlap an existing one or rest on a vague description, do NOT ship
  it as done — mark it 🔶/TBD and say so. Every designed power must be
  distinguishable from what already exists, and uncertainty gets surfaced,
  never hidden.

## Gate contract (added 2026-11-09)

Which "non-negotiable" rules are actually enforced, and by what. A rule not
in this table is a **convention** — followed by procedure, spot-audited, and
honestly labeled as such; it is NOT a silent guarantee.

| Rule | Enforcement |
|------|-------------|
| Character `Born:` field on every card | `DOB_GATE` — `chapter-check.sh` fails |
| Calendar date-row per chapter | `CALENDAR_GATE` |
| `post-ch.N` header currency | `CAL_HEADER_GATE` |
| Every sync-set member dispositioned | `SYNC_GATE` + `sync-set.conf` |
| Prev chapter's chain artifacts (score.md + TALLY.md + sidecar dir) | `CHAIN_GATE` |
| Render pack present or cited waiver | `PACK_GATE` + `WAIVER_GATE` |
| `author-waived` claims cite a live W-NN row | `WAIVER_GATE` + `waivers.md` |
| Declared loads resolve on disk (novel+engine only) | `LOADS_PATH_GATE` |
| Quoted evidence resolves verbatim | `CITE_GATE` |
| `used-at "quoted span"` resolves inside the loaded file | `USEDCITE_GATE` |
| loads-used declaration fields (PRE-LOAD/SHAPE/etc.) | `DECL_GATE` |
| writer-runlog.md blocks (check-log + sync-stamp + satisfaction) | `NOTES_GATE` |
| writer-runlog.md covers the six passes | `REREADS_GATE` |
| chapter-spec.md world-threads / plan-self-audit receipt | `WORLD_THREADS_GATE` / `PLAN_AUDIT_GATE` |
| Lookahead past-due rows | `LOOKAHEAD_SWEEP` |
| Prose-window exists, covers last shipped, fresh | `WINDOW_GATE` |
| Director-brief `for ch.N` current | `BRIEF_GATE` |
| POV-glimpse cadence (rolling N chapters) | `GLIMPSE_WINDOW` |
| Gate-arming files can't silently drift | `gate-diff.sh` baseline |
| Chapter refs in tracked files use `ch.N`; filenames `ch-NNN` | canonical parse via `tools/_forge-lib.sh` |

**Convention (enforced by procedure, not a machine):** option-wave quality,
emotional depth, voice naturalness, scene engines, every subjective hunt the
hostile subagents own — and every rule an author adds that doesn't declare
a check here.

**New-rule protocol (locked):** adding a gate / mandatory artifact / tracker
requires (a) a selftest fixture that fails without it, (b) the enforcement
mechanism named — or it files as convention, (c) a removal condition. No
third silent layer.
