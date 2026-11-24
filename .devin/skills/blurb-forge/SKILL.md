---
name: blurb-forge
description: >
  Forge the novel's packaging surface — title, tagline, blurb/synopsis, and
  the per-platform variants (Royal Road / KU / Webnovel) — as ONE conversion
  unit. Also distills the story's promise statement: the north star every
  chapter must deliver on, consumed by the opening module, chapter-drafter,
  and story-health.
  Use for "blurb", "synopsis", "pitch", "story description", "novel
  description", "tagline", "title", "novel name", "book description",
  "story promise", "blurb forge", "packaging".
---

> **Reference library — MANDATORY loads (not advisory):**
> - `reference-library/marketing/blurb-craft.md` — the pitch doctrine,
>   platform conventions, failure modes, formulas, the 14-gate battery.
> - `reference-library/marketing/title-craft.md` — the title taxonomy,
>   platform title conventions, signal words, the 8-gate title battery.
> Options are generated FROM these docs, not improvised.

# Blurb Forge — the packaging skill

> **Novel root:** all `story-bible/`, `work/`, and `exports/` paths are
> **Load (canonical):** `.devin/skills/_shared/load-index.md` §forges —
> director-brief directive + meta + the owning-category index
> (`story-bible/index/<category>.md`) for sibling texture +
> collision-free naming. **Index row at lock (mandatory):** the output
> card/file appends `| <path> | <name> | <status> | <class/scope> |`
> to its category index — the creation audit verifies the row exists
> before any LOCKED flip.
> relative to the active novel in `novels/<slug>/` (pointer:
> `webnovel-forge/.active-novel`).

You forge the whole packaging surface — **title + tagline + blurb +
platform variants** — because the reader meets them as ONE conversion
unit read in ~3 seconds (title-craft §0). The blurb is also the story's
**promise**: every chapter either delivers on it or breaks it. The locked
package becomes the north star that the opening module, chapter-drafter,
and story-health check against.

**Generation discipline (author-locked 2026-10-07; extended):** every wave
presents options the author picks/mixes — the planner pattern applies.
Options vary on **angle**, not word-swaps: title candidates span distinct
structure patterns; blurb drafts span distinct hook-angles (curiosity /
stakes-fear / desire / irony / voice). Every option is a *full artifact in
the novel's voice* — never a description of one. When options collapse to
tonal variants of the same pitch, STOP and re-derive on a different angle.

## 0. Inputs (mandatory load — before Wave 1)

- `marketing/blurb-craft.md` + `marketing/title-craft.md` (the doctrine)
- `story-bible/meta.md` — genre, subgenre, target reader (ask if missing)
- The protagonist card — name, defining trait, voice
- **The engine** — what generates chapters (system / revenge / mystery /
  relationship): this is what the blurb sells
- The wound / inciting incident — what breaks the status quo
- **Platform target** — ask: Royal Road / Amazon KU / Webnovel / Wattpad /
  all-of. Conventions differ hard (blurb-craft §4): RR needs bracket
  tags + schedule line; KU needs comp + subtitle SEO + CTA.
- **Comparable titles** (optional — calibrates tone + tags)
- **If chapters exist:** read 2–3 for voice-matching + mine one resonant
  line as hook-quote material (blurb-craft §6 echo rule)

## 1. Wave 1 — TITLE candidates

Run the title generation method (title-craft §8): premise nouns → engine
name → character label → premise-sentence → X-of-Y (concrete elements
only) → platform split. Produce **≥5 candidates spanning ≥3 structure
patterns**, each presented as:

```
(a) [Title] — pattern: [which of the 8] | signals: [what it tells the
    reader] | acro: [natural abbreviation]
```

With the marked recommendation + one line of why. Author picks / mixes /
requests more.

## 2. Wave 2 — TITLE GATE

Run the title battery on the pick (title-craft §9 — T1 say-it, T2
google-ability, T3 genre-signal, T4 premise-presence, T5 cliché-lint,
T6 chain-coherence, T7 series-scalability, T8 acronym). Each gate gets a
verdict + one-line evidence. **Failures loop back to Wave 1** with the
failed gate named — no "close enough" titles.

## 3. Wave 3 — HOOK LINE

Present 3–5 first-line candidates on **distinct angles** (curiosity /
stakes-fear / desire / irony / character-voice), each ≤25 words, each
story-specific (fails the "could this open any other book?" test). The
hook is the only line guaranteed read — it does the scroll-test alone.

## 4. Wave 4 — FULL BLURB drafts

Present 3 complete blurbs (100–200 words each) on **distinct named
structures** — e.g., Cunniffe spine / the Pivot / the Voice / question-
hook / stake-stack (blurb-craft §6 list). Each option carries its
structure name + hook angle. All in the novel's voice — a LitRPG blurb
reads different from a cozy one (voice fingerprint, B10).

