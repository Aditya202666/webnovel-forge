# Load Index — the canonical role→files map (single source of truth)

**Purpose:** every skill resolves its Step-0 / pre-run loads from THIS
file. A skill's own doc carries the pointer
(`LOADED: per _shared/load-index.md §<role>`) plus only its genuinely
role-unique additions — never a re-listed copy of the shared stack.
When a new mandatory file is added to the bible, it goes HERE once;
the roles that consume it get it in their row — no per-skill edits.

**Paths** are novel-root relative (`story-bible/` unless shown). `work/`
paths are chapter-dir relative. Engine paths (`reference-library/`,
`.devin/skills/`, `.devin/skills/<name>/` shelves) stay inside each
skill's own doc — they're engine assets, not bible files, and belong
to the skill's reference shelf, not this index.

## Conditional flags

| Flag | Meaning |
|---|---|
| `MECHANICS` | novel has a mechanics/system layer (mechanics-ledger + powers/) |
| `SYSTEM` | novel has powers/ cards (abilities/structures/flora/creatures system cards) |
| `MULTI-POV` | more than one POV character on the roster |
| `CORPUS` | style.md cites a register corpus (`_register-card.md`) |
| `GROWTH` | MC-growth tracking armed (growth-ledger + arcs/growth-trajectory) |
| `SPAN` | the run touches an arc/phase span (planner/director tiers) |
| `CITY` | novel has city/district detail files (locations/, world/) |
| `TEMPLATE` | novel adopts an engine template — `meta.md` carries `**Template:** <name>`; the style bundle resolves from `webnovel-forge/templates/<name>/` |

## Style-bundle resolution (TEMPLATE — author-ruled 2026-10-11)

Templates are **engine-level and shared** — adopted by name, never
copied, never modified per-novel. When `meta.md` carries
`**Template:** <name>`:

| file | resolves from |
|------|---------------|
| `style.md` | `templates/<name>/style.md` — the novel's own `story-bible/style.md` is a pointer stub + novel-delta rows |
| `checks.conf` | `templates/<name>/checks.conf` (+ `work/tools/checks.local.conf` overlay) |
| `tics.conf` | `templates/<name>/tics.conf` (+ `work/tools/tics.local.conf` overlay) |
| `_register-card.md` | `templates/<name>/_register-card.md` (+ corpus dir it cites) |
| `checker-config.md` | **novel-local always** — binds this novel's voice fingerprints |

Anywhere this index or a skill says `style.md` / `checks.conf` /
`tics.conf` / `_register-card.md`, read "the template-resolved
file" under TEMPLATE. Novels with no `Template:` row resolve all
of it novel-local (legacy). If a chapter's register output is off,
flesh out the TEMPLATE — not a per-novel fork.

## Load-depth tiers (added 2026-10-11)

The ALWAYS stack is a budget, not a ritual — ~40 files at full
attention is the dilution this index exists to manage. Every row
below reads at one of three depths, and the `used-at` column must
show the depth used:

| Tier | What it means | `used-at` semantics |
|---|---|---|
| **FULL** | read completely before the run — canon that binds every line (state-board, direction-ledger, mechanics-ledger, contract, plan/brief/window, the touched cards, TALLY+score weakest-3, narration-names, the corpus REGISTER files) | the rows applied |
| **SKIM** | read structure + the rows matching this run's cast/domains (relationship-map rows for on-page pairs, org-board rows for featured orgs, habits-and-tells rows for speakers, summaries for ending-skeleton variety, materials-ledger rows for surfaced entities) | `skim — <rows used or "no match">` |
| **RESOLVE** | opened only when the named trigger fires (reference-library entries via INDEX, lane/craft/society files when the chapter surfaces them, domain rows in the checker config) | `resolve — <trigger>` or `not fired — <why>` |

A FULL file skimmed, a SKIM file never opened, or a RESOLVE row with
no trigger named are the same failure — the load's *depth* is the
contract, not just its presence. pipeline-integrity audits the
depth, not just the row.

## Merged ledgers — logical names still bind (added 2026-11-10)

Post `bible-merge`, a novel's trackers live in five ledgers; every
load row below keeps naming the **logical** tracker — the physical
file resolves via `work/tools/TRACKER_MAP` (tools: `resolve_tracker`
in `_forge-lib.sh`; agents: open the ledger and go to the
`## <tracker> (merged tracker)` section):

| Ledger | Holds the logical trackers |
|---|---|
| `time.md` | calendar.md · timeline.md |
| `state.md` | state-board.md · progression-log.md · materials-ledger.md · ledger.md · mechanics-ledger.md |
| `people.md` | relationship-map.md · emotional-map.md · character-arcs.md · growth-ledger.md · pov-map.md · characters/habits-and-tells.md |
| `plot.md` | chapter-pipeline.md · pending-ledger.md · reveal-plan.md · foreshadowing.md · direction-ledger.md · lookahead.md · b-plots.md · world-threads.md · callbacks.md |
| `canon.md` | established-facts.md · narration-names.md · glossary.md · chapter-shapes.md |

