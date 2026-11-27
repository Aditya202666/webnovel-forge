---
name: style-builder
description: >
  Build or update the writing style fingerprint for a webnovel. Analyzes existing chapters to
  extract prose patterns (sentence length, dialogue ratio, vocabulary, paragraph structure) or
  helps a new author define their style from scratch. Creates style.md in the story bible.
  Use for "style profile", "writing style", "prose fingerprint", "style builder", "analyze my style".
---

> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready.
> Relevant here: `language/, emotions/`.

# Style Builder: Writing Style Fingerprint

> **Novel root:** all `story-bible/`, `work/`, and `exports/` paths are relative to the active novel in `novels/<slug>/` (pointer: `webnovel-forge/.active-novel`).
> **Load (canonical):** `.devin/skills/_shared/load-index.md` §Trackers — it writes `style.md` itself; loads `meta.md` + shipped `work/chapters/*.txt` for fingerprint analysis.

You create or update `story-bible/style.md` — the canonical reference for how this author writes.
(TEMPLATE novels: the canonical file lives at `templates/<name>/style.md` — but it is
SHARED across every adopting novel. Mode A fingerprints from one novel's chapters default
to the novel's pointer-stub `## Novel deltas` section; writing into `templates/<name>/style.md`
requires the author's explicit confirmation that it's a template-level improvement. See
`_shared/load-index.md` §style-bundle-resolution.)
chapter-drafter uses it to match style; the consistency checker uses it to flag deviations;
the optimizer uses it to detect drift.

**Generation discipline (author-locked 2026-10-07):** style options vary
on the *register axes* — **sentence-shape tendency** (short-clipped vs
flowing), **distance-dial baseline** (where the narration lives on the
Gardner ladder), **density** (concrete-heavy vs lean), **humor/irony
register**, **explicitness** (how much is named vs implied). Every option
carries ≥3 sample sentences *in the register* — a style option you can't
hear isn't a style option. When options collapse to adjective-variants
("gritty" vs "raw"), STOP and ask.

## 1. Two Modes

### Mode A: Analyze Existing Chapters
For authors who already have chapters written. Read 3-5 representative chapters and extract
the style fingerprint from actual prose.

### Mode B: Define From Scratch
For new authors with no existing chapters. Ask questions to define the style they want,
then generate the fingerprint.

Ask which mode before proceeding.

---

## 2. Mode A: Analysis Process

### Step 1: Select Sample Chapters
- Ask for 3-5 chapter files (or a directory)
- Prefer chapters from different parts of the story (early, middle, recent) to capture range
- If the author has a "best" chapter they're proud of, include it — it represents their target style

### Step 2: Extract Metrics

For each chapter, measure:

**Sentence Metrics**
- Average sentence length (words per sentence)
- Sentence length distribution: % short (<10 words), % medium (10-20), % long (>20)
- Longest sentence, shortest sentence
- Sentence variety score (how much do lengths vary?)

**Paragraph Metrics**
- Average paragraph length (sentences per paragraph)
- Paragraph length distribution: % short (1-2 sentences), % medium (3-5), % long (6+)
- Single-line paragraph frequency (for emphasis)

