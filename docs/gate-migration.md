# Gate migration — v1 gate classes → v1.5 locations

Where each archived gate class lives in the rebuilt engine.
"Candidate" = a tool emits flags; "hard" = ships blocked.
Archived bodies: `archive/2026-11-26-engine-rebuild/`.

| v1 gate | v1.5 home | severity |
|---|---|---|
| DOB_GATE | `tools/check.sh` (DOB_GATE) — every person card `Born:` | hard |
| CALENDAR_GATE | `check.sh` DATE_GATE + `time.md` sections (calendar system lives in `bible/world/`) | hard when armed |
| WORLD_THREADS_GATE | `plot.md ## world-threads` section + `sync_check.py` | candidate → hard on absence |
| CLAIMS_GATE | VERIFY probe (declared-vs-rendered diff) | candidate |
| BEATS_GATE | spec scaffold checks in `chapter-planner` + `validate_spec.py` | hard |
| LOADS_GATE | `tools/pack.py` compile — the pack IS the load | hard (PIN-GAP) |
| ENGINES_GATE | `chapter-planner` Engine Pass (unfillable = plan-gap) | hard |
| PACK_GATE | `check.sh` PIN_GATE — spec entities resolve in pack/Inventions | hard |
| REGDIFF_GATE | `chapter-drafter` register-spectrum check (style.md corpus band) | candidate → hard on drift |
| CHAIN_GATE | `chapter-planner` therefore/but/meanwhile beat chain | hard |
| CITE_GATE | `tools/cite_check.py` — ledger cites + `used-at` spans resolve | hard |
| LOADS_PATH_GATE | `tools/pack.py` — the compile IS the path; phantom rows flag | hard |
| DECL_GATE | `check.sh` + `chapter-drafter` step 1 (PACK:/SHAPE:/REPEAT-OFFENDERS: literal declaration) | hard |
| NOTES_GATE | `work/ch-NNN/receipt.md` tool-derived rows + `run-state.md` | hard |
| REREADS_GATE | `chapter-drafter` verify loop (recheck by non-fixer) | hard |
| WINDOW_GATE | `check.sh` WINDOW_GATE + `planner` staleness flag | hard when armed |
| BRIEF_GATE | `check.sh` BRIEF_GATE — direction-brief covers the chapter | hard |
| WAIVER_GATE | `check.sh` WAIVER_GATE — `waivers.md` live rows | hard |
| SYNC_GATE | `check.sh` SYNC_GATE — run-state marks ↔ artifacts | hard |
| RUNLOG_GATE | `receipt.md` rows (tool-derived only) | hard |
| CAL_HEADER_GATE | `check.sh` DATE_GATE variant | armed |
| PLAN_AUDIT_GATE | `check.sh` PLAN_HOSTILE_GATE — plan-review.md exists for locked spec | hard |
| PLAN_HOSTILE_GATE | `chapter-planner` step 4 (concurrent cold plan-review) | hard |
| PIN_GATE | `check.sh` PIN_GATE (spec→pack/Inventions coverage) | hard |
| USEDCITE_GATE | `cite_check.py` quoted-span resolution | candidate |
| NAMING_GATE | `check.sh` NAMING_GATE — names.md reserved forms | hard when armed |
| CONV_GATE | `bible/checker-config.md` convention pins + probes | candidate |
| ABSTRACTION_BAN | `check.sh` ABSTRACTION_BAN — named-emotion/interiority classes | config-owned |
| CORRUPTION_FAMILY | `audit` bible-audit (AUDIT-INVENTED/DRIFT) + cite_check | audit-time |
| LOOKAHEAD_SWEEP | `planner` boundary checks — `arc.md ## lookahead` rows | candidate |
| PACE_STAGNANT | `architect` phase-question + escalation-floor check | candidate |
| CARD_NEEDS_V2 | `audit` freshness sweep (CARD-STALE) | audit-time |
| GRADES_HEAVY | `grades.md` rows (optional, author-filed only) | n/a |
| SUBAGENT_PATTERN | the probe specs (`canon/schemas/probe-reports.md`) | hard (contamination voids) |
| TEMPLATE_RESOLUTION | `check.sh` template-resolve (FAIL if armed template missing) | hard |
| RUN_STATE_SCHEMA | `canon/schemas/run-state.md` + `check.sh` SYNC_GATE | hard |
| REG_STANDALONE | inside `chapter-drafter` verify — never a loose step | hard |

Rules: a flag class exists only with (a) a firing fixture in
`tools/selftest/`, (b) an enforcement surface, (c) a named
disposition path. Dead gates get MERGE/KILL'd by `optimize`.
