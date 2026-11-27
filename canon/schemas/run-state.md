# run-state schema — the pipeline ledger (`run-state.md`, ~30 ln)

The runner's memory. The ledger decides the next invocation — the
agent doesn't. Stage marks flip only when the artifact exists on
disk; a stamp without an artifact is the SYNC_GATE class (caught at
the mechanical battery, not trusted).

```markdown
# Run State — <slug>
shipped: ch1..N

## pipeline
| ch | direction | plan | draft | verify | sync | shipped |
| 5  | ✓ brief   | ✓ spec | ✓ draft | ✓ 2 probes clean | ✓ handoff | ✓ ch-005.txt |
| 6  | — brief filed | open | | | | |

## flags
- needs-spec: <entity> | needed by <slot/ch> | has: nothing
- incident: <what happened + when> — resume notes, waivers applied,
  abandoned runs
```

## Stage → artifact map (the marks are tool-verified)

| stage | flips on |
|---|---|
| direction | `direction-brief.md` §nomination filed |
| plan | `work/ch-NNN/spec.md` `STATUS: locked` |
| draft | `work/ch-NNN/draft.txt` exists |
| verify | `read-report.md` + `verify-report.md` filed + `check.sh` clean |
| sync | `handoff.md` applied — every delta dispositioned |
| shipped | `chapters/ch-NNN.txt` exists + log row appended |

## The runner's own rules (from the suite)

- Route, don't do: `run-chapter` names the skill + the invocation —
  a runner that starts writing is out of lane.
- Escalate before shipping: overdue `needs-spec` flags surface at
  chapter-start, before the draft — a spec due next chapter
  announced at next chapter is the REGRESSION class.
- Everything else (state, cards, ledgers) is the other skills' lane.
