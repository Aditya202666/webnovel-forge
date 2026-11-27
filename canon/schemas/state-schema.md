# state-schema — the ledger schemas, bounds, and cold paths

Every ledger row carries a cite — `[ch.N]` · `[premise]` · `[spec]`
· `[audit]` · `[book]` · `[backfill]` · `[derived-prose]` — a row
without one is invented state (`sync_check` flags). Rows are one
line each: **ledgers are indexes, cards hold the depth.**

## `state.md` — the living working set (≤ ~2pp)

```markdown
# State — <slug> · as of ch.N

## open-loops   ← live questions the reader holds
| loop | opened | last-paid | age | status |
(status: held · book — `book` due cites a book.md beat or exit
promise; thresholds short ~10ch / mid ~phase / long ~arc → OVERDUE;
book with unresolved cite → UNSCHEDULED-BOOK)

## promises    ← hooks fired, payments owed
| promise | seeded | due | status |

## canon       ← RULES-class only — facts that constrain what CAN
                  happen (mechanics, cost models, laws, terms in
                  active use). Test: "could a chapter VIOLATE it" →
                  rules-class stays; "only RELEARN it" → texture,
                  migrates to canon-archive.md at phase close.
| fact | cite |

## entities    ← who is where, carrying what, knowing what
- <name> — <role> · at <place> · carrying <x> · knows <y> |
  last-seen ch.N  (+ = new this chapter)

## dormant     ← entities silent ~10+ ch; cap ~10 rows; deeper
                  dormancy sinks to cold-cast.md

## knowledge   ← the secrets matrix only
| fact | reader | knows | must-not-know | shown |

## time        ← current in-world date + timers (travel, recovery,
                  deadlines) — the calendar system lives in
                  bible/world/calendar.md; this is the clock.

## reader-state ← what the reader holds (probe-verified, not declared)
| held loops | ... |
| secrets aware | ... |
```

## `people.md` — the character-rich ledger (main cast only)

```markdown
## dyads — who feels what toward whom, both directions
| pair | A→B feeling | B→A feeling | edge-value (−100..+100) |
  stage | unsaid topic | last-shifted |
(cite per row; keystone pairs carry a `dyad spec` card —
 forge-specs/dyad.md — and this row just indexes it)

## arc-stages — the internal journeys
| char | lie | wound | truth | stage | last-moved |
(stages per canon/craft/attention-emotion.md; max 2 consecutive
 `hold` chapters per lead — a third hold flags ARC-STALL)
```

## `plot.md` — the designed-future ledger

```markdown
## foreshadow — planted setups
| plant | seeded | due window | status (armed/paid/late) |

## reveal-schedule — the information economy
| reveal | tier | armed-by | paid |
## callbacks — owed echoes
| callback | owed-by | paid |
## world-threads — ambient motion (what the world does off-camera)
| thread | surfaced | next-surface |
## b-plots — secondary threads
| b-plot | opened | last-touched | status |
```

## `mechanics.md` — live rulings [MECHANICS]

```markdown
## rulings — established mechanics as USED on-page
| mechanic | rule-as-played | cite |
## costs — the running price record (what spends actually cost)
| power | cost | cite |
## precedents — rulings the author made mid-story that bind forward
| precedent | cite |
```
Split from `system.md`: the rulebook is *designed*; mechanics.md is
*played*. A played-ruling contradicting the rulebook =
`RULE-MISMATCH` → the author rules whether the book or the ledger
is wrong.

## `progression.md` — the numbers ledger [MECHANICS]

```markdown
| entity | metric | value | last-changed |
(current values only — history lives in log deltas; a metric that
moved needs a moving cite; handoff deltas reconcile or
MOVED-WITHOUT-ROW fires)
```

## `arc.md` — position (~½pp)

```markdown
book: arc N of M — <capital-P job per plans/book.md>
spine: · phase: N — <phase question> · slot: K/N · planned-peak: ·
types-used: [..] · escalation-ledger: peaks must rise
## lookahead — needs-spec flags: <entity> | needed by slot N |
  has: row|spec|nothing → owner skill
```

## `growth.md` — the MC person-ladder (doc, not ledger)

```markdown
## rungs — who the MC is becoming (architect designs at book/arc
    spans; ≤ ~7 rungs: stage → person-change → evidence window)
## current — stage + the beat the current phase owes
| stage | owed-beat-type | stage-vector | since |
```

## `log.md` — append-only

`| ch | plot | reveals | arc | setups | cliffhanger | deltas |`
— never loaded whole; the audit trail + prior-render lookup (grep
before inventing).

## `run-state.md` — the pipeline ledger (~30 ln)

`| ch | direction | plan | draft | verify | sync | shipped |`
stage marks flip only on artifact existence; open rows + a compact
`shipped: ch1..N` line at top; `## flags` holds overdue needs-spec
rows + incidents.

## Cold files (never deleted, cites kept)

- `canon-archive.md` — texture facts migrated at phase close,
  grouped under phase headers. Greppable; never loaded whole.
- `cold-cast.md` — entities past the dormant cap: name · last-seen ·
  one-line state · cite.

## The growth-audit — every row class has a bounded path

| file/section | bounded by | cold path |
|---|---|---|
| open-loops | paid/killed migrate to log; `book` cite-required | log.md |
| promises | paid/retired drop at phase close | log.md |
| canon | rules-class only; texture migrates at phase close | canon-archive.md |
| entities | dormancy sweep ~10ch; dormant cap ~10 | cold-cast.md |
| dormant | ~10 rows | cold-cast.md |
| knowledge | secrets only; dead secrets drop | log.md |
| people/dyads | active cast only; dormant dyads → cold | cold-cast.md |
| plot sections | paid rows compact at phase close | canon-archive.md |
| mechanics | rulings stay (rules-class); played-cost rows cap ~40 | canon-archive.md |
| progression | current values only | log.md deltas |
| time | current window | log.md |
| reader-state | current held | — |
| state.md total | ~2pp / ~120 ln — `sync_check` alarms over | — |
| people/plot/mech | ~150 ln each — alarms over | — |

## `waivers.md` — cost-before-accept, numbered

`| W-NN | date | what | scope | reason | cost-note | expires |`
— `author-waived` strings cite a live W-NN (`WAIVER_GATE`).

## `grades.md` — optional forever

`| ch | grade (F..SSS) | author note |` — the only quality mark a
chapter can carry; never asked for, never blocking. The engine
prints "engagement unmeasured" as a standing caveat.
