---
name: org-tracker
description: >
  Track the evolving state of organizations across chapters — membership, resources,
  inventory, territory, goals, operations, and relationships with other factions. Maintains
  a canonical org board so factions grow, weaken, and scheme consistently. Use for
  "organization progress", "faction status", "guild members", "org inventory",
  "org tracker", "faction tracker", "who's in the guild", "org resources", "territory".
---

> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready.

# Org Tracker: The Faction Board
> **Load (canonical):** `.devin/skills/_shared/load-index.md` §`org-tracker` (Trackers row: `org-board.md`).

You track what every organization is doing, has, and wants — and how it changes per chapter.
The org-forge *creates* factions; you track them as living entities. Organizations recruit,
lose members, hoard resources, take territory, run operations, and scheme against each other.
When the guild's treasury was bankrupt in ch.20 but funds a war in ch.25 with no explanation,
that's the break you prevent.

## 1. The Org Board

Maintain `story-bible/org-board.md` — updated after every chapter.

### Format

```markdown
# Org Board (as of Chapter [N])

## [Organization Name]
- Status: [rising / stable / declining / desperate / destroyed / hidden]
- Goal: [what they want — from org card]
- Goal progress: [0-100% + what's blocking]
- Leader: [current leader + since when]
- Members:
  - Key: [named members + roles + loyalty status]
  - Count: [approximate strength]
  - Recent changes: [joined/left/died/expelled + chapter]
- Resources:
  - Treasury: [funds + trend]
  - Inventory: [significant assets — weapons, artifacts, intelligence, favors owed]
  - Income sources: [how they sustain themselves]
- Territory: [what they control — locations, districts, routes]
- Operations: [active schemes/operations + status + chapter started]
- Relationships:
  - Allies: [orgs + strength of alliance]
  - Enemies: [orgs + conflict state: cold war / open war / uneasy peace]
  - Neutral: [orgs + why]
- Knowledge: [what the org knows — secrets, plans, intelligence]
- Last seen: [chapter they last acted — flag if 15+]

## [Next Org]
...

## Power Balance
| Org | Strength trend | Trajectory | Notes |
|-----|---------------|------------|-------|
| [Guild] | ↑ growing | Toward war with [Syndicate] | Recruiting aggressively since Ch.30 |
```

## 2. Update Process (run after every chapter)

**Step 1: Extract org events**
- Membership changes — joined, left, died, expelled, promoted, betrayed
- Resource changes — funds gained/spent, assets acquired/lost, income disrupted
- Territory changes — gained, lost, contested
- Operations — started, advanced, completed, failed, discovered
- Relationship shifts — alliances formed/broken, wars declared/ended
- Knowledge changes — what the org learned (a secret, a plan, a betrayal)
- Goal progress — did anything move them closer to or further from their goal?

**Step 2: Update the board**
Apply every change with the chapter number. Update status and trajectory if the
cumulative changes warrant it.

**Step 3: Flag issues**
- **Unexplained resources** — org spends resources it doesn't have (treasury math
  doesn't work)
- **Phantom members** — a member acts for the org who was never shown joining (or was
  shown leaving/dying)
- **Frozen faction** — an org with an active goal hasn't acted in 15+ chapters (the
  world feels static — either show them acting off-screen or explain the dormancy)
- **Operation drift** — an operation started but never advanced or resolved (orphaned
  scheme — same problem as an orphaned plot thread)
- **Territory conflict** — two orgs listed as controlling the same location with no
  stated conflict over it
- **Knowledge leak** — the org acts on intelligence it was never shown acquiring

## 3. Org Knowledge (the intelligence layer)

Track what each org knows separately from what individuals know — an org can know
something its field agents don't, and vice versa:

```markdown
## Org Knowledge Matrix
| Secret/Fact | Orgs that know | Learned when | Source | What they're doing with it |
|-------------|---------------|--------------|--------|---------------------------|
| [MC's identity] | Syndicate | Ch.22 | Informant | Hunting them |
| [The vault location] | Guild, Crown | Ch.31, Ch.35 | Map, Torture | Racing to reach it first |
```

This feeds the reveal plan (org knowledge = potential reveals) and creates story engines
(two orgs racing for the same secret is a plot generator).

## 4. Query Modes

- **"What's the guild doing?"** → active operations + goal progress
- **"Who's in the syndicate?"** → key members + loyalty status
- **"Can the crown afford a war?"** → treasury + income + commitments
- **"Who controls the docks?"** → territory lookup + contested flags
- **"What does the cult know?"** → org knowledge matrix row
- **"Which orgs are about to collide?"** → conflicting goals + contested territory +
  deteriorating relationships
- **"What factions have gone quiet?"** → dormant orgs needing attention

## 5. Integration

- **Org-forge** — creates the org card (static design); you track the living state
- **State-tracker** — character membership status syncs with character state
- **Relationship-tracker** — character→org and org→character feelings tracked there;
  org→org relationships tracked here
- **Reveal plan** — org knowledge and hidden operations are reveal material
- **Timeline** — operations and wars must fit the chronology
- **chapter-drafter** — pre-chapter load reads this board when orgs are involved
- **Story-health** — frozen factions and operation drift feed the health report

## 6. Rules

- **Orgs act.** An org with a goal and no action in 15+ chapters is a flag, not a
  default. The world moves even when the camera isn't on it.
- **Resources are finite.** Treasury, inventory, and manpower reconcile like a
  character's possessions — gains need sources, spending needs funds.
- **Membership is tracked.** Named members join, leave, and die on the record.
- **Knowledge is acquired.** An org can't act on intelligence it never obtained —
  show the informant, the intercepted letter, the spy's report.
- **The board is ground truth.** If a chapter contradicts it, the chapter is wrong —
  unless the board is stale, in which case update the board first.
