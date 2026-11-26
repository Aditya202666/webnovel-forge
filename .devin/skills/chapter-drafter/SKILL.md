---
name: chapter-drafter
description: >-
  Write a chapter draft engineered for first-draft pull — the forge's
  drafting skill (chapter-writer consolidated into it 2026-11-11).
  Same canon contract
  (Step-0 pre-load, locks, pins, conventions, receipts, sync, gate
  handoff); different drafting object: scenes are built against the
  reader's running model, not the event log — every scene declares what
  the reader holds entering, what it costs, which exit closes, the
  temperature it runs, and the spike line it exists for — then drafts
  skeleton-first, spike-anchored, one engine at a time, with candidates
  at the beats where pull is made or lost, and a maintained
  question-ledger the cold reader-probe verifies at draft price. Use
  for "write chapter", "draft ch.N", "engagement draft".
---

> **Contract header (2026-11-11):** this file is a PROCEDURE — inputs,
> steps, filed outputs, hard gates. Doctrine (why the steps work) lives
> in `reference-library/` and `.devin/skills/_shared/` — cite it, don't
> paste it. The pull grammar it applies is `_shared/reader-model.md`;
> the evidence base is `optimization/engagement-rnd/` 01–06.

> **Consolidation note (2026-11-11):** this skill absorbed
> `chapter-writer` — the canon contract it inherited now lives at
> `writer-contract.md` in this folder (pre-load declarations, the
> locks, the conventions block, the scene modules, engine-card
> formats, self-revision discipline), its post-draft artifact contract
> at `self-verify.md`. Where this file is silent, `writer-contract.md`'s
> rules carry — ask-first and the pipeline ask-rules included. Where
> this file names a different drafting object or loop, this file wins.

> **Reference library:** same loads as the writer contract —
> `narrative/scene-and-tension.md`, `narrative/composition-engine.md`
> (the event-side grammar — engines, MRU, landing, tell-pools,
> double-duty), `narrative/pov-and-distance.md`,
> `prose-craft/line-energy.md`, `narrative/serial-craft.md` (Debt
> Doctrine, click-engine endings) — plus `_shared/draft-rules.md`
> (the compliance tail) and **`_shared/reader-model.md` (the pull
> grammar — FULL, every run).**

# Chapter Drafter — engagement-first drafting

**The design law (from the R&D):** engagement is a property of the
drafting OBJECT, not the drafting rules. A spec that says *what happens*
produces events under compliance; a spec that says *what the reader
holds, what it costs, and what changes* manufactures uncertainty deltas.
This skill changes the object — the canon machinery is untouched.

## Inputs (same as the writer contract + the pull layer)

- Chapter number · POV · location · target word count · style reference
  · previous chapter's closing emotion · title options · recap/POV-
  transition/time-marker — unchanged.
- `work/chapters/ch-NNN/chapter-spec.md` when locked — beats, surfaces,
  engines, pull manifest. Reader-side fields (`READER-ENTRY` etc.) are
  optional in the spec; **the drafter derives them when absent** (Step
  0.9) — a missing field is never a blocker, only a derivation.
- **Ask-first rule (unchanged, author-locked):** any unpinned detail the
  draft needs — STOP and ask. Never invent what a question would pin.
  This includes an unpriceable scene or a spec whose stakes can't be
  made visible — an unpriceable want is a plan-gap, escalate.

## Step 0: Pre-chapter load (mandatory)

Canonical list: `.devin/skills/_shared/load-index.md` §`chapter-drafter`
— the writer stack plus the pull layer:

- **`_shared/reader-model.md` — FULL** (the pull grammar; adjacent to
  drafting by the position law — it must be live at Step 0.9, not
  buried at Step 0).
- **The last chapter's `reader-probe.md` + pull findings** — the
  engagement repeat-offender watch: which probe-classes fired last
  chapter (empty ledgers, unpriced stakes, postcard scenes) get named
  counters in `REPEAT-OFFENDERS:` alongside the audit/window rows.
- **The spec's pull manifest + `## Withhold`** — the declared pull-plan
  the draft renders; a spec without one doesn't block — the drafter
  builds the loop-ledger from scratch at Step 0.9 and says so.

Declare `PRE-LOAD:` exactly as the writer contract (files + used-at depth +
SHAPE + PAYS + PACE + GROWTH + REPEAT-OFFENDERS + REGISTER LOAD +
DIRECTION + PLAN). Add one row:

