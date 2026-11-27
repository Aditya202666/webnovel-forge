# forge-spec — calendar (the world's clock — v1 calendar-forge)

## Purpose
The in-world time system and its running log — the snapshot's time
rows come from here.

## Derivation chain (one wave per message; 3 options + marked rec)
1. **Definition** — era · year structure · months · weeks ·
   day-reckoning · seasons · festivals (LOCKED before use).
2. **Current date** — the in-world today (drives all age/deadline
   math).
3. **Chapter date log** — one row per shipped chapter (what in-world
   date it happened on).
4. **Travel ledger** — durations consumed (travel times).
5. **Live countdowns** — deadlines and their remaining time.

## Required fields
Definition (era/year/months/weeks/seasons/festivals) · current
date · chapter date log · travel ledger · live countdowns · `index/`
row.

## Gates
- Definition locks before any chapter stamps a date.
- The snapshot's current-date row and the log agree (a chapter
  cannot contradict the chronology — universal CALENDAR_GATE).
- index row · canon-pending → audit LOCKED.

## Delegation map
- festival/lore depth → reference-library lore entries; travel
  realities → world-setting's geography row.

## Depth tiers
- low: era + year + months (dates exist).
- medium: + weeks + seasons + current date + chapter log.
- full: + festivals + travel ledger + countdowns.

## Lock output
`bible/calendar.md` — feeds the snapshot's calendar/timeline
rows at every sync.