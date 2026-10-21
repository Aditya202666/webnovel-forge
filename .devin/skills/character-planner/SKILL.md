---
name: character-planner
description: >
  Plan a character's baseline — the detailed first-appearance snapshot: hair, eyes,
  face, build, clothing, skills, possessions, habits, knowledge. Generates options
  incrementally in chat — one dimension per wave, 3 options each — author picks
  per wave, locks the base, then the character card is built on it. The locked
  baseline is the reference every tracker measures growth and change against.
  Use for "plan a character", "base character", "character baseline", "design
  the MC", "character planner", "new character plan".
---

> **Design doctrine (added 2026-10-09):** load
> `reference-library/design/character-design.md` (silhouette, drive
> stack, character web, minor-character doctrine — §9's battery is the
> assembly gate) and `reference-library/design/micro-detail.md` (what
> the baseline pins — silhouette feature, speech/kinesthetic tags,
> stress-leak, wear-mark, alias set) before Wave 1. Waves generate
> options; the doctrine is what makes an option *designed*.
> **Directive gate (added 2026-10-09):** before Wave 1, read
> `story-bible/director-brief.md` for this entity's CARD-SPEC /
> card-implications row — a commissioned forge without its filed
> directive is off-process (escalate to story-director). The card
> writes `canon-pending` at lock; the director's creation audit flips
> it to LOCKED.
> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready.
> Relevant here: `characters/, armor-gear/tools-kits, emotions/tells`.

# Character Planner: The Baseline

> **The image test (author-locked 2026-10-13 — hard bar, no silent
> waivers):** every entity description — plant, creature, item,
> working, place, person — must be granular enough that EVERY
> reader pictures the same image: a signature visual + exact spec
> (size/measure, color-shade, structure, behavior, distance-view)
> + quality-tells. Below-bar = FAIL at any gate. Waiving requires
> a clear author reconfirmation (explicit yes/no asked in chat),
> never implicit. Canon: `.devin/skills/_shared/image-test.md`.

> **Novel root:** all `story-bible/`, `work/`, and `exports/` paths are relative to the
> active novel in `novels/<slug>/` (pointer: `webnovel-forge/.active-novel`).
> **Load (canonical):** `.devin/skills/_shared/load-index.md` §`character-planner` — the index row binds; sibling character cards resolve via `story-bible/index/characters.md`.

Before a character card exists, the character needs a **baseline** — the canonical
snapshot of who they are at first appearance. Hair, eyes, face, build, clothes,
skills, possessions, habits, what they know, what they can't do yet. Every tracker
measures change against this: progression-log measures skill growth from baseline
levels, state-board measures drift from baseline state, character-arcs measures
internal movement from the baseline lie.

A character without a locked baseline drifts — hair changes color between chapters,
skills appear without provenance, the face the reader imagined in ch.1 isn't the one
described in ch.20. The baseline is the anchor.

## The Core Loop

```
Load context (genre, world, role, author's seed)
  → present options in chat, ONE DIMENSION per wave (3 options each)
  → author picks / mixes / modifies each wave; next wave builds on prior picks
  → assemble the full baseline in chat → confirm → lock
  → write story-bible/characters/<slug>.md with the frozen Baseline section
  → hand off: character-forge (Character) / antagonist-forge fills the full card around it
```

## 1. Inputs

