# handoff schema — the writer→planner sync digest

The writer's SECOND job (after the chapter): the scene-sync digest —
verbatim pasting of `##`-section values is how state rows earn cites.
`sync_check.py` diffs the values, not the intent. A change with no
row here did not happen.

```markdown
# handoff — ch.N
## log-row
| N | plot | reveals | arc | setups | cliffhanger | deltas |

## loop-deltas      (verbatim rows for state.md)
- paid: | loop | resolved ch.N | ... |
- opened: | loop | ... |
- advanced: | loop | — <what changed> |
- killed: | loop | — <why it died> |        (kills need the clause)

## canon            (rules-class adds only — texture goes nowhere;
                     migrates to canon-archive at phase close)
- + | fact | [ch.N] |
- ~ | fact | — <what changed> |              (canon OVERWRITE =
                                             CONTRADICTION finding)

## entities
- <name> — <role> · at <place> · carrying <x> · knows <y> | ch.N
  (+ = new: needs `New Elements` spec coverage — the debut spec
   gate)

## knowledge
- + | fact | reader | knows | must-not-know | shown |
- ~ | fact | <who learned it — LORE-LEAK check> |

## time
- date → <new date> | elapsed <n days> | timers +<t> /−<t>

## reader-state
- held loops after this ch: <list>
- secrets reader now knows: <list>

## people-deltas
- | pair | A→B <feeling> | B→A <feeling> | edge <v> | stage |
  unsaid <t> | ch.N |
- arc-stage: | char | <stage> | moved ch.N |   (or `hold`)

## plot-deltas
- foreshadow: | plant | seeded/due | ch.N |
- reveals: | reveal | paid ch.N |
- callbacks: | callback | paid ch.N |
- world-threads: | thread | surfaced ch.N |
- b-plots: | b-plot | touched ch.N |

## progression     [MECHANICS]
- | entity | metric | old → new | event |

## mechanics       [MECHANICS]
- + | mechanic | rule-as-played | [ch.N] |
- ~ | ruling | — <what changed> |
- costs: | power | cost paid | [ch.N] |

## price-of-knowledge
- <the emotional/interpersonal cost this chapter's events carry
  forward — who is owed, what is owed |

## owed-beats
- <next-chapter obligations this chapter created — the direction
  ledger rows it owes forward |

## incidents       (problems found during the chapter — rule gaps,
                    system questions, spec deficits the author must
                    answer at next wave)
```

## The apply-rules

- **Verbatim rows, not prose.** Rows are cut-and-paste units;
  `sync_check` flags a row whose fields don't parse.
- **Every delta is applied or dispositioned** — a delta the planner
  silently drops is a finding (the suite's "+3 essence" trap).
- **Open = cite.** Any row asserting new canon/progression needs
  `[ch.N]`; `open` rows in the ledger are where claims wait.
- **No invented deltas.** The handoff lists what the page did —
  a delta to deliver what the spec wished is a fabrication row
  (VERIFY's invented-canon class).
- **flags stay in the file**: `CONTRADICTION` / `NEW-CANON` /
  `LOAD-BEARING` / `MAP-DRIFT` / `REGRESSION` reported at sync, not
  silently absorbed.