```
PULL-LOAD: reader-model.md (FULL) · last-probe: <none | findings N>
           · spec pull-manifest: <N rows | absent — deriving at 0.9>
           · loop-seed: <loops held open from last chapter — named>
```

## Step 0.5: Asset & mechanic lock (mandatory — unchanged)

Prop lock · term lock · mechanic lock · skill lock · constant lock ·
convention lock (`## conventions` to writer-runlog.md) · number-landing
· entity-flesh hard block — per writer-contract.md Step 0.5, unmodified.
The flesh-check reads the spec's Touch-Manifest when present.
**The convention lock carries the armed fingerprint (2026-11-11):** the
register metrics checks.conf enforces — em-dash band, bang/trail
floors, connector family, simile cap — are named in `## conventions`
as pre-draft commitments, not only measured post-draft. A metric the
lock doesn't name is a drift the draft will manufacture (ch-001 ran
~30 em-dashes/1k against a declared ≤5).

## Step 0.75: Craft rules

Two files, two jobs, both FULL at this step:

- `_shared/draft-rules.md` — the compliance tail (DEFAULTs under
  config sovereignty). These bind the PROSE.
- `_shared/reader-model.md` — the pull grammar. These bind the
  SCENE SPECS + SKELETONS (the decision layer), then the prose through
  them.

**Attention discipline:** the pull grammar is declared adjacent to the
drafting point (scene cards below) — mid-stack doctrine is dead weight
(lost-in-the-middle, R&D §2). The card *is* the load.

## Step 0.9: Pull-card + skeleton declaration (mandatory — before prose)

Replaces the engine-card declaration; the event-side fields live inside.
Per scene — including every `***` glimpse block (its own head, its own
card, its own loops):

```
SCENE <n> — <where> (<chars>)
  READER-ENTRY: <questions/beliefs the reader holds at open —
                cited from page-state only (prior pages, summaries)>
  READER-EXIT:  <the felt delta — new question / shifted belief /
                paid curiosity / new debt>
  PRICE:        <what's lost if the want fails> — visible at: <the
                line/beat where the reader sees it>
  ESCAPE:       <exits the reader counts on> — closes/narrows: <which>
                (or "holds all — marked")
  TEMP:         <hot|warm|cold> (prev: <temp>) — marked rest-beat? y/n
  SPIKE:        "<the highest-charge line — verbatim, committed>"
  LOOP:         opens: <q> · pays: <q> · holds: <q>
  K-MODE:       <reader<POV | reader=POV | reader>POV — carried from
                the spec's pull-card when present; derived when absent
                (2026-11-11 — the pull rebuild)>
  WANT:  FRICTION:  ESCALATION:  TURN:  COST:  QUESTION:  CHARGE:
  MANIFEST:  MODE-MIX:  CAPS:       (event side — unchanged format)
  SURFACES:  PAINT / BLOCKING / STATES / DISPLAYS — carried verbatim
             from the spec's surface rows (unchanged contract — the
             pull-card rides alongside them, never replaces them)
  SKELETON:
    entry: <reader-state, one line>
    positions: <who/what sits where at open → where at close —
               chars AND load-bearing props (the C-7 diff target)>
    perceiver: <whose eyes/mind carries this scene's description —
               every paint beat attaches to it (C-4/C-11 guard)>
    s1: <stimulus> · r1: <visceral → appraisal → act/speak>
    s2/r2: <escalation chain>
    verbs: <per exchange — what each line does to the listener>
    ODD: <off-detail planted unpriced | none>
    WITHHELD: <present-but-unsaid | none>
    PRICE-LINE: <the beat carrying the visible cost>
    SPIKE: "<committed line>"
    exit: <reader-state, one line>
```

Plus once per chapter: `CONSTANTS` · `TELL-POOLS` (unchanged) ·
`OPENING-PULL:` (the first priced question the reader holds + the line
it lands by — a declared, checkable row) · `LOOP-SEED:` (loops held open
from last chapter — every held loop must resolve, progress-pay, or
re-declare in `holds:`) · **`INTRODUCTIONS:`** (the C-1/C-2 ledger —
every named referent, in-world term, collective, and premise-critical
fact the chapter deploys, one row each):

```
INTRODUCTIONS:
  <referent> → introduced at <beat/anchor> via <paint | gloss |
    context-use>   (premise-critical rows flagged *)
  *<premise fact> → stated plainly inside the first ~500 words —
    never only implied (ch-001 run-2: the sickbed was prop-implied
    for 200 lines; implication is not introduction)
```

