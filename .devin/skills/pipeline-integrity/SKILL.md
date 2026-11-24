---
name: pipeline-integrity
description: >
  Audit the chapter's process artifacts, not its prose — the checker that verifies
  the pipeline itself ran: loads actually loaded, claims actually reconciled,
  engines actually declared, sync-stamps actually true. Use inside chapter-gate;
  use for "pipeline check", "did the process run", "artifact audit".
---

# Pipeline Integrity: did the machine actually run?

> **Novel root:** all `story-bible/`, `work/`, and `exports/` paths are relative to the active novel in `novels/<slug>/` (pointer: `webnovel-forge/.active-novel`).

The writer's artifacts are **claims**. This checker's only question is
whether the claims are true — every other checker audits the chapter's
prose; this one audits the chapter's *process*. A missing artifact is a
finding; a present-but-hollow artifact is a finding; a claim with no
artifact behind it is a finding.

**Load (canonical):** `.devin/skills/_shared/load-index.md`
§`pipeline-integrity` — the index row binds (it audits ALL
`work/chapters/ch-NNN/` artifacts, not a named subset) — and it is
the checker that *owns* the index-coverage audit itself: every card
the chapter cites resolves to a `story-bible/index/` row, and every
index row resolves to a real file; a miss either way is a finding.

## Execution contract (chapter-gate — author-locked 2026-10-04)

When run as part of a chapter audit, this checker executes as a
**hostile fresh-eyes subagent** spawned by `chapter-gate/SKILL.md`:

- **Cold context** — no shared memory with the writer or other
  checkers; writer notes and prior PASSes are allegations, never
  evidence.
- **Findings receipt mandatory** — the pipeline ledger lands as `audit/pipeline.md` scratch (folded into `audit.md`'s `## pipeline` section at delivery)
  (canonical name — the legacy variant `pipeline-integrity.md` is
  accepted by the gate's glob for already-filed chapters; new chapters
  file `pipeline.md`), schema
  `id | line# | verbatim quote | rule | fix-direction`, rows
  tagged `ARTIFACT` (a file claim) or `BIBLE` (a tracker claim).
- **No flag-only findings** — every row carries a fix-direction;
  "minor" is not a disposition.
- **Recheck happens** — a different agent re-verifies each row after
  fixes; the checker that filed a row never marks it fixed.
- **Independence** — never read another checker's audit file before
  filing yours.

## Hunts (all mandatory, every chapter)

*(Scope note 2026-11-09 — existence vs content: where the novel's
`checks.conf` arms the matching key, the mechanical layer already
hard-fails missing or malformed artifacts — `ENGINES_GATE`,
`PACK_GATE`, `REGDIFF_GATE`, `REREADS_GATE`, `PLAN_AUDIT_GATE`,
`PLAN_HOSTILE_GATE`, `CLAIMS_GATE`, `BEATS_GATE`, `CONV_GATE`,
`SYNC_GATE`, `NOTES_GATE`, `WAIVER_GATE` (cite + row existence),
`LOADS/DECL/LOADS_PATH/USEDCITE_GATES` (load claims + paths +
used-at quotes). Don't re-file the absence/missing-marker rows the
tool already emitted — an existing file is where your audit starts.
Your findings begin where its parse stops: content, coverage, and
claims that resolve-but-lie.)*

### H1 — Loads vs. claimed loads
Read `work/chapters/ch-NNN/loads-used`. Every PRE-LOAD row must name a
real file that exists and was plausibly opened (not a directory glob
with nothing inside). Special rows:
- **The mechanical cite-layer is itself an allegation** — armed
  2026-10-11, `chapter-check.sh` now verbatim-verifies quotes in
  writer-runlog.md's receipt sections/register-diff.md/chapter-spec.md's
  MANIFEST and resolves
  declared load paths on disk (CITE_GATE / LOADS_PATH_GATE /
  DECL_GATE / NOTES_GATE). Re-derive its output like any claim:
  hunt what a skeleton-match can't see — quotes paraphrased
  *without* quote-marks, citations pointing at the right file but
  wrong line, loads that resolved but whose `used-at` is
  ceremonial, spans its filters skipped.
- **Corpus rows** — a REGISTER LOAD claim with no corpus file in
  loads-used = the load never ran.
- **director-brief** — mandatory on every path, including planless
  drafts. Absent = the chapter was drafted without its prescription.
- **PLAN line** — must read `locked` (chapter-spec.md exists and is
  plan-gate-clean — `plan-review-*.md`/`plan-verify-*.md` present) or
  `none (author-waived <date>)`. Any other state = the director→
  plan-gate chain was bypassed silently.
  *(Scope note 2026-11-09: where `PLAN_HOSTILE_GATE` is armed, the
  mechanical layer owns the receipt's existence + verdict-marker —
  don't re-file missing/ceremonial-receipt rows. Hunt the semantic
  cases it can't see: findings fabricated against the real plan,
  the review filed AFTER drafting (a retro receipt), a load-set
  that skips files the plan depends on.)*
- **`used-at`/`skipped` columns** — a file listed but never cited
  used-at is a ceremonial load, not a real one; flag rows that load
  canon nothing in the chapter could have used.

### H2 — writer-runlog.md completeness
Every history-claim row the mechanical gate emitted must appear in
`writer-runlog.md` with a disposition, and **every quoted source must be
verbatim-real** — open the cited file and check the quote exists
(C-10's phantom-quote fault: reconciliations against quotes that were
never in canon).

### H3 — beats receipt existence + reconciliation
The beats receipt exists — `writer-runlog.md` `## beats` (or the
pre-merge `beats-ok` file as legacy fallback) — and every flagged action-compression
candidate has a verdict (rendered-at-length / compressed-with-reason),
not a blanket "handled."

### H4 — chapter-spec.md
`chapter-spec.md` exists; the `MANIFEST` lists every scene; `CONSTANTS`
block is declared; each card's engine fields are filled (an empty
friction-axis is an unfilled card, not a stylistic choice). **A `STATUS:
presented` row at draft/gate = a finding (v2.0, 2026-11-11) — the pick
or verify never closed; an absent STATUS row = legacy spec, skip.**

