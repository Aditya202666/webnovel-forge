---
name: optimize
description: >
  The engine's improvement loop — measures what a chapter
  actually cost and what the gates actually caught, then
  sharpens or kills machinery: a cheap receipt row per chapter
  (spans, findings × class, verdicts, asks — tool-derived, never
  invented) plus a ~5-chapter deep pass (pain hunt,
  KEEP/MERGE/KILL verdicts on the machinery itself, the unmetered
  axes named honestly). Use for "is this pipeline efficient",
  "what did this chapter cost", "which checks aren't paying",
  "optimize the engine", periodic self-review. NOT for writing
  or auditing fiction — it measures the machine, not the prose.
---

# optimize — every mechanism carries its price and its catch

## The Iron Law

```
A MECHANISM WITH NO EVIDENCE EITHER SHARPENS OR DIES
```

The v1 lesson: machinery accreted because nobody measured its
yield — "the check might catch something" was enough to keep
nine receipt files. The loop's discipline: every gate/tool/ledger
carries its fire-count and its catch-count; a mechanism with a
silent count for ~5 chapters faces a KEEP / MERGE / KILL verdict
on evidence.

## The run — two depths

### Cheap scan (per shipped chapter — appended rows)

From `work/ch-NNN/receipt.md` (tool-derived only — timestamps,
battery outputs, probe verdicts, findings × class,
dispositions):

`| ch | wall-min | work-files | contexts | findings ×class |
fixes×class | rechecks | asks |`

→ append to the novel's `optimize-ledger.md` (engine row, not a
bible tracker — the optimization data isn't canon). Plus one
`phase-note` row per boundary (the self-report: what was hard/
confusing/skipped — self-report, NOT evidence; the log rows are
the facts).

### Deep pass (~every 5 chapters, or on ask)

1. **Pain hunt** — where did the run actually hurt: loads that
   never fired (`used-at` empty), flags that repeat
   (repeat-offender classes), artifacts nobody read, gates that
   only ever PASS (never fired = possible dead gate).
2. **Catch audit** — which findings actually paid:
   mechanical vs probe vs gate-arrival price (a fault caught at
   gate that a cheaper layer could catch = price-ladder debt).
3. **KEEP/MERGE/KILL** — each suspect mechanism gets a verdict
   on evidence: KEEP (fired and caught), MERGE (two mechanisms
   doing one job), KILL (zero real catches over the window —
   the self-kill rule; a mechanism may NOT be kept on "might").
4. **The unmetered axes** — token cost is unmetered on this
   platform (v1's open IB-01): file-KB proxy + wall-minutes
   stand in, error bounds named. Never pretend a proxy is a
   count.
5. **File the report** — `work/audits/optimize-NN.md` with the
   verdicts + evidence + the proposed changes (a KEEP/KILL is
   a proposal; the author rules engine changes).

## Anti-rationalization

| You think | Reality |
|---|---|
| "The check might catch something someday" | Might = unmeasured — give it the window; zero catches by then = KILL candidate. That's the discipline. |
| "The proxy is basically the number" | File-KB ≠ tokens — name the proxy and its bounds, never a fake count (the receipts' own honesty rule). |
| "This gate is too important to kill" | Importance is measured in catches, not anxiety — a gate that never fires is ceremonial. |
| "We can optimize without touching anything" | A MERGE/KILL proposal the author never rules is a report in a drawer — surface the verdicts. |

## Red flags — stop and name it

- A gate with zero fires across the window → dead-gate candidate
- Findings arriving at gate-price that a cheaper layer owns →
  price-ladder debt, named
- An artifact nobody loads (`used-at` empty over 3+ runs) →
  demotion candidate per the load-demotion law
- Repeated identical findings → the upstream stage has a defect,
  not the check — route the fix up

## Boundaries

- This skill measures the ENGINE — prose quality belongs to
  READ/window/author-grade; canon truth to VERIFY/bible-audit.
- Proposals aren't changes — the author rules engine edits
  (the doctrine file carries the new-rule protocol; a
  selftest fixture + enforcement mechanism + removal condition
  are what a new gate needs).

## The close — plain language

Report in plain words: the window's numbers (cost, findings,
where they landed), the KEEP/MERGE/KILL verdicts with evidence,
the unmetered axes honestly named. The author should know what
the machine costs and which parts still earn their place.
