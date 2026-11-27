# pack schema — the compiled load (`work/ch-NNN/pack.md`)

`tools/pack.sh` compiles this at plan time — the canon-pins
successor. Mechanical, diffable, regenerable: `pack.sh` run twice
on the same state must produce the identical file (diff-stability
is the fabrication defense — the pack is built, never written).

Every row resolves to a **source file + section** it was pulled
from — the header records the compile inputs. A needed fact absent
here is a `PIN-GAP` flag: fix the source row, never guess around it.

```markdown
# pack — ch-NNN (compiled <ts> by pack.sh)
inputs: state.md@<hash8> · people.md@<hash8> · plot.md@<hash8> ·
        mechanics.md@<hash8> · progression.md@<hash8> · contract.md ·
        bible/cards: <list> · plans/phase-NN.md · log tail N=4

## names/forms    <entity → pinned page-form — narration-name rows>
## numbers        <every derived value the chapter asserts — each
                   shows its derivation: base + rate×elapsed − spends,
                   card cite, or `est.`>
## reserved-terms <registry rows: the forms reserved to an entity>
## dates/clock    <in-world date at open + elapsed pins + deadlines>
## mechanics      [MECHANICS] <rules+costs binding the touched
                   powers — mechanics.md rulings + system.md rows>
## contract       <the PAYS rows this chapter delivers + pace band>
## pending        <plot.md rows due/touched: foreshadow armed,
                   reveals armed, callbacks owed>
## state          <inherited state at open — who is where, in what
                   condition, carrying what, knowing what>
## lookahead      <armed/due lookahead rows this chapter surfaces>
## facts          <rules-class canon rows the chapter asserts>
## direction      <the direction-brief rows binding this chapter —
                   owed-beats, must-nots, the nomination>
## texture        <voice-channels, tells, edge-values, arc-states,
                   dyad-unsaid for touched entities — from people.md +
                   the touched cards' voice spec>
## touched-files  <the ledger/card set the sync will write — the
                   chapter's write-manifest>
```

## The contract

- **Pin coverage is a gate-class:** `PIN-COVERAGE` — every entity the
  spec touches must resolve inside the pack (or the spec's own
  Inventions register) — a spec touching an unpinned entity FAILS at
  plan-check, not at draft.
- **Pin-thin is a plan-fault** — `PIN-GAP`: a needed row is missing
  → fix `state.md`/`mechanics.md`/the card at source, re-run pack.sh.
  Guessing around a thin pack is drafting without canon — the
  invented-canon class arrives at VERIFY.
- **The pack is not canon** — it's a compiled view. Its rows cite
  sources; where a row and its source disagree the source wins and
  the compile is the finding.
