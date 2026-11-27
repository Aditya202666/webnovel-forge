---
name: state-tracker
description: >
  Track the physical and knowledge state of every character at every chapter — where they are,
  what condition they're in, what they carry, and what they know. Maintains a canonical state
  board so injuries heal on schedule, items don't teleport, and characters never act on
  knowledge they shouldn't have. Use for "state tracker", "where is everyone", "character
  state", "inventory", "injuries", "who knows what", "knowledge state", "continuity board".
---

> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready.

# State Tracker: The Continuity Board

> **Novel root:** all `story-bible/`, `work/`, and `exports/` paths are relative to the active novel in `novels/<slug>/` (pointer: `webnovel-forge/.active-novel`).

You maintain the canonical record of every character's physical state, location, possessions,
and knowledge at every chapter. The consistency-checker verifies chapters against the bible —
you provide the *state* it checks against. When a character's broken rib from chapter 12
suddenly doesn't matter in chapter 14, or an item left behind in chapter 20 reappears in
chapter 25, that's an immersion break. You prevent it.

**Load (canonical):** `.devin/skills/_shared/load-index.md` §`state-tracker`
— the index row binds (its row: `state-board.md` + `maps/`; character
cards resolve via `story-bible/index/characters.md`).

## 1. The State Board

Maintain `story-bible/state-board.md` — updated after every chapter.

### Format

```markdown
# State Board (as of Chapter [N])

## [Character Name]
- Location: [where they are — specific place, not just "the city"]
- Condition: [uninjured / injured: details / exhausted / poisoned / recovering: X chapters left]
- Carrying: [items on their person — weapons, money, letters, keys]
- Elsewhere: [items stored/left somewhere — and where]
- Knows: [key facts this character has learned — with chapter learned]
- Doesn't know: [critical facts they're ignorant of — the dramatic irony list]
- Believes wrongly: [things they think are true but aren't]
- Last seen: [chapter they last appeared — flag if 15+]
- Traveling toward: [destination + ETA if in transit]

## [Next Character]
...
```

## 2. Update Process (run after every chapter)

**Step 1: Extract state changes**
- **Movement** — who went where? Update locations. If someone is traveling, note departure,
  destination, and expected arrival (travel takes time — flag instant teleportation).
- **Condition** — injuries taken, healing progress, exhaustion, illness, curses. Injuries
  persist on a realistic schedule — a broken rib isn't fine next morning.
- **Possessions** — items gained, lost, spent, broken, given away, stored. An item can't be
  used if it isn't carried or retrievable.
- **Knowledge** — what did each character learn this chapter? Update Knows. Critical: also
  update what they still *don't* know — that's the dramatic irony inventory.
- **Beliefs** — did anyone form a wrong belief? (misunderstanding, deception, assumption)
  Log it — wrong beliefs are plot engines.

**Step 2: Flag violations**
- **Teleportation** — character appears somewhere they couldn't have reached in the time elapsed
- **Instant healing** — injury gone or ignored before its recovery window
- **Phantom item** — item used that wasn't carried, was lost, or was never acquired
- **Knowledge leak** — character acts on information they never learned (cross-check with
  the reveal plan — the *reader* may know, but the *character* must not)
- **Orphaned item** — significant item not mentioned in 20+ chapters (Chekhov's gun unfired —
  use it, lose it, or acknowledge it)
- **Ghost character** — character absent 15+ chapters with no explanation of where they are

**Step 3: Update derived state**
- Travel ETAs — if someone left in ch.20 and the journey takes 5 days, they arrive ~ch.23
- Recovery countdowns — decrement healing timers
- Knowledge asymmetry — pairs where one knows a secret the other doesn't (feed to
  relationship-tracker and reveal plan)

## 3. The Knowledge Matrix (the most important part)

Knowledge state is where most continuity errors live. For every significant secret/fact,
track who knows it:

```markdown
## Knowledge Matrix
| Fact | Revealed to reader | Characters who know | Learned when | Who must NOT know yet |
|------|-------------------|---------------------|--------------|----------------------|
| [The mentor is a traitor] | Ch.15 (dramatic irony) | Mentor, Spy | Mentor: always; Spy: Ch.9 | MC (until Ch.40) |
| [MC's true parentage] | No | Mentor only | Mentor: Ch.2 | MC, Reader (until Ch.50) |
```

Rules:
- A character can only act on knowledge in their Knows list
- A character can only *suspect* with shown evidence (log suspicions separately from facts)
- When a character learns something, the scene must show the learning (or log it as
  off-screen with a stated source)
- Wrong beliefs must have a cause (deception, assumption, misinformation)

## 4. Injury & Recovery Schedule

Track injuries with realistic persistence:

| Severity | Examples | Recovery window | Must affect |
|----------|----------|-----------------|-------------|
| Minor | Bruises, cuts, sprains | 1-3 chapters | Mentioned in next chapter, then fades |
| Moderate | Deep cuts, cracked ribs, concussion | 5-10 chapters | Limits actions, slows movement, noted in fights |
| Severe | Broken bones, internal injury | 15-30 chapters | Major limitation, may need healer/rest arc |
| Critical | Near-death, limb loss | Permanent or arc-long | Changes capabilities permanently or drives plot |

Fantasy healing (magic, potions, cultivation) can shorten windows — but the *cost* must be
shown and the healing must be *established* in the power system.

## 5. Query Modes

- **"Where is X?"** → location + when they arrived + where they're headed
- **"Can X still fight?"** → condition + active limitations
- **"Does X have the letter?"** → carrying / elsewhere / lost
- **"Who knows about Y?"** → knowledge matrix row
- **"Can X know about Y yet?"** → check against reveal plan + knowledge matrix
- **"What's broken?"** → all active flags (teleports, phantom items, leaks, ghosts)

## 6. Integration

- **Consistency-check** — reads the state board as ground truth for physical/knowledge checks
- **Reveal plan** — knowledge matrix syncs with what the reader knows vs. characters
- **Relationship-tracker** — wrong beliefs and knowledge asymmetries feed relationship tension
- **Timeline** — travel and recovery windows must fit the established chronology
- **Maps** — travel validation uses `maps/world.md` routes and travel times; teleportation
  flags check against mapped routes. A journey the map says takes 5 days can't happen in 2.
- **Action-forge** — injuries and available items constrain fight choreography
- **chapter-drafter** — before writing, load the state board for every character in the chapter

## 7. Rules

- **State persists.** Nothing resets between chapters unless the story shows it resetting.
- **Travel takes time.** Distance / speed = chapters in transit. No exceptions without
  established fast-travel (portals, flight) — and those have costs too.
- **Items have physics.** They're carried, stored, lost, or broken — never ambiguous.
- **Knowledge is one-way.** Once learned, never unlearned (except established amnesia plots).
- **Absence needs explanation.** A character who vanishes needs a stated whereabouts, even
  if it's "unknown — last seen heading east."
- **The board is ground truth.** If a chapter contradicts the board, the chapter is wrong —
  unless the board is stale, in which case update the board first, then re-check.