### H4.2 — writer-runlog.md (added 2026-10-11; count updated 2026-11-09 — four passes R1/R2/R4/R6 + the 4.7/5.4 audit blocks)
`writer-runlog.md` exists; ≥6 pass-blocks (the four re-reads + the 4.7
earned-page and 5.4 spot-check blocks — the procedures live in
`chapter-drafter/self-verify.md`); each block carries either
real findings (`before→after` at line) or
`clean — hunted: <checks>` naming what actually ran. A file of
bare "clean" rows with no hunt-names is a receipt of nothing —
`Self-revision: N fixed` in the delivery report must reconcile to
N findings in the file. Blocks covering the 4.7 earned-page audit
and the 5.4 spot-checks count toward the coverage, not against it.

### H4.3 — plan-notes.md (added 2026-10-11)
`plan-notes.md` exists (planned chapters — not author-waived
drafts); one row per §5.4 hunt (`_shared/plan-review.md`); each row names what ran, not just
a verdict. Missing file or rows without evidence = the planner's
self-audit evaporated — a finding in the same class as a missing
loads-used.

### H4.4 — chapter-spec.md (added 2026-10-14 — the render part)
`chapter-spec.md` carries the scene-engine cards incl. their
surface rows (PAINT/BLOCKING/STATES — the renderer folded into the
planner 2026-11-10). When present:
- **Touch-Manifest coverage** — every entity the prose touches
  appears in the manifest with a provenance tag; an on-page entity
  absent from the manifest = a surface that skipped the canon sweep.
- **Sweep rows carry evidence** — each canon-sweep row cites what it
  checked (card row / prior-chapter quote / tracker row), not bare
  verdicts; a sweep file of unevidenced "consistent" rows is a
  receipt of nothing.
