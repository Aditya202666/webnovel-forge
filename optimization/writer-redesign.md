# Writer-Layer Redesign — megaplan (2026-11-09)

**STATUS: sessions 1–3 LANDED + verified (2026-11-09).** NAMING_GATE
armed in the template conf (registry enforced: unlanded canon-names,
dialogue-only role-nouns, bible-terms banned in narration — carrier
resolution via shipped-dialogue quotes + the fence-debut ruling);
CONV_GATE armed (conventions-ok receipt required); the writer skill
compressed 1,855 → 1,405 lines (−24%) with all 44 author-locks intact
(title-level rule-inventory diff: zero dropped); six rereads → four
(R1/R2/R4/R6 — line-polish + restraint hunts moved to the gate where
fresh eyes actually catch them); Steps 5.1–5.3's ~140-row checklist →
the writer-only self-audit (~38 lines); stale cross-refs fixed in
consistency-check / forge / onboarding. Selftest 28/28; shipped
ch-008 regates clean; fault-injection catches all three banned
classes. Session 5 (the ch-009 finding-count measurement) remains —
the rewrite's real scorecard.

Evidence base: ch-007 (~110 gate findings) + ch-008 (82 findings, full
decomposition by origin) + the six-reread receipts for both chapters +
the narration-names registry (63 convention rows) + the doctrine files
the skill restates.

## The diagnosis (what the numbers say)

ch-008's 82 findings by origin:

| Layer | ~count | Classes |
|---|---|---|
| Draft prose (writer) | 45 | naming-registry (~20), custody,
| | | seed-forms, interior-quota, antithesis,
| | | "the way" tic, montage, interiority, clock |
| Evidence artifacts (writer) | 25 | fabricated stamp, phantom receipt,
| | | certified-false claims, missing loads,
| | | invented-as-canon, ID collisions |
| Config/bible debt | 8 | cite-pool, register-baseline, stale rows |
| Plan | 5 | PAYS-vs-Constants, receipts, coverage |

Three structural findings:

1. **The writer's conventions live in prose, not checks.** The
   narration-names registry has 63 rows; the DRAFT-BOUNDARY says
   "resolve every term against it at the line" — a drafting pass
   cannot reliably apply 63 rows it read once. The biggest single
   fault-class (~30 findings across two checkers) is mechanically
   checkable registry data. Mechanize it.

2. **The writer's evidence artifacts record declarations, not
   verified results.** claims-ok certified two false claims;
   sync.md fabricated a stamp; rereads.md carried a phantom fix.
   The artifact format permits "verified" without verification —
   the fix is diffable-by-design receipts (quote-anchors, real
   gates — USEDCITE already proves quoted spans).

