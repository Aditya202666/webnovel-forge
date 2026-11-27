# spec-tags — provenance tags, cite classes, and the flag glossary

## Field provenance (on every spec/contract field)

| tag | meaning |
|---|---|
| `[input]` | the author/state gave it — a fact, not a choice |
| `[picked]` | a real choice was made — the field names which wave/table row |
| `[assumed]` | nobody chose it — an inference filling silence; promoted to `[picked]` when the author picks, or lands in `## open` |

A field without a tag is an unproven claim (validate_spec flags).
`[assumed]` is legal — untagged is not.

## Cite classes (on every ledger/canon row)

`[ch.N]` — established on-page · `[premise]` — the contract ·
`[spec]` — a card/spec doc · `[audit]` — audit-derived ·
`[book]` — the book map · `[system]` — the rulebook (system.md) ·
`[backfill]` — imported state ·
`[derived-prose]` — computed from shipped prose ·
`[audit-corrected]` — a ledger row fixed by a reverse-derive audit.

Forward-cites (a schedule position, not an established fact) use
unbracketed `→ch.N` — a `[ch.N]` cite on a chapter that doesn't
exist is a `HUNG-CITE`.

## The flag glossary (detector → class)

| flag | the fault | detector |
|---|---|---|
| `CONTRADICTION` | a delta/page contradicts existing state | sync_check + planner sync + VERIFY |
| `NEW-CANON` | new mechanic/place/creature appears sans spec cite | sync + VERIFY |
| `LOAD-BEARING` | a change a chapter could violate | sync (promotes to `## canon`) |
| `MAP-DRIFT` | a physical/layout fact contradicts a place card | sync + VERIFY |
| `OVERDUE` | a loop/promise past its threshold | sync_check aging math |
| `UNSCHEDULED-BOOK` | a `book` loop with no schedule cite | sync_check |
| `MOVED-WITHOUT-ROW` | a metric changed with no ledger delta | progress_check |
| `needs-spec` | an unbuilt mechanism a plan/slot needs | planner + architect lookahead |
| `REGRESSION` | a spec/flag surfaced late or a mark flipped backwards | runner + sync_check |
| `STAT-MISMATCH` | on-page stat/value contradicts progression.md | mechanics_check + VERIFY |
| `COST-MISMATCH` | a use spends ≠ the cost model | mechanics_check + VERIFY |
| `RULE-MISMATCH` | a stated rule contradicts system.md/mechanics.md | mechanics_check + VERIFY |
| `UNPLANTED-MECHANIC` | a mechanic used with no plant cite | VERIFY |
| `PIN-GAP` | a needed fact absent from pack.md | pack compile + plan-check |
| `PIN-COVERAGE` | a spec-touched entity unresolved in the pack | plan-check |
| `PROBE-CONTAMINATED` | canon/plan material in a cold context | probe self-report + spawn spec |
| `KNOWLEDGE-LEAK` | page reveals knowledge a character can't hold | VERIFY |
| `CARD-CONFLICT` | page contradicts a carded fact | VERIFY + checks.conf citation gate |
| `PACE-THIN` / `PACE-STUFFED` | the P-budget under/over the dial | plan-check |
| `ARC-STALL` | a lead's arc-stage held >2 consecutive chapters | sync_check |
| `WAIVER_GATE` | a waiver cited that isn't a live W-NN row | mechanical battery |
| `SYNC_GATE` | a stage mark without its artifact on disk | mechanical battery |
| `HANDOFF-MISSING` | sync ran with no handoff digest | progress/sync_check |

New flags need the new-rule protocol (AGENTS.md §11): a selftest
fixture + a named enforcement mechanism + a removal condition —
else they file as convention, not gate.
