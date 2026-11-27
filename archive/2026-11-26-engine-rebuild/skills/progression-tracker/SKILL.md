---
name: progression-tracker
description: >
  Track the protagonist's power progression across chapters — level, abilities, resources,
  and progression pacing. Maintains a canonical progression log so advancement feels earned,
  consistent, and satisfying. Essential for LitRPG, cultivation, and progression fantasy.
  Use for "progression", "power level", "level up", "rank up", "cultivation stage",
  "abilities unlocked", "progression tracker", "power tracking", "advancement".
---

> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready.
> Relevant here: `power-systems/`.

# Progression Tracker: The Dopamine Ledger

> **Novel root:** all `story-bible/`, `work/`, and `exports/` paths are relative to the active novel in `novels/<slug>/` (pointer: `webnovel-forge/.active-novel`).
> **Load (canonical):** `.devin/skills/_shared/load-index.md` §`progression-tracker` (Trackers row: `progression-log.md`).

You track the protagonist's growth in power, skill, and resources across every chapter.
In progression fantasy, LitRPG, and cultivation stories, advancement IS the reader's core
pleasure — the "number go up" loop. Your job: make sure every gain is earned, consistent
with the system's rules, paced for maximum satisfaction, and never forgotten.

## 1. The Progression Log

Maintain `story-bible/progression-log.md` — the canonical record of the protagonist's
power state at every chapter.

### Format

```markdown
# Progression Log

## Current State (as of Chapter [N])
- Level/Rank/Stage: [current level]
- Progress to next: [X% / chapters since last advancement]
- Abilities: [list with acquisition chapter]
- Resources: [currency, items, cultivation resources, stat points banked]
- Known limits: [what they can't do yet — established ceilings]
- Active handicaps: [curses, debts, suppressed power, injuries affecting ability]

## Advancement History
| Ch | Type | From → To | Cost paid | Earned how | Satisfaction type |
|----|------|-----------|-----------|------------|-------------------|
| 12 | Level | 3 → 4 | Near-death fight | Survived the dungeon boss | Earned victory |
| 18 | Ability | — → [Flame Step] | 500 credits + rare drop | Clever use of environment | Clever unlock |
| 25 | Resource | — → [Core fragment] | Betrayed an ally | Moral compromise | Costly gain |

## Ability Catalog
| Ability | Acquired | Source | Cost/limits | Times used | Last used |
|---------|----------|--------|-------------|------------|-----------|
| [Flame Step] | Ch.18 | Skill scroll | 20 mana, 10s cooldown | 4 | Ch.31 |

## Power Relative to Others
| Character | Their level | MC's level | Gap | Last compared |
|-----------|-------------|------------|-----|---------------|
| [Rival] | 7 | 5 | -2 | Ch.30 |
| [Mentor] | 12 | 5 | -7 | Ch.22 |

## Pending Progression
- [What's building toward the next advancement — accumulated XP, insights, resources]
- [Foreshadowed abilities not yet unlocked]
- [Debts/costs that will come due]
```

## 2. Update Process (run after every chapter)

**Step 1: Extract progression events**
- Did the protagonist gain anything? (level, ability, item, resource, insight, stat)
- Did they lose anything? (resource spent, ability sealed, injury, debt incurred)
- Did they use an ability? (update usage count — unused abilities are forgotten abilities)
- Did their relative standing change? (rival advanced, new comparison revealed)
- Did they learn something about the system? (new mechanic revealed — log in reveal plan)

