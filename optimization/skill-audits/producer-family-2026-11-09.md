# Producer-Family Scope-Gap Audit — 2026-11-09

**The defect class (proven live on ch-008/ch-009):** a producing skill's
self-checks verify the artifact *against itself* (internal consistency)
but not the **mechanical-registry classes** (bible-term leaks vs
`narration-names.md`, carrier-pins, load-set completeness vs
`_shared/load-index.md`, DOB/schema fields, named-vs-numeric
conventions) or the **canon/external-truth classes** — which then leak
to the hostile subagent layer at full-context price. Audited: the three
producer skills whose artifacts get audited downstream.

**Fix authority used:** hunt-lines pointing at existing mechanical
gates/rules + scoped-load rules only. chapter-writer audited but not
edited (rewritten same-day). Tool-side changes documented as
proposed-fixes, not implemented. Working tree note: a concurrent
session landed `plan-check.sh` (commit `b04c58d`) + has uncommitted
forge/director changes in flight; this audit's edits are in disjoint
hunks (verified by `git diff`).

---

## 1. `renderer/SKILL.md` → `render-pack.md` (427→461 lines)

### What the self-check covers today

Step 5 — "The pack audit" (`SKILL.md:316-338`): six checks — coverage
(manifest→pack sections), image-test sign-off, sweep re-verify (Step
2's 10 canon rows re-checked), invention closure, functional-prose
register, zero-contradictions. **All six are internal-consistency
verdicts by the same eyes that rendered** — the doctrine text even says
"the renderer convicts its own pack." Nothing in Step 5 is mechanical;
nothing produces a receipt.

### Gap table — mechanical classes that leak to the hostile layer

| # | Mechanical class | Where it lands today | Deterministic? | Disposition |
|---|---|---|---|---|
| R1 | **Naming-map vs registry** — pack CHANNELS name-rows vs `narration-names.md` pinned forms + carrier state | Step 2 sweep row 8 (`:158`) + Step 3c (`:225-226`) — prose-eyed only | YES — NAMING_GATE's parse (`tools/chapter-check.sh:704-787`) run on pack declarations | **FIXED (hunt-line)** — Step 5.7 `SKILL.md:341-346` |
| R2 | **Sweep-evidence anchors** — `ch-NNN:NN` cites in Consistency Sweep must quote verbatim | nothing — `CITE_GATE` scans claims-ok/beats-ok/register-diff/engines/notes/plan-review/summaries/prose-window; **render-pack.md is not in either file list** (`chapter-check.sh:501-517`) | YES — CITE discipline extended to the pack | **FIXED (hunt-line)** `:348-353`; tool-side extension proposed (P2) |
| R3 | **PRE-LOAD path resolution + completeness vs §renderer row** | nothing — `LOADS_PATH_GATE` reads `loads-used` only (`chapter-check.sh:626-684`); the pack's own `**PRE-LOAD:**` line (`:76-77`, template `:343`) is ungated | YES — same resolve + membership diff as the plan's new plan-check §3 | **FIXED (hunt-line)** `:354-359`; tool-side proposed (P3) |
| R4 | **Age derivations vs `Born:` + calendar** | nothing — person render-lines carry "age" in the mandatory set (`:204-210`) with no source pin | YES — DOB_GATE rule at pack level | **FIXED (hunt-line)** `:360-363` |
| R5 | **Custody hand-off inside the pack** — prop holder at scene entry == prior scene's STATES exit | Step 3f prose (`:269-279`) — "entry == prior exit" asserted, never diffed | PARTIAL — holder tokens in the pack's own STATES rows are diffable | **FIXED (hunt-line)** `:364-367` |
| R6 | **Forge-flag closure** — every `NEW` ≥med manifest row → Forge-Flags row or card | Step 1 (`:134-138`) + Step 4 (`:305-308`) prose; the writer's flesh-check catches it downstream at draft price | YES — manifest × Forge-Flags membership diff | **FIXED (hunt-line)** `:368-370` |
| R7 | **Pack-audit receipt** — Step 5 left no artifact | **none existed** — compare rereads.md / conventions-ok / plan-self-audit.md; the audit was trusted, not evidenced | YES — receipt block | **FIXED (template)** — `## Pack Audit` block `:408-411` + Step 5 intro `:319-321` |

### Loops / load efficiency

- **No unbounded iterate-loops.** Prior-render grep is bounded ("last
  ~5 shipped", `:95-100`); the sweep is a fixed 10 rows; Step 5 is
  single-pass.
- **`"Do as much as possible — the pack renders at the ceiling"`**
  (`:168-170`) is an unbounded maximization directive — designed cost
  (author doctrine), flagged not fixed. It is the renderer's
  price-driver; a ceiling-cap is the author's call, not a defect fix.
- **Cold full-load per run** (~25 files at FULL/SKIM per §renderer,
  load-index `:185-228`) — designed cost, same D2 class as the plan's
  load-set. The index tiers already bound depth.

### Artifact enforcement (PACK_GATE today vs trust)

`PACK_GATE` (`chapter-check.sh:1501-1510`, armed in all 3 kingdom
templates) verifies: file exists · `touch.?manifest` · `PAINT` ·
advisory-only `inventions`. **Not enforced:** Consistency Sweep
section, Write-Back Log, Forge-Flags, Open Questions, the
SPEC/PRE-LOAD header lines, and any Step-5 audit receipt (none existed
until this audit). pipeline-integrity's H4.4
(`pipeline-integrity/SKILL.md:112-129`) hunts pack content hostile —
manifest coverage, sweep-row evidence, inventions-closed, write-back
reconciliation — i.e., everything below the 3 greps currently costs a
subagent.

### Fixes applied

| File:line | Fix |
|---|---|
| `renderer/SKILL.md:319-321` | Step 5 verdicts must land in `## Pack Audit` — receipt doctrine applied to the pack |
| `renderer/SKILL.md:339-369` | Step 5.7 mechanical floor: six deterministic hunt-lines (R1-R6) |
| `renderer/SKILL.md:408-411` | `## Pack Audit` section added to the Step 6 template (`check \| hunted \| verdict` rows) |

### Proposed fixes (tool-side — documented, not implemented)

- **P1 — pack-check.sh or PACK_GATE extension:** grep render-pack.md
  for `Consistency Sweep` + `Pack Audit` + `Write-Back Log` +
  `Forge-Flags` + `Open Questions` sections (existence-level, same as
  REREADS_GATE's row-count).
- **P2 — extend the CITE/LOADS_PATH scan to render-pack.md:** the
  pack's `**PRE-LOAD:**` row resolves on disk; sweep quotes
  verbatim-resolve. ~15 lines of tool change — the file lists at
  `chapter-check.sh:501-517` already parameterize it.
- **P3 — pack-level NAMING parse:** diff each manifest entity's
  CHANNELS name-row against the registry's `→ **form**` pins (same
  parse NAMING_GATE runs on prose — the pack's declarations are the
  draft's contract, so pinning wrong there multiplies downstream).

---

## 2. `chapter-writer/SKILL.md` → draft + receipt set (1,405 lines, audit-only)

### What the self-check covers today (post-redesign)

- **Step 0 PRE-LOAD** (`:84-174`): declared literal file-list +
  DIRECTION/PAYS/PACE/GROWTH/REPEAT-OFFENDERS/SHAPE/PLAN/PACK.
- **Step 0.5 convention lock** (`:314-335`): conventions-ok receipt —
  naming-map (entity → pinned form + carrier state), custody map,
  named-interior count vs config floor, per-speaker never-words,
  tic-counts. `CONV_GATE` enforces **existence only**
  (`chapter-check.sh:1485`).
- **Step 0.9 engines** (`:536-588`): engine cards + CONSTANTS +
  TELL-POOLS → `engines.md`; `ENGINES_GATE` greps SCENE/WANT +
  CONSTANTS (`:1492-1500`).
- **Four rereads** (`:806-993`): R1 story/completeness + engine audit +
  CONSTANTS-vs-page; R2 enrichment; R4 whole-chapter design; R6
  register-diff artifact + anchor/body. Receipted in `rereads.md`
  (`REREADS_GATE` ≥6 rows `:935-944`).
- **Step 5 self-audit** (`:1023-1059`): writer-only checks — engines
  fired, canon walls (incl. "every conventions-ok declaration is TRUE
  of the shipped text"), plan-vs-page, clock/resources, surface
  compliance, emotional phrasing, kicker, reader-satisfaction floor.
- **Step 5.5 propagation** (`:1219-1263`): post-gate delta re-hunt +
  evidence-artifact sweep + tracker-invalidation + plan-delta honesty.
- **Mechanical already closed:** NAMING_GATE (3 naming classes,
  `:704-787`), VOICE_SPECS_AUDIT never-words (hard-fail where armed),
  CITE/LOADS_PATH/DECL/USEDCITE (artifact truth layer), DOB/CALENDAR/
  CAL_HEADER/SYNC/WAIVER/WINDOW/BRIEF/GLIMPSE/PLAN_AUDIT/
  PLAN_HOSTILE/CHAIN gates — all armed in the atg template
  (`templates/kingdom-building-atg/checks.conf`).

### Gap table — mechanical classes STILL leaking (what's LEFT)

| # | Class | Where it lands today | Deterministic? | Proposed pre-clear |
|---|---|---|---|---|
| W1 | **Receipt-vs-registry truth** — conventions-ok naming-map `→` forms vs `narration-names.md` pinned forms | conventions-ok asserts the map; nothing diffs it. **LIVE PROOF: ch-009 conventions-ok declares `Aldous Vern → the headman`; the registry pins `the doorway that didn't kneel` / `the old man at the lane's end`** — a wrong-metonym the receipt itself introduces. NAMING_GATE can't see it (canon-name never leaks — the wrong word is legal); consistency-check owns "a legal-but-wrong form" (`consistency-check/SKILL.md:209`) | YES — parse `→` rows, grep registry for the form string | `CONV_GATE` content extension or a `conventions-ok` parse in chapter-check.sh |
| W2 | **Custody map** — declared rows verified only hostile (the ch-008 custody-inversion class — "certified in claims-ok" and still inverted) | conventions-ok `custody:` section — existence only | PARTIAL — quote-anchors + holder-token diff; core is semantic | custody rows carry anchored cites (CITE discipline) |
| W3 | **Named-interior count** — declared N vs config floor M | conventions-ok `interior:` — no counter exists (EMOTION_WORD_CAP counts generic emotions; INTERIORITY_FLOOR counts marks — neither counts bespoke named states) | YES — config-pinned named-state lexicon grep | mechanical counter |
| W4 | **Tic-counts declared vs measured** | receipt declares counts; `chapter-check.sh` measures the draft independently — the DRAFT's truth is gated but the RECEIPT's numbers aren't diffed → fabricated-receipt class → PI | YES — diff declared-N vs measured-N | receipt-vs-measured diff |
| W5 | **PRE-LOAD completeness vs §chapter-writer ALWAYS-FULL set** | DECL_GATE checks fields exist; LOADS_PATH checks paths resolve; **no membership diff vs the index row** (self-load-set blindness — the plan's plan-check.sh §3 already implements this class for plan.md) | YES — declared-set ⊇ index-row diff | same mechanism as plan-check §3, on loads-used |
| W6 | **On-page numbers vs engines.md CONSTANTS** | ENGINES_GATE = block existence; numbers-vs-block = R1 (`:839`) + consistency-check hostile | PARTIAL — digit tokens easy; spelled-out numbers need a lexicon | advisory numeric diff |
| W7 | **Ages vs `Born:` + calendar.md** | consistency-check's hunt (`:196-199`); DOB_GATE is card-side only | YES for explicit "N winters/old" | mechanical age-check |
| W8 | **Prop-lock/term-lock unreceipted** — Step 0.5's prop/term/mechanic/skill locks produce **no artifact** (only the convention lock got a receipt); a prop's entry/exit-state lock can't be diffed downstream | `:290-305` — declared in chat, filed nowhere | YES — extend conventions-ok with a `props:` section | receipt-format extension |
| W9 | **REPEAT-OFFENDERS declared vs prior TALLY content** | loads-used row declared (`:142-150`); content unverified | YES — declared classes grep'd against prior `audit/TALLY.md` | declared-vs-TALLY diff |
| W10 | **GROWTH cadence** (max 2 consecutive "marked hold") | convention only (`:139-141`) | YES — grep last 3 loads-used GROWTH rows (GLIMPSE_WINDOW pattern) | rolling gate |
| W11 | **SHAPE run-length vs chapter-shapes.md** | declared (`:151-152`); the macro <3x / closing <2x run rule is a count over the shapes log | YES | mechanical count |

### Loops / load efficiency

- Rereads bounded at 4 with an explicit "not a loop" line (`:986-988`).
- **`<80 reader-satisfaction → revise before delivery` (`:1115`) has no
  cap** — a stubborn sub-80 self-score could loop silently; recommend
  "revise ≤2 then escalate" mirroring the gate's R3 cap-closure.
  Minor — the self-score is advisory.
- Full ~40-file cold load per run — designed cost, bounded by index
  tiers.

### Artifact enforcement

The writer's artifact surface is now the most-enforced in the system —
the remaining trust-surface is **content, not existence**: conventions-ok
is existence-gated only (W1-W4 are its content classes); rereads.md is
existence+count-gated (content truth = PI's H4.2, `pipeline-integrity/
SKILL.md:95-103`); engines MANIFEST quotes are CITE-verified. The
dominant residual: **the receipt declares; only PI hostile-verifies
the declarations** — W1/W3/W4/W8 are all diffable mechanically.

---

## 3. `chapter-editor/SKILL.md` → `edit-report.md` (284→320 lines)

### What the self-check covers today

§4.5 "Post-edit gates" (`:191-225`): re-run the flagging gate, re-run
`chapter-check.sh`, re-sync rule for stated-fact changes, render-pack
rule, notes.md check-log. **A real but thin self-verify** — the only
one of the three producers whose checks are *procedural reminders*,
not artifact-receipted.

### Gap table

| # | Gap | Evidence | Disposition |
|---|---|---|---|
| E1 | **Editor loaded blind to the registries it can break** — `narration-names.md`, `conventions-ok`, `render-pack.md` were absent from the load set; Pass 6 said "terminology matches the glossary" — glossary ≠ the naming registry. An edit swapping a metonym for a canon name (or moving a custody holder) sailed through — the exact adjacency class that burned ch-002 (CS-18 fix shipped a banned shape) | load-index §chapter-editor (`:338-342`); Pass 6 (`:136-145`) | **FIXED** — load line `SKILL.md:27-35` + index row `load-index.md:341-347` + Pass 6 registry-diff `:146-154` |
| E2 | **conventions-ok/engines.md staleness after edits** — §4.5's render-pack rule existed but conventions-ok + engines.md weren't named; the writer's 5.5 evidence-artifact sweep wasn't invoked → a stale receipt reaches the gate | §4.5 (`:206-215`) pre-fix | **FIXED** — Pass 6 line `:150-154` ("updates the receipt in the same pass") + gates-receipt `:221-225` |
| E3 | **Pass 6 unscoped bible cross-reference** — "cross-reference against the story bible" = whole-bible reload per edit | `:141` pre-fix | **FIXED (scoped-load rule)** — `:155-159` (delta + registries scope; whole-bible is the gate's job) |
| E4 | **No fix-region/adjacency re-hunt** — "re-run the flagging gate" re-ran the check, not the ±1-paragraph families the edit could break (writer has the rule at `chapter-writer/SKILL.md:962-967`; the editor didn't) | §4.5 | **FIXED (hunt-line)** — `:198-204` |
| E5 | **Mandatory gates unreceipted** — §4.5's gates left no artifact row; the edit-report template (`:208-260` pre-fix) had no gates block → enforcement was trust | template lacked the block | **FIXED (receipt)** — `## Post-edit gates` block `:289-295` + the doctrine line `:221-225` |
| E6 | **No mechanical gate requires `edit-report.md` at all** — edits are "deliveries" per `Rules` (`:275-278`) but no EDIT_REPORT/NOTES-style gate covers an editor run | — | **proposed** — minor; the gates' re-run results now receipt via E5 |
| E7 | **DOB/calendar discipline** | covered as a rule-line (`:280-284` pending-ledger integration: "edits must not break dated chronology or Born-derived ages") | closed pre-audit; mechanical for the chapter via chapter-check.sh re-run |

### Loops / load efficiency

- The 7-pass structure is sequential, not looping; intensity-level
  gating (`:51-57`) already scopes passes by level. The only
  full-set-reload defect was E3 — fixed.
- No unbounded loops found.

### Artifact enforcement

Pre-fix: the edit-report's mandatory gates (§4.5) left **zero receipt**
— the only producer artifact with no enforcement surface at all
(the writer has 6 armed gates on its artifacts; the pack has
PACK_GATE's 3 greps; the report had nothing). Post-fix: §4.5 + the
`## Post-edit gates` block give the gates a receiptable surface —
**still trust-level enforcement** (no gate greps edit-report.md; E6 is
the proposed arming).

---

## Cross-cutting

- **The live-registry classes are now named and owned:** NAMING_GATE
  (draft naming), CONV_GATE (receipt existence), DOB_GATE (card `Born:`
  + filled-value, tightened by the concurrent session), PACK_GATE
  (pack existence), plan-check.sh (plan mechanical pre-pass, committed
  `b04c58d`). The consistent residue across all three producers:
  **existence is gated; declaration-content is trusted** — the
  receipt-vs-registry diff (W1) is the same fault in three costumes
  (conventions-ok forms, pack CHANNELS forms, plan name-pins).
- **Suggested next mechanical class (proposed, one tool):** a
  `registry-diff` pass — parse any artifact's `entity → form` rows and
  diff against `narration-names.md` pins + carrier state. It pre-clears
  W1 (receipt), R1 (pack), and the plan-side name-pins (plan-check's
  §1 covers bible-terms but not metonym-truth) — one parser, three
  leak-points.

## Not checked (honest rows)

- Whether ch-009's shipped render-pack/conventions-ok actually pass the
  new Step-5.7 floor — the pack predates the hunt-lines; its CHANNELS
  rows would need a dry-run diff (the Vern "headman" drift visible in
  the *writer's* receipt suggests the pack may carry parallel drift —
  unverified).
- Whether the concurrent session's in-flight changes (forge loads,
  director mechanical sweep, DOB fill-check) overlap these fixes
  semantically — hunks are disjoint; intent wasn't audited.
- Token/time cost of the new hunt-lines (they are greps/diffs, but the
  pack-level name-diff is still eye-applied until P3 lands).
- Whether `conventions-ok` should absorb prop-lock/term-lock (W8) or a
  separate `props-ok` receipt is cleaner — format decision is the
  author's.
- The untitled-novel's template/config state — all armed-gate claims
  verified against `kingdom-building-atg` + the example conf only.
