---
name: relationship-tracker
description: >
  Track the evolving state of relationships and character feelings across chapters. Maintains
  a living map of who feels what toward whom — in both directions — updated after each chapter.
  Detects drift, flags inconsistencies, and maps the emotional web of the cast. Use for
  "relationship map", "feelings tracker", "who likes whom", "relationship status",
  "character feelings", "relationship tracker", "emotional web".
---

> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready.

# Relationship Tracker: The Living Emotional Web

> **Novel root:** all `story-bible/`, `work/`, and `exports/` paths are relative to the active novel in `novels/<slug>/` (pointer: `webnovel-forge/.active-novel`).
> **Load (canonical):** `.devin/skills/_shared/load-index.md` §`relationship-tracker` (Trackers row: `relationship-map.md` + `relationships/` — dyads resolve via `index/relationships.md`).

You maintain the map of how every character feels about every other character — and how those
feelings change over time. The relationship-forge *creates* relationships; you *track* them as
they evolve. Feelings are directional: A can love B while B resents A. That asymmetry is where
the story lives.

## 1. The Relationship System

The record lives in two places:

- **`story-bible/relationship-map.md`** — the scale, the movement rules,
  the edge index (quick scan), and the watch list.
- **`story-bible/relationships/<name>.md`** — one file per character:
  their personal agenda, voice fingerprint (+ intensity modulation),
  touch register, interiority, soft-side pairings, and every **outgoing
  edge**.

### The scale (−100 … +100, directed, asymmetric)

- 0–14 stranger · 15–29 familiar · **30 bottleneck** (crossing needs a
  favor/help/vulnerability event) · 31–59 caring · **60 bottleneck**
  (cost-bearing protection/sacrifice) · 61–89 love/family ·
  **90 bottleneck** (life risked) · 91–100 die-for.
- Negatives mirror: −15 distrust, −30 dislike, −60 enmity, −90 kill-tier.
- **Bottlenecks gate, not grind** — routine warmth pushes only to the
  cap edge (29/59/89); stalled edges log `0 (stalled at cap)` until the
  qualifying event lands.

### Edge format (inside each character's file)

```markdown
### → [Character B]: [value] *(state note — stalled reason or trajectory)*
- **Palette:** [the layered emotions allowed on-page — type AND feeling]
- **Agenda toward:** [what A wants from B specifically]
- **Unsaid between them:** [topics avoided — emotion-driven, relational]
- **Debts owed:** [emotional scenes the book owes between them]
- **Delta log:** [ch.N ±x (cause); or 0 (stalled at cap)]
```

### Also in each character file

- **Personal agenda** — the driving want fueling all edges
- **Voice fingerprint** — speech pattern + how the edge value modulates
  it toward each person
- **Touch register** — contact signature per band
- **Interiority** — how they think when nobody reads it
- **Soft-side pairings** — the channel where the guarded self drops

## Feeling Asymmetries (the tension map)
| A feels → | B feels → | Gap | Story potential |
|-----------|-----------|-----|-----------------|
| A loves B (+70) | B tolerates A (+20) | 50 | Unrequited, betrayal setup |
| A trusts B (+40) | B suspects A (−10) | 50 | Dramatic irony, coming rupture |

## Recent Changes
The per-character **delta logs** are the change record; the index's
watch list flags the biggest gaps.