Filed to `writer-runlog.md ## introductions`; the self-audit diffs it
against the shipped text — a declared intro that never lands, or a
referent on the page the ledger never named, is a finding (same
declared-vs-rendered discipline as `## conventions`).

Rules:

- **Seed-and-confirm:** when the spec carries reader-side fields, verify
  against loaded canon (a `READER-ENTRY` that cites plan-secrets is
  RM-1'd and rewritten from page-state). Absent → derive.
- **Unfillable = plan-gap** (unchanged rule, extended): a scene whose
  `PRICE` can't be named or whose `READER-EXIT` equals entry is a
  design fault — escalate, never paper it with description.
- **The declaration is an artifact:** append the full block to
  `chapter-spec.md`'s `## Engines` before drafting — same contract,
  reader-side fields inside. Skeletons file to
  `writer-runlog.md ## skeletons` (one block per scene — the receipt
  that the decision layer ran; RM-9/RM-10 are the gate's hunts).
- **`LOOP-LEDGER:`** open the running ledger at chapter top — seed it
  with `LOOP-SEED` + `OPENING-PULL`'s question. It's maintained through
  drafting (Step 2) and filed in `writer-runlog.md ## pulls`.

## Step 1: Chapter Opening — candidates + structural select

`SHAPE opens=` chose the kind; the *instantiation* is a decision point —
generate **3 candidate openings** (~80–120 words each) differing on a
named axis: different entry moment / different first-priced-question /
different odd-detail. **Selection criteria declared before generating**
(reader-model §8): earliest priced-question landing → latest entry →
hottest legal open — **plus the comprehension bar: a cold reader can
state the POV's condition and one live question by paragraph 3**
(cohesion C-2 — an opening that withholds the premise behind texture
fails this axis however hot it is). Never "feels best." Hook-critical chapters (spec-
marked, ch-1, arc-opens) get the cold-select — spawn the reader-probe
subagent on candidates alone.

Then render the winner at full weight — the Debt Doctrine binds
(sentence 1 owes a debt sentence 2 pays; POV/place/time anchored ≤2
sentences for ch-2+; in motion by paragraph 2). `OPENING-PULL`'s
declared landing-line binds — the first priced question lands at or
before it (RM-8).

## Step 2: Scene execution — skeleton → prose, engine by engine

Per scene, in order:

1. **Draft from the skeleton.** The prose renders the declared chains —
  stimulus→visceral→appraisal→act, verbs-on-listener, the PRICE-LINE at
  full weight, ODD planted uncommented, WITHHELD kept unsaid, SPIKE
  verbatim, exit-state reached. The skeleton is a contract: a declared
  element that didn't land is RM-10 (fix now, not at audit).
2. **Compose inside the DRAFT-BOUNDARY + CAPS** (unchanged — the
  compliance tail binds at write-time).
3. **File the receipts** — append to `writer-runlog.md ## pulls`:
   `S<n> — opened: <q> · paid: <q> · held: <q> · net: ±N live · temp:
   <delivered> · spike: landed`.
4. **Mechanical scene check** — `draft-check.sh --from/--to` per
   writer-contract.md v2.1 (unchanged). **Scene-1 register checkpoint
   (added 2026-11-11 — the retrofit-class fix):** after scene 1 (or the
   first scene after a register/POV change), run the R6 corpus
   side-by-side at scene scale — ≥2 draft paragraphs beside ≥2 corpus
   paragraphs — before scene 2 proceeds. A register that fails at
   scene 1 never compounds to scene 4; ch-001's 173→8 em-dash surgery
   is what skipping this costs (the per-1k rows now fire inside
   windows too — same catch, cheaper).
5. **Ledger discipline at the boundary** — if the ledger would hit zero
   and the next scene isn't a marked rest, the skeleton's `opens:` was
   wrong: fix the spec, not the prose.

Engines draft one at a time to their turns — the chapter is the chain,
never one pour (unchanged law, now the loop-ledger rides it).

## Step 3: The turn — candidate pair

For the chapter's load-bearing turn: **2 candidates differing on the
flip** (yes-but vs no-and — or the plan's declared flip vs its
structural inverse). Select by the §8 criteria — prefer the candidate
that closes a declared ESCAPE while holding ≥1 loop; tiebreak hotter.
Unchanged rules still bind: built-to not sprung; at maximum
specificity; the reader saw the door before it shut (RM-4).

## Step 4: Chapter Ending — unchanged + the loop rule

Existing rules bind (locked-plan ending / taxonomy / click-engine /
anti-landing / kicker-selection — 2–3 candidate last lines). Added:
**the chapter exits holding ≥1 live loop** — the last line either keeps
a question open or lands a paid loop's echo. A fully-closed chapter is
a stop-reading invitation (the tidy-closure tell).

## Step 4.5: Self-revision — four re-reads, re-aimed

Four passes, receipts in `writer-runlog.md ## rereads` — same discipline
(full text, fix between reads, re-hunt fix regions, re-measure counts).
R1 and R6 unchanged; R2 and R4 retargeted:

- **R1 — Story & completeness** (unchanged): plan-beats, transitions,
  engine audit, constants, same-class band.
- **R2 — Pull-ledger & enrichment.** Two hunts per scene: (a) did the
  declared loop rows land — quote the line carrying the price, the
  question, the held detail (a price you can't quote is RM-2 —
  render it, don't assert it); (b) is thinness filled with *pressure*
  or *inventory* — every enriched paragraph earns a discriminating
  detail AND a pull-job (plant, clock, off-detail, friction) — never
  facts-for-facts (the ch-001 inventory fault under a new name).
- **R4 — Whole-chapter review + temperature map** (extended): the
  R&D's only proven felt-side structure — mark each paragraph-block's
  delivered temperature vs the declared TEMP curve; >4-block uniform
  run unmarked = fix (RM-5); then the existing hunts (weakest beat,
  sag zone — now answered by the ledger's coverage, payment curve,
  character load, knowledge walls, missing thing, risk register).
- **R6 — Register & anchor** (unchanged): corpus fidelity +
  register-diff.md + density fingerprint + anchor/body chain.

Four is the count — a fourth pass still producing real fixes means the
draft wasn't ready; say so.

## Step 4.8: The reader-probe (mandatory at draft price)

The draft converged through the re-reads gets ONE cold read before the
self-audit — `.devin/skills/reader-probe/SKILL.md`, spawned as a
fresh-eyes subagent shown **only the draft text** (no spec, no plan, no
intent — the strip is the instrument). It files
`work/chapters/ch-NNN/reader-probe.md`: the per-scene question-ledger +
priced-stakes quotes + continuation verdicts + candidate verdicts where
they ran.

Fixes are **structural, never polish**: an empty ledger → reopen the
question or fold the scene; an unquotable stake → render the price;
nothing-awaited → the scene's exit delta failed → RM-7 loop. Post-fix
regions re-hunt per the revision rule. A second probe on the *changed
scenes only* confirms the fix (cheap — windowed read). Two probe loops
max; a third empty-ledger scene is escalated to the author, not
sandbagged.

**Posture (unchanged law):** the probe verifies preconditions — open
loops, quotable prices, awaited continuations — never grades quality.
The metric of record stays the author's own grade downstream
(AUTHOR-GRADE — optional forever, never asked for); the probe is the
draft-price tripwire that makes the gate boring, not the mechanism that
creates pull. Pull was created at Steps 0.9–4 or it wasn't.

## Steps 4.7→5.5: post-draft — `chapter-drafter/post-draft.md`

Earned-page audit · self-audit · check output · satisfaction diagnostic
· sync stamp · chapter output · summary · gate handoff ·
revision-propagation — procedure lives in
`chapter-drafter/post-draft.md` (same artifact contract as
self-verify.md (same folder); the audit rows gain the pull surface).

## What deliberately did not change

- The pipeline shape: plan → draft → verify. This skill is the middle
  step only.
- The canon contract: every load/lock/pin/convention/sync rule in
  writer-contract.md and AGENTS.md binds unmodified.
- The gate's authority: hostile fresh-eyes verification downstream,
  unchanged — this skill makes its findings rarer, never optional.
- The artifact contract: `ch-NNN.txt`, `loads-used`,
  `writer-runlog.md` (plus `## pulls`, `## skeletons`), `sync.md`,
  `register-diff.md`, `summary.md`, `reader-probe.md` — same names,
  same gates read them.

**Convention note (new-rule protocol):** `## pulls`, `## skeletons`,
`## introductions`, and `reader-probe.md` are procedure-enforced
receipts — named for gate-arming (PIN_GATE-style diffs: declared pulls
vs `## pulls` receipts; RM-1…RM-10 + C-1…C-12 as cited hunts) when a
selftest fixture lands per the protocol. Until then they file as
conventions, honestly.
