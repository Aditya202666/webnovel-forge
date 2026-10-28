# Skill Audit — checker family (2026-11-09)

**Defect-class audited (the "scope-gap"):** a verification skill
re-derives a **mechanically checkable** class by hand (registry-parse,
file-presence, count arithmetic, verbatim-resolve, receipt format) that a
deterministic pass could own — burning a hostile subagent's context on
work a `grep`/`os.path.isfile` does in milliseconds — or a producing-side
artifact/fault-class fans out to **nobody**: no checker owns it, no gate
receipts it, it ships on trust.

**Precedent this audit follows:** `NAMING_GATE` (2026-11-09) took the
narration-names landing hunt mechanical — ~30 hand-hunted findings
became a parse; `CONV_GATE` receipted the writer's naming/custody/quota
lock the same day. This audit asks: what's *left* that a script could
own, and what's still un-owned by anyone.

**Method:** each skill's hunts classed `mechanical` (a deterministic
tool could emit it), `semantic` (judgment a subagent owns), or `hybrid`
(mechanical floor exists; the hunt owns what the floor can't see).
Checked against `tools/chapter-check.sh` armed gates and
`tools/plan-check.sh` (plan-side pre-pass, armed 2026-11-09 by the
planner audit). Test artifacts: the live novel
`novels/everyone-cultivates-blind-i-have-a-system/` (9 shipped
chapters, full armed conf).

**Fix authority used:** (a) scope-notes in checker specs deferring a
class to an existing mechanical gate; (b) `!`-advisory rows in
`tools/chapter-check.sh` (~10-line deterministic checks). Advisory rows
never `exit 1` — the gate-runner converts them to ledger rows at Step 1.
Nothing else moved: no hunts migrated, no ledgers restructured, no new
conf gates (the advisories below arm on file-existence, not keys).

---

## Fixes applied this audit

| # | Where | What |
|---|-------|------|
| F1 | `tools/chapter-check.sh:514-517` | `blind-pairs.md` added to the CITE layer's advisory pool — the gate-runner writes it; nobody re-derived whether its passages were real (see G-1) |
| F2 | `tools/chapter-check.sh:885-901` | `GLIMPSE-THIN` advisory — `*** X's POV ***` blocks under 3 paragraphs flag (the author-locked 3–4-para floor is arithmetic; emotion-check owns the quality reads) |
| F3 | `tools/chapter-check.sh:1510-1514` | `conventions-ok` thin-receipt advisory (<3 content rows — CONV_GATE owned existence; a ceremonial receipt is no lock) |
| F4 | `tools/chapter-check.sh:1628` | pre-existing bug fix — `sed 's/.*\//g'` → `s/.*\///'` in the DOB gate; the old form was an unterminated `s` command that died silently (the FAIL header printed, the file list never did) |
| F5 | `tools/chapter-check.sh:1705-1708` | `audit/pipeline*.md` tolerant glob — spec says `pipeline.md`, live practice writes `pipeline-integrity.md` (ch-008); both conventions exist in the wild |
| F6 | `tools/chapter-check.sh:1709-1724` | CHAIN_GATE additions — prev-chapter `score.md` dim-table arithmetic vs filed TOTAL; `AUTHOR-SCORE` row absent-or-placeholder; `first-pass-log.md` row presence |
| F7 | `tools/chapter-check.sh:1737-1755` | conditional-subagent trigger advisories — phase-close (bible-audit + story-health + refiner), declared `**Halfway chapter:**` (story-health drift-gate), ch%4==0 (refiner standing-sample) |
| F8 | `tools/chapter-check.sh:1756-1763` | `blind-pairs.md` presence advisory — corpus loads declared but no pairs file = the SI-10 prep was skipped |
| F9 | `tools/chapter-check.sh:1764-1784` | `INDEX audit` — index first-column file cells must resolve (`INDEX-DEAD-ROW`); card files under indexed dirs must carry a row (`INDEX-UNROWED`) |
| F10 | `tools/chapter-check.sh:1786-1807` | `GROWTH-HOLD` advisory — per-character trailing `—` streak ≥3 fails the ledger's own declared cadence law (armed only where the ledger declares the rule) |
| F11 | `.devin/skills/pipeline-integrity/SKILL.md:47-61` | consolidated scope note — existence/missing-marker rows are already hard-gated where the matching conf key arms; the subagent's findings start at content |
| F12 | `.devin/skills/pipeline-integrity/SKILL.md:177-186` | H6 scope note — `SYNC_GATE` owns sync.md disposition + ch.N marks; the hunt keeps semantic residue (wrong-section stamps, `unchanged (why)` cover-ups) |
| F13 | `.devin/skills/consistency-check/SKILL.md:152-163` | evidence-matrix scope note — receipt-class artifact presence is hard-gated; the matrix verifies content-is-real, not file-exists |

**Verified against the live novel (run on `ch-008.txt`):** the new rows
fire only real signal — `! ch.7 score.md carries no AUTHOR-SCORE row`
(the row never landed — ch-008's is the unfilled placeholder, ch-007's
is absent entirely: the metric of record is blank on the last two
chapters and nobody noticed); `! ch.8 is a 4th-chapter — refiner
standing-sample` (TALLY shows `refiner | not fired` — a real dropped
trigger); `! corpus loads declared but no blind-pairs.md` (the SI-10
prep was skipped all run — every score files honest `BLIND:
unanchored`, which satisfied the grep while the artifact never
existed); `! INDEX-UNROWED characters/the-carters-widow.md` + 7
unrowed session-logs (the index's own convention is per-file rows —
real creation-gate misses). Zero false fires on the clean classes
(dim-sum 94=94, glimpse 8-paras, conventions-ok 50 rows).

---

## G-1 — the flagship scope-gap (chapter-gate)

**`blind-pairs.md` fans out to nobody.** The gate-runner writes it
(Step 1, CORPUS novels), the scorer judges it blind, the gate-runner
reveals the key — and no artifact layer ever verified (a) that the file
exists at all, or (b) that its passages are real prose. The scorer
files `BLIND: unanchored` when it's absent — honest, but the honest
declaration is also the *only* check: eight shipped chapters carried no
pairs file, the "unanchored" stamp landed every time, and nothing
escalated it from report to fault. A fabricated corpus passage would
score exactly as well as a real one — the verdict layer can't see
provenance.

**Fix:** F1 verifies its quoted spans resolve (draft-side vs draft,
corpus-side vs canon pool — a phantom pair is `CITE-PHANTOM`); F8
advisories the file's absence when the chapter declares corpus loads.
The `BLIND:` row grep in CHAIN_GATE stays — verdict-presence and
artifact-presence are different classes, now both covered.

## G-2 — registry classes now parsed that subagents read by eye

- **`index/` resolution** (pipeline-integrity's index-coverage audit):
  two of the three directions were pure parse — row→file
  (`INDEX-DEAD-ROW`) and file→row (`INDEX-UNROWED`). The third — a card
  the chapter *cites* lacking a row — stays semantic (needs name
  extraction from prose).
- **`growth-ledger` hold streak** (emotion-check §1.7 + director E8):
  the file declares its own law ("`—` rows mark a declared hold; three
  consecutive `—` = check fails") — it was only ever checked by eye.
- **`first-pass-log.md` row** (scorer's survivorship ledger): row
  presence was a gate-runner eyeball at Step 7; now a grep.
- **Conditional triggers** (refiner 4th-chapter, story-health halfway,
  bible-audit phase-close): all three are arithmetic/field-reads on
  already-declared data (chnum, `**Halfway chapter:**`, `(ch.A–B)` in
  the phase heading). A trigger nobody prints drops silently — the
  ch-008 refiner miss is the live proof.

## G-3 — what could NOT safely mechanize (checked, rejected)

| Class | Why it stays / rejected |
|---|---|
| notes.md check-log per-member rows (`checks: dialogue=PASS \| …`) | The canonical pipe-format in consistency-check §report-format is **not what novels write** — ch-008's notes.md carries a prose "Check results" block. A `dialogue=` token grep would false-flag a compliant file. The format itself is spec-vs-practice drift: pin it or drop the grep-contract (proposed, author call). |
| claims-ok / beats-ok per-candidate disposition counts | Needs row-level claim↔disposition matching — a count check can't map "which candidate got which verdict" without format pins. Proposed below. |
| PAYS rows resolve to contract.md tag rows | Tokenizing "names the contract.md rows" is format-fragile (tags vs promise-rows vs cadence rows). Proposed. |
| plan wave-log `advisory:` dispositions per wave (H12) | Wave-heading format isn't pinned enough to count reliably. Proposed. |
| "card the chapter cites has an index row" | Needs entity-name extraction from prose — semantic by nature. |
| waiver scope/expiry (H11) | W-NN row *existence* is WAIVER_GATE; whether the scope covers the claim is judgment. |
| LC echo-window (~300w), LC monotone-shape, per-scene body-channel counts | Computable proxies, but >10 lines each and proxy-noise-prone — proposed, not applied. |

---

## consistency-check — gap table

Owns: bible/tracker/claims-vs-page, clocks, quantities, registry-name
leaks, knowledge limits, corpus register drift spot-checks, CE-1/2/3/7/
12/14 engine-fidelity, the evidence-matrix audit, and the sibling-
checker verification pass (Steps 5.4–5.6).

| Class | mech/sem | Current owner | Audit verdict |
|---|---|---|---|
| naming bans / landing protocol / dialogue-only nouns / bible-term leaks | mechanical (registry-parse) | `NAMING_GATE` — scope note already present (armed 2026-11-09) | **covered** — the precedent this audit follows |
| declared loads: path resolution, used-at quotes, required fields | mechanical | `LOADS_PATH/USEDCITE/DECL` gates | covered |
| evidence-matrix artifact *presence* | mechanical | `ENGINES/PACK/REGDIFF/REREADS/PLAN_AUDIT/SYNC/NOTES/LOADS/CONV` gates | **F13 applied** — matrix now scoped to content-is-real |
| notes.md check-log member enumeration | mechanical — but format unwritten | nobody (NOTES_GATE greps 3 loose markers only) | **checked, rejected** — see G-3; format drift documented |
| `Born:` field presence | mechanical | `DOB_GATE` | covered (F4 repaired its own reporting) |
| age arithmetic vs calendar | hybrid | subagent | stays — needs entity-binding (which age-claim belongs to whom) |
| calendar/timeline row stamps | mechanical | `CALENDAR/CAL_HEADER` gates | covered |
| POV-fence parity / interiority-mark formats / double-tags | mechanical | `POV_FENCE/INTERIORITY_FLOOR/THOUGHT_*` etc. | covered |
| sync-stamp truth (notes.md stamp) | hybrid | pipeline-integrity H6 | **F12 applied** — line-presence defers to `SYNC_GATE` |
| conventions-ok *content* (naming-map truth, custody, quotas) | hybrid | **was nobody** | **F3 applied** — thin-receipt floor; full content-check proposed (needs row schema) |
| mechanism-authority (claims trace to mechanics-ledger VERIFIED rows) | hybrid | subagent | stays — claim extraction is semantic; ledger-row format not uniform enough to parse |
| knowledge limits / POV significance / skill-panel fidelity / CE-* | semantic | subagent | stays — the reason the subagent exists |
| compliance-report items (Step 5.6) | n/a | **nobody** | honest row — the report is a chat artifact, not a file; nothing can receipt a paste. `not checked`. |
| sibling-checker audit-file verification | mechanical presence + semantic dispositions | pipeline-integrity H7 + CHAIN_GATE (prev chapter) | covered — current-chapter timing is pre-fan-out; H7 + my F5 glob cover naming drift |
| **loops / reloads** | — | — | bounded: ≥3-rules-per-pass spot-derive is a sample contract; evidence matrix iterates a fixed list |

## pipeline-integrity — gap table

Owns: the artifact audit — loads-vs-claimed (H1), claims-ok (H2),
beats-ok (H3), engines.md (H4), rereads.md (H4.2), plan-self-audit
(H4.3), render-pack (H4.4), PAYS declarations (H4.5), register-diff
(H5), sync-stamp (H6), audit-dir completeness (H7), card battery-status
(H8), reader-satisfaction (H9), director-artifact honesty (H10),
waivers (H11), advisory receipts (H12), index-coverage.

| Class | mech/sem | Current owner | Audit verdict |
|---|---|---|---|
| existence/missing-marker rows across H2–H9 | mechanical | the matching `_GATE` keys where armed | **F11 applied** — consolidated scope note; subagent starts at content |
| sync.md disposition + ch.N marks | mechanical | `SYNC_GATE` | **F12 applied** |
| index row→file, file→row | mechanical | **was nobody mechanical** | **F9 applied** — live catch: 1 unrowed card + 7 unrowed logs |
| cited-card→index-row | semantic | subagent | stays |
| claims-ok / beats-ok per-candidate disposition | hybrid | subagent | proposed — needs claim↔verdict row mapping |
| render-pack write-back rows → card changelog `[Ch.N] +render:` lines | mechanical-ish | subagent | proposed — grep-able once row format pinned |
| H8 `**Battery:**` line on touched cards | hybrid | subagent | proposed — needs touched-card enumeration (loads-used card paths are the parse source) |
| H10 score arithmetic | mechanical | **was nobody** | **F6 applied** (prev-chapter scope via CHAIN_GATE — the current chapter's score doesn't exist at gate time; correct placement) |
| H10 provenance claims (scorer convergence, TALLY counts, tracker rows) | hybrid | subagent | proposed — claim→artifact number-diff (extends the cite layer's pattern) |
| H11 waiver scope/expiry | hybrid | `WAIVER_GATE` existence + subagent | stays — see G-3 |
| H12 wave-disposition counts | mechanical-ish | subagent | proposed — format-dependent |
| H7 audit-dir list | mechanical | subagent | proposed — add `mechanical.txt` + `TALLY.md` to the enumeration (both produced, neither verified) |
| **loops / reloads** | — | — | bounded set (all ch-NNN artifacts) but reads each one fully; H6 opens every tracker — full-set by design, flagged for the latency ledger |

## prose-integrity (nitpicker + dialogue-check + emotion-check) — gap table

The merged runner takes the union of the three specs' loads; the
standalone SKILL.mds stay canonical hunt specs. Nearly every countable
line-hunt already has a mechanical proxy armed — the map below is the
residue.

| Class | mech/sem | Current owner | Audit verdict |
|---|---|---|---|
| never-words per speaker | mechanical | `VOICE_SPECS_AUDIT` (FAIL-armed) | covered |
| naked-volley / talking-heads run counts | mechanical proxy | `DIALOGUE_RUN_CAP` | covered |
| glimpse cadence (rolling window) | mechanical | `GLIMPSE_WINDOW` | covered |
| glimpse paragraph floor (3–4 paras) | mechanical | **was nobody** | **F2 applied** |
| tics/motif-lexicon caps, banned vocab | mechanical | `tics.conf` + `VOCAB_FILE` | covered — more purge families are armable here today (filter-verbs, zombie nouns, began-to, intensifiers, vague mood labels: all greppable lists) |
| staccato / montage / anchors / readout / antithesis / devotion / quantity / claims / domains / self-negation / interiority floors | mechanical proxy | the existing `_AUDIT`/`_CAP` conf family | covered — proxies exist; the semantic residue (does the flagged line actually fault) is the subagent's job by design |
| growth-hold streak | mechanical | **was nobody** | **F10 applied** |
| LC echo-window (~300w repeat), LC monotone-shape (3 same-length-class narration sentences) | mechanical | nobody | proposed — computable but >10 lines and noise-prone; a tics.conf row is the cheaper arm today |
| PC face-dependency (>2 body-channel hits in one scene) | mechanical-ish | nobody | proposed — needs `***`-split per-scene counts; proxy risk real |
| referents / grounding / register shape / list-frames / hard-words-as-register / subtext / agendas / unsaid / knowledge / delivery / social distance / voice swap test / depth axes / concern-register / restraint / CE-* / screenshot | semantic | subagent | stays — this is what the hostile reader is for |
| **loops** | — | — | **nitpicker standalone: "three rounds is a floor, not a cap" — rounds until a clean pass = unbounded by design.** Acceptable standalone (a loop whose exit is convergence); flagged as the same class as plan-verify D1. Gate mode is a single pass — bounded. |

## story-scorer — gap table

Owns: the 100-point rubric, blind-pairs judging, anchor-run, and the
calibration tail (plan-fidelity, gate-TALLY overlap, rank-check,
self-score divergence, author-delta, blind reveal).

| Class | mech/sem | Current owner | Audit verdict |
|---|---|---|---|
| dim/front arithmetic vs filed TOTAL | mechanical | **was nobody** | **F6 applied** (prev-chapter, CHAIN_GATE) |
| `AUTHOR-SCORE` row presence/fill | mechanical | **was nobody** | **F6 applied** — live catch: ch-007 row absent, ch-008 placeholder unfilled |
| `first-pass-log.md` row | mechanical | **was nobody** | **F6 applied** |
| blind-pairs existence + passage provenance | mechanical | **was nobody** | **F1 + F8 applied** — see G-1 |
| prior-total extraction + rank-diff (±4 contradiction threshold) | mechanical | subagent | proposed — part of `tools/score-prep.sh` (below): the number-diff is arithmetic; the rank *statement* stays judgment |
| `DECISION-EDGE` interval arithmetic (88/90 ∈ [t−4, t+4]) | mechanical | caller eyeball | proposed — same helper |
| AUTHOR-SCORE delta computation | mechanical | caller eyeball | proposed — same helper |
| anchor-run deviation diff vs `anchor-pins.md` | mechanical | caller | proposed — the caller already owns the diff; a script emits the table |
| phase-mode insensitivity audit (dim 5-rates across the phase) | mechanical | subagent | **the purest tally in the family** — parse each chapter's dim table, compute per-dim 5-rate. Proposed in the same helper |
| plan-fidelity / TALLY-overlap / new-signal / evidence-vs-score / reader verdicts | semantic | subagent | stays |
| **loops** | — | — | **sub-90 redo → re-score until ≥90: no stated round cap — unbounded, same class as plan-verify D1.** Flagged; a cap needs an author decision (bounded fix-count vs unbounded redo). Phase mode re-reads the whole phase — full-set reload by design. |

## story-director — gap table

Owns: the nine state engines, prose-window freshness, the brief
(ch.N-scoped, ≥3 options, cast clock, tempo, growth Rx, pace Rx,
span-debt, cascade), phase reviews, arc compasses, director-notes.

| Class | mech/sem | Current owner | Audit verdict |
|---|---|---|---|
| prose-window existence/coverage/freshness/verdict | mechanical | `WINDOW_GATE` | covered |
| brief existence + `for ch.N` target not lagging | mechanical | `BRIEF_GATE` | covered |
| waiver refs in the brief | mechanical | `WAIVER_GATE` (cite+row) | covered |
| scorer-concordance / TALLY-count / tracker-row provenance claims | hybrid | pipeline-integrity H10 | partially **F6** (score sums); the claim→artifact number-diff is proposed |
| cast-clock last-on-page chapter | mechanical | nobody | proposed — `grep -l Name ch-*.txt | tail -1` per name; the clock is a grep table a tool could emit (director-state builder, below) |
| tempo-log PACE rows from score.md `PACE:` lines | mechanical | nobody | proposed — extraction is a grep; tagging chapter-type stays semantic |
| payout-drought chapters-since per `delta_type` | mechanical | nobody | proposed — score files carry typed deltas; the drought ledger is countable history |
| promise-board ages / lookahead ≤+2 window | mechanical-ish | `LOOKAHEAD_SWEEP` covers past-due only | proposed — the +2 window is the same class one dial wider |
| phase-debt arithmetic (owed events ÷ remaining chapters) | hybrid | subagent | stays — spine-row parsing is format-fragile; judgment anyway |
| growth-lane cadence | mechanical | **was nobody** | **F10 applied** at the ledger level |
| cascade: brief's Card-implications entities → lookahead rows | mechanical-ish | H10 | proposed — entity-name diff vs lookahead (the same class as SYNC_GATE's member grep) |
| verdict-vs-evidence / prescription quality / weak-front dispositions / register variety / progression design | semantic | subagent | stays |
| **loops** | — | — | bounded: nine engines, 5–10-chapter window, single window-spawn |

## chapter-gate — gap table (the orchestrator's own ownership)

The fan-out question: which produced artifacts/fault-classes reach no
checker?

| Artifact / fault-class | Owner before this audit | Audit verdict |
|---|---|---|
| `blind-pairs.md` | **nobody** | **G-1 — F1 + F8 applied** |
| `conventions-ok` content | `CONV_GATE` existence only | **F3 applied** (thin floor); full row-schema check proposed |
| `score.md` arithmetic / `AUTHOR-SCORE` / `first-pass-log` row | `CHAIN_GATE` presence only | **F6 applied** |
| `audit/pipeline*.md` naming | `CHAIN_GATE` checked `pipeline.md` only | **F5 applied** — live spec-vs-practice drift (ch-007 `pipeline.md`, ch-008 `pipeline-integrity.md`) |
| conditional-trigger bookkeeping (refiner 4th / health halfway / bible-audit close) | gate-runner eyeball | **F7 applied** — ch-008's refiner miss is the proof |
| `index/` registry integrity | pipeline-integrity by eye | **F9 applied** |
| `audit/mechanical.txt` + `TALLY.md` existence | **nobody** | proposed — add to H7's enumeration (TALLY content-conformance stays self-referential by design; the gate can't check its own ledger with a fresh context — the recheck is the check) |
| `director-state.md` (tempo log / cast clock / promise board) | **nobody** | honest `not checked` — the engines recompute it every run (self-healing), but a silently wrong row propagates; a score-prep-style extractor would catch it. Proposed, not applied. |
| `narration-names.md` row deletion | **nobody** | `not checked` — `gate-diff.sh` baselines 3 config files only; a registry row can vanish between runs. Proposed: extend gate-diff's baseline set. |
| post-verdict draft drift (text edited after clean recheck) | **nobody** | `not checked` — git history is the forensic layer; a hash-at-verdict receipt is the proposed fix |
| mechanical advisory rows `!`/`?` | gate-runner converts at Step 1 | covered |
| fix-introduced faults | recheck ±15-line re-hunt | covered |
| checker-vs-checker disagreements | Step-3 arbitration | covered |
| **loops** | — | recheck capped at 3 ✓; >30%-changed full re-read bounded ✓; sub-90 re-score loop unbounded — see story-scorer row |

---

## Deferred fixes (proposed, not applied — exceed the ~10-line authority)

1. **`tools/score-prep.sh`** — a scorer-side deterministic pre-pass that
   emits the whole bookkeeping tail: prior totals + rank-diff, dim 5-rates
   per phase, `DECISION-EDGE` interval math, `AUTHOR-SCORE` delta,
   first-pass-log row, anchor-deviation table, tempo-log `PACE:`
   extraction, cast-clock grep table, payout-drought counters, promise-
   board ages. The scorer/director subagents then *judge*; they stop
   *tallying*. Largest single scope-gap reduction available.
2. **claims-ok / beats-ok row-mapping check** — every mechanical history-
   claim/beats candidate must land in its disposition file with a
   verdict; needs a pinned row key (line-ref or claim-hash) to match
   candidate→disposition without fuzzy quoting.
3. **`conventions-ok` content check** — naming-map rows resolve against
   `narration-names.md` carriers; custody objects named; quota fields
   filled. Needs a declared row schema first (the file's current
   shape — `naming-map:`/`custody:`/`quotas:` YAML-ish — is
   nearly parseable already).
4. **PAYS→contract resolution** — every `**PAYS:**` row names a live
   `contract.md` row; needs the token grammar pinned.
5. **H7 enumeration += `mechanical.txt`, `TALLY.md`** — the two gate
   artifacts nobody receipts.
6. **H10 cascade diff** — Card-implications entity names must appear as
   lookahead rows (SYNC_GATE's member-grep class, one level up).
7. **LC echo-window + monotone-shape proxies** — sliding 300w repeat
   scan and sentence-length-class run detection; ~15 lines each,
   noise-prone — better as armed-conf keys than unconditional rows.
8. **Per-scene body-channel counts** (PC face-dependency) — `***`-split
   then count channel markers per block.
9. **`gate-diff.sh` baseline extension** — `narration-names.md`,
   `contract.md`, `growth-ledger.md` (row-count fingerprints — detects
   silent deletions, not just config edits).
10. **notes.md check-log format pin** — either write the canonical
    `checks: name=val` line into the writer contract (making the member
    enumeration greppable) or drop it from the checker spec. Author call.
11. **Unbounded loops** — scorer redo-until-≥90 and plan-verify rounds
    need author-picked caps (the latency audit's D1 stands for the
    scorer loop too).

## Not checked (honest limits)

- `story-health`, `refiner`, `bible-audit`, `chapter-writer`,
  `chapter-planner`, `renderer`, `chapter-editor` — outside this audit's
  scope; the planner/writer families have their own 2026-11-09 audits.
- Whether the `—` hold convention in `growth-ledger.md` is the
  engine-canonical grammar for all novels (armed only where declared —
  F10 won't fire where it isn't).
- `blind-pairs.md` passage format when it *is* written — F1 verifies
  quoted spans only; an unquoted passage block isn't cite-checkable
  today (presence is still checked by F8).
- The `session-logs` index convention — F9's UNROWED flags are correct
  per this novel's per-file index rows; a novel with range-style index
  rows may get advisories needing KEEP dispositions.
- `audit/TALLY.md` content conformance — self-referential by design;
  only the hostile self-sample (≥20%) polices it.
- `director-state.md` row truth — engines recompute per run; drift is
  self-healing but not verified between runs.
