---
name: voice-forge
description: >
  Build a character's voice fingerprint — speech derived from goals,
  lived experience, class, education, age, and place (not a syntax
  menu). Wave-driven derivation; outputs the Voice Spec consumed by
  dialogue-check, emotion-check, and chapter-drafter. Use for "voice",
  "how do they talk", "speech pattern", "voice fingerprint", "dialogue
  voice", "voice forge".
---

# Voice Forge: The Person Rendered as Speech

> **Novel root:** all `story-bible/`, `work/`, `exports/` paths are relative to
> the active novel in `novels/<slug>/` (pointer: `webnovel-forge/.active-novel`).

> **Reference library:** `language/voice-matrix` (**the whole voice shelf —
> axes, matrix, emotion table, posture/move/silence stock; load it every
> run**), `language/idioms-slang` (cant/registers, class-marker ladders),
> `emotions/tells` (the body's side of the same research). The shelves
> supply stock; the character's card supplies the drivers.

A voice you can *describe* isn't a voice you can *write* — and a voice picked
from a syntax menu isn't a voice either, it's a costume. This forge builds the
spec by asking what the character's **goals, lived experience, class,
education, age, and place** do to their mouth. Every wave is a derivation
question; the options are different *readings of the person*, never parts in
a bin.

**Load (canonical):** `.devin/skills/_shared/load-index.md`
§`voice-forge` (the forge row + its voice-forge additions:
`checker-config.md` markup, `calendar.md` age-math,
`index/characters.md` for the Personality Spec's home, shipped
`work/chapters/*.txt` for on-page evidence).

## Theory base (what each wave hangs off — grounded, not vibes)

| Anchor | What it says | What it drives |
|--------|--------------|----------------|
| **Bernstein's codes** | class/education → elaborated (explicit, subordinating, context-independent) vs restricted (implicit, context-dependent, assumes shared knowledge). Restricted ≠ stupid — intelligence runs concrete | vocabulary band, abstraction ceiling, hedge-density |
| **Brown & Levinson politeness** | strategy = f(power + social distance + imposition): bald-on-record / positive / negative-deference / off-record | register per addressee, deference behavior, how requests/refusals are shaped |
| **Developmental syntax** | hard age ceilings: 4–5y and-chains+because; 7–8y full conjunctions; 8–9y passives; 10+ adult grammar, kid pragmatics; teens = adult syntax + in-group register | the syntax ceiling + the leak-points |
| **Ong's orality** | oral-culture thought is additive, aggregative, redundant, situational, proverb-driven | T1–T2 interiority + speech-shape; proverbs as memory-tech |
| **Emotional prosody** (RAVDESS; Larrouy-Maestri et al. 2025) | anger=fast/loud/bright, fear=fast/high/short, sadness=slow/thin/long, joy=variable/quick, desperation=slow-but-bright; pauses separate anger-vs-fear better than pitch | the emotion→mouth shift table (§3 of the matrix) rendered as writable prose cues |
| **LIWC/Big-Five** | personality → word categories (neurotic→I-words+hedges; extravert→production+social words; open→long/abstract) | vocabulary tilts, question:statement stance |
| **Eye-dialect craft** | register via syntax + word choice, never phonetic spelling; minimum apostrophes; never one group phonetic while others get standard | the dialect rules |

**The governing rule (author-locked 2026-09-30):** a voice spec bounds
*shape and limits*, never *frequency*. "Answers questions with counts" is
a spec; "uses a count per scene" is a quota — quotas produce uniform
voices, which is the disease this skill exists to cure.

**Wave protocol (author-locked 2026-09-30 — detail-accumulation):** every
wave presents *descriptive* options — each reads as the voice itself
(sample lines in the voice), not a label — AND always asks the author for
their own details ("what do you hear? what would you add?"). The author
may pick, mix, or answer with their own description — which becomes the
pick and shapes all later waves. Detail accumulates; a wave that collects
only a click is a shallow wave.

**Option-writing rules (author-locked 2026-10-07 — the anti-stupidity
clause):** every option must
  (a) differ from its siblings on a **named axis** (not three synonyms —
      name what varies: "shortest sentences + no hedges" vs "full clauses
      + hedge-spine"),
  (b) carry **≥2 sample lines in the voice** (the option IS the sound),
  (c) name the spec field driving it ("← engine: proof-of-worth"),
  (d) sit inside the pinned cell — an option that breaks the class-tier
      or age-band is invalid on arrival.
An option that can't be distinguished without reading its description is
a failed option — rewrite it.

**Ask-for-doubts (author-locked 2026-10-07 — mandatory):** when any fixed
axis can't be pinned from the card/spec, when two spec fields point at
opposite mouths, or when a wave's options all collapse to the same
reading — STOP and ask the author before generating. Never resolve
ambiguity by averaging the options into mush.

## Wave 0 — Evidence load (mandatory, not an option wave)

Load + state briefly in chat before any options:

- **The Personality Spec — mandatory upstream (author-locked 2026-09-30):**
  `characters/<name>.md ## Personality Spec` is the derivation source.
  For a med+ character with no spec yet, **defer** — say "run
  personality-forge first" and offer it. (Walk-on depth exempt: the card
  alone feeds the compressed run.)
- The character card — `Wants:`/`Fear:`/palette/tells/`Born:` + register —
  used as cross-check against the spec, never instead of it
- `relationships/<name>.md` — existing fingerprint paragraph + Interiority
  section if present (the **seed** — the spec absorbs it, doesn't delete it)
- **On-page evidence:** sample the shipped attributed lines (markup +
  attribution convention per the novel's checker-config) — the designed
  voice must stay consistent with what's in print; contradictions get
  resolved openly per line (spec bends, or line gets logged off-voice)
- **Closest-voice scan:** which cast member this voice could be mistaken
  for (feeds the guard wave — the failure mode is collision)
- **POV-capable?** has/will the character own a `***`/interlude block →
  interiority wave runs; else skipped

## Wave 0.5 — Pin the fixed axes (mandatory, derivation not options)

Derive — don't ask — the three axes from the card/spec/matrix §1, and
state them as fact:

- **Class-tier** — T1 oral-illiterate / T2 middling / T3 educated / T4
  high. Derive from occupation, upbringing, `Born:` context. This pins
  the code-band and abstraction ceiling.
- **Age-band** — C 4–7 / K 8–12 / T 13–17 / A 18–55 / E 60+. Derive from
  `Born:` + the calendar's current date (the DOB gate's math).
- **Power-position map** — per key addressee the character will speak to
  on-page: deferring-up / peer / commanding-down (politeness strategy by
  relation — the SAME mouth carries 2–3 registers; name which).
- **Literacy mode** — oral / semi-literate / literate (Ong axis — sets
  whether thought runs situational-aggregative or analytic-subordinating).
- **Region/lifeworld** — the idiom domain's source (see wave 5).

Then **pull the cell** — `language/voice-matrix.md` §2, tier × age —
and quote its five sample-lines as the register skeleton the whole spec
will sit inside. If the cell doesn't exist or the axes can't be pinned
→ **ask the author** (the doubts clause). Everything after Wave 0.5 must
live inside the pinned cell; a wave pick that contradicts the cell is a
fault to surface, not a flavor to allow.

## Wave 0.75 — Driver summary (mandatory, in chat)

One paragraph naming which spec fields will drive which voice waves —
"e.g. a count-child: engine = proof-of-worth → speech is evidence;
wound's rule = small-means-skipped → never asks permission; emotion
chains say anger goes cold → pressured voice goes shorter not louder;
~10 → adult register is mimicry with kid leaks." Every wave's options
hang off named spec fields.

## The Waves — derivation questions, options per the option-rules

| # | Wave | The derivation question |
|---|------|-------------------------|
| 1 | **What speech is FOR** | ← the spec's *Engine*. What does this person *use talking for*? (the count-child's proof-of-worth → speech performs "I saw": reports are worth-performances.) The pick here generates syntax, posture, and silence downstream. |
| 2 | **The face-map** | ← *wound's rule + boundaries* through the politeness lens. What can this person not afford to utter — and *to whom*? Never-words + never-says + the per-addressee register (deferring-up vs peer vs commanding-down get different mouths). Greppable never-word rows. |
| 3 | **How each emotion mutates the mouth** | ← the spec's *emotion chains* × the emotion→speech table (matrix §3). Walk each chain: what does this feeling do to sentence shape? Anger-quiet vs anger-hot is the signature fork — and pause-shape separates them (held pauses = anger; dropped pauses = fear). |
| 4 | **The age ceiling + the leak** | ← `Born:` + the age-band table. What can this age honestly produce, and where does the age *leak*? A kid performing adult-flat differs from an adult who IS flat — pick where the leak lands (excitement → run-ons? confusion → literal answers? fear → baby-words?). |
| 5 | **The idiom domain** | ← lived experience in the spec/card. Vocabulary's home-turf — the count-child's words come from counts/roofs/routes, NOT the ledger-keeper's coins. Pull the domain lexicon from `language/idioms-slang` + the novel's relevant shelf before inventing; the domain must be theirs. Domain ≠ era-flavor. |
| 6 | **Signature moves** | 2–4 reproducible moves that *fall out* of waves 1–5 — never imposed (count-answer, warning-as-procedure, the flat non-question). Moves are *available*, never *owed*. |
| 7 | **Silence behavior** | What replaces a refused answer — derived from what silence costs them (a kid who fears invisibility can't stay silent the way an adult can). |
| 8 | **Closest-voice guard** | Mandatory: name the most-confusable cast member + the separator ("the pricer is flat too — his flatness *prices*, hers *witnesses*"). Same-tier voices are the dangerous pairs — a T1 flat and a T1 flat collide faster than any cross-tier pair. |
| 9 | **Canonical lines** | Draft **5+ quoted samples — one per speech-function** (matrix §2's set: answer-up / peer-tell / pressured / deflect / comfort-or-command), in this novel's dialogue markup. These should now write themselves: if they don't, a wave above is wrong — go back. |
| 10 | **Interiority shape** | *(POV-capable only)* thought syntax + attention-order derived from the same axes — how this head *notices* (matrix §6 cross-cuts thought-syntax by tier/age: oral interiority = situational + proverbial; literate = subordinating; elder = association-chains). Backs the novel's interiority-convention rules in style.md/checker-config.md. |

**Walk-on compression:** walk-on depth runs axes-pin + waves 1+5+9 only
(cell, speech-purpose, idiom domain, 3 canonical lines) — enough to be
recognizable without standing up the full spec.

## Assemble → Lock

1. Merge picks in chat as the full spec for confirmation — **read it
   aloud: does this sound like a *person* or a checklist?** If checklist,
   a wave needs re-deriving.
2. **The cell-consistency gate (mandatory):** re-check the assembled
   spec against the Wave-0.5 cell — does every pick still sit inside the
   pinned tier's code-band + the age ceiling? A spec whose child speaks
   subordinated hypotheticals or whose villager names abstractions is a
   re-pick, not a pass.
3. **The register-map sanity check:** does the voice own the registers
   the relationships demand (deferring-up AND peer AND down where
   applicable)? A single-register adult is a flag.
4. **The eye-dialect audit:** any phonetic-spelling plan gets the
   minimum-necessary test (matrix §5) — class lives in syntax + lexicon,
   not apostrophes.
5. Write `## Voice Spec — <Name> (LOCKED <date>)` into
   `relationships/<name>.md` — create the file if missing (agenda and
   edges may stay minimal; the spec is the payload) — **then grep the
   landed block (mandatory mechanical check):** every `- **<field>:**`
   row of the spec template is present and filled · **Canonical lines**
   carries ≥5 quoted samples in this novel's markup · **Never-words**
   lists greppable words (tokens a checker can hard-row, not
   descriptions) · **Closest-voice guard** names a cast member + the
   separator. A missing row is a dropped wave — fix it, don't ship it.
6. Update the card's `**Voice:**` line to a one-liner index of the spec
7. Update `checker-config.md`'s voice-fingerprint index line
8. Changelog line in the relationships file (`[date] voice spec locked`)

### The block that lands

```markdown
## Voice Spec — <Name> (LOCKED <date>)
- **Axes:** <T1–T4 tier · C/K/T/A/E band · literacy mode · power-map summary>
- **Cell baseline:** <which matrix cell — the register skeleton>
- **Speech is for:** <the want rendered as speech-purpose — drives all of it>
- **Syntax shape:** <band + structure — as it falls out of purpose/emotion/age>
- **Grammar posture:** <default speech act + question:statement stance>
- **Vocabulary band:** <code-band + idiom domain>
- **Register map:** <deferring-up / peer / commanding-down variants>
- **Never-words:** <word, word, word>            # greppable — checker rows
- **Never-says:** <utterance-kinds — the fear's bans>
- **Pressure-shift:** <per emotion — how the mouth mutates under load,
  incl. pause-shape (held vs dropped)>
- **Signature moves:** <2–4 — available, not owed>
- **Silence behavior:** <what replaces speech>
- **Canonical lines:** <5+ — one per speech-function>
- **Interiority shape:** <thought syntax + attention-order — POV-capable only>
- **Closest-voice guard:** <most-confusable-with + the separator>
- **Intensity modulation:** <edge-tier ladder — absorbed from existing fingerprint>
```

## Rules

- **Derive, don't decorate.** Every spec field traces to the Personality
  Spec (engine / wound's rule / emotion chains / experience / age) AND
  sits inside the pinned cell (tier × age) — the same axes emotion-check
  enforces. A field that can't name its driver is a costume-piece; cut
  it. No spec → the card stands in at walk-on depth only.
- **Bounds, not quotas.** Specs define what a voice never does and what
  it can do — never what it must do per chapter.
- **Never-words are greppable.** Write the word, not the vibe — the
  checker turns them into hard rows inside that speaker's own quotes.
- **Canonical lines use this novel's markup** — marks per
  `checker-config.md`, not examples in another dress.
- **The closest-voice guard is mandatory.**
- **Interiority is for heads readers will sit in.**
- **Spec edits are canon edits** — changelog line; author picks waves.
- **Retro mode:** shipped lines are evidence, not canon — where a shipped
  line beats the spec, the spec bends; where the spec is right, the line
  gets logged off-voice.
- **Register shifts are the fingerprint.** The same mouth must be
  derivably different up-stairs vs at-table — a voice that defers to
  everyone (or commands everyone) isn't a person, it's a static.
- **When in doubt, ask (the doubts clause).** An axis the card can't pin,
  a spec tension between fields, a wave whose options collapse — these
  are author questions, not model judgment-calls.

## Chaining

After the lock, offer:
- (a) "Run dialogue-check on a recent chapter against the new spec?"
- (b) "Next character's voice?" → voice-forge again
- (c) "Refresh the voice-profile index?" — under a `**Template:**`
  novel this index lives in `checker-config.md`'s voice-fingerprint
  section (novel-local), never the shared `templates/<name>/style.md`;
  a templateless novel's own style.md is also legal.
