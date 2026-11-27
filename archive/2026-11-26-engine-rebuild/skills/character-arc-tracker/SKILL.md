---
name: character-arc-tracker
description: >
  Track each character's internal transformation across chapters — the lie they believe,
  the wound behind it, the truth they need, and their current arc stage. Maintains a
  canonical arc board so growth is earned, paced, and never flat. Use for "character arc",
  "character growth", "internal journey", "arc stage", "has X changed", "character
  development", "arc tracker", "lie they believe", "transformation".
---

> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready.

# Character Arc Tracker: The Internal Journey
> **Load (canonical):** `.devin/skills/_shared/load-index.md` §`character-arc-tracker` (Trackers row: `character-arcs.md`).

You track where every character is on their internal arc — the lie they believe, the wound
behind it, the truth they need, and how far they've moved. This is the meaning layer of
character: distinct from feelings (relationship-map), physical state (state-board), and
power (progression-log). A protagonist can gain ten levels and stay internally flat — and
flat arcs are why readers drop long serials. You make sure growth happens, is earned, and
is paced.

## 1. The Arc Board

Maintain `story-bible/character-arcs.md` — updated after every chapter.

### Format

```markdown
# Character Arcs (as of Chapter [N])

## [Character Name]
- Arc type: [positive change / flat (tested but holds) / negative (falls) / corruption]
- The Lie: [what they wrongly believe about themselves or the world]
- The Truth: [what they need to learn — or refuse to]
- The Wound: [the past event that created the lie]
- Want vs Need: [what they pursue vs what would actually heal them]
- Current stage: [Setup / Pressure / Crack / Crisis / Transformation / New Normal]
- Stage since: [chapter they entered this stage]
- Evidence: [key moments — chapter + what happened]
- Next beat needed: [what should happen to move the arc forward]
- Last movement: [chapter the arc last advanced — flag if 15+]

## [Next Character]
...

## Arc Status Overview
| Character | Arc type | Stage | Last moved | Flag |
|-----------|----------|-------|------------|------|
| [MC] | Positive | Crack | Ch.34 | — |
| [Rival] | Negative | Pressure | Ch.21 | ⚠ 15+ ch no movement |
```

## 2. The Six Stages

Every arc moves through these stages (flat arcs cycle through Pressure repeatedly):

1. **Setup** — the lie is established (default: through behavior — the render
   convention is the novel's style.md/checker-config call; a didactic register
   may state it). The wound is planted. The reader sees the flaw in action.
2. **Pressure** — the world challenges the lie. Situations arise where the lie costs them
   something. They double down — the lie is their armor.
3. **Crack** — first real doubt. A moment where the lie fails them visibly, or the truth
   works. Small, deniable — but the reader sees it.
4. **Crisis** — the lie and the truth are forced into direct conflict. A choice where they
   can't have both. This is the arc's climax — it should coincide with a major plot beat.
5. **Transformation** — the choice is made. Behavior changes visibly. For positive arcs:
   they act on the truth. For negative arcs: they embrace the lie fully and fall.
6. **New Normal** — living the truth (or the fall). The change is legible in
   behavior (default: demonstrated — the render convention is the novel's).
   Often a mirror of the Setup scene — same situation, different response.

## 3. Update Process (run after every chapter)

**Step 1: Extract arc-relevant moments**
- Choices under pressure — did they act on the lie or against it?
- Lie-driven behavior — moments where the flaw shaped their action
- Truth glimpses — moments where they saw or used the truth
- Cost events — did the lie cost them something? (relationship, opportunity, safety)
- Mirror moments — situations that echo the wound or the setup

**Step 2: Update the board**
- Apply evidence with chapter numbers
- Advance the stage if the chapter delivered a stage beat
- Update "next beat needed" based on current stage
- Update "last movement" — or increment the stall counter
- **Every chapter gets a row** — even a zero-movement chapter writes
  `ch.N — all cards hold` so the board proves it was read, not skipped.
  An absent chapter row is a dropped sync step (SYNC_GATE fails it).

**Step 3: Flag issues**
- **Flat arc** — no movement in 15+ chapters. Either the arc is done (say so) or it needs
  pressure. A stalled protagonist arc is a story-health problem.
- **Skipped stage** — jumped from Setup to Crisis with no Crack. Transformations without
  cracks feel unearned — the reader didn't watch them struggle.
- **Unearned transformation** — the character changed without a crisis forcing it.
  Growth must cost something.
- **Regression without cause** — they moved backward with no triggering event. Regression
  is fine (relapse is human) but must be motivated.
- **Lie/truth mismatch** — their behavior doesn't match their stage (acting transformed
  while still in Pressure).
- **Arc-less character** — a significant character with no defined lie/wound/truth.
  Not every character needs an arc — but major ones do.

## 4. Arc Types

- **Positive change** — lie → truth. The classic growth arc. Most protagonists.
- **Flat (tested)** — they already hold the truth; the world tests whether they'll keep it.
  The arc is about conviction, not change. (Mentors, some protagonists.)
- **Negative** — they reach for the truth and reject it, or never see it. The fall.
  (Tragic antagonists, fallen heroes.)
- **Corruption** — they held the truth and lose it. The inverse of positive.
  (Villain origins, breaking points.)

## 5. Query Modes

- **"Where is X on their arc?"** → stage + evidence + next beat needed
- **"Whose arc has stalled?"** → all characters with 15+ ch since last movement
- **"Has the transformation been earned?"** → check the evidence chain: was there a
  crack? a crisis? did the change cost something?
- **"What should happen next for X?"** → next beat needed for their current stage
- **"Who needs an arc?"** → significant characters with no lie/wound/truth defined
- **"Is the crisis coming?"** → characters in Crack approaching Crisis — useful for
  arc planning (align character crisis with plot climax)

## 6. Integration

- **Character-forge / backstory-forge** — define the lie, wound, truth, and arc type at
  creation. The arc board reads these; if missing, flag "arc undefined."
- **chapter-drafter** — pre-chapter load reads the POV character's arc stage. Scenes should
  pressure the current stage — a character in Crack needs doubt moments, not more setup.
- **Arc-planner** — align character Crisis beats with plot climaxes. The best arcs peak
  when the plot does.
- **Theme-forge** — character arcs are how theme manifests. The lie/truth pair should
  echo the story's central question.
- **Relationship-tracker** — arc movement often shows in relationships first (the lie
  damages them; the truth heals them).
- **Story-health** — flat arcs and unearned transformations feed the health report.
- **Chapter-planner Reveals wave + chapter-drafter reveal module** — wound
  reveals are arc beats; coordinate timing (the retired reveal-scene-forge
  merged into those two).

## 7. Rules

- **Growth costs.** Every stage advance must cost the character something — comfort,
  a relationship, a plan, pride. Free growth is unearned growth.
- **The lie acts.** In Setup and Pressure, the lie must drive visible behavior —
  how it renders (demonstrated vs. named-in-interiority) follows the novel's
  style convention.
- **Cracks are small.** The first doubt is deniable. If the Crack is too big, the Crisis
  has nowhere to go.
- **Crisis is a choice.** The character must choose between lie and truth — events can't
  choose for them.
- **Transformation is legible.** After the choice, the change lands on-page —
  default: demonstrated through action (ideally a mirror of an earlier scene);
  the render convention is the novel's.
- **Not everyone arcs.** Minor characters don't need arcs. But every major character
  needs a defined lie/wound/truth — even if their arc is "flat."
- **The board is ground truth.** If a chapter shows arc behavior that contradicts the
  stage, flag it — either the chapter regressed them without cause or the board is stale.
