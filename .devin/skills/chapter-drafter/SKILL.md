---
name: chapter-drafter
description: >
  Writes a chapter inside the managed novel pipeline — loads the
  compiled pack + locked spec, drafts under the formula card and
  the novel's register spectrum (skeleton → spike-anchored scenes →
  chunks), verifies with the mechanical battery + counts + the
  genre detector + two intent-stripped cold probes (READ for
  experience, VERIFY for canon), fixes and rechecks to a clean
  verdict, then files the handoff digest and the run receipt. Use
  for "write ch.N", "draft the chapter", "verify ch.N", "run the
  chapter checks". NOT for planning (chapter-planner), continuity
  (planner), spans (architect), or standalone chapters outside a
  managed novel.
---

# chapter-drafter — the page's word, not the spec's hope

## The Iron Law

```
A CLAIM WITHOUT THE PAGE'S PROOF IS AN ALLEGATION
```

Every assertion the chapter makes — stats, costs, rule calls,
names, facts — must exist on the page inside the pack/card/legal-
invention set, or it's invented canon. Self-report is allegation:
the verify stage re-derives everything the draft claims, and two
cold contexts that never saw the plan read what actually landed.

## The run

### 1. Load (the compiled surface)
`work/ch-NNN/spec.md` (locked) · `work/ch-NNN/pack.md` (compiled —
the distilled canon; `PIN-GAP` rows → back to the planner, never
guess) · `bible/style.md` (register spec) · `bible/checker-config.md`
(voice fingerprints + armed conventions) · `bible/chapter-shapes.md`
· `prose-window.md` flags · the last chapter's `read-report.md` +
`verify-report.md` findings (the repeat-offender watch) ·
`canon/hunts/draft-rules.md` + `canon/hunts/reader-model.md` +
`canon/craft/easy-language.md` (the formula card's canon) ·
**the anchor layer** when `bible/anchor/` exists
(`canon/craft/anchor-method.md`): `fingerprint.md` (or the cited
register card) + ONE excerpt matched to the spec's dominant need —
under a features-not-phrases fence; `source/` never loads.

Declare literally: `PACK:` entities resolved · `SHAPE:` the
spec's skeleton · `REPEAT-OFFENDERS:` the prior findings countered ·
`ANCHOR:` fingerprint/card + excerpt tag loaded (or `none`).

### 2. Draft
- **Skeleton** — the spec's beat chain as scene headers; SPIKE
  verbatims committed at skeleton (the apex charges are drafted
  first, rendered toward).
- **Chunks** — draft in ~400-600-word chunks under the formula
  card (`canon/craft/easy-language.md`): ≤5 rules held per chunk;
  density dial rich ~13–18w for the RPG register; concrete before
  abstract; every descriptive block enters through a perceiver
  (T-4); small flags mark topic-cuts (T-5).
- **The genre render discipline** — stat/system content renders
  per `canon/craft/systems-fantasy.md` §4: blocks on `Displays`
  beats, deltas not state-dumps, inside the parse budget.
- **Register spectrum** — sentences sit inside the band, varying
  within it (variance-within-band, not mold-casting).
- **Marks** — draft carries ` [P]` pace-marks? — no: the page
  carries prose; the marks the draft needs (scene fences, POV
  owner) per checker-config conventions.

### 3. Verify — the audit stack
- **Mechanical**: `tools/check.sh draft.txt` (the battery — tics,
  density, DOB, SYNC, WAIVER, PIN-COVERAGE, NAMING, DISPLAYS,
  BRIEF/WINDOW, PLAN-HOSTILE, DATE, ECHO-ANCHOR when armed) ·
  `tools/counts.py draft.txt --rich` (formula numbers) ·
  `tools/mechanics_check.py draft.txt
  --system ../../system.md --mech ../../mechanics.md
  --prog ../../progression.md` [MECHANICS].
- **READ probe** (cold, draft-only context →
  `work/ch-NNN/read-report.md`): question-ledger per scene,
  priced-stakes, confusion-ledger (C/T classes), felt-scan
  (F-classes), world-check (ground vs soup), voice/register,
  continuation verdict. `PROBE-CONTAMINATED` if canon/plan leaks in.
- **VERIFY probe** (cold canon context: draft + pack + touched
  cards + ledgers, no spec → `work/ch-NNN/verify-report.md`):
  custody, card-conflict, knowledge-leak, invented-canon,
  mechanics-residue, naming, surfaces, declared-vs-rendered.
- **Fix loop** — every finding dispositions FIXED /
  KEEP-with-reason / FALSE-POSITIVE-with-evidence; "minor" is
  not a disposition. A clean recheck by a non-fixer context is
  required to ship (`canon/schemas/probe-reports.md`).

### 4. Handoff + receipt
- `work/ch-NNN/handoff.md` — the scene-sync digest, verbatim rows
  per `canon/schemas/handoff.md` (every delta the page made).
- `work/ch-NNN/receipt.md` — tool-derived rows only: spans
  (timestamps), checks run + outputs, probe verdicts, findings ×
  class, dispositions, pack compile hash, `anchor: <excerpt-tag|none>`
  + `anchor-echo: N hits, class` when armed. Self-reported rows are
  allegations; the receipt is build data.
- Move `draft.txt` → `chapters/ch-NNN.txt` on ship verdict
  (battery clean + probes clean + dispositions complete).
- Stamp `run-state.md` (draft → verify → shipped marks) — a mark
  lands only on artifact existence.
- **Ask "sync ch.N?"** — the ask-rule; never auto.

## Anti-rationalization

| You think | Reality |
|---|---|
| "The spec wanted it so the page has it" | Declared-vs-rendered — the VERIFY probe diffs; wish ≠ page. |
| "It's a small stat detail, the reader won't care" | LitRPG readers are hostile auditors — QA-1 is the genre promise; the detector exists for exactly this. |
| "The probe found nothing, I'll skip recheck" | A clean recheck by a non-fixer is the ship condition — skipping it ships unverified. |
| "Keep-with-reason covers anything" | The reason must be written — a KEEP without its reason is a hidden gap. |
| "The battery passed so it's fine" | The battery is the floor (mechanical classes); the probes are the walls (experience + canon). All three earn their place. |

## Red flags — stop and name it

- `pack.md` absent/`PIN-GAP` → back to `chapter-planner`
- spec `STATUS: presented` → not locked, back to the table
- Battery hard-FAIL → fix before probes (price-ladder)
- `PROBE-CONTAMINATED` → respawn clean, verdict voided
- A finding you can't disposition → escalate to the author
- `receipt.md` would need invented values → report the gap

## Boundaries

- `chapter-planner` owns the spec; the drafter renders it —
  spec-level faults route back (fix the plan, not the page).
- `planner` owns ledgers; the handoff feeds it verbatim.
- `audit` owns the hostile periodic reads; the per-chapter
  probes are this skill's verify stage.

## The close — plain language

Report the chapter in plain words: what shipped, the verdict
line (battery · READ · VERIFY · dispositions), the receipt's
numbers, what the handoff carries forward. The author knows what
the chapter did to the world — and asks whether to sync.
