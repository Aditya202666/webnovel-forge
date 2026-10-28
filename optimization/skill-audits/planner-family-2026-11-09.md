# Skill Audit — planner family (2026-11-09)

**Defect-class audited (the "scope-gap"):** a producing skill's self-check
verifies the artifact *against itself* but not (a) **mechanical-registry
classes** deterministic tooling could catch (bible-term leaks vs
`narration-names.md`, carrier-pins, `#NN` namespace collisions, load-set
completeness vs `_shared/load-index.md`, DOB/schema fields, named-vs-numeric
conventions) or (b) **canon/external-truth classes** (does the artifact
satisfy canon LAW, not just canon numbers). Those classes leak to hostile
subagents — expensive — or to nowhere.

**Live evidence:** `novels/everyone-cultivates…/work/chapters/ch-009/` —
chapter-planner §5.4 filed "10/10 hunts clean", §5.5 review filed
1 CRITICAL + 4 MAJOR + 10 MINOR + 5 NIT (20 rows), verify-R1 filed
14 more (N-01..N-14), verify-R2 filed 3 more (R2-A/B/C). ~10 of the R1
findings were mechanical classes. `tools/plan-check.sh` (armed same-day by
the parent audit) run against the *post-fix* plan still fired **4 real
PRE-LOAD gaps** (`TALLY.md`, `glossary.md`, `materials-ledger.md`,
`style.md`) — the mechanical class outlived two hostile rounds.

**Scope:** chapter-planner (audit only — parent owns edits), arc-planner,
phase-planner, series-planner, `_shared/span-gate.md`.

---

## chapter-planner — audited, NOT edited (parent-owned)

**Self-check:** §5.4 — 10 hunts: ground-truth diff, constant derivation,
multi-site sweep (incl. canonical-form vs source registries), object-name
diff, inventions register, deviations table, hard-constraint diff,
closed-set grep, template conformance, fake-fill diff. Honest and
well-receipted — but scoped to plan-vs-itself + plan-vs-cited-canonical-forms.

**Hostile verification:** §5.5 — review → dispositions → fresh-eyes verify →
loop **capped at 3** with cap-closure; R2+ verifies hunt the delta
(converged-hunt rule). The latency audit's "unbounded loop" (D1) and
"full-reload per round" (D2) were **stale diagnoses** — the cap and
delta-scope were already spec'd (2026-10-10) and R2's file shows it ran
delta-scoped. Real residual: per-round cold-subagent cost.

### The gap-table

| §5.4 covers | What leaked to §5.5 (ch-009 evidence) |
|---|---|
| Constants derive; names consistent vs sources; objects traced; registers filled; constraints answered; hedge-pins grepped; template sections present; engine fills honest | **Canon-LAW semantics** — C-01 (emission-law booking), N-02 (crossing un-booked): needs mechanism-level simulation, legitimately the subagent's job. **Mechanical-registry classes plan-check v1 doesn't yet catch** — see below. **Self-load-set blindness** — PRE-LOAD gaps (m-09, +4 residual rows today), missing risk register (m-10). **Design-judgment pins** — receipts, address-walls, dilemma-legs (m-01/02/04, M-04): correctly the subagent's job. |

### Mechanical-registry classes a deterministic pass could pre-clear — status vs plan-check.sh v1