**Dialogue Metrics**
- Dialogue-to-narration ratio (percentage of text that's dialogue)
- Average dialogue line length
- Dialogue tag style: "said" dominance, action beats, no tags
- Internal monologue frequency and style (italicized? integrated?)

**Vocabulary Metrics**
- Vocabulary level: simple / moderate / complex / literary
- Unique word ratio (lexical diversity)
- Adverb frequency (per 100 words)
- Adjective frequency (per 100 words)
- Metaphor/simile frequency (per chapter)
- Filler word frequency ("just," "very," "really," "quite")

**Structural Metrics**
- Chapter length (word count)
- Scene breaks per chapter
- Typical opening type (cold open / sensory / emotional / question / time-skip / contrast)
- Typical ending type (cliffhanger type)
- POV and tense consistency
- Narrative distance (close / medium / distant)

**Voice Metrics (per POV character)**
- Speech patterns (formal/informal, sentence length, vocabulary)
- Verbal tics and catchphrases
- How they express emotions (through action, dialogue, internal monologue)
- How they address other characters

### Step 3: Generate the Fingerprint

Compile the metrics into `story-bible/style.md`'s `## Novel deltas` section
(under TEMPLATE — `templates/<name>/style.md` only with author confirmation) using the template below. Include:
- The measured averages (not just categories — actual numbers)
- The range (min/max for each metric)
- The "target" (what the author's best chapter looks like — this is the aspirational style)
- Per-character voice profiles for each POV character found

### Step 4: Report

```
# Style Profile Generated

## Analyzed: [N] chapters

## Prose Fingerprint
- Avg sentence length: [X] words (range: [min]-[max])
- Sentence distribution: [X]% short / [Y]% medium / [Z]% long
- Avg paragraph length: [X] sentences
- Dialogue ratio: [X]% dialogue / [Y]% narration
- Vocabulary level: [level]
- Adverb frequency: [X] per 100 words
- Metaphor frequency: [X] per chapter

## Chapter Structure
- Avg chapter length: [X] words
- Scene breaks: [X] per chapter
- Typical opening: [type]
- Typical ending: [type]

## Voice Profiles
- [Character]: [brief style summary]
- [Character]: [brief style summary]

## Observations
- [Notable pattern 1]
- [Notable pattern 2]
- [Potential inconsistency flagged]

Saved to story-bible/style.md's `## Novel deltas` (or templates/<name>/style.md only with author confirmation)
```

---

## 3. Mode B: Define From Scratch

Ask the author these questions and generate the fingerprint from their answers:

### Narrative Style
- POV: 1st person / 3rd limited / 3rd omniscient / multiple (if multiple, list POV characters)
- Tense: past / present
- Narrative distance: close (inside the character's head) / medium / distant (observational)
- Narrative camera: gaze-followed (description moves with the POV character's eyes — mediated focus shifts) / free-floating (narrator describes what needs describing) / cinematic (scene-level framing, wide-to-close)
- Naming convention: functional/explanatory (Narrows gate, Crook Lane — names that explain themselves) / invented-ornate / mixed

### Prose Style
- Sentence length preference: short and punchy / medium and varied / long and flowing / mixed
- Paragraph length preference: short (1-3 sentences) / medium (3-5) / long (6+) / varied
- Dialogue density: heavy (lots of dialogue) / moderate / light (mostly narration)
- Description density: sparse (minimal description) / moderate / lush (rich description)
- Vocabulary level: simple / moderate / complex / literary

### Chapter Structure
- Target chapter length: [word count]
- Preferred opening style: cold open / sensory / emotional / question / time-skip / contrast
- Preferred ending style: cliffhanger type
- Scene breaks per chapter: [average]

### Voice Preferences
- How do characters express emotion: through action / through dialogue / through internal monologue / mixed
- Dialogue style: realistic (with pauses, interruptions, fragments) / polished (complete sentences) / stylized (distinctive per character)
- Internal monologue: italicized / integrated into narration / minimal

### Influences
- Authors whose style you admire: [list]
- What specifically about their style: [description]
- What you want to avoid: [description]

Generate the fingerprint from these answers, using reasonable defaults for metrics the author
can't quantify.

---

## 4. style.md Template

```markdown
# Style Profile

## Narrative Style
- POV: [1st / 3rd limited / 3rd omniscient / multiple]
- Tense: [past / present]
- Narrative distance: [close / medium / distant]
- Narrative camera: [gaze-followed / free-floating / cinematic]
- Naming convention: [functional / invented-ornate / mixed]
- POV characters: [list, if multiple]

## Prose Fingerprint
- Average sentence length: [X] words
- Sentence length distribution: [X]% short (<10) / [Y]% medium (10-20) / [Z]% long (>20)
- Sentence variety: [high / medium / low]
- Average paragraph length: [X] sentences
- Paragraph distribution: [X]% short (1-2) / [Y]% medium (3-5) / [Z]% long (6+)
- Single-line paragraph frequency: [X] per chapter

## Dialogue
- Dialogue-to-narration ratio: [X]% dialogue / [Y]% narration
- Average dialogue line length: [X] words
- Dialogue tag style: [said-dominant / action-beat / minimal-tags / varied]
- Internal monologue style: [italicized / integrated / minimal]
- Internal monologue frequency: [X] per chapter

## Vocabulary
- Level: [simple / moderate / complex / literary]
- Lexical diversity: [low / medium / high]
- Adverb frequency: [X] per 100 words
- Adjective frequency: [X] per 100 words
- Metaphor/simile frequency: [X] per chapter
- Filler word frequency: [X] per 100 words

## Chapter Structure
- Average chapter length: [X] words (target: [Y])
- Scene breaks per chapter: [average N]
- Typical opening: [type]
- Typical ending: [type]
- Chapter title style: [descriptive / evocative / numbered / none]

## Character Voice Profiles
### [Character Name]
- Speech pattern: [formal/informal, sentence length, vocabulary]
- Verbal tics: [catchphrases, habits]
- Emotional expression: [how they show feelings]
- How they address others: [titles, nicknames, formality]
- Internal monologue style: [if POV character]

## Target Style (aspirational)
- Based on: [best chapter / stated preference]
- Key differences from current average: [what to aim for]

## Changelog
- [Date] created from [analysis of N chapters / author definition]
- [Date] updated: [what changed]
```

---

## 5. Update Mode

When run on an existing style.md:
- Re-analyze recent chapters (last 5-10)
- Compare new metrics to existing fingerprint
- Flag drift: "Your average sentence length has increased from 12 to 16 words over the last 10 chapters"
- Ask: "Update the fingerprint to match current style, or flag the drift for review?"
- Update the changelog

---

## 6. Rules

- Always use actual numbers, not just categories — "12 words average" not "medium length"
- Always include the range (min/max) alongside averages
- For Mode A, always analyze at least 3 chapters — 1 chapter isn't enough for a reliable fingerprint
- For Mode B, always generate reasonable defaults for metrics the author can't quantify
- Always create per-character voice profiles for each POV character
- Always include a "target style" section — the fingerprint should capture both current and aspirational style
- Never overwrite an existing style.md without showing the diff first