Generation rules enforced in every draft:
- five-beat spine: hook → setup (MC in a clause) → disruption (pivot
  conjunction) → stakes → kicker open loop
- act-one boundary: nothing past ~25–33% of the book
- ≤3 named characters; ≤1 invented proper noun; zero unexplained jargon
- zero cliché-opener hits (the §5 failure list)
- paragraphs ≤3 sentences; short enough to skim on a phone

## 5. Wave 5 — PLATFORM ASSEMBLY

Assemble the locked blurb into the platform package (blurb-craft §4):

- **Royal Road:** bracketed genre tag in the title line `[Genre • Trope]`;
  hook bolded and standalone; whole hook + MC + trope signal inside the
  ~120-word fold; optional "What to expect" bullets ONLY if concrete
  (`🚫 No harem`, never self-praise); update-schedule line; Patreon CTA.
- **Amazon KU:** `Main: A [Genre] [Subgenre] (Series Book 1)` subtitle;
  comp-title line ("for fans of X" — vibes, not recipes, ≤5 years old,
  not mega-untouchable); series-position line; "scroll up" CTA. Never a
  formulaic `[Adj] [Class] in a [Setting]` main title — that's a known
  AI-slop marker.
- **Webnovel/Tapas/Wattpad:** trope-led logline (`In this [trope], [MC]
  must [goal]…`), 50–120 words, cadence line.
- **Always:** tagline ≤15 words (the irony/contradiction/image form);
  50-word short blurb; the searchable tags list from the subgenre's
  signal words (title-craft §6 table — searched, not aspirational).

## 6. Wave 6 — BLURB GATE

Run the 14-gate battery on the assembled package (blurb-craft §7 —
B1–B14: hook / fold / GMCS / jargon / length / spoiler / signal / barb /
cliché-lint / voice-fingerprint / cast-budget / rhythm / variant-coverage
/ contract-audit). Verdict + evidence per gate. **Failures loop to the
owning wave** (hook gates → Wave 3; structure gates → Wave 4; platform
gates → Wave 5) with the diagnosis named.

Then the **packaging chain check** — read title → tagline → blurb → the
chapter-1 opening as one chain: each element must fulfill the previous
element's implied promise (title-craft T6 + the Same-Promise rule).
Mismatch = repackage, never rewrite the book to fit the marketing.

## 7. Lock

Assemble the full package in chat → author confirms → write
`story-bible/blurb.md`:

```markdown
# [Title]

**Subtitle (platform):** [...]
**Tagline:** [≤15 words]
**Status:** canon-pending — [date] (flips to LOCKED when all batteries
pass + author confirms)
**Waves run:** title → title-gate → hook → blurb-drafts → platform-assembly → blurb-gate
**Battery:** title T1–T8 [PASS — date] · blurb B1–B14 [PASS — date] ·
packaging-chain [PASS — date]
**Library refs:** [reference-library entries consulted — files +
sections — or `none stocked for <class>`]
**Platform targets:** [...]

## Blurb (platform-neutral master)
[the pitch]

## Platform variants
### Royal Road
[title line w/ brackets + blurb + expect-bullets + schedule line]
### Amazon KU
[full title:subtitle + blurb + comp line + CTA]
### Webnovel / Tapas
[logline + short blurb + tags]

## Tags
[searchable tag list]

## Rejected options (record — why each lost)
| option | wave | why rejected |
```

## 8. The Promise extraction

After lock, distill the promise into `meta.md`:

```markdown
## Story Promise
- Experience promised: [what the reader will feel]
- Reader: [who this is for]
- Engine: [what generates the story]
- Core pleasure: [the hit the reader came for]
- Delivery cadence: [how often the core pleasure must hit]
- Packaging contract: [every promise the packaging makes — tags, comps,
  expect-bullets — each with its chapter-evidence deadline]
```

Consumers:
- **Opening module (chapter-planner's Opening wave)** — the opening must
  deliver a taste of the core pleasure
- **chapter-drafter** — chapters are checked against the delivery cadence
- **story-health** — "is the story still delivering its promise?" is a
  core health metric
- **arc-planner §5 (closure gate)** — each arc should advance the
  promise, not just the plot
- **pipeline-integrity H9-adjacent** — the contract audit can be re-run
  at chapter gates: any packaging promise without chapter evidence inside
  ~10 chapters is a betrayal-risk flag for story-health

## 9. Chaining

After the package is forged:
- "Write the opening?" → chapter-planner Opening wave → chapter-drafter
  (the opening must cash the blurb's promise)
- "Define the target reader?" → refine the promise's reader section
- "Plan arc 1?" → arc-planner (the arc must serve the promise)
- "Check an existing chapter against the promise?" → story-health
- "Retitle / reblurb after feedback?" → re-run Waves 1–6; serial pages
  are editable — iteration on Rising-Stars evidence is normal practice
  (title-craft §1 P9)
