# probe-reports — READ + VERIFY formats and the recheck loop

Two cold contexts, intent-stripped, spawn at draft-filed. A third —
plan-review — spawns at spec-presented. Reports are ledgers, not
narratives: quotable rows + a verdict. Findings disposition
FIXED / KEEP-with-reason / FALSE-POSITIVE-with-evidence —
**"minor" is not a disposition.**

## `read-report.md` — the cold READER

Context: `work/ch-NNN/draft.txt` ONLY (+ optional `chapters/` tail
when invoked `+summaries`). Any spec/pack/ledger/config in context =
`PROBE-CONTAMINATED` — flagged in the report, verdict voided.

```markdown
# READ — ch.N
verdict: PAGES-PAST | FADED-AT-<scene> | SKIMMED-<range>
## question-ledger — what the reader holds, per scene
| scene | opens-with | exits-with | net pull |
## priced-stakes — is anything at risk in the reader's mouth
| stake | priced? y/n | where |
## confusion-ledger — quoted, never explained (C/T classes)
| ¶ | the line | class C-N / T-N | why it re-reads |
## felt-scan — F-classes (sameness · dead-bands · promised-not-felt)
| span | class | texture |
## world-check — ground vs stage (the detail-landing check)
| scene | ground clear? | detail landing or soup? |
## voice/register — does it sit inside the style.md band
| span | drift-class | line |
## continuation — would you flip to ch.N+1, and why (one line)
```

## `verify-report.md` — the cold CANON reader

Context: `draft.txt` + `pack.md` + the touched cards + ledgers —
NO spec, NO plan secrets. Canon conformance only; no quality claim.

```markdown
# VERIFY — ch.N
verdict: CANON-CLEAN | FINDINGS <n>
## custody — do facts/objects obey their owners and chains
| finding | line | card/ledger cite | class |
## card-conflict — page asserts vs the card's own fact
## knowledge-leak — page reveals knowledge a POV/NPC can't hold
## invented-canon — a canon-bearing fact with no pack/ledger/card cite
## mechanics-residue [MECHANICS] — semantic conformance the tool
   can't hold (cost in spirit, precondition sequence, cap spirit)
## naming — form/reserved-term drift
## surfaces — carded physical facts contradicted (the card wins
   inside carded territory; invention-space is what cards don't carry)
## declared-vs-rendered — spec↔page: every declared spec surface
   (Displays rows, Constants, pull manifest opens/pays) vs the page
| declared | rendered? | class |
```

## The recheck loop

1. Author/drafter dispositions every row — FIXED edits the draft;
   KEEP cites the reason; FALSE-POSITIVE names the evidence.
2. A non-fixer context re-reads the delta — a clean recheck (zero
   new findings, zero regressions) is required to ship.
3. `receipt.md` records: probes run · findings × class ·
   dispositions × class · recheck verdict · spans (mechanical
   timestamps, never invented).
4. `SHIPS` = battery clean + probes clean + dispositions complete.
   `SHIPS-WITH-RESIDUE` = KEEP/FALSE-POSITIVE rows remain, each
   cited. Anything else is not a verdict — the chapter doesn't ship.