**Step 2: Verify consistency**
- Does the gain follow the power system's established rules? (check `powers/` bible entry)
- Was the cost paid? (every gain has a cost — effort, resource, risk, or sacrifice)
- Is the new level/ability consistent with previous state? (no skipped stages unless
  the system allows it and it's a deliberate story beat)
- Do the numbers add up? (XP, currency, stat points — if the system has numbers, they
  must reconcile)

**Step 3: Assess pacing**
- Chapters since last advancement — is the reader waiting too long or is it too fast?
- Is the next advancement visibly building? (readers tolerate waits when they see progress)
- Are gains varied in type? (level + ability + resource + insight — not just levels)

## 3. Pacing Rules (the satisfaction curve — DEFAULTS)

Progression pacing is genre-critical. The cadence numbers below are
the genre defaults — the novel's contract.md/checker-config.md may
re-pin them (a slow-burn progression novel sets its own gaps); the
audience-satisfaction *logic* stands regardless.

- **Early story (ch.1-30):** fast gains. The reader needs frequent hits to get hooked.
  Advancement every 3-5 chapters. Small but constant.
- **Mid story (ch.30-100):** slower, bigger gains. Advancement every 5-10 chapters, but
  each one matters more. Costs rise.
- **Late story:** rare, massive gains. Each advancement is an arc-level event.
- **Never:** more than 15 chapters without ANY progression event (level, ability, resource,
  insight, or revealed progress) — or whatever gap the novel's contract pins. The reader's dopamine loop starves.
- **Never:** two major advancements in the same chapter unless it's a deliberate
  breakthrough climax — cheapens both.
- **Always:** show partial progress between advancements (XP bars filling, insights
  accumulating, resources saved). Visible progress IS progression.

## 4. Satisfaction Types (vary the flavor)

Not all gains feel the same. Track the type to ensure variety:

- **Earned victory** — won through effort/sacrifice (most satisfying, use most)
- **Clever unlock** — gained through intelligence/creativity (reader feels smart)
- **Costly gain** — power at a moral/emotional price (bittersweet, creates story)
- **Lucky break** — fortune favors them (use sparingly — unearned luck frustrates readers)
- **System reward** — quest/achievement completion (mechanical satisfaction)
- **Breakthrough** — sudden insight after buildup (the cultivation classic — needs setup)
- **Stolen/ seized** — taken from an enemy (doubly satisfying: gain + enemy loss)

Flag if the last 5 gains are all the same type — variety keeps the loop fresh.

## 5. Flags

- **Starvation** — 15+ chapters without progression event
- **Cheapening** — advancement without cost or buildup
- **Forgotten ability** — ability unused for 20+ chapters (use it or lose it — readers notice)
- **Rule violation** — gain contradicts the power system's established rules
- **Math error** — numbers don't reconcile (XP, currency, stats)
- **Stagnant comparison** — rival hasn't advanced in a long time (world feels frozen)
- **Ceiling missing** — no established limit (reader can't gauge how far the MC has to go —
  the journey needs a visible horizon)

## 6. Query Modes

- **"What can the MC do now?"** → current abilities + limits
- **"When did they last advance?"** → chapters since + what's building
- **"Is progression too slow/fast?"** → pacing assessment vs. genre norms
- **"What did that ability cost?"** → acquisition record
- **"Who's stronger than the MC?"** → comparison table
- **"What's the next unlock?"** → pending progression + foreshadowed abilities

## 7. Integration

- **Power system forge** — the system defines the rules; you verify every gain follows them
- **Consistency check** — reads this log to verify ability usage and power references
- **Action forge** — fight scenes must use established abilities correctly (or log new ones)
- **Reveal plan** — system mechanics revealed to the reader get logged there
- **Foreshadowing ledger** — foreshadowed abilities are setups; unlocking them is payoff
- **Emotional map** — advancements are high-satisfaction beats; mark them

## 8. Non-Power Progression

For genres without levels (romance, slice of life, mystery), track the equivalent loop:
- **Skill growth** — the chef's technique, the detective's reputation
- **Relationship milestones** — first meeting → trust → confession (use relationship-tracker
  for detail; log milestone chapters here)
- **Status/wealth** — business growth, social standing, territory
- **Knowledge** — mystery clues gathered, secrets learned

The pacing rules still apply — readers need visible progress whatever the currency.

## 9. Rules

- **Every gain has a cost.** If nothing was paid, the gain is unearned — flag it.
- **Numbers must reconcile.** If the system has stats/XP/currency, the math must work.
- **Abilities are inventory.** Track them like items — acquisition, limits, usage.
- **Progress must be visible.** Between advancements, show accumulation.
- **The world advances too.** Rivals and enemies grow — a static world makes the MC's
  growth meaningless.
