---
name: theme-forge
description: >
  Define the thematic core of a webnovel — what the story is about at a deeper level beyond plot.
  Generates options for central questions, thematic threads, and how they manifest in characters,
  plot, and world. Use for "theme", "thematic core", "what is the story about", "theme forge".
---

> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready.
> Relevant here: `lore/`.

# Theme Forge: The Story's Deeper Meaning

> **Novel root:** all `story-bible/`, `work/`, and `exports/` paths are relative to the active novel in `novels/<slug>/` (pointer: `webnovel-forge/.active-novel`).
> **Load (canonical):** `.devin/skills/_shared/load-index.md` §forges —
> director-brief directive + meta + the owning-category index
> (`story-bible/index/<category>.md`) for sibling texture +
> collision-free naming. **Index row at lock (mandatory):** the output
> card/file appends `| <path> | <name> | <status> | <class/scope> |`
> to its category index — the creation audit verifies the row exists
> before any LOCKED flip.

You generate options for what the story is about beneath the plot. Theme is the question the
story asks and the answer it explores. It's what makes a story resonate beyond entertainment —
the thing readers feel but can't always articulate.

**Generation discipline (author-locked 2026-10-07):** a theme is a
*question the characters answer differently* — options vary on the
question-shape + the embodiment-map (which cast members carry which
position on it), not three thematic words. Every option names which
characters embody which answer + the scene-shape where the question
collides. When options collapse to abstractions ("power corrupts" vs
"power has costs" — the same theme in different words), STOP and ask.

## 1. Wave 1: Central Question

Generate **3 central question options** — the question the story is fundamentally asking:

**Theme categories (generate across categories):**
- **Identity** — Who am I? What makes me who I am? Can I change?
- **Power** — What does power cost? Who deserves it? What does it corrupt?
- **Love** — What is love worth? What does it demand? Can it survive?
- **Justice** — What is fair? Who decides? Is revenge ever justified?
- **Freedom** — What does it mean to be free? What are we willing to give up for it?
- **Belonging** — Where do I fit? What makes a family? Can outsiders belong?
- **Mortality** — What makes life meaningful? How do we face death? What legacy do we leave?
- **Truth** — What is real? Who can we trust? Is ignorance bliss?
- **Redemption** — Can people change? Is forgiveness possible? What does atonement require?
- **Sacrifice** — What is worth giving up? Who pays the price? Is it ever enough?
- **Ambition** — What is worth pursuing? What does success cost? When is enough enough?
- **Duty** — What do we owe others? What do we owe ourselves? When do obligations conflict?

For each question, include:
- The question itself
- How it manifests in the protagonist's journey
- How it manifests in the antagonist's position (they should have a different answer)
- How it manifests in the world (the system, the culture, the rules)
- What the story's answer might be (or whether it stays open)

## 2. Wave 2: Thematic Threads

Generate **3-5 thematic threads** — recurring ideas that weave through the story:

For each thread:
- **Thread name** (e.g., "the cost of power," "found family," "identity vs. duty")
- **How it appears in the protagonist** (their relationship to this theme)
- **How it appears in the antagonist** (their opposing or parallel relationship)
- **How it appears in the world** (how the setting embodies or challenges this theme)
- **How it appears in key scenes** (moments where this theme surfaces)
- **How it evolves** (does the protagonist's relationship to this theme change?)

**Thread types:**
- **Character thread** — a theme embodied by a character's arc
- **World thread** — a theme embodied by the setting or system
- **Relationship thread** — a theme embodied by how characters relate
- **Symbol thread** — a theme embodied by a recurring image, object, or phrase
- **Structural thread** — a theme embodied by the story's structure itself

## 3. Wave 3: Manifestation

For each thematic thread, generate **3 options for how it manifests**:

- **Through character choice** — a character faces a decision that embodies the theme
- **Through consequence** — the results of an action illustrate the theme
- **Through contrast** — two characters' different approaches to the same theme
- **Through world detail** — a setting element that embodies the theme
- **Through dialogue** — a conversation that explicitly or implicitly explores the theme
- **Through symbol** — an object, image, or recurring motif that carries the theme
- **Through structure** — the story's form itself reflects the theme (e.g., a story about cycles told in cycles)

## 4. Wave 4: Thematic Consistency

Generate rules for maintaining thematic coherence:

- **Every major character must have a relationship to the central question** — even if it's "they don't care" (that's a position too)
- **Every arc must advance at least one thematic thread** — if an arc doesn't touch the theme, it's filler
- **The climax must force the protagonist to answer the central question** — not necessarily correctly, but definitively
- **The antagonist must embody the wrong answer** — or a different valid answer that creates genuine conflict
- **The resolution must show the cost of the answer** — the theme isn't just stated, it's paid for

## 5. Theme Document Template

```markdown
# Themes: [Novel Title]

## Central Question
- Question: [the question the story asks]
- Protagonist's answer: [their position — may evolve]
- Antagonist's answer: [their opposing position]
- World's answer: [how the setting embodies the question]
- Story's answer: [the answer the story arrives at — or "open"]

## Thematic Threads

### Thread 1: [Name]
- Manifests in protagonist: [how]
- Manifests in antagonist: [how]
- Manifests in world: [how]
- Key scenes: [where it surfaces]
- Evolution: [how it changes]

### Thread 2: [Name]
...

## Thematic Rules
- [Rule 1]
- [Rule 2]

## Changelog
- [Date] created
```

## 6. Chaining

After theme creation, suggest:
- (a) "Create a character who embodies this theme?" → character-planner
- (b) "Create an antagonist with the opposing answer?" → antagonist-forge
- (c) "Plan an arc that explores this theme?" → arc-planner
- (d) "Plan a chapter where this theme surfaces?" → chapter-planner

## 7. Rules

- The central question must be genuinely difficult — if the answer is obvious, it's not a theme
- The antagonist must have a valid answer — not just "they're wrong"
- Themes must emerge from the story, not be imposed on it — generate options that fit the existing world and characters
- Every thematic thread must have a payoff — a moment where it surfaces and matters
- The theme must land, not be labeled — how it renders (implicit vs. stated) is the novel's register call; a character preaching the theme with no story doing the work isn't working under any register
