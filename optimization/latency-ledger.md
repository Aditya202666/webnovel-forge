# Latency Ledger — per-chapter pipeline cost

One row per shipped chapter, appended by the forge-optimizer cheap scan
(`.devin/skills/forge-optimizer/SKILL.md` §C). Columns:

`ch · novel · span · plan · draft · gate · findings F/K/FP · artifacts
n/KB · loads · ctx-rounds · asks · GRADE · trip`

Rows before the `—` divider are retro-derived from audits + mtimes
(method noted); rows after it are scan-appended. `unmetered` is a
value, not a gap in the table.

| ch | novel | span | plan | draft | gate | findings F/K/FP | artifacts n/KB | loads | ctx-rounds | asks | GRADE | trip |
|---|---|---|---|---|---|---|---|---|---|---|---|---|
| ch-009 | ECBIHAS | ~2h15–2h30 | ~54m (3 cold rounds) | ~24m | ~30m+ | 20+ plan-review findings | ~34 files census-era | unmeasured | ~7 | ~10 (wave picks; 23m dwell) | placeholder | — |
| ch-010 | ECBIHAS | ~4h40 | ~151m | ~200m | ~104m (cap-3, NOT-CLEAN→ruling) | ~57 TALLY | ~19 + 13 audit ≈564KB | ~94 rows | ~8 | unmeasured | placeholder | gate regression |
| ch-001 r3 | untitled | ~3h05 (19:09→22:14) | ~50m | ~54m | ~55–80m | ~120u/230r (49+FIXEDs tallied; KEEP/FP minority) | 18/~392KB (~12.6× vs 31KB prose) | 55 rows | ~11 | 1 (ship checkpoint) | **placeholder** | first post-v2 datapoint |
