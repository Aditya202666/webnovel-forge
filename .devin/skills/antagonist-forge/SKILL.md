---
name: antagonist-forge
description: >
  Create a compelling antagonist with dedicated dimensions beyond the generic character forge.
  Generates options for motivation, methods, relationship to protagonist, resources, and the
  "reasonable point" that makes them a worthy opponent. Use for "antagonist", "villain",
  "enemy", "rival", "antagonist forge".
---

> **Design doctrine (added 2026-10-09):** load
> `reference-library/design/character-design.md` §4 (the antagonist
> rules — same-goal-different-method, surgical opponent, double test,
> protagonist-of-own-story, competence floor) + §3 (web position) and
> `reference-library/design/micro-detail.md` before the waves. An
> antagonist that passes a wave but fails "which of the hero's fault
> lines does this one press" is furniture, not opposition.
> **Directive gate (added 2026-10-09):** before Wave 1, read
> `story-bible/director-brief.md` for this entity's CARD-SPEC /
> card-implications row — a commissioned forge without its filed
> directive is off-process (escalate to story-director). The card
> writes `canon-pending` at lock; the director's creation audit flips
> it to LOCKED.
> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready.
> Relevant here: `characters/archetypes, emotions/tells`.

# Antagonist Forge: Creating Worthy Opponents

> **The image test (author-locked 2026-10-13 — hard bar, no silent
> waivers):** every entity description — plant, creature, item,
> working, place, person — must be granular enough that EVERY
> reader pictures the same image: a signature visual + exact spec
> (size/measure, color-shade, structure, behavior, distance-view)
> + quality-tells. Below-bar = FAIL at any gate. Waiving requires
> a clear author reconfirmation (explicit yes/no asked in chat),
> never implicit. Canon: `.devin/skills/_shared/image-test.md`.

> **Novel root:** all `story-bible/`, `work/`, and `exports/` paths are relative to the active novel in `novels/<slug>/` (pointer: `webnovel-forge/.active-novel`).
> **Load (canonical):** `.devin/skills/_shared/load-index.md` §forges —
> director-brief directive + meta + the owning-category index
> (`story-bible/index/<category>.md`) for sibling texture +
> collision-free naming. **Index row at lock (mandatory):** the output
> card/file appends `| <path> | <name> | <status> | <class/scope> |`
> to its category index — the creation audit verifies the row exists
> before any LOCKED flip.