Depth rules apply per logical tracker, not per ledger: `calendar.md`
is FULL means its section of `time.md`, not the whole ledger.
Unmerged novels keep their flat files — the map simply doesn't exist.

## The card indexes (novel side — `story-bible/index/`)

Roles resolving "every card the chapter/span touches" resolve them
THROUGH the bible's index files, not by inventing lists:

- `story-bible/index/INDEX.md` — master listing + amendment rules.
- Per-category indexes: `characters.md`, `creatures.md`, `flora.md`,
  `items.md`, `locations.md`, `organizations.md`, `powers.md`,
  `races.md`, `antagonists.md`, `relationships.md`, `backstories.md`,
  `world.md`, `arcs.md`, `maps.md`, `trackers.md`, `session-logs.md`.
- **Card-creation rule (creation gate, both directions):** a card is
  not LOCKED until it carries an index row — the creation audit
  verifies the row exists (file + name + status + scope + one-line
  role). New category? New index file + INDEX.md row.
- Skills consume index rows for "every X card" requirements; the
  index rows carry `status` so canon-pending vs LOCKED is visible
  at load-time.

---

## Role rows

### `chapter-writer` — Step 0 (pre-chapter load)

ALWAYS — **FULL** (read completely, every run — they bind every line):
`contract.md` (locked tags, reader contract, pacing sensibility) ·
`director-brief.md` (**never waivable**) ·
`work/chapters/ch-NNN/chapter-spec.md` (beats + surfaces + engines —
the merged spec, 2026-11-10) ·
`work/chapters/ch-NNN/canon-pins.md` (**the fact-layer, distilled —
names/forms, derived numbers, reserved-terms, dates, mechanics-rows,
contract rows, pending-due, inherited state, armed lookahead,
asserted facts, the direction row; the trackers behind it —
narration-names, pending-ledger, calendar/timeline, mechanics-ledger,
state-board, lookahead, established-facts, direction-ledger — move to
RESOLVE: opened at sync-write or when a pin proves thin, never
pre-loaded whole**) ·
`checker-config.md` · `style.md` · `chapter-shapes.md` ·
**`work/chapters/ch-<N-1>/audit.md` + `work/chapters/ch-<N-1>/score.md`**
(the repeat-offender watch-list — last chapter's top finding-classes
are this draft's named counters; declared in PRE-LOAD as
`REPEAT-OFFENDERS:`)