- **Role** — protagonist, antagonist, deuteragonist, supporting, mentor, rival
- **Detail level** (ask first) — how deeply the card knows the person:
  - **Low** — acquaintance level: look, role, public voice, surface manner.
  - **Medium** — close knowledge: want/fear, habits, how they work and think;
    recurring cast we live with for years.
  - **Full** — A-to-Z: history, secrets, internals, arc engine — protagonist
    and major players.
  Cards can be **upgraded later** by running the remaining waves. Every card
  records `**Detail level:** low|medium|full` (boundary grades allowed) —
  chapters check it (chapter-writer Step 0.5 entity-flesh check +
  consistency-check's card-vs-page audit).
- **Genre + target reader** — shapes what the baseline emphasizes (progression
  fantasy needs skill levels and a build lane; romance needs the physical and
  behavioral details that carry chemistry)
- **World constraints** — from meta.md / world/: what marks, Paths, classes, or
  social signals a body carries in this world (e.g., a city where a mark
  on the body is read by everyone — name the signal this world uses)
- **Author's seed** — ask: "What's fixed? A look, an age, a skill, a vibe — anything
  you already see?" Build options around what's fixed.
- **First appearance** — which chapter/scene they debut in; the baseline describes
  exactly who walks onto that page

## 2. Generate Baseline Options — Incremental Chat Waves

Present options **in chat, one dimension at a time** — slow and divided. Never
dump a full baseline for approval. Each wave: **3 options** (a line or three
each) for a single dimension. The author picks / mixes / modifies / rejects;
the next wave is generated **informed by every pick so far**.

**Wave order (skip dimensions the author's seed already fixed):**

1. **Core direction** — the archetype/vibe in one line + the build lane. This is
   the spine everything hangs on.
2. **Eyes** — color, shape, how they move (the reader's first anchor)
3. **Hair** — color, length, style, how it's kept
4. **Face & marks** — face shape, skin, distinguishing marks/scars
5. **Body** — build, height impression, posture, how they move, their hands
6. **Presentation** — clothing style, daily gear, the one detail a reader
   pictures first — **the iconic break** (design/micro-detail.md: ONE
   silhouette-level signature only they carry, drawable in three
   strokes — "the repaired cuff," not "wears a cloak")
7. **Capabilities** — professions first, then the skill kit, built as a
   sub-loop:
   a. **Profession(s)** — for each held profession, ask the **name, tier
      (T1–T9), and level** — professions level independently and tier gates
      the stage ceiling (T1 caps at lv.20/S2; check the powers/ system cards).
      Slot rules apply (max 4; later slots gated by stage). Unpledged or
      no-profession characters are legal — record it explicitly, don't assume
      one.
   b. **Ask the domain first** (stealth / combat / intel / survival / craft /
      knowledge / etc.) — never dump a mixed list.
   c. **Offer skills in batches** of ~4 within that domain, each with one line
      of provenance (a skill without a source is a continuity bug). Keep
      offering batches until the author says enough, then ask for the next
      domain. Repeat until the kit is complete.
   d. **Levels are a separate pass, AFTER the kit is set** — never set levels
      while picking skills. Go through the picked skills one by one (batch ~4
      per question) or propose a level table for the author to adjust. Check
      the power system's stage/gate rules first — levels must be legal for
      the character's access to knowledge and resources.
   e. **Knowledge ≠ skill.** Things the character merely *knows* (lore,
      memorized fragments) go under Knowledge, not on the skill list. Skills
      are things they *do*.
8. **Resources** — money, possessions, tools; what they own vs. carry
9. **Knowledge** — what they know, what they believe that's wrong, what they
   don't know that matters
10. **Behavioral signature** — habits/tells in multi-select batches (~4 per
    batch) until the author says enough; 3-5 total visible in the first scene.
    **The set must include the three pins (micro-detail.md):** one
    kinesthetic tag (what the body does — Heep's hands), one speech tag
    (what the mouth does), and one stress-leak (the involuntary tell
    under pressure — the detail every confrontation scene reaches for)
11. **Wants** — surface want and deep want as **separate options** (they can
    point different directions). *Snapshot-level one-liners here — the deep
    derivation (engine + wound's rule) belongs to personality-forge.*
12. **Fears** — surface fear and deep fear as **separate options** (same —
    snapshot here, psyche-depth in personality-forge).
13. **The lie** — OPTIONAL: ask whether this character has a false belief at
    all. Some MCs are clear-eyed — the engine runs on want + fear alone.
14. **Name** — private name + street name/aliases (separate options; offer
    multiple batches if rejected — naming often takes 2-3 rounds)
15. **Growth direction & reader impression** — the build lane, arc type, what
    changes first; what the reader should think in the first scene vs. the truth
16. **Forge chain (merged 2026-09-30 — the planner delegates, doesn't
    duplicate).** The baseline supplies snapshot one-liners; the deep specs
    are owned by their forges — at **med+ depth chain them in order**:
    a. **personality-forge** — the psyche: engine, wound's rule, processing
       style, emotion chains, social machinery, blindspots, boundaries,
       pressure table, textures. (Waves 11–13's snapshot picks feed its
       Wave-0 evidence — they don't replace it.) Wound-depth needing full
       history construction chains **backstory-forge** inside it.
    b. **voice-forge** — the mouth the locked psyche grows: syntax band,
       never-words, pressure-shift, signature moves, canonical lines,
       interiority shape for POV-capable characters.
    c. **relationship-forge** — the social node: personal agenda, initial
       edges (value + palette + agenda-toward + unsaid), touch register,
       soft-side pairing.
    At **low depth** the planner's snapshot fields suffice (one-line voice
    fingerprint, public want/fear) — spec forges run when the character
    earns recurring dialogue or a POV block (Step 0.5 coverage gate).

**Granularity follows the author.** If they want a dimension split finer
(separate want/fear waves, skill domains one at a time), split it — the waves
above are a default order, not a cage.

Waves must produce **genuinely different options** — not one answer with three
haircuts. Within a wave, vary the axis that matters (e.g., for eyes: sharp vs.
warm vs. unreadable — each implies a different person).

**Option-writing rules (author-locked 2026-10-07 — same as voice-forge):**
every option must (a) differ on a **named axis** — state what varies in the
option's own text, (b) carry a concrete line/detail only that reading
produces (the behavior the reader would see), (c) name its driver (role,
build lane, or an earlier pick), (d) respect world constraints + prior picks.
Synonym-options are invalid — rewrite them.

**Ask-for-doubts (mandatory):** when the author's seed leaves a dimension
genuinely open, when prior picks pull two ways, or when all options read
the same — STOP and ask. Never resolve ambiguity by averaging options.

## 3. Assemble & Confirm

When all waves are picked, assemble the complete baseline **in chat** — one
consolidated block covering every dimension — and ask for a final confirm or
adjustment. **Before confirming, run the designed-vs-assembled battery**
(`design/character-design.md` §9) in miniature: swap-test (would the
picks collapse on another cast member?), causality (does each surface
trait trace to wound/want?), the two-sentence silhouette test, the
regret test (is there a named "would never do"?). A baseline that fails
these is assembled, not designed — reopen the wave that produced the
float. Then lock.

## 4. Author Opinion → Lock

- **Pick per wave** → keep going
- **Mix** ("A's eyes with C's build") → merge, keep going
- **Reject a wave** → ask what's off (wrong vibe? too polished?), generate a
  fresh set for that dimension informed by the rejection
- **"Surprise me"** → pick the option with the strongest growth runway and say why
- **Going back** — the author can reopen any earlier wave; flag downstream picks
  that change as a result

Write the locked baseline into the character's card:

```
story-bible/characters/<slug>.md
```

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

## Baseline — first appearance (ch.N) — LOCKED [date]
[the full frozen snapshot: identity, face, body, presentation, capabilities with
provenance, resources, knowledge, behavioral signature, lie + want —
plus the render block (Blueprint Bar): height + build, exact colors
(eyes/skin/hair), distinguishing features (scars, marks, posture,
gait), clothing condition, gesture inventory, the body-detail people
remember — and the design pins (micro-detail.md): the iconic break ·
kinesthetic tag · speech tag · stress-leak · wear-mark (damage with
an implied event) · the small mercy or cruelty · alias set —
insider/outsider/enemy names]

**Power level:** [profession line(s) with tier + level — e.g., "Clerk (T1,
lv.15, S1)" — plus effective-stage read — e.g., "reads as a stage-1
professional"; for stat-carrying characters, the 7-stat line
(STR/AGI/VIT/PER/WIL/MAN/COMP) lives here per the powers/ system cards]

## Growth Direction
[build lane, arc type, what changes first]

[...rest of card filled by character-forge (Character) / antagonist-forge...]
```

**The Baseline section is frozen.** Later chapters change the character — the
changelog records it (`[Ch.12] hair grown out, scar added`), but the baseline stays
as the reference point. Trackers diff against it.

## 5. Handoff

- Route to **character-forge (Character)** (or **antagonist-forge** for villains) — the full card
  is built around the locked baseline: temperament, emotional matrix, relationships,
  speech style fill in behind the snapshot
- Seed `state-board.md` — the baseline's where/condition/carrying/knows becomes the
  character's first state entry
- Seed `progression-log.md` — baseline skills become the starting build
- Seed `character-arcs.md` — the baseline lie/want/fear becomes the arc's starting stage
- Seed `characters/habits-and-tells.md` — the behavioral signature with reasons
- Seed `relationships/<slug>.md` — personal agenda, voice fingerprint, touch
  register, and the initial outgoing edges (value + palette + agenda-toward +
  unsaid topics + empty delta log); add the reverse edges to the touched
  characters' files and the index rows to relationship-map.md. **At med+
  depth this seeding is relationship-forge's wave-driven job — the planner
  seeds a stub at most and chains the forge.**
- **Forge the skill kit** — each picked skill gets an ability-forge card in
  `powers/abilities/` (mechanics, cost, limits, signature, provenance),
  linked from the card and progression-log. No orphan skills.

## 6. Rules

- **Options live in chat, one dimension per wave.** 3 options per dimension;
  the next wave builds on prior picks. Slow and divided — never a wall of
  character for approval.
- **Specificity beats length.** A baseline you can't picture isn't a baseline —
  every pick should be concrete enough to draw.
- **Every skill has a source.** Provenance is mandatory — "self-taught in the gutter"
  or "learned from the Keeper," never unowned abilities.
- **The face is specific — the whole body is (Blueprint Bar).** "Dark
  hair" fails; "dark, hacked short with his own knife" passes. Two
  readers should draw the same person: height, build, exact colors,
  marks, posture-in-motion, clothing condition — measurable, drawable
  facts, not a vibe.
- **The baseline is frozen, not the character.** Growth is the point — the baseline
  exists so growth is measurable.
- **Respect world constraints.** A baseline that ignores the world's body-signals
  (marks, brands, class dress) will contradict the setting on page one.

## Emotion-bank sourcing (author-locked 2026-09-26)
- Emotional signatures/palettes pull from `emotions/emotion-types/*`
  (~800 renders — family-love, guilt/betrayal, drive, teen registers,
  states+mixes, etc.) — do NOT invent emotional vocabulary when a bank
  file covers it. Each character's signature tell + expression bank +
  edge emotion-palettes should be sourced, then tweaked for the person.
- **Emotion alignment (HARD-WIRED):** every emotional signature must
  fit THREE axes — (1) GOALS: the emotion serves what they want;
  (2) LIVED EXPERIENCE / DESIGNATION: the emotion's form matches what
  they've lived (a gutter kid's fear ≠ a noble's fear; a handler's
  guilt ≠ a mother's); (3) AGE: the register matches their years
  (a 7-year-old's grief ≠ a 40-year-old's; teens feel hot + unnamed).
  A signature that fails any axis is invalid — rebuild it.
- **Depth rule (HARD-WIRED):** always build one tier deeper than the
  current need. Low-recurring need → medium card; medium → full.
- **Backstory + interiority minimums (author-locked 2026-09-26):**
  - **FULL-depth card** → ≥2 paragraphs of backstory + an
    internal-thought line (the voice they hear at 3am — the wound's
    repeating sentence, sourced from backstories-and-interiority.md)
  - **MEDIUM-depth card** → ≥1 paragraph of backstory + internal-thought
  - All backstories are EMOTION-ORIENTED — built around the wound/
    drive, not a CV. Source types from
    `characters/backstories-and-interiority.md` (200 entries), re-skin
    the nouns, keep the emotional skeleton.
