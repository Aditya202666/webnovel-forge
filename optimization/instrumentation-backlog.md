# Instrumentation Backlog — what's unmetered, and the cheapest meter

Owned by forge-optimizer Job 2 (`I2`). Every row carries the cheapest
collection design, its write-price, and the hunt it unlocks. A row heavy
enough to become the next accretion layer is a defect — smallest logging
wins. Rows close when their meter lands and proves itself once.

| id | what's unmetered | cheapest collection design | write-price | hunt it unlocks | status |
|---|---|---|---|---|---|
| IB-01 | subagent token/context cost per round | none today — file-KB of produced artifacts is the standing proxy; true tokens need platform support | 0 (proxy) / n/a | per-checker cost-vs-FIXED economics at token resolution | open — proxy in use |
| IB-02 | decision-table dwell (author-wait inside planning) | `plan: presented HH:MM → locked HH:MM` rows already carry both stamps — scan derives, nothing new to log | 0 | where author-latency hides inside phase spans | **metered** (C7) |
| IB-03 | mid-run incidents (stale-copy stomps, config re-baselines, recoveries) | `incident:` row-type in run-log — one timestamped line, free-text | ~10s/incident | why a phase span doesn't match its artifacts | open — proposed (sibling edit) |
| IB-04 | phase-note `span:` self-report vs real | C2's run-log-vs-mtime reconciliation at scan price — no runtime meter needed | 0 (audit-price) | invented-span detection | **metered** (C2) |
| IB-05 | per-boundary phase-note coverage | `## phase-note — <phase>` grep per completed boundary; RUNLOG_GATE (F5) already built for presence — scan counts coverage | 0 | the missing-note class (drafting note absent on ch-001 run-3) | **metered** (C2) |
| IB-06 | findings' earliest-catchable stage | derive from class ID at audit price — never a column on every ledger row | 0 (audit-price) | the price ladder (C9/A4) | **metered** (C9) |
| IB-07 | sync-stamp truth beyond mechanical mark-grep | F2's verbatim-mark check armed; semantic side (right-section writes) stays audit-sampled ≥2 members | ~1m/audit | the overclaim class (run-3's 22:30 rewrite) | partial — mech half armed |
| IB-08 | author-attention total per chapter (asks + dwell + reads) | asks-fired exists; dwell derivable only where both stamps land; total = named-unmetered | n/a | whether the 3-checkpoint model actually cut author cost | open — partial |
| IB-09 | context debt / what a cold read re-loads per round | check-bundle.md exists (pinned manifest) — bundle KB is the proxy; starving-bundle resolves already a ledger row | 0 | whether bundles actually shrink checker load-sets | **metered** (C6 proxy) |