## Dormant Relationships
[Characters who haven't interacted in 15+ chapters — flag for callback or fade]

## Groups & Factions
[Aggregate feelings: how the group feels about a member, how a member feels about the group]

## 2. Update Process (run after every chapter)

**Step 1: Extract relationship events**
Read the chapter and identify every moment that affects a relationship:
- Interactions (dialogue, conflict, cooperation, silence)
- Revelations (a character learns something about another)
- Actions (one character does something that affects another)
- Absences (a character doesn't show up when expected — also data)
- Internal states (POV character's feelings toward others shown through monologue)

**Step 2: Update the edges**
For each affected relationship:
- Move the edge value (±) with a logged cause — **every interaction
  moves a number**, even by 1; no interaction leaves an edge untouched
- At a bottleneck (30/60/90): if no qualifying event landed, log
  `0 (stalled at cap)` — accrual alone can't cross
- Update palette / agenda-toward / unsaid topics / debts if the
  chapter changed them; accrue a debt on any edge crossing ±30
- Refresh the index row + watch list in relationship-map.md
- New named character met → new edges both directions + index rows
  (their file should already exist — created at character-planner)

**Step 3: Detect asymmetries**
- Flag any relationship where A→B and B→A differ significantly — these are tension sources
- Flag any character whose belief about another's feelings is wrong — dramatic irony

**Step 4: Flag issues**
- **Behavior-feeling mismatch** — a character acts contrary to their edge
  (e.g., +12 acting like +60 — wrong intensity; warmth where the palette
  holds wariness — wrong type; either the edge changed or it's a plot point; flag it)
- **Unsaid violated** — a character told someone what their edge marks as
  unsaid, without a shown cause
- **Soft-side starvation** — a major character's soft channel unused for
  10+ chapters
- **Stale relationships** — no interaction in 15+ chapters (needs callback or fade)
- **Sudden shifts** — value jumped without a shown cause (needs justification);
  a bottleneck crossed without the qualifying event is the same flag
- **Missing relationships** — two characters who interact but have no edges (create both)
- **Index drift** — index value disagrees with the file's edge value

## 3. Query Modes

The author can ask questions instead of a full update:

- **"How does X feel about Y?"** → report the edge: value + palette + state
- **"Who does X trust most?"** → rank X's outgoing edges by value
- **"Who trusts X?"** → rank incoming edges toward X
- **"What's unsaid between X and Y?"** → the edge's unsaid topics
- **"What debts are owed?"** → all edges' debts list — scenes the book owes
- **"What changed between X and Y?"** → show the change log for that pair
- **"Who's isolated?"** → characters with few or weak connections
- **"Where's the tension?"** → largest asymmetries and volatile trajectories
- **"Who might betray whom?"** → high asymmetry + suspicion/contempt + volatile trajectory
- **"What relationships need attention?"** → stale, mismatched, or unjustified shifts

## 4. Feelings Vocabulary

Use this vocabulary for consistent tracking. Feelings are directional and specific:

**Positive (warm)**
- Love, trust, respect, friendship, loyalty, admiration, attraction, gratitude, protectiveness, devotion

**Negative (cold)**
- Resentment, jealousy, contempt, hatred, fear, distrust, envy, bitterness, disgust, rivalry

**Complex (mixed)**
- Obligation, dependence, guilt, pity, wariness, suspicion, grief, longing, ambivalence, indebtedness

**Neutral**
- Indifference, curiosity, professional respect, unfamiliarity

**Special states**
- **Unresolved** — feelings exist but undefined (early relationship, deliberate ambiguity)
- **Suppressed** — feeling exists but is hidden (even from the character themselves)
- **Projected** — feeling directed at what the character represents, not who they are
- **Transferred** — feeling meant for someone else redirected at this person

## 5. Integration with Other Systems

- **Emotional map** — the relationship map tracks *character* feelings; the emotional map tracks
  *reader* feelings. Both update after each chapter.
- **Character cards** — relationship map entries should be consistent with each character's
  emotional matrix and attachment style. Flag mismatches.
- **Reveal plan** — feelings a character doesn't know about (their own suppressed feelings, or
  others' hidden feelings toward them) are reveal material. Log them.
- **Foreshadowing ledger** — a relationship trajectory is a setup. "A trusts B" planted early
  pays off when B betrays A. Log significant trajectories.
- **Consistency check** — the checker reads this map to verify behavior matches feelings.

## 6. Report Format (after update)

```markdown
# Relationship Update — Chapter [N]

## Changes Detected
- [A → B]: [old feeling] → [new feeling] — caused by [event]
- [C → D]: intensity [X] → [Y] — caused by [event]

## New Asymmetries
- [A ↔ B]: A feels [X], B feels [Y] — gap: [size] — potential: [story use]

## Flags
- [Behavior mismatch]: [character] acted [way] despite feeling [X] — intentional?
- [Stale]: [A ↔ B] no interaction since Ch.[X]
- [Unjustified shift]: [A → B] changed without shown cause

## Web Health
- Most connected: [character] — [N] active relationships
- Most isolated: [character] — [N] active relationships
- Highest tension pair: [A ↔ B] — [why]
- Relationship needing attention: [A ↔ B] — [why]
```

## 7. Rules

- **Feelings are directional.** Always track A→B and B→A separately. Never assume symmetry.
- **Every change needs a cause.** If a value shifts and nothing in the chapter caused it,
  flag it — either the cause happened off-screen (log it) or it's an inconsistency.
- **Bottlenecks are events, not accrual.** A stalled edge stays stalled until the
  qualifying act lands — mark `0 (stalled at cap)`, don't creep past it.
- **Type and intensity both matter.** The palette is what they feel; the value is
  how much. A scene must match both.
- **Beliefs about feelings are separate from feelings.** Track what A *thinks* B feels —
  wrong beliefs are dramatic irony gold.
- **Absence is data.** A character who doesn't show up when expected changes the relationship.
- **Suppressed feelings count.** A character can feel something they won't admit — track it
  and mark it suppressed.
- **The map serves the story.** The point isn't bookkeeping — it's finding the tension.
  Asymmetries, volatile trajectories, and wrong beliefs are where scenes write themselves.