- **Inventions closed** — every invention row carries motivated-by +
  consistent-with + destination; an on-page detail not traceable to
  card / established-fact / prior render / invention row is the
  pack's membership drift — same class as the plan's invention
  diff.
- **Write-back reconciliation** — every Write-Back row resolves to a
  real card section + changelog line (`[Ch.N] +render: …`); Forge-Flag
  rows resolve to a carded-at-depth or a deferred-with-author reason.

### H4.5 — PAYS declared vs delivered (contract-mapped audit — author-ruled 2026-10-10)
The contract chain is now a measured artifact, not a posture:
- **Declared:** `chapter-spec.md` carries a `**PAYS:**` line naming the
  `contract.md` rows this chapter owes; the writer's `PRE-LOAD:`
  block re-declares it. Missing PAYS in either = the contract chain
  was bypassed — a finding (planless drafts: `PAYS: none
  (author-waived)` still binds the waiver rule).
- **Resolved:** every PAYS row names a real `contract.md` row (a
  tag, a promise-row, the cadence) — a PAYS citing a row the
  contract doesn't carry is a phantom promise.
- **Delivered vs declared:** read the chapter for the declared rows —
  a row declared but undelivered on-page is drift the scorer's
  contract table should also see (cross-filed with `score.md`'s
  Contract delivery section when it exists).
- **PACE declared vs delivered (author-ruled 2026-10-10):** `chapter-spec.md`
  carries `**PACE:**` (target dial vs the contract's band); the
  writer's `PRE-LOAD:` re-declares it; the score file's `PACE: N/10`
  verdict is the delivered read. Missing declaration in either =
  chain bypassed. A declared-in-band plan scoring over-band (≥
  band+2) = plan-execution divergence — the director reads whether
  the plan's levers failed or the writer's texture-share overran.

### H5 — register-diff.md (where armed)
When style.md cites a reference corpus: `register-diff.md` exists with
**≥3 VERDICT pairs** — actual draft line set beside actual corpus line,
not descriptions of the comparison.

### H6 — Sync-stamp truth
The SYNC STAMP in `writer-runlog.md` claims one line per tracker — **re-derive
it**: open each tracker and check the chapter's update is actually
there (a `ch-NN` row, a dated entry, a flipped status). A stamp row
that says `updated` against a tracker with no ch.N trace = finding.
`unchanged (why)` rows get spot-checked too — a tracker the chapter
obviously moved can't be "unchanged."
*(Scope note 2026-11-09: where `SYNC_GATE` is armed, sync.md's
per-member disposition and the ch.N mark inside each stamped file
are already machine-verified — the writer-runlog.md stamp's line-presence is
that gate's floor, don't re-file it. This hunt owns what the parse
can't see: a `stamped` row whose mark is technically present but
semantically wrong (the row sits in the wrong section, the tracker
moved without an entry), and `unchanged (why)` rows covering
trackers the chapter obviously moved.)*

### H7 — Audit-dir completeness
Every mandatory checker's ledger must exist, non-empty — either as a
`## <checker>` section in `audit.md` (the shipped form, post
2026-11-10 consolidation) or as `audit/<checker>.md` (the scratch form,
pre-consolidation): `consistency`, `dialogue`, `emotion`, `nitpick`,
`pipeline` — plus `refiner`/`health` when their triggers fired. A
missing section/file = the checker never ran = the gate's fan-out
dropped a member. `audit.md` is canonical when both exist; `audit/`
files are intermediate evidence. **Phase-close trigger (added
2026-10-16):**
when the chapter closes a phase (chapter→phase map via
`chapter-pipeline.md`), `story-bible/health-reports/bible-audit-<phaseNN>.md`
must exist — the reverse audit lives outside `audit/` but its firing
is the gate's obligation; absence = the conditional subagent never ran.

### H8 — Card battery-status
Every entity card the chapter touches (the Step 0.5 flesh-check list)
must carry a `**Battery:**` verdict line recording a pass. A card with
no battery line, or a recorded FAIL never resolved = finding — route
to the owning forge or the director's creation audit. (Cards locked
before 2026-10-09 predate the line — flag them once, run the battery,
record the verdict.)