ALWAYS — **SKIM** (read the structure + the rows matching this
chapter's cast and domains): `relationship-map.md` (on-page pairs) ·
`progression-log.md` (recent rows) · `reveal-plan.md` (armed /
near-due rows) · `chapter-pipeline.md` (this chapter's row +
neighbors) · `character-arcs.md` (on-page characters) ·
`characters/habits-and-tells.md` (speaking characters) ·
`pov-map.md` · `emotional-map.md` (recent rows) · `foreshadowing.md`
(armed / near-due rows) · `b-plots.md` (active rows) · `callbacks.md`
(owed rows) · `org-board.md` (featured orgs) · `glossary.md` (terms
the chapter uses) · `ledger.md` (recent rows) · `materials-ledger.md`
(entities the chapter surfaces — Step 0.5's flesh-check reads
needed-depth against it) · the last ~4 chapter summaries
(`chapter-summaries/` — the ending-type variety check needs the run,
not just the last one)

ALWAYS — **RESOLVE** (open when the named trigger fires):
`index/INDEX.md` (resolve the chapter's entity cards through it —
trigger: a card the chapter touches) · `domains.conf` rows (trigger:
the checker flags a domain the chapter touches) ·
**`narration-names.md` · `pending-ledger.md` · `calendar.md` +
`timeline.md` · `mechanics-ledger.md` · `state-board.md` ·
`lookahead.md` · `established-facts.md` · `direction-ledger.md`** (the
trackers canon-pins.md distills — triggers: **sync-write** (the
chapter's own rows land here at post-chapter sync) or **pin-thin** (a
needed fact isn't in the pins — a thin pin-set is a plan-fault to
disposition, not a gap to guess around — the ask-first rule binds))

CONDITIONAL `EVENT-BANKS` (added 2026-10-11): the owning entry's
block whenever the plan/brief names a typed supply —
`power-systems/conflict-taxonomy/` + domain file (trigger: brief
names an event-type) · `relationships/relationship-taxonomy/` +
domain file (trigger: an edge-event — reveal/test/separation/
betrayal/repair/romance-arc — named for a chapter or a relation
payout is owed) · `story-craft/comedy/` (trigger: a comedic type
or humor register is prescribed — load the scene-type entry +
`joke-mechanics.md` §B/C/D for the units and lanes the plan's
beat-cards call) · `org-craft/` (added 2026-10-11 — trigger: the
plan/brief names an org type or org-event — founding, succession,
audit, purge, recruitment drive, trade war, mutiny, siege-craft,
subversion; load `org-craft/INDEX.md` + the domain file matching
the org: sect/kingdom/business/army/city, or `org-craft.md` for
the shared engine + specialist orgs). (**RESOLVE** — the entry's
beat-shape is the writer's render spec; its failure modes are
render constraints.)

CONDITIONAL `MECHANICS`: `mechanics-ledger.md` (**FULL** —
mechanism-knowledge is ledger-bound) · every `powers/` card the
chapter touches (**FULL**) **plus every lane/craft/society detail
file the chapter surfaces** (**RESOLVE** — trigger: a powered NPC,
prices/wages, status reads, casting, classes on-page; resolve via
`index/powers.md`)

CONDITIONAL `CORPUS`: `_register-card.md` + corpus sit-test (**FULL** —
the register is a generation input, not a reference)

CONDITIONAL `GROWTH`: `growth-ledger.md` (**SKIM** — recent rows)

CONDITIONAL `MULTI-POV`: pov-cards for each POV that opens a scene (**FULL**)

Declare literally: `PRE-LOAD: <files>` + `SHAPE:` (opens/macro/closes).

### `story-director` — the director's Step-0 load (the showrunner stack — added 2026-11-10; the skill cited this row before it existed — the skill's rendered list is the canonical text)

ALWAYS — **FULL**: `prose-window.md` (the fresh-eyes prose read — Step 0.5 refreshes it BEFORE the load completes; missing/stale blocks the engines) · `director-state.md` (tempo log + cast clock + promise board) · `director-notes.md` (the private playbook — load, learn, update) · `meta.md` + `blurb.md` (the reader contract) · `story-bible/index/INDEX.md` (span manifests resolve through it) · `reference-library/story-craft/*` (all nine) · `reference-library/design/editorial-diagnosis.md` (every run)

ALWAYS — **SKIM**: `state-board.md` · `chapter-summaries/` last ~5 · `pending-ledger.md` · `lookahead.md` · `direction-ledger.md` · `growth-ledger.md` · `character-arcs.md` · `arcs/<arc>/character-growth.md` · `arcs/trajectory.md` + `arcs/growth-trajectory.md` (the ladders — plot & person; arc-tier runs verify the rung) · `reveal-plan.md` · `emotional-map.md` · `relationship-map.md` · `chapter-shapes.md` · `calendar.md` + `timeline.md` · `progression-log.md` · `foreshadowing.md` · `materials-ledger.md` · `world-threads.md` · `reference-library/narrative/serial-craft.md` §5–§7 · the latest `work/chapters/*/score.md` + `story-bible/scores/phase-*.md` at phase boundaries

CONDITIONAL `SPAN` (arc/phase runs — author-flagged 2026-10-08): every span card the tier touches, resolved through `index/` · `card-audit.md` / `foundation-audit.md` / `design-gate.md` (the filed audits + the premise gate's fix-orders — director-owned work-orders) · `reader-signal.md` when present (external gradient — an open confusion row >2 chapters is clarity debt) · `reference-library/design/*` per entity-class touched

**Merged novels:** the tracker names resolve through `TRACKER_MAP` — the director loads the ledger sections the sources folded into.

### `chapter-planner` — Wave 0

ALWAYS: the chapter-writer Step-0 stack MINUS `work/chapter-spec.md` (it writes
that) — `contract.md` is inherited from that stack — PLUS: `prose-window.md` (**mandatory — a missing/stale window
blocks the waves**) · `materials-ledger.md` · `arcs/<arc>/arc-outline.md`
+ `arcs/<arc>/phase-NN.md` (the phase plan this chapter lives in) ·
`arcs/<arc>/character-growth.md` · `arcs/trajectory.md` ·
`arcs/growth-trajectory.md` · `director-state.md` · `themes.md`
(theme-touch is a planner wave) ·
`chapter-summaries/` last ~3 · the latest `work/chapters/*/score.md`

CONDITIONAL `READER-SIGNAL` (added 2026-10-16 — if `story-bible/
reader-signal.md` exists): **SKIM** — its trends nominate wave options;
what readers actually reward/confuse is load-bearing signal for the
Wave-0 nominations list.

CONDITIONAL `SPAN`: every entity card the chapter will touch (via
`index/`)

**The planner inherits the writer's repeat-offender watch:** the last
chapter's `audit.md` + `score.md` weakest-3 are in the writer
stack it mirrors — plan-level recurrences (wrong constants, stale
premises, unpinned mechanisms) get named in the plan's PRE-LOAD row.

### `renderer` — Step 0 (the render-pass load — added 2026-10-14)

ALWAYS — **FULL**: `work/chapters/ch-NNN/chapter-spec.md` (the locked plan —
beat chain, engines, constants, interactions, displays, New Elements,
Inventions register) · every entity card the chapter touches
(resolved through `index/` — render blocks bind the pack) ·
`canon-pins.md` (**touch-index** — the pin-set names what this chapter owns;
verifier roles still open the source tracker when a row is load-bearing,
never trust the pin itself) · `established-facts.md` · `narration-names.md` · `state-board.md` ·
`calendar.md` + `timeline.md` · `checker-config.md` · `style.md` ·
`contract.md` · `director-brief.md` (hard constraints + card
implications)

ALWAYS — **SKIM**: `ledger.md` (price benchmarks — supply-chain
plausibility) · `characters/habits-and-tells.md` (speakers) ·
`relationship-map.md` (on-page pairs) · `pov-map.md` ·
`emotional-map.md` (recent rows — the residue the pack pre-stages) ·
`chapter-pipeline.md` (this chapter's row) · `maps/` cells the beats
touch · `materials-ledger.md` (depth manifest cross-check) ·
`chapter-summaries/` last ~4 · the last chapter's `audit.md`
+ `score.md` weakest-3 (**the surface repeat-offender watch** — a
flagged render-line/simile/tell-channel is re-derived, never copied)

ALWAYS — **PRIOR RENDERS (reader-model):** grep the last ~5 shipped
`work/chapters/ch-*.txt` for every manifest entity's on-page details —
rendered prose is reader-canon even where a card is silent.

CONDITIONAL `MECHANICS`: `mechanics-ledger.md` (**FULL** —
claim-ceilings bound every mechanics render) · every `powers/` card
touched (**FULL**)

CONDITIONAL `CORPUS`: `_register-card.md` (**FULL** — the register's
surface devices pin the pack's CHANNELS/STAGING; the pack never
writes prose but names the device each surface needs)

CONDITIONAL `SPECS`: `relationships/<name>.md` voice specs +
`characters/<name>.md` personality specs for every speaker /
glimpse-owner (**FULL** for those characters)

CONDITIONAL `MULTI-POV`: pov-cards for every head the pack renders —
each `***` block is its own scene-pack through the owner's card
(**FULL** for those POVs)

RESOLVE: `reference-library/INDEX.md` → the shelves this chapter's
domains touch (`sensory/`, `architecture/`, `terrain/`, `food/`,
`economy/`, `materials/`…) — texture lifted, not invented.

ALWAYS: `contract.md` (**the steering contract — every direction
prescription names which tag/promise the chapter pays**) ·
`state-board.md` · `chapter-summaries` (last ~5) ·
`prose-window.md` (**mandatory — spawn the fresh-eyes reader first if
missing/stale**) · `director-state.md` · `pending-ledger.md` ·
`lookahead.md` · `direction-ledger.md` · `growth-ledger.md` ·
`character-arcs.md` · `arcs/<arc>/character-growth.md` ·
`arcs/trajectory.md` + `arcs/growth-trajectory.md` · `reveal-plan.md` ·
`emotional-map.md` · `relationship-map.md` · `chapter-shapes.md` ·
`calendar.md` + `timeline.md` · `progression-log.md` ·
`foreshadowing.md` · `meta.md` + `blurb.md` · `materials-ledger.md`
(its own per-span entity-depth inventory) · `world-threads.md` ·
current arc/phase plan ·
the latest `work/chapters/*/score.md` (+ `scores/phase-*.md` at phase
boundaries) · `director-notes.md` (its own playbook) · `index/INDEX.md`

CONDITIONAL `SPAN`: `card-audit.md` / `foundation-audit.md` /
`design-gate.md` (added 2026-10-16 — the premise gate's verdict file;
its fix-orders are director-owned work-orders) — its own
filed audits, loaded when running audit-tier reviews

CONDITIONAL `READER-SIGNAL` (added 2026-10-16 — if
`story-bible/reader-signal.md` exists): the State read carries its
trend rows — real-reader complaints/confusions/loves feed
prescriptions; an open confusion row >2 chapters is clarity debt the
brief must disposition.

CONDITIONAL `SPAN` (**mandatory span cards**): every entity card the
span touches — actual cards via `index/`, not audit verdicts

CONDITIONAL `SYSTEM`/`MECHANICS`: the power span-cards per the span

### `chapter-gate` — the gate's own load

ALWAYS: `chapter-pipeline.md` · `checker-config.md` · `meta.md`
(the `**Template:**` row) · `checks.conf` (template-resolved —
`templates/<name>/checks.conf` + `checks.local.conf`) ·
`tics.conf` (resolved) · `director-brief.md` · the chapter file + `chapter-spec.md` +
`writer-runlog.md` + `loads-used` in `work/chapters/ch-NNN/` · `style.md`

The gate also **writes** `work/chapters/ch-NNN/blind-pairs.md`
(CORPUS novels — the SI-10 sit-test input; label key held in the
`<!-- KEY -->` footer, scorer never reads it) and fires the
**bible-audit** subagent at phase-close chapters (chapter→phase map
via `chapter-pipeline.md`).

Then fans each checker out with its OWN row below.

### `consistency-check` / `dialogue-check` / `emotion-check` / `nitpicker` / `prose-integrity` — checker rows

(`prose-integrity` — the consolidated gate fan-out reader — takes the
shared stack + the union of the three per-checker adds below; one
context pays the load cost once. The three standalone skills' own rows
still bind their standalone runs.)

Shared checker stack (ALWAYS): `contract.md` (the register/contract
half it polices — warm tone, no stat-soup, soft LitRPG) ·
`checker-config.md` · `meta.md` (the `**Template:**` row)
· `checks.conf` + `tics.conf` (both template-resolved —
`templates/<name>/` + `*.local.conf` deltas) ·
`calendar.md` + `timeline.md` · `characters/habits-and-tells.md` ·
`canon-pins.md` (**touch-index** — the checker's scope map;
facts it verifies still re-derive at source, never against the pin)
· `established-facts.md` · `direction-ledger.md` · `narration-names.md`
(term/vocabulary drift is a checker target) · the chapter +
`chapter-spec.md` (when present — declared-vs-rendered
surfaces) + `writer-runlog.md` + `loads-used` · `style.md` · `index/INDEX.md`
(resolve every card the chapter cites)

`consistency-check` adds: `chapter-pipeline.md` · `mechanics-ledger.md`
(MECHANICS) · powers cards cited (`index/powers.md`) · prior
chapter-summaries as needed for fact-chains

`dialogue-check` adds: `relationship-map.md` · Voice Specs
(`relationships/`) · `checker-config.md` voice fingerprints

`emotion-check` adds: `emotional-map.md` · `growth-ledger.md` (GROWTH)
· `character-arcs.md` · `arcs/<arc>/character-growth.md` ·
`pending-ledger.md` (concern-register debts) · prior
`chapter-summaries/` (the ending-variety audit — last ~3)

`nitpicker` adds: `established-facts.md` (armed) · the
no-abstraction/register rules from `checker-config.md` + `style.md`

### `story-scorer` — the verdict load

ALWAYS (cold): `work/chapters/ch-NNN.txt` · `contract.md` (the
reader contract it scores delivery against) ·
`reference-library/design/scoring-instrument.md`
· `scores/anchors.md` (Pass-0 pointers; `anchor-pins.md` NEVER) ·
`style.md` · `_register-card.md` + corpus sit-test where cited
(`CORPUS`) · `meta.md` + `blurb.md` · CONTEXT-CARD facts · cards of
every on-page character (`index/characters.md`) · `relationship-map.md`

Standalone — **Pass 1.5 only, never the verdict tail:**
`work/chapters/ch-NNN/blind-pairs.md` (SI-10 — judged blind, labels
stripped; the `<!-- KEY -->` footer is never read by the scorer)

Calibration tail only: `chapter-spec.md`
(when present — declared-vs-delivered surfaces) · gate TALLY · prior
scores · `writer-runlog.md` · `story-bible/reader-signal.md` (if exists —
calibration context only: what real readers reward; never a score input)

### `refiner`

ALWAYS: `style.md` · `checker-config.md` · `calendar.md` + `timeline.md`
· `characters/habits-and-tells.md` · `established-facts.md` ·
`pending-ledger.md` · `meta.md` + `blurb.md` · `mechanics-ledger.md`
(MECHANICS) · the chapter + `edit-report.md` targets

### `chapter-editor`

ALWAYS: `style.md` · `chapter-pipeline.md` · `calendar.md` +
`timeline.md` · `characters/habits-and-tells.md` ·
`established-facts.md` · `pending-ledger.md` · `narration-names.md`
(the registry the edit must not break — a swapped name-form is a
registry fault the next gate misattributes to the draft) ·
writer-runlog.md `## conventions` + `chapter-spec.md` (when they
exist — the writer's naming/custody lock + the renderer's surface
spec; an edit that changes a declared surface re-verifies or updates
the receipt in the same pass) · `edit-report.md`

### `story-health` — the holistic tail

ALWAYS: `contract.md` (book-level health = contract delivery) ·
`emotional-map.md` · `relationship-map.md` · `org-board.md` ·
`pov-map.md` · `chapter-pipeline.md` · `foreshadowing.md` ·
`reveal-plan.md` · `timeline.md` · `direction-ledger.md` ·
`state-board.md` (antagonist-clock / last-seen checks) ·
`chapter-summaries/` (the per-chapter record it reads) ·
`arcs/` + `arcs/<arc>/phase-NN.md` (structural health + the mid-phase
drift gate) · `blurb.md` + `meta.md` +
`themes.md` · `health-reports/` (its own history) ·
`index/characters.md` (trait-consistency card resolution)

### `pipeline-integrity` — the artifact audit

ALWAYS: `chapter-pipeline.md` · `checker-config.md` · `meta.md`
· `checks.conf` + `tics.conf` (template-resolved) ·
`index/INDEX.md` (**index-row coverage is its check**: every card the
chapter cites has an index row; every index row resolves to a real
file) · `story-bible/waivers.md` (the H11 audit — every
`author-waived` claim must resolve to a live row) · **all `work/chapters/ch-NNN/` artifacts** — chapter-spec.md,
canon-pins.md, writer-runlog.md, loads-used, audit.md,
register-diff.md, plan-review-R*.md, plan-verify-R*.md
(it audits the whole artifact set, not a named subset)

### Post-chapter sync (the update set — who writes, not loads)

ALWAYS UPDATES — **merged novels: the five ledgers**, writing into each
tracker's `## <name> (merged tracker)` section:
`time.md` — the calendar dated row + `Current in-world date` header
advanced + the timeline row (both, hard-fail without; a correct row
under a stale header is still a stale clock) ·
`state.md` — state-board / progression-log / ledger / mechanics-ledger
(MECHANICS — status flips) / materials-ledger where consumed ·
`people.md` — relationship-map / emotional-map / character-arcs /
growth-ledger / pov-map / habits-and-tells (new/confirmed habits) ·
`plot.md` — chapter-pipeline / pending-ledger / reveal-plan /
foreshadowing / direction-ledger / lookahead / b-plots / world-threads
(off-page events advanced) / callbacks ·
`canon.md` — established-facts / narration-names (new on-page terms) /
glossary / chapter-shapes (this chapter's skeleton logged) ·
plus the unmerged members: `org-board.md` · `themes.md` (living) ·
`relationships/` + `maps/` + `index/` rows + `chapter-summaries/` ·
action-beats reconciliation · the chapter-spec `## Surfaces` rows
committed (when the render part ran). **Unmerged novels** update the
flat per-tracker files of the same logical names.

ALWAYS ENDS WITH the sync manifest — `work/chapters/ch-NNN/sync.md`:
one row per set member — `stamped` (the ch.N mark quoted) · `created`
(file made this sync) · `no-change` (conscious skip, one-line reason).
**A member absent from the manifest is a dropped step** —
chapter-check.sh `SYNC_GATE` (armed per novel's `sync-set.conf`)
re-verifies every row: manifest coverage + the ch.N mark actually
present in each `stamped` file. Append safety: every row lands on its
own newline — a row glued to the previous line's tail silently
corrupts the table (ch-005 shipped two of these).

### `arc-planner` / `phase-planner` — the span-loads

`arc-planner` ALWAYS: `contract.md` (the arc pays the contract's
cadence — domain visibly larger per phase) · `arcs/trajectory.md` +
`arcs/growth-trajectory.md`
· `arcs/<arc>/closure-report.md` (prior arc) · `arcs/<arc>/arc-outline.md`
· `world/overview.md` + `world-threads.md` ·
`arcs/<arc>/emotional-arc.md` ·
`b-plots.md` · `reveal-plan.md` ·
`foreshadowing.md` · `lookahead.md` · `director-brief.md` (the compass
— never waves without it) · `index/INDEX.md` (span card manifest)

`arc-planner` IF-EXISTS (arc-tier docs produced on demand — a missing
row is a gap to file in the phase review, not a blocker):
`arcs/<arc>/world-motion.md` · `arcs/<arc>/tension-map.md` ·
`arcs/<arc>/reader-projection.md` · `arcs/<arc>/reveal-schedule.md`

`arc-planner` EVENT-BANKS (always at skeleton-time, added 2026-10-11):
the four INDEX.md lookups — `power-systems/conflict-taxonomy/` ·
`relationships/relationship-taxonomy/` · `story-craft/comedy/` ·
`org-craft/` (org-development arcs — sect-founding, kingdom-
building, trade war, army-raising, city growth — pick the domain
file per org type; scale-ladder tier gates which events are even
possible) — an
arc IS an event-selection; its spine types get named (war =
structural, tournament = arc, apart-arc = arc, satire-arc = arc,
succession-crisis = arc, trade war = sustained→arc)
and domain files resolve per committed type before Pass B locks
the skeleton. Yield-classes must fit the span (~100ch arc wants
structural+arc supply, not a pulse).

`series-planner` ALWAYS: `director-brief.md` (arc-compass residue) ·
`director-state.md` (the promise board) ·
`arcs/growth-trajectory.md` (the person-ladder — the real series
spine; volumes are its schedule) · `arcs/trajectory.md` ·
`reveal-plan.md` + `foreshadowing.md` (cross-volume mysteries —
which rows pay where, which must not pay yet) · `prose-window.md` +
`director-notes.md` (what the prose is doing — chapter-scale sameness
becomes series-scale cast-freshness requirements) · `contract.md` ·
`design-gate.md` (if filed — the premise verdict the plan must still
serve) · `reader-signal.md` (if exists) ·
`index/INDEX.md` + `index/arcs.md` (the cross-arc registry) —
**writes `story-bible/series-plan.md`** (span-gate-locked) +
`index/trackers.md` row

`phase-planner` ALWAYS: `contract.md` (phase cadence vs the contract) ·
`arcs/<arc>/arc-outline.md` · `arcs/<arc>/phase-NN.md`
chain · `chapter-pipeline.md` · `character-arcs.md` +
`arcs/<arc>/character-growth.md` · `direction-ledger.md` ·
`foreshadowing.md` · `lookahead.md` · `state-board.md` ·
`materials-ledger.md` · `director-brief.md` (the phase review — never
waves without it) · `index/INDEX.md`

`phase-planner` EVENT-BANKS (added 2026-10-11 — **RESOLVE**): the
owning domain entry for every event-type/edge-event/comedy-type the
phase commits to (adds `org-craft/` for org-events — the domain
file's scale-ladder tier is a precondition like any other: a
phase planning a succession crisis needs a mature org, not a
band) — the entry's yield must fit the span (~10ch wants
pulse/burst rows, sustained for the spine; structural types are arc-owned, not
phase-owned), and its unmet
preconditions become span-rows with owners, not assumptions. A
phase whose spine rows can't fill its chapter capacity is PHASE-
THIN *upstream*: name the supplying type in the phase plan, don't
leave it for the director to catch mid-run.

### `character-planner` / `city-planner` / `antagonist-forge` — the design-span loads

`character-planner`: `meta.md` · `relationship-map.md` ·
`state-board.md` · `character-arcs.md` · `progression-log.md` ·
`director-brief.md` · `index/characters.md` (sibling cards for
texture, never copy)

`city-planner`: `director-brief.md` · `index/locations.md` +
`index/organizations.md` (sibling depth) · `world/overview.md` (CITY)
· CONDITIONAL: `reference-library/org-craft/city-craft.md` —
the settlement scale-ladder + organs + faction grid are the
design grammar when the plan builds a living settlement rather
than a backdrop (added 2026-10-11)

`antagonist-forge`: `director-brief.md` · `index/antagonists.md` +
`index/characters.md` (the pressure-roster)

### The forges — card-context loads

`ability-forge` / `character-forge` / `creature-forge` / `item-forge` /
`location-forge` /
`org-forge` / `power-system-forge` / `personality-forge` /
`backstory-forge` / `voice-forge` / `relationship-forge` /
`antagonist-forge` / `map-forge` / `tech-forge` / `theme-forge` /
`blurb-forge` / `action-forge` / `calendar-forge` / `world-forge`:

ALWAYS: `director-brief.md` (the creation directive — never forge
without it) · `contract.md` (the story contract — every card should
pay toward it) · `meta.md` (voice/register) · the owning-category index
row (`index/powers.md`, `index/creatures.md` … — sibling cards for
texture + no name-collision) · `narration-names.md` + `glossary.md`
(the on-page name registries — a minted name colliding with a live
term or a POV-side label is a collision the category index can't see;
added 2026-11-09) · the parent-system card if the card
lives inside a lane (`index/` carries the tree)

RESOLVE `LIBRARY` (author-locked 2026-10-15 — always fires for
creation): `reference-library/INDEX.md` → the entity-class's stocked
shelves + the doctrine files named in the skill's header — consult
before inventing; the card's `**Library refs:**` line receipts the
consult (`none stocked for <class>` is a documented answer, never a
skip). The director's creation audit verifies the line exists.

CONDITIONAL `MECHANICS`: `mechanics-ledger.md` for power-adjacent
forges (the ledger is where mechanism-knowledge lives)

`voice-forge` adds: `checker-config.md` (markup/attribution
conventions) · `calendar.md` (age-band = Born: + current date) ·
`index/characters.md` (the Personality Spec lives in
`characters/<name>.md`) · shipped `work/chapters/*.txt` (the
on-page-evidence wave reads real prose, not trackers)

`character-forge` adds (added 2026-11-09 — its row was dropped in the
god-file split): `calendar.md` (`Born:` = current in-world year −
picked age — the DOB math happens at lock) ·
`characters/habits-and-tells.md` + `checker-config.md` (the seed
targets the lock updates)

`org-forge` adds (added 2026-10-11): `reference-library/org-craft/
INDEX.md` always (the design checklist §D + lifecycle stage are
card fields) · the domain file matching the org type
(sect-craft / kingdom-craft / business-craft / army-craft /
city-craft, or org-craft.md's specialist types) — the scale
ladder tier + organ systems + subversion vectors become the
card's mechanics, not decoration

Every forge **writes an index row** at card-creation — the lock can't
complete without it.

### Trackers — the single-file roles

`character-arc-tracker` → `character-arcs.md` · `org-tracker` →
`org-board.md` · `progression-tracker` → `progression-log.md` ·
`relationship-tracker` → `relationship-map.md` + `relationships/` ·
`lookahead` → `lookahead.md` · `calendar-forge` → `calendar.md` +
`timeline.md` · `state-tracker` → `state-board.md` + `maps/` ·
`chapter-summarizer` → `chapter-summaries/` + `pending-ledger.md` +
`chapter-pipeline.md` · `session-logger` → `session-logs/` ·
`feedback-analyzer` → `session-logs/` + `meta.md` +
`foreshadowing.md` (its rules check the
ledger) + **writes `story-bible/reader-signal.md`** (the durable
product — the external signal every downstream role loads) ·
consumes `work/feedback/` batches · `forge-optimizer` → `session-logs/` + this index

`design-gate` (added 2026-10-16) → `meta.md` + `blurb.md` + `contract.md`
+ `themes.md` + `world/overview.md` + `characters/<mc>.md` +
`arcs/growth-trajectory.md` + `arcs/trajectory.md` + arc-1
`arc-outline.md` + `style.md` + `checker-config.md` + corpus
promise-lines (`CORPUS`) — **writes `story-bible/design-gate.md`**
(the verdict file, append-history)

`bible-audit` (added 2026-10-16) → the shipped `work/chapters/ch-*.txt`
span (COLD — chapters are evidence) + `chapter-summaries/` as
orientation; **never** plans/notes/prior audits. Audits the living
tracker set (state-board, relationship-map, pending-ledger,
established-facts, calendar+timeline, narration-names, org-board,
mechanics-ledger, growth-ledger, progression-log, chapter-pipeline)
→ **writes `story-bible/health-reports/bible-audit-*.md`** —
tracker-side corrections only; prose is canon.

`waivers.md` (added 2026-10-16 — the waiver ledger): written by
whichever skill takes the waiver (W-NN row before it's honored);
consumed by `pipeline-integrity` (H11), `chapter-check.sh`
`WAIVER_GATE`, and any skill about to offer a waiver (the cost-note
needs the ledger's own history — repeat waivers escalate).

### `bible-init` — the scaffold

Creates `story-bible/index/` + `INDEX.md` + the per-category index
files for the novel's categories, writes this file's pointer into
the novel's bible conventions, and — under TEMPLATE — scaffolds the
adoption artifacts: `meta.md`'s `**Template:**` row, the pointer-stub
`story-bible/style.md`, `work/tools/checks.local.conf` /
`tics.local.conf` delta files, and the novel-local
`checker-config.md` starter.

### `novel-import` / `onboarding`

`novel-import`: `meta.md` + `style.md` + `emotional-map.md` +
`foreshadowing.md` + `glossary.md` + `timeline.md` — then builds the
index/ set as part of adoption.

`onboarding`: `meta.md` + `themes.md` + `style.md` + `index/INDEX.md`
once the bible exists.

---

## Amendment rule (the whole point)

1. **New mandatory bible file** → add it to the role rows that consume
   it HERE — never inside skills. A skill whose row needs a file the
   index doesn't list is a **drift bug**: file it, don't fork the
   skill.
2. **New card** → index row at creation (owner: the creating forge;
   verifier: the creation audit).
3. **New category dir** → new `index/<category>.md` + INDEX.md row +
   this file's index-surfaces note.
4. **New role/skill** → new role row HERE at skill-creation (the
   skill's doc carries the pointer).
5. **Drift check (standing):** a skill's declared `LOADED:` block must
   resolve against its index row — `pipeline-integrity` + the
   verification agents own the periodic sweep.
