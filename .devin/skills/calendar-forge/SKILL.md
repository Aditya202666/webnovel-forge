---
name: calendar-forge
description: >
  Create and maintain the story's calendar — the in-world time system
  (era, year structure, months, weeks, day-reckoning, seasons, festivals)
  plus a running date log: what in-world date each chapter happened on,
  how long travel takes, countdowns and deadlines. Wired into the
  post-chapter sync so every chapter stamps its dates and the current
  date advances. Use for "calendar", "what day is it", "timeline",
  "seasons", "months", "in-world date", "track time", "calendar forge".
---

> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready.
> Relevant here: `world-mechanics/calendars, culture/customs-festivals`.

# Calendar Forge — The World's Clock

> **Novel root:** all paths relative to the active novel in `novels/<slug>/`.
> **Load (canonical):** `.devin/skills/_shared/load-index.md` §forges —
> director-brief directive + meta + the owning-category index
> (`story-bible/index/<category>.md`) for sibling texture +
> collision-free naming. **Index row at lock (mandatory):** the output
> card/file appends `| <path> | <name> | <status> | <class/scope> |`
> to its category index — the creation audit verifies the row exists
> before any LOCKED flip.

Builds `story-bible/calendar.md` — two halves: the **calendar definition**
(the world's time system, locked once) and the **running log** (the
in-world date of every chapter, travel durations, live countdowns —
updated by post-chapter sync forever).

## Why

A serial novel without a calendar drifts: festivals repeat, winters skip,
"three days later" contradicts the map. The calendar is what timeline.md
hangs its dates on and what travel-times consume.

## Step 0 — Inputs

- Any existing canon (watch-bells, season references, named months/days
  already on-page — check glossary + chapters; canon pins come first)
- Genre/world tone (does this world count years by kings, by towers,
  by ages?)

## The Waves (one dimension each, 3 options + recommendation)

- **Wave 1 — Era & reckoning** — what the calendar counts from and what
  people call the era/year (options: reign of the Holder / a founding
  year / a tower-cycle / a religious epoch)
- **Wave 2 — Year structure** — seasons, months per year, days per
  month (options: real-earth-like / 10-month / 13-month / season-turns
  without months)
- **Wave 3 — Week & day structure** — days per week, day names, how
  ordinary people count days (market-days? bell-days? numbered?)
- **Wave 4 — Day reckoning** — how time-of-day is told: bells, hours,
  candles, watches (canon pin: watch-bells exist — define the bell set)
- **Wave 5 — Markers** — festivals, holy days, seasonal events, the
  dates that matter socially and to the plot (the Holder's rites,
  guild days, fade-seasons)
- **Wave 6 — Catch-all** — "anything special?" → `unknown` if nothing.

Assemble → confirm → lock the definition.

## Output — `story-bible/calendar.md`

```markdown
# Calendar — [World/realm]

## Definition (LOCKED [date])
- Era/reckoning: [...]
- Year: [seasons; N months × D days]
- Week: [N days; names/counting]
- Day: [bells/hours — the named marks]
- Markers: [festivals, rites, season events with dates]

## Current In-World Date
- [Year/Month/Day — as of ch.N end]

## Chapter Date Log
| Ch | In-world date(s) | Time passed since last | Notes |
|----|------------------|------------------------|-------|
| 1  | ...              | —                      | ...   |

## Travel Ledger (durations consumed)
| Route | Time | Canon source |
|-------|------|--------------|

## Live Countdowns
| What | Deadline/date | Set in | Status |
|------|---------------|--------|--------|

## Changelog
```

## Maintenance (wired into post-chapter sync)

After every chapter, the sync must:

1. **Stamp the chapter's in-world dates** in the Date Log (work out the
   dates from the previous chapter's end-date + on-page time markers).
2. **Advance the Current Date** to the chapter's end — the
   `Current in-world date` header line above the Date Log, not just the
   new row. The header is what every role reads for age/deadline math;
   a correct row under a stale header is still a stale clock (ch-005
   shipped with the header stuck two chapters back).
3. **Log travel** — any route taken consumes its mapped time (check
   `maps/`); flag if a journey arrives impossibly fast.
4. **Update countdowns** — tick any live deadline; flag expiring ones.
5. **Flag calendar friction** — a festival due soon, a season turning
   (weather on-page should match), a date that contradicts on-page
   references.

## Rules

- **Canon pins come first** — the watch-bell exists on-page; build the
  bell-set around it, never replace it.
- **The definition locks once** — the running log never locks.
- **Every chapter gets a date** — vague time is a bug, not a style.
- **Travel costs time** — a route's days are spent, not skipped.
