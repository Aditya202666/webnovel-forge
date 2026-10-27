# Skill Audit — chapter-planner (2026-11-09)

Live-evidence basis: the ch-009 run — §5.4 self-audit filed "10/10 hunts
clean" then §5.5's hostile review filed 4 CRITICAL + 6 MAJOR + 11 MINOR +
1 NIT (~22 findings), verify-R1 found ~10 more, loop ran 3 subagent
rounds and counting at audit-time.

## The gap-table

| What §5.4's 10 hunts verify | What they don't cover (where the 22 lived) |
|---|---|
| Ground-truth positions, constants derive, multi-site consistency, objects traced, inventions/deviations registered, constraints answered, closed-set greps, template sections, fake-fill | **Canon-mechanics semantics** (C-01 — scene design breaks the emission-law the arithmetic runs on); **mechanical-registry classes** (~10 of 22: `attunement-read`, bare `#NN`, PRE-LOAD gaps, `Constraint #2` namespace); **self-load-set blindness** (PRE-LOAD missing files, no risk register); design-judgment pins |

Self-audit verifies plan-against-itself; the findings lived in
plan-against-canon + mechanical-registry classes it can't see.

## Fixes applied

| Fix | Where | What it does |
|---|---|---|
| `tools/plan-check.sh` (new, ~100 lines) | engine `tools/` | deterministic pre-pass — bible-terms (registry never-on-page rows), bare `#NN` refs outside ledger/file context, PRE-LOAD gaps vs load-index ALWAYS-FULL/SKIM, missing risk-register |
| §5.5 Step 0 — run plan-check before the review | `chapter-planner/SKILL.md` | rows resolve before the subagent spawns; review cites `plan-check: <N cleared>` and hunts semantics only |
| §5.5 Step 1 — self-audit order rule | `chapter-planner/SKILL.md` | `plan-self-audit.md` must be filed before the review spawns (the audit was filed at 17:59, after the 17:41 review — order-inverted receipt) |
| selftest #20 (5 rows) | `tools/selftest/run.sh` | bible-term/bare-#NN/PRE-LOAD/risk-register catches + clean-pass |

## Live verification

- `plan-check.sh` on the real ch-009 plan: **4 real PRE-LOAD gaps**
  (style.md — ALWAYS-FULL, TALLY.md, glossary.md, materials-ledger.md)
  + the `Constraint #2` namespace fault; all matching the review's own
  "PRE-LOAD extended" / namespace findings — mechanically caught
- Selftest: **37/37**

## Corrections to the latency audit

- The verify loop IS capped (3, with cap-closure) and R2+ verifies
  already hunt the delta — my "unbounded" and "full-reload per round"
  claims were wrong; the real residual is per-round subagent cost
  (~15–20min × up to 4 rounds) and the R1-verify's spec'd full-load.

## Deferred (proposed, not implemented)

- **`plan-ok` receipt** — the planner's conventions-lock (constants
  derived / carrier-map / custody pinned before the hostile review —
  the conventions-ok pattern for plans). Would front-load the
  remaining semantic findings.
- **arc-planner / phase-planner / series-planner** — same audit
  running under a sibling agent; no plan-gate equivalent exists at
  their zoom (the span-gate spec only).

## Not checked

- verify-R2's final verdict (in progress at audit-time)
- token-cost per round (files measured, tokens unmetered)
- whether other novels' plans show the same first-pass profile
