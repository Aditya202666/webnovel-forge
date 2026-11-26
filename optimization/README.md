# Optimization Data

Engine-level data for the forge-optimizer. Skill changes are global across all novels,
so the analysis lives here — not inside any single novel.

The optimizer is the engine's performance-and-debugging hunter
(`.devin/skills/forge-optimizer/SKILL.md`): per-chapter cost scans, deep
latency audits, instrumentation ownership, design suspicion.

## Live ledgers

```
optimization/
  latency-ledger.md           — one row per shipped chapter (cheap scan output)
  instrumentation-backlog.md  — what's unmetered + cheapest collection design
  optimization-log.md         — changes applied/proposed/rejected + verify-by + measured impact
  skill-scorecard.md          — per-checker FIXED economics + producer consumption (re-mined per audit)
  gap-log.md                  — ## Process Gaps fault→fix history is LIVE;
                                the option-telemetry tables are FROZEN (demoted 2026-11-12)
```

## Audit artifacts (append-dated, kept)

```
  pipeline-latency-*.md       — the deep audit reports
  fix-plan-*.md               — proposals: layer · evidence · change · verify-by
  v2-audit.md / v2-design.md / v2-master-prompt.md — the 2026-11-11 foundation rebuild
  speed-45-60-plan.md         — the standing latency target
  architecture.md             — tier map + surgery protocol (v1)
  writer-redesign.md          — writer upgrade evidence
  engagement-rnd/             — the 89-vs-60 engagement-gap R&D
  skill-audits/               — per-family skill audits (2026-11-09)
```

## Frozen (history, not feeds — demoted 2026-11-12)

```
  patterns.md                 — selection/chain patterns; never drove a decision
  gap-log.md                  — option-telemetry tables only; Process Gaps stays live
```

Per-novel receipts stay per-novel: `work/chapters/ch-NNN/run-log.md` +
`## phase-note` blocks are the pipeline receipt (owned by run-chapter +
AGENTS.md); `story-bible/session-logs/` holds narrative receipts for
non-chapter forge sessions. The optimizer reads per-novel receipts and
writes its analysis here.
