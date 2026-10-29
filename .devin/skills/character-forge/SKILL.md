---
name: character-forge
description: >
  Create a character through incremental chat waves — concept, core
  dimensions (role, wound, want/fear, voice), detail dimensions
  (appearance, habits, relationships, emotional response), and growth
  arc — author picks per wave, then the character card is built on the
  locked baseline. Extracted from forge §3 (2026-11-09 god-file split).
  Use for "create a character", "new character", "design a character",
  "character creation".
---

# Character Forge

> **Design doctrine (restored 2026-11-09 — the god-file split dropped
> the sibling-forge header block):** load
> `reference-library/design/character-design.md` (silhouette, drive
> stack, character web — §9's battery is the assembly gate) and
> `reference-library/design/micro-detail.md` (the design pins — iconic
> break, kinesthetic/speech tags, stress-leak, wear-mark, alias set)
> before Wave 1.
> **Directive gate:** before Wave 1, read
> `story-bible/director-brief.md` for this entity's CARD-SPEC /
> card-implications row — a commissioned forge without its filed
> directive is off-process (escalate to story-director). The card
> writes `canon-pending` at lock; the director's creation audit flips
> it to LOCKED.
> **Reference library:** check `reference-library/INDEX.md` for ideas and
> details before inventing anything — stocked entries are copy-ready.
> Relevant here: `characters/, emotions/tells, relationships/`.

> **The image test (author-locked 2026-10-13 — hard bar, no silent
> waivers):** every entity description must be granular enough that
> EVERY reader pictures the same image: signature visual + exact spec
> + quality-tells. Below-bar = FAIL at any gate. Canon:
> `.devin/skills/_shared/image-test.md`.

> **Novel root:** all `story-bible/`, `work/`, and `exports/` paths are
> relative to the active novel in `novels/<slug>/` (pointer:
> `webnovel-forge/.active-novel`).
> **Load (canonical):** `.devin/skills/_shared/load-index.md` §forges —
> director-brief directive + meta + `index/characters.md` (sibling cards
> for texture + no name-collision) + `narration-names.md` + `calendar.md`
> (the `Born:` math) + the registries this skill seeds at lock
> (`characters/habits-and-tells.md`, `checker-config.md`).
> **Index row at lock (mandatory):** the card appends
> `| characters/<slug>.md | <name> | <status> | <role> |` to
> `index/characters.md` — the creation audit verifies the row exists
> before any LOCKED flip.

Wave-driven character creation — author picks per wave, locks build the
card. Baseline card assembly remains
`.devin/skills/character-planner/SKILL.md` (the planner's card format);
this skill owns the *creation waves* that feed it.


### Wave 1: Concept

Generate **3 character concepts**. Each is a 2-3 sentence pitch covering: who they are, their role
in the story, and their core internal conflict. The author picks one or asks for more.

For each concept, include:
- Role in story (protagonist, rival, mentor, antagonist, ally, love interest, foil, wildcard)
- Core conflict (what they want vs. what they need vs. what they fear)
- A "hook" — the one thing that makes them interesting to read about

### Wave 2: Core Dimensions

For the chosen concept, generate options for each dimension. Present 3 options per dimension
unless noted.

**Identity & Background**
- Name (3 options, with in-world meaning/origin — each option is
  grep-checked against `index/characters.md` + `narration-names.md` +
  `glossary.md` *before* presentation; a colliding option never ships)
- Age range (pin an age, not just a band — at lock, `Born:` =
  calendar.md's current in-world year − age; the DOB hard gate
  consumes the derived year, never the range)
- Cultural/ethnic origin (within the world's established cultures)
- Social class / upbringing
- Occupation / role in the world
- Key life event that shaped them (3 options — this is their "wound")

**Temperament (pick one or blend two)**
- Sanguine — optimistic, social, easily distracted, warm
- Choleric — driven, leader, impatient, aggressive
- Melancholic — analytical, deep, pessimistic, loyal
- Phlegmatic — calm, reliable, conflict-avoidant, passive
- Custom blend: "60% choleric, 40% melancholic" — generate how the blend manifests

**Personality Traits (generate 5-8 from different buckets)**
- Positive: brave, compassionate, witty, loyal, patient, resourceful, humble, curious, generous
- Negative: arrogant, impulsive, secretive, cynical, stubborn, manipulative, cowardly, jealous, petty
- Quirky: obsessive about cleanliness, talks to animals, collects strange things, always late, hums when thinking, counts steps
- Contradictions (the most interesting): brave but terrified of water, arrogant but secretly insecure, cold to strangers but melts for children, brilliant but self-sabotaging

**Desire & Fear Engine (this is the character's motor)**
- Surface desire (what they say they want)
- Deep desire (what they actually need — often they don't know)
- Surface fear (what they admit scares them)
- Deep fear (the real wound — often drives everything)
- The deep fear must block the deep desire. This conflict generates story.

**Moral Alignment**
- Lawful / Neutral / Chaotic × Good / Neutral / Evil
- Pragmatic vs. idealistic, selfish vs. selfless, forgiving vs. vengeful
- Lines they won't cross: "I'll lie, I'll steal, but I won't kill a child"
- Lines they *will* cross that surprise the reader (generates tension)

**Secrets (generate 3)**
- The secret they keep from others — what would change how people see them
- The secret they keep from themselves — what they can't admit (the real wound)
- The secret that will come out — the thing that will be revealed in the story (and when)

**Coping Mechanisms (generate 3)**
- How they deal with stress: exercise, work, substances, isolation, humor, violence, control
- How they deal with grief: numbness, rage, collapse, busyness, spiritual seeking, denial
- How they deal with fear: confront, avoid, rationalize, deflect, freeze, overprepare
- Their unhealthy coping mechanism (the one that costs them)
- Their healthy coping mechanism (the one that saves them — if they have one)

**Daily Habits (generate 3-5)**
- Morning routine (what they do first — reveals priorities)
- A small ritual (something they do without thinking — reveals personality)
- A habit they're trying to break (or should be)
- A habit they don't know they have (revealed through others' eyes)
- What they do when they think no one's watching (the most revealing habit)

**Ultimate Stakes (generate 3)**
- What they'd die for — the thing that matters more than survival
- What they'd kill for — the line they'd cross if pushed far enough
- What they'd sacrifice everything for — the thing they'd give up everything else to protect
- What they'd never sacrifice — the thing they won't give up no matter what
- The gap between what they say they'd die for and what they'd actually die for (often different)

### Wave 3: Detail Dimensions

**Speech Style (generate 3 options)**
- Formality: formal / informal / slang-heavy / archaic / minimalist / verbose / poetic / blunt
- Sentence length: short-clipped, medium-varied, long-flowing
- Vocabulary level: simple, educated, scholarly, street
- Catchphrases or verbal tics (e.g., "Look here...", "Tch.", "Well, that's that.")
- Accent/dialect markers (if the world has them)
- How they address others: formal titles, nicknames, first names, coldly by last name
- How they address the POV character specifically (if different)

**Emotional Response Matrix**

For each emotion below, generate **2-3 options** for how this character expresses it. This becomes
their emotional fingerprint and feeds dialogue + scene writing.

| Emotion | Options to generate |
|---|---|
| Anger | Cold silence / explosive shouting / sarcastic biting / physical violence / withdrawal / controlled menace |
| Joy | Loud laughter / quiet smile / becomes generous / hyper-talkative / downplays it / physical affection |
| Sadness | Tears openly / stoic silence / becomes irritable / seeks solitude / throws into work / self-destructive |
| Fear | Freezes / fights / deflects with humor / becomes hyper-rational / panics / masks with anger |
| Love | Acts of service / words of affirmation / physical touch / quality time / gifts / becomes vulnerable |
| Embarrassment | Blushes and stammers / gets aggressive / laughs it off / pretends it didn't happen / retreats |
| Grief | Numbness / rage / collapse / obsessive busyness / spiritual seeking / denial |
| Betrayal | Confronts directly / plots revenge / cuts them off silently / self-blame / tests loyalty of others |
| Guilt | Confesses / deflects / overcompensates / spirals / hides it / punishes self |
| Loneliness | Seeks company / embraces solitude / becomes clingy / acts out / goes quiet / fills time with tasks |

**Likes & Dislikes (generate 3-5 each)**
- Likes: food, activities, weather, people-types, music, places, habits, small comforts
- Dislikes: same categories
- Pet peeves (specific, revealing): people who chew loudly, being called by full name, liars who smile

**Physical Description (generate 3 options)**
- Build, height, distinguishing features (scars, tattoos, birthmarks)
- Eyes, hair, skin tone
- Clothing style: practical / flamboyant / minimalist / military / cultural / sloppy / meticulous
- Posture and body language: slouched, rigid, fluid, restless, coiled, open, closed
- How others perceive them vs. how they see themselves (the gap is story)

**Relationship Tendencies**
- How they make friends: slowly / quickly / never truly / only through shared hardship
- How they show trust: shares secrets / lets guard down / asks for help / shares food / stops performing
- How they handle conflict: confronts / avoids / mediates / escalates / manipulates
- Attachment style: secure / anxious / avoidant / fearful
- How they behave when they care about someone (often different from how they say they do)

### Wave 4: Growth Arc

Generate **3 arc options** from different types:
- **Redemption** — flawed character becomes better
- **Corruption** — good character becomes worse
- **Tragedy** — character's flaw destroys them
- **Growth** — character overcomes their wound
- **Stagnation** — character refuses to change (the world moves around them)
- **Transformation** — character becomes something entirely new

For each arc option:
- Where they start (flaw/wound)
- What breaks them open (the catalyst)
- What they must learn (the lesson)
- Where they end (transformed, failed, or somewhere in between)
- The key moment the reader will remember them by

### Genre-Specific Dimensions

Load based on genre selection:

**Fantasy**
- Magic type (innate / learned / granted / cursed / bloodline)
- Magical cost (what using magic takes from them)
- Relationship to magic (fear, reverence, ambition, resentment)
- Familiar / bond / magical companion (if applicable)

**LitRPG / Progression**
- Class / archetype (generate 3 options)
- Starting stats (generate a stat block)
- Key skills (generate 3-5 starting abilities)
- Party role (tank, DPS, support, healer, scout, crafter, summoner)
- Unique trait / cheat ability (the thing that makes them the protagonist)

**Cultivation**
- Starting realm (and the realm progression ladder)
- Technique affinity (sword, body, soul, elemental, dao, array, alchemy)
- Sect affiliation (or independent / rogue)
- Dao/insight direction (what they're trying to comprehend)
- Bottleneck type (what's holding them back)

**Romance**
- Love language (acts of service / words / touch / time / gifts)
- Attachment style (secure / anxious / avoidant / fearful)
- Emotional availability (open / guarded / broken / unaware)
- Romantic history (none / one great love / serial heartbreak / cynical)
- Dealbreakers (what would make them walk away from love)
- How they flirt (generate 3 options: subtle, direct, clumsy, intellectual, physical, through acts of service)

### Character Card Template (for the bible)

```markdown
# Character: [Name]

**Card status:** canon-pending — [date] (flips to LOCKED when the
director's creation audit passes — an unaudited card is pending)
**Detail level:** [low | medium | full]
**Battery:** [PASS <date> — character-design.md §9 · or the
FAIL→re-waved record]
**Waves run:** [manifest — which waves ran / which canon pinned]
**Library refs:** [reference-library entries consulted — files +
sections — or `none stocked for <class>`]

## Identity
- Aliases:
- Born: [in-world year — the DOB hard gate fails without it; ages
  on-page derive from Born: + calendar.md, never from vibes]
- Origin:
- Occupation:
- First appearance: Chapter X
- Status: alive / dead / missing / unknown

## Render block (Blueprint Bar — the drawable spec)
- Height + build · exact colors (eyes/skin/hair) · distinguishing
  features (scars, marks, posture, gait) · clothing condition ·
  gesture inventory · the body-detail people remember
- Design pins (micro-detail.md — each typed [PINNED] / [RANGED:
  bounds] / [FREE]): iconic break · kinesthetic tag · speech tag ·
  stress-leak · wear-mark (damage w/ implied event) · the small mercy
  or cruelty · alias set (insider/outsider/enemy)

## Core
- Temperament:
- Surface desire:
- Deep desire:
- Surface fear:
- Deep fear:
- Moral line:
- Surprise line (will cross):

## Personality
- Traits:
- Contradictions:
- Likes:
- Dislikes:
- Pet peeves:

## Speech Style
- Formality:
- Sentence length:
- Vocabulary:
- Catchphrases:
- How they address others:

## Emotional Response Matrix
- Anger:
- Joy:
- Sadness:
- Fear:
- Love:
- Embarrassment:
- Grief:
- Betrayal:
- Guilt:
- Loneliness:

## Physical
- Build:
- Distinguishing features:
- Clothing style:
- Body language:
- Self-perception vs. others' perception:

## Relationships
- How they make friends:
- How they show trust:
- Conflict style:
- Attachment style:

## Growth Arc
- Arc type:
- Starting wound:
- Catalyst:
- Lesson:
- Ending:
- Key moment:

## Genre-Specific
- [loaded from genre dimensions]

## Changelog
- [Ch.X] created
```

---

## Assemble → Lock

1. **Assemble in chat** — merge every wave pick into the full card
   block; the author confirms or adjusts. Run the
   **designed-vs-assembled battery** (`design/character-design.md` §9
   — swap-test, causality, silhouette, regret test) on the assembled
   card; a FAIL re-waves the dimension, never footnotes it. Record the
   verdict on the card's `**Battery:**` line.
2. **Mechanical lock-check (mandatory — every row is a grep, never a
   vibe):**
   - **Name-collision** — grep the locked name + every alias against
     `index/characters.md`, `characters/`, `narration-names.md`, and
     `glossary.md`. A hit is a rename/alias decision made in chat,
     never a silent ship.
   - **`Born:` filled** — the card's `Born:` line carries a real
     in-world year (`calendar.md` current year − picked age — show the
     arithmetic). `DOB_GATE` greps the *string*; this check verifies
     the *value* — `Born: [in-world year…]` is a FAIL.
     **Non-card files** under `characters/` (ensemble/tracker files
     like `habits-and-tells.md`) declare `**Born: n/a**` — the gate's
     opt-out marker; a bare missing `Born:` FAILs.
   - **Template fields present** — `Card status`, `Detail level`,
     `Battery`, `Waves run`, `Library refs`, and every `##` section of
     the card template exist and are filled (`unknown` where a wave
     legitimately skipped is allowed; an absent line is not).
   - **Index row landed** — `index/characters.md` carries
     `| characters/<slug>.md | <name> | canon-pending | <role> |`
     before the write is reported done.
3. **Write** `story-bible/characters/<slug>.md` — around the planner's
   locked Baseline where one exists (fills append under it; the
   Baseline section itself is never overwritten) + changelog line.
4. **Seed the registries** (skip rows the planner's handoff already
   seeded) — `characters/habits-and-tells.md` rows for the picked
   habits/tells · `checker-config.md` voice-fingerprint index line ·
   `glossary.md` for coined terms.
5. **Handoff** — offer, in order: (a) "Send the card to the director's
   **creation audit**?" — the LOCKED flip; nothing else flips it, and
   an unaudited card stays `canon-pending` · (b) the med+ chain —
   backstory-forge → personality-forge → voice-forge →
   relationship-forge · (c) the on-page debut → chapter-planner.