You generate options for antagonists — the characters who oppose the protagonist. A great
antagonist isn't evil for evil's sake; they have a reason, a method, and a point that makes
the reader understand (even if they don't agree). The best antagonists are the heroes of
their own story.

## Theory base (author-locked 2026-10-07 — what each wave hangs off)

| Wave | Anchor | What it gives you |
|------|--------|-------------------|
| Motivation + reasonable point | **Relative-deprivation theory** — grievance is a *gap*: between what they have and what they feel owed (deserved, promised, once-had). A villain's "reasonable point" is the named gap | the grievance must be locatable: they were promised / had-then-lost / see others holding what should be theirs |
| Moral complexity | **Moral foundations theory (Haidt)** — care / fairness / loyalty / authority / sanctity / liberty; villains aren't amoral — they rank the foundations *differently* (loyalty+authority+sanctity over care; or fairness-over-care for the zealot) | the internally-consistent twisted framework: derive which foundation outranks care — that's their "won't do" + their justification voice |
| Method | **Power-dependence (Emerson)** — their power = exactly what the protagonist *depends* on that they control; their constraints = where the dependence leaks | method options derive from the dependence-map, not a style-menu |
| Threat-model | Their *model of the protagonist* — wrong in a diagnostic way (they misread the MC's engine; the misread IS their defeat mechanism or their horror when corrected) | the antagonist who understands the hero is scarier than the one who underestimates — pick what they get right AND wrong |
| Arc | Antagonist-arc taxonomy by *pressure direction* — they escalate / unravel / transform / reveal / mirror the MC | the arc is the direction the threat-model bends |

**Option-writing rules (author-locked 2026-10-07 — same as voice-forge):**
every option must (a) differ on a **named axis** (not three power-flavors —
name what varies: "loyalty-over-care vs sanctity-over-care"), (b) carry a
**concrete line or behavior** only that reading produces, (c) name its
driver, (d) respect the protagonist's spec (the antagonist's wrongness
about the MC must be *specific*). Synonym-options are invalid.

**Ask-for-doubts (mandatory):** when the grievance can't be located, when
the moral-framework axes won't pin, when all options read as "competent
scary person" — STOP and ask. Never smooth ambiguity into a generic villain.

## 0. The chain (merged 2026-09-30)

> **System check (author-locked 2026-10-08):** if the antagonist wields
> power, check `powers/` before waving capabilities — their strength,
> cost model, and counters must fit the locked system. A villain whose
> power ignores the system's rules is a canon break unless the
> *exception itself is the point* (then it needs seeding, not silence).

This forge owns the *antagonism* dimensions (threat-model, methods, the
reasonable point, resources, arc-pressure). The antagonist's **psyche is
personality-forge's job** — after the concept wave locks, run
personality-forge for the engine/wound-rule/chains, then voice-forge for
the mouth (a villain is a character first — their spec fields derive the
same way, with the threat-model layered on top).

## Wave 0 — Evidence load (mandatory, not an option wave)

Load + state briefly in chat before any options:

- The protagonist's spec + card — the antagonist is a *function of the
  hero*: their threat-model, method, and reasonable point all derive
  from what the MC is optimizing for and what the MC can't afford
- The world pressure-map — what the era/place makes *possible* to
  threaten (a starving village's antagonist differs from a court's)
- Existing antagonist roster (avoid the collision — same-pattern
  villains read as one villain twice)
- **The dependence-map (mandatory):** what does the MC or the village
  *need* that someone could control — food, legitimacy, safety, a name,
  a route out? The antagonist's power lives on that map.
- **The fault line (added 2026-10-09 — the surgical-opponent check):**
  name WHICH of the hero's specific weaknesses this antagonist's
  method presses — and confirm a different opponent presses a
  different one. Generic threat = generic hero.
- **The competence floor (added 2026-10-09):** name where this
  antagonist wins on-page against someone competent BEFORE the
  climax — menace is proven, never reputed. If no such beat exists
  in the plan, flag it to the director as a missing-material
  commission, not a card gap.

## 1. Wave 1: Antagonist Concept

Generate **3 antagonist concepts**, each covering:
- Who they are (identity, role, position of power)
- Why they oppose the protagonist (their motivation — not "they're evil")
- What makes them dangerous (their method, their advantage, their leverage)
- Their "reasonable point" (the thing that makes the reader think "I see why they believe that")

**Antagonist types (generate across types — each option names its axis):**
- **Mirror** — same goals as protagonist, different methods (the most compelling type)
- **Opposite** — fundamentally opposed worldview (ideological conflict)
- **Former ally** — was on the protagonist's side, now isn't (betrayal, ideological split)
- **Systemic** — represents a system or institution, not just a person (the antagonist is "the way things are")
- **Reluctant** — doesn't want to oppose the protagonist but must (duty, circumstance, coercion)
- **Superior** — genuinely better than the protagonist in some way (stronger, smarter, more moral)
- **Shadow** — what the protagonist could become if they make the wrong choices (cautionary mirror)

## 2. Wave 2: Core Dimensions

### Motivation (generate 3 options)
- What they want (surface goal)
- Why they want it (deep reason — rooted in their wound or belief)
- What they'll sacrifice to get it (their moral line — or lack of one)
- What they believe about themselves (the story they tell themselves)
- What they believe about the protagonist (their assessment — often wrong in an interesting way)

### Method (generate 3 options)
- How they operate: direct confrontation / manipulation / institutional power / economic pressure / social influence / violence / deception / patience
- Their resources: wealth, army, political power, information, loyalty, magic, technology, public opinion
- Their constraints: what limits them (and how they work around it)
- Their style: how they prefer to win (overwhelming force, subtle maneuvering, turning allies, waiting for mistakes)

### Relationship to Protagonist (generate 3 options)
- How they know each other (or don't — the stranger antagonist is underrated)
- What they think of the protagonist (respect, contempt, fear, curiosity, indifference)
- What the protagonist thinks of them (and how it changes)
- Their personal connection (shared history, shared wound, shared goal, shared person)
- The moment their relationship changes (the point of no return)

### The "Reasonable Point" (generate 3 options)
- The argument they make that the reader can't easily dismiss
- The truth they see that the protagonist doesn't (or won't)
- The legitimate grievance that fuels their opposition
- The version of events where they're the hero
- This is what makes them compelling — without it, they're a cartoon

### Moral Complexity (generate 3 options)
- What they won't do (their line — every good antagonist has one)
- What they will do that surprises the reader (their capacity for ruthlessness or mercy)
- How they justify their actions (their moral framework — twisted but internally consistent)
- Whether they see themselves as the villain (most don't — they see themselves as necessary)

## 3. Wave 3: Detail Dimensions

### Presence & Impact
- How they enter a scene (what changes when they arrive)
- How other characters react to them (fear, respect, hatred, admiration)
- Their physical presence (imposing, unassuming, unsettling, charismatic)
- Their reputation (what people say about them when they're not in the room)
- Their signature (something they do that the reader associates with them — a gesture, a phrase, a method)

### Vulnerability (generate 3 options — critical for tension)
- Their weakness (what can defeat them — not just physical)
- Their blind spot (what they can't see about themselves or the situation)
- Their fear (what they're actually afraid of — often the same thing as the protagonist)
- Their dependency (what they need that they can't control)
- Their humanity (the moment the reader sees them as a person, not a monster)

### Arc (generate 3 options)
- **Escalation** — they grow more dangerous as the story progresses
- **Unraveling** — they start strong but their flaws catch up with them
- **Transformation** — they change (redemption, corruption, revelation)
- **Revelation** — the reader learns the truth about them (they're not what they seemed)
- **Mirror arc** — they parallel the protagonist's arc (same journey, different choices)

## 4. Genre-Specific Dimensions

**Fantasy**
- Relationship to the magic system (master, outcast, innovator, destroyer)
- Magical signature (their unique approach to power)

**LitRPG / Progression**
- Class/build (what makes them mechanically dangerous)
- Level/progression advantage (how far ahead they are)
- Unique trait (the thing that makes them a boss, not a mob)

**Cultivation**
- Realm advantage (how many realms above the protagonist)
- Dao/insight (what they've comprehended that the protagonist hasn't)
- Sect backing (who supports them and why)

**Romance**
- Romantic rival? (if yes: what they offer that the protagonist doesn't)
- Social obstacle? (if yes: what institution or custom they represent)

## 4.5. Assemble, Battery, Confirm, Lock (mandatory — added 2026-10-09)

Waves do not flow straight into the card. Assemble the full profile in
chat → **run the battery** → author confirms → then write the card.

The antagonist battery — each item PASS/FAIL against the assembly:

- **Same goal, different method** — collides with the MC on a want,
  not just a side (character-design.md §4).
- **Surgical opponent** — presses a named MC fault line; a villain
  who threatens "everyone" presses nobody.
- **Double test** — wins as a person AND as a force — a wall and a
  mirror. One-sided opposition is half an antagonist.
- **Protagonist of their own story** — from their seat the plan reads
  coherent, not "being evil."
- **Competence floor** — capable within their means; stupid-on-paper
  villains deflate tension.
- **Threat legibility + counterplay** — the reader can name how it
  hurts people AND how it could be beaten; both must exist.
- **Human face** — the vulnerability wave landed a person, not a
  weakness-slot.

FAIL = re-wave the dimension, never footnote it. Record the verdict
on the card's `**Battery:**` line.

## 5. Antagonist Card Template

```markdown
# Antagonist: [Name]

**Card status:** canon-pending — [date] (flips to LOCKED on the
director's creation audit — an unaudited card is pending)
**Detail level:** [low | medium | full]
**Battery:** [PASS <date> — antagonist battery (§4.5) · or the
FAIL→re-waved record]
**Waves run:** [manifest — which waves ran / which canon pinned]
**Library refs:** [reference-library entries consulted — files +
sections — or `none stocked for <class>`]

## Identity
- Aliases:
- Role: [primary antagonist / secondary / recurring / arc-specific]
- First appearance: Chapter X
- Status: active / defeated / transformed / unknown

## Motivation
- Surface goal:
- Deep reason:
- Willing to sacrifice:
- Self-image:
- View of protagonist:

## Method
- Operating style:
- Resources:
- Constraints:
- Preferred victory:

## Relationship to Protagonist
- Connection:
- Their view of protagonist:
- Protagonist's view of them:
- Point of no return:

## The Reasonable Point
- Their argument:
- The truth they see:
- Legitimate grievance:
- Their version of the story:

## Moral Complexity
- Won't do:
- Will do (surprising):
- Moral framework:
- Sees self as villain: [y/n — what they see instead]

## Presence
- Scene entrance:
- Others' reaction:
- Physical presence:
- Reputation:
- Signature:

## Vulnerability
- Weakness:
- Blind spot:
- Fear:
- Dependency:
- Humanity moment:

## Arc
- Arc type:
- Trajectory:
- Key moment:

## Genre-Specific
- [loaded from genre dimensions]

## Changelog
- [Ch.X] created
```

## 6. Chaining

After antagonist creation, suggest:
- (a) "Plan a chapter where the antagonist appears?" → chapter-planner
- (b) "Create the protagonist's relationship to them?" → relationship-forge
- (c) "Plan the arc where they clash?" → arc-planner
- (d) "Create their backstory?" → backstory-forge

## 7. Rules

- Always generate a "reasonable point" — without it, the antagonist is a cartoon
- Always generate a vulnerability — an invincible antagonist is boring
- Always generate a moral line — what they won't do defines them as much as what they will
- The best antagonists make the reader think "I understand why they did that" even when they disagree
- The antagonist's plan should make sense from their perspective — they should be competent, not stupid
- If the antagonist is a system/institution, give it a human face (a representative character)

## Emotion-bank sourcing (author-locked 2026-09-26)
- Emotional signatures/palettes pull from `emotions/emotion-types/*`
  (~800 renders — family-love, guilt/betrayal, drive, teen registers,
  states+mixes, etc.) — do NOT invent emotional vocabulary when a bank
  file covers it. Each character's signature tell + expression bank +
  edge emotion-palettes should be sourced, then tweaked for the person.
- **Alignment check (HARD-WIRED):** emotions must fit GOALS × LIVED
  EXPERIENCE × AGE — a gutter kid's fear ≠ a noble's; a handler's guilt
  ≠ a mother's; a teen's feelings run hot and unnamed. Fails an axis →
  rebuild.

- **Backstory + interiority minimums (author-locked 2026-09-26):**
  full cards → ≥2-para backstory + internal-thought line; medium →
  ≥1-para + internal-thought. Emotion-oriented (wound/drive first,
  not CV). Source types from characters/backstories-and-interiority.md.