| Class | Evidence | plan-check v1 |
|---|---|---|
| never-on-page bible-terms | latency-doc rec 0 | **covered** — but case-sensitive + capitalized-only extraction misses lowercase/hyphenated variants (`attunement-read` evades `\bAttunement\b`; m-08's class) |
| bare `#NN` / namespace collisions | n-02, N-09 | covered |
| PRE-LOAD vs writer Step-0 | m-09 + 4 residual rows today | covered |
| risk-register presence | m-10 | covered — **but see spec hole below** |
| named-vs-numeric edge values (relationship-map carries named edges; plan invented `+20/+45`) | m-07 | NOT covered — proposed |
| carrier-pins (unlanded name-forms, self-name carriers) | m-02, N-06, conventions-ok naming-map | NOT covered — check reads only `never-on-page|bible-term` rows, not carrier rows |
| level-gated mechanics vs mechanics-ledger (`attunement-read` at lv1) | m-08 | NOT covered — semi-mechanical (needs ledger's level table) |
| lookahead THIN/❌-owed rows intersecting plan surfaces | M-03 | NOT covered — membership diff |
| display-moment accounting vs budget | N-04 | NOT covered — bookkeeping diff |
| arithmetic recompute of Constants rows (`~39÷~347`, party-count off-by-one) | N-05, R2-A | NOT covered — proposed |
| logged-vs-actual claims ("deviation logged" → no row; stale self-audit post-fix) | N-06, N-10 | NOT covered — claim-vs-row grep + mtime check |
| per-beat `Result:` field | R2-C | partially — §5.4 hunt 9's beat-field list names typing/PITQ/[P]/[T]/connectors but **omits `Result:`** (spec hole) |
| banned-carrier greps (mutter-as-causality ration) | M-01a | NOT covered — needs a config-facing banned-carrier list (checker-config owns rations) |
| PACE `band:` verbatim vs contract.md's current band | ch-005 stale-band precedent; §5 header pins `@<changelog date>` | NOT covered — mechanical |
| reviewer declared-load vs plan-cited files | ch-004 lesson (14 findings in skipped territory) | NOT covered — enforcement is prose-only |

### New scope-gaps beyond the already-identified four

1. **Spec hole — `## Risk register` is required but not templated.**
   plan-check row 4 + the whole-plan-review hunt + §5.5's "risk register
   gaps" all require it; the §5 plan.md template has no `## Risk` section.
   A template-conformant plan now fails plan-check deterministically.
   → parent: add `## Risk Register` to the §5 template (or scope the check
   to wave-log rows).
2. **Self-audit staleness** — fixes make `plan-self-audit.md` stale (N-10);
   ch-009 patched ad hoc via addendum. No rule requires re-running touched
   rows or annotating post-fix. Proposed: mtime/row-touch rule in §5.5 Step 2.
3. **Reviewer load-declaration is prose-enforced** — the "skipped file
   invalidates the review" rule exists but nothing diffs the reviewer's
   declared-read list against the plan's cited cards mechanically.
   Proposed: plan-check extension (plan-cited files ∩ reviewer declared list).
4. **`Result:` per-beat field absent from hunt-9's enumeration** (R2-C's
   class would recur — a beat can ship without its Result clause and pass
   "template conformance" as literally specified).

**Loops/reloads:** bounded (cap-3 + cap-closure + R2+ delta-scope). The one
full-load-set round remaining is R1-verify — spec'd, arguably deliberate
(backstops the review); candidate for scoping is the *second* full pass
if R1-review was clean. Proposed only.

---

## arc-planner

**Self-check:** §3 Arc-Level Checks (Pass B) — 13 hunts: tension curve,
emotional variety, reveal pacing, foreshadowing coverage, character
coverage, chapter variety, MC growth projected, arc completeness,
world-motion, phase/thread handoff, swap test, arc ingredients, ambition.
Previously **chat-only — no receipt file existed at either pass** (the
span-gate's Step-1 contract was unimplemented).

**Hostile verification:** the Pass-A skeleton runs the span gate at the
pass boundary. **Gap: Pass B's artifacts never gate.** The movement
breakdown (`chapter-plan.md` + 7 sibling files) is what chapters actually
inherit — it ships on self-check alone; the skeleton's gate ran before
phases existed, so movements-vs-locked-phases contradictions (the exact
"sibling fit" class) get no hostile pass. **Proposed (structural, not
applied):** run the arc-tier span gate on the Pass-B delta before §4
saves — or extend the Pass-A gate to re-run on expanded artifacts.

**Mechanical-registry classes (now hunted in-spec, tooling owed):**
file-set completeness (the nine §4 outputs) · movement `Ch.X–Y` contiguity/overlap
inside locked phases · "Phase obligations delivered" cites resolve to real
phase-NN rows · named-but-uncarded entity → lookahead row · tracker-cite
resolution · bare `#NN` refs. **Compass-accounting** (hard-constraint diff
at arc scale — the ch-009 constraint-7 class) added as a self-audit hunt.

**Loops:** none unbounded — waves are author-paced; span-gate caps at 3.

### Fixes applied

- `SKILL.md:294–320` — Pass-A boundary: added **skeleton self-audit +
  receipt** (`arcs/<arc>/arc-skeleton-audit.md`, one row per hunt —
  implements span-gate Step 1, which no Pass-A step produced).
- `SKILL.md:367–380` — §3 checks: results land in `arc-checks.md`;
  added **mechanical-rows** hunt-line (file-set, range contiguity,
  phase-obligation resolution, lookahead rows, `#NN`).

---

## phase-planner

**Self-check:** §3.5 Post-Lock Check — 9 hunts: entry=prior-exit itemized
diff, world-motion ≥2, thread-flesh 4-point bar, lookahead handshake,
arc trajectory, canon compliance, setup integrity, pacing shape, ambition.
Was **reported in chat only** — no durable receipt (same gap class as
arc-planner). Plus §5.5 arc-level coherence audit (11 whole-arc hunts).

**Hostile verification:** §3.5 routes each locked phase through the
span-gate (phase tier) — **present and correct**. Residual gap: §5.5's
whole-arc coherence audit is self-run; cross-arc patterns (3+ same-register
phases, whole-chain drift) get no hostile pass. Low-cost to leave —
per-phase sibling-fit already gates — but noted. **Proposed:** file the
§5.5 audit table as a span artifact when it produces a fix-list (an audit
that re-times a phase is a producing artifact).

**Mechanical-registry classes (now hunted in-spec):** `Halfway chapter:`
populated + inside declared range · ≥500 words · `## World in Motion` ≥2
threads · bare `#NN` refs. Still prose-only: entry↔exit itemized
state-table diff (designed to be checkable — `wc -w` + row-label diff is
a script away); lookahead-handshake membership; direction-ledger row
existence per main character; canon write-back verification.

**Loops:** none — sequential locking; span-gate caps internally.

### Fixes applied

- `SKILL.md:297–301` — §3.5: check rows land in
  `arcs/<arc>/phase-NN-self-audit.md` (span-gate Step-1 receipt).
- `SKILL.md:338–344` — added **template-pins** deterministic hunt
  (halfway field inside range, word floor, thread count, `#NN`).

---

## series-planner

**Self-check:** Wave 4 — written, receipted self-audit
(`series-plan.md ## Self-audit`, one row per check, evidence named) —
**the reference implementation** for the span-gate's Step-1 contract;
9 hunts (stakes, growth, world, theme, continuity+ledgered, pacing,
retention, destination, premise fit).

**Hostile verification:** Step 5 — span-gate mandatory, series-tier hunts,
`SPAN-GATE:` header line. Most complete of the four.

**Mechanical-registry classes (now hunted in-spec):** tracker-cite
resolution (Pays/Reforwards rows → real reveal-plan/foreshadowing/
promise-board rows) · named-entity resolution vs `index/` or delegation
line · volume chapter-range non-overlap · `#NN` namespacing. Still
prose-only: growth-rung rows exist per volume in `growth-trajectory.md`
(membership diff); `index/trackers.md` row + `INDEX.md` amendment at
registration.

**Loops:** none found.

### Fixes applied

- `SKILL.md:194–200` — Wave 4: added **mechanical-rows** hunt
  (tracker-cite resolution, entity resolution, range non-overlap, `#NN`).

---

## `_shared/span-gate.md` — the multi-chapter gate contract

**Does a hostile-gate contract exist for multi-chapter plans?** Yes —
added 2026-10-16, invoked by all three span skills (arc skeleton at pass
boundary, each phase at lock, series plan at lock). Cap-3, FIXED/KEEP/FP,
receipt line per artifact, pipeline-integrity owns the missing-line
finding downstream.

**Gaps found + fixes applied:**

- `span-gate.md:25–31` — **deterministic pre-pass** added to Step 1:
  where the tier's mechanical check exists it runs before the hostile
  spawn (cites plan-check.sh; names the owed span-tier analog).
- `span-gate.md:37–41` — **receipt-citation rule** added to Step 2:
  the review file names the receipt it audited; a review filed before
  the receipt exists is a flag (self-audit-first is timestamp-checkable
  — the ch-009 order-inversion class).

**Remaining (proposed):** no `span-check.sh` analog exists — the
mechanical rows I added to the three skills are prose hunts waiting on
one script. Round-2+ delta-scope is implicitly covered by Step 4's
"re-verifies each row + adjacency" wording — left as-is.

---

## Fixes proposed (deferred — outside fix-authority)

1. **`span-check.sh` / `plan-check.sh` extensions** (cross-skill tooling):
   named-vs-numeric edge diff vs relationship-map · carrier-pin audit vs
   narration-names carrier rows · level-gated mechanics vs mechanics-ledger
   · lookahead THIN-row intersection · Constants arithmetic recompute ·
   logged-vs-actual row diffs · display-moment accounting · reviewer
   declared-load vs plan-cited files · PACE-band verbatim vs contract.md ·
   self-audit freshness (mtime) · banned-carrier list via checker-config.
2. **arc-planner Pass-B gate** — the movement breakdown is the artifact
   chapters inherit and it ships ungated (structural: new gate invocation
   or Pass-A gate re-run on the delta).
3. **phase-planner §5.5** — file the arc-level coherence audit as a span
   artifact when it produces fixes.
4. **chapter-planner** (parent's lane, flagged): `## Risk register`
   missing from the §5 template while plan-check row 4 requires it ·
   `Result:` omitted from hunt-9's beat-field enumeration · self-audit
   staleness rule · plan-check coverage gaps table above.

## Not checked (honest rows)

- Whether `narration-names.md` rows outside the `(primary POV)` section
  carry `never-on-page` marks — plan-check slices only that section;
  one-novel sample showed all banned terms inside it.
- Whether `keeper`/`steward` role-noun leaks (dialogue-only class, not
  `never-on-page`) matter at plan scale — plan narration-text is
  functional, not render-text; the plan's "keeper-arc" reference is
  probably legal.
- The other novels' arc/phase docs (against-the-gods, praise-the-orc,
  rise-of-plants) — audited the specs, not live span artifacts; no
  `SPAN-GATE:` line exists anywhere in the live novel's story-bible
  (the gate postdates its arc).
- Token-cost per span-gate round; whether the phase doc template's
  actual field list (Premise/Entry/The Movement/…) matches what real
  phase docs ship — live `phase-01.md` uses a divergent format
  ("The phase's job", "The spine") — the template-vs-practice drift
  predates this audit and wasn't chased.