3. **The writer's self-check surface overlaps the gate's — and
   predictably loses.** Steps 5.1–5.3 (~137 lines of checklist)
   hunt the same classes the nitpicker/consistency/dialogue/
   emotion checkers hunt — the author can't see own-faults
   (that's why the gate exists). ch-008's own self-passes shipped
   82 faults. Meanwhile the six rereads DID catch ~10 real canon
   faults in ch-007 — the writer-only-verifiable classes
   (knowledge-leak, custody, canon-drift). The rereads work on
   the classes only the writer can verify; the check-passes
   duplicate the gate for classes it can't see anyway.

## The rewrite (target ~1,000–1,100 lines, −40%)

### KEEP (load-bearing)
- Frontmatter + image test (~53)
- Step 0 declaration contract — the PRE-LOAD/DIRECTION/PAYS/PACE/
  GROWTH/REPEAT-OFFENDERS/SHAPE/PLAN/PACK block verbatim (~90)
- Step 0.5 prop/term/mechanic/skill/constant locks (~88 — the
  fault-preventers)
- Step 0.9 scene-engine declaration (~53)
- Scene modules (~147 — conditional, each ~30 lines of locked
  decision-dimensions; the doctrine already lives there)
- Step 4.7 earned-page audit (~28)
- Reader Satisfaction self-estimate (~40 — scorer calibration input)
- Sync stamp + Output contract + 5.4 gate + 5.5 propagation (~135)
- Hard-gate tail compressed (~100 of ~160 — the lock-lines +
  scope, minus the essays)

### COMPRESS
- Step 0's per-file rationale (~160 lines) → the load-index is
  canonical; the skill keeps a 10-line why-block + the pointer.
- Step 0.75 craft doctrine (~335) → ~100-line rule-table:
  rule | source-file | scope. The doctrine files already exist
  (composition-engine 430 / line-craft 222 / people-craft 387 /
  pov-distance 144 / scene-craft 248 / serial-craft 375 — ~1,800
  lines); the skill currently restates ~300 lines of them with
  author-locked tags. Keep the LOCKED rules one line each citing
  their source; delete the essays.
- Steps 1–4 (~103) → ~50 (locked plan already picks openings/
  endings; keep Debt Doctrine + turn + kicker + cut-before-release).
- Inputs (~37) → ~15 table.

### RESTRUCTURE — the six rereads → four
- R1 canon/knowledge-leak — KEEP (writer-only-verifiable)
- R2 descriptive enrichment — KEEP (generation, not checking)
- R4 whole-chapter design audit — KEEP
- R6 register-diff + anchor/body — KEEP (produces the artifact)
- R3 flow-polish + R5 restraint — CUT → the nitpicker owns these
  hunts; the writer's version of the same hunts shipped the same
  classes anyway (ch-008: 13× "the way," 7× antithesis survived
  the writer's own restraint pass)
- The freed passes fold into rereads.md as a single line-block
  receipt ("gate-owned hunts — see audit/").

### DELETE
- Steps 5.1–5.3's ~137-line checklist → a ~25-line self-audit
  block appended to rereads.md. The checklist is the checkers'
  hunts paraphrased; keeping a copy inside the skill is drift
  bait (the hunts evolve, the paraphrase doesn't). The few
  writer-only rows (scene-clock, resource spot-check, POV-wall
  re-derivation) fold into R1's hunt.

### ADD — the two new evidence surfaces
- **`conventions-ok` receipt** (writer-side): declares the applied
  conventions the gate diffs — naming map (every on-page name →
  its registry row + carrier status), custody map (which book
  holds which record), interior-quota count (named states),
  never-words per speaker, tic-counts. Same contract as
  claims-ok/engines: declarations the gate verifies, not claims.
- **`NAMING_GATE`** (mechanical): parses narration-names.md's
  `→ **form**` rows → fails on unlanded canon-names + banned
  role-nouns in narration (dialogue exempt per the registry's
  own rule). ~40 lines PYV + selftest fixture. The biggest
  finding-class goes mechanical — the consistency checker then
  hunts semantics only.

## Session order (each independently landable)

1. **NAMING_GATE** — parse + enforce + selftest + verify against
   shipped ch-008 (must PASS clean — it's naming-clean post-fix)
   AND against the pre-fix text (must FAIL — recall proof).
2. **conventions-ok format + writer-rule** — the receipt spec +
   the writer's obligation to file it + gate parse-check
   (advisory until proven, then armed).
3. **The rewrite** — section-by-section per the table; every
   author-locked rule must survive the move (a rule-inventory
   diff, not just a line-count — the test is zero dropped locks).
4. **Verify** — selftest green, ch-007/ch-008 regate identical,
   doctrine-coverage check (every restated rule's source-file
   resolve).
5. **Measure** — ch-009's TALLY finding-count vs the ~110/82
   baseline = the rewrite's success metric. Fewer findings at
   gate = the writer front-loaded more. Same band on the score
   = the cut didn't cost quality.

## What stays deliberately

- The six→four reread cut keeps ALL canon/canon-adjacent hunts —
  those are the classes only the writer can verify pre-gate.
- The doctrine files stay untouched — the skill slims by citing,
  not deleting craft theory.
- claims-ok/engines/loads-used stay — PI proved they catch lies;
  the fix is making lies diffable, not dropping the files.
- The hard-gate tail stays (compressed) — non-negotiables.

## Risk register
- Rule-loss in compression → mitigated by the rule-inventory diff
  (grep every "author-locked"/"author-ruled" tag before + after;
  the count must match).
- conventions-ok could itself become ceremonial → the gate's
  NAMING/diff layer verifies the declarations (a receipt that
  asserts a naming map must match the registry it cites).
- ch-009 metric could misread (a harder chapter = more findings)
  → compare per-beat density, not raw count.

## Out of scope (honestly)
- The plan-gate (debt #63 — scheduled, author-accepted).
- Rewriting the writer's *generative* quality (the checkers
  showed the draft arrives with faults; the fix here is making
  the writer's declarations verifiable + its conventions
  enforced — not teaching it to write better prose; that's the
  doctrine files' job and the scorer's calibration loop).