### H9 — Reader-satisfaction block
`writer-runlog.md` carries the `READER SATISFACTION` /100 block with per-
dimension evidence cites — a missing block or bare numbers = the
mandatory self-score was skipped.

### H10 — Director-artifact honesty (added 2026-10-11)
The director's artifacts sit ABOVE the gate's fan-out — nothing in the
chapter loop re-derives them by default, so this hunt does it:
- **prose-window.md** — the mechanical layer (WINDOW_GATE) covers
  existence, coverage vs. last shipped, freshness, a verdict token,
  and verbatim/line-cited quotes. What it can't see: **verdict-vs-
  evidence consistency** (a PROGRESSING verdict filed over a window
  whose own rows show stalling — re-read three of its rows and check
  the verdict follows from them), and **felt-claim spot-checks** —
  pick two prose claims with `ch:line` cites and confirm the cited
  line supports the claim, not just contains the words.
- **director-brief.md** — beyond BRIEF_GATE staleness: **re-derive
  every provenance claim** — "two scorers converged on 89" → the
  score files exist and say that; "N findings dispositioned" →
  audit.md's count; "cast-clock: Osric courier-drifting" → the
  tracker row exists. A brief asserting state it can't point to is a
  prescription built on sand.
- **cascade-rows (added 2026-10-16)** — every demand the brief's
  `## Card implications` raises (and every entity in a filed phase
  review's materials manifest) must exist as a `lookahead.md` row:
  owner skill + needed-by + a status matching the verdict
  (MISSING→❌ · THIN→🟡 · SUFFICIENT→✅). Re-derive by diffing the
  brief's entity list against the tracker — an unrowed demand is a
  commitment with no deadline and no sweep: a filing fault.
- **score.md** — beyond the cite layer: the /100 arithmetic sums, the
  weakest-3/LOSS-ITEMIZATION name real surfaces, the floor logic
  (<88 → redo, 88–89 → learning-protocol) was applied to what
  happened next. A score file whose verdict doesn't match its own
  numbers is a finding.
- **director-notes.md** — spot-check its "what raised scores" claims
  against the score files it cites; a lesson recorded from a chapter
  that didn't score the way it says is corrupted playbook data.
- **Skipped-window check** — a chapter shipped while the window was
  missing/stale (the rule says it blocks planner AND director): the
  block must show in the chain, or the bypass is itself a finding.

### H11 — Waiver-ledger audit (added 2026-10-16)
Every `author-waived` claim in the chapter's artifacts (loads-used,
chapter-spec.md, writer-runlog.md) must resolve to a live `W-NN` row
in `story-bible/waivers.md`: the row exists, its scope covers the
claim (a one-shot waiver can't justify a standing skip), and its
expiry hasn't passed (standing waivers re-confirm at each phase
close). An uncited claim = the WAIVER_GATE's job; a *cited* claim
whose row doesn't exist, doesn't cover the scope, or expired = this
hunt's finding. Rows missing the reason or cost-note fields are
filed as incomplete — a waiver with no stated cost was never
weighed.

### H12 — Advisory receipts (added 2026-10-16; batched 2026-11-10)
`chapter-spec.md`'s wave log (and the phase/arc/series artifacts upstream)
must carry the lock-time advisory verdict + the
`advisory: followed / declined (<why>)` disposition per changed pick —
`_shared/choice-advisory.md`'s receipt rule. A lock with picks but no
advisory verdict = the blind-picker fault: options generated and
chosen with no independent verdict on record. Declined advisories are
legitimate — the disposition line is the receipt that the author saw
the counter-case before ruling.

## Output

`audit/pipeline.md` (folded to `## pipeline` at delivery) + a one-line summary for `## TALLY`:
`pipeline-integrity: N rows — <worst finding>`.
