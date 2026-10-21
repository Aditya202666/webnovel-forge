# Forge Architecture — target shape (v1, 2026-11-09)

The skill layer as it should be, derived from `skill-scorecard.md`
evidence. This is the rewrite roadmap: each surgery is one directed
session, verified by the selftest + canary recall + the scorecard.

## Tiers

| tier | members | judged by |
|------|---------|-----------|
| **producers** | forges, planners, renderer, chapter-writer | consumed-artifact value (loads-used) |
| **verifiers** | chapter-check.sh, checkers, story-scorer | canary recall + FIXED rate |
| **trackers** | state/relationship/progression/arc trackers, calendar, lookahead | load-consumption |
| **routers** | forge, chapter-gate, story-director | correct dispatch + arming |
| **maintenance** | forge-optimizer, session-logger, bible-audit, bible-init | bookkeeping correctness |

## Known right-size fixes (the cannon/knife list)

**Cannon-for-chicken (over-tooled):**
- ~~`forge/SKILL.md` 2,091 lines~~ → 1,286 (2026-11-09): ~800 lines of
  SUPERSEDED bodies deleted; §3 extracted to `character-forge`. All
  forges now live in their own skill dirs; forge is routing + shared
  machinery only.
- ~~Three separate close-prose subagents~~ → `prose-integrity` (one
  reader, nitpicker→dialogue→emotion passes, three ledgers — 2026-11-09).
- `session-logger` — reviewed and KEPT (2026-11-09): a 141-line format
  spec; folding it into forge would fatten the router by its length.
- ~~advisory audit family~~ — demoted 2026-11-09.
- ~~arc-completion stub~~ — deleted 2026-11-09.
- ~~story-health every chapter~~ → boundary-gated (2026-11-09).
- `voice-forge` — empty description in the skill registry; likely a
  dead or unwritten dir. Review next session.

**Knife-for-rock (under-tooled):**
- ~~Novels unprotected~~ → git repos + post-sync auto-commit (2026-11-09).
- ~~Claims-vs-acts~~ → `USEDCITE_GATE` proves a load was opened
  (2026-11-09); parser lib `_forge-lib.sh` ends the regex-dialect drift.
- ~~Glimpse cadence convention-only~~ → `GLIMPSE_WINDOW` rolling gate
  (2026-11-09, armed in atg template).
- Quality judgment self-referential → AUTHOR-SCORE row = metric of
  record; scorer files author-delta; reader-signal mandatory load when
  present (2026-11-09).
- Subagent-honesty turtles → shrinks as claims mechanize; PI keeps its
  run (19 FIXEDs prove it earns).

**Accepted residuals (not solvable):** subagent honesty beyond sampling,
literary quality beyond author+reader signal.

## Rewrite protocol

Per skill surgery (one session each, scorecard order):
1. declare the contract (OWNS / CONSUMED-BY / COST) at the file's top
2. cut unconsumed ceremony; merge duplicates
3. convert verifiable claims to gates with selftest fixtures
4. verify: selftest green, canary recall non-decreasing, artifacts still
   filed
