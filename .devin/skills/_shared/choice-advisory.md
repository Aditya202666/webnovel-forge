# The Choice Advisory — shared protocol (author-locked 2026-10-16)

Every wave, option-set, and escalation presented to the author carries
an **ADVISORY block** — an independent verdict produced by an agent
that **did not generate the options**. The author still rules every
pick; the advisory removes the blindness, never the authority.

## Why this exists

The wave system was designed to inject taste into direction selection
— but the recommendation that rides each wave is written by the same
hand that wrote the options. A generator marking its own favorite is
a seller rating its own goods. Under an inexperienced author every
pick resolves to "whatever was recommended," which means the recommender
must not share the generator's context, assumptions, or stakes.

## The rule

**Generator ≠ advisor.** When a skill presents options:

1. The owning skill generates the option set exactly as before
   (3–5 options, differentiated on the wave's axis).
2. Before the wave is presented, spawn a **fresh-eyes advisory
   subagent** — cold context, no shared memory with the generator,
   never shown the generator's own lean.
3. The advisor loads: `contract.md` (the promise the option must pay)
   · `director-brief.md` / `director-state.md` (the prescription the
   option serves) · `prose-window.md` (what the prose is actually
   doing — sameness flags bind option selection) · the tracker rows
   the wave touches · the owning doctrine file when one exists
   (event-bank entries, arc-shapes, pace-craft — the wave's own law).
4. The advisor returns the block below. The wave presents **options
   + advisory together**; the author's pick and whether it followed
   the advisory record in the locked artifact (chapter-spec.md wave log,
   phase doc, series plan — whatever the skill locks).

## The block

```
ADVISORY — <wave name> (fresh-eyes, did not generate these options)
  RECOMMENDED: <option> — <one line: what evidence the pick cites>
  PER-OPTION: <each option gets one line — what it buys, what it costs>
  THE CASE AGAINST: <the strongest argument the recommendation is wrong>
  EVIDENCE: <the tracker rows / window flags / contract rows cited>
```

An advisory that recommends without naming the case against itself is
a failed advisory — the counter-argument is the product; the pick is
the summary. A wave where the advisor returns "no honest case against"
is named as such (uniform-evidence verdicts are signal, not a waived
step).

## Scope

- **Mandatory on:** every wave in chapter-planner, phase-planner,
  arc-planner, series-planner; every dimension wave in the creation
  forges (character/location/org/item/ability/creature/power-system/
  world/theme/blurb/backstory/personality/voice/relationship); every
  author-escalation (`NEEDS AUTHOR RULING`, plan-gap stops, image-test
  waivers, DISPUTED scores, design-gate verdicts); every pipeline-part
  ask ("Plan the chapter?" carries an advisory on what deferring costs).
- **Batching (the micro-wave exception):** chained micro-waves —
  chapter-planner's beat-by-beat chain — may take **one advisory call
  per presented wave-set**, covering the options just offered. The
  anchor wave, the Engine Pass, the ending wave, and any wave where
  the advisor's pick contradicts the presenting skill's own lean
  always run individually.
- **Cost rule:** the advisory is a read-only subagent; it never edits
  files, never sees the generator's recommendation, and never blocks
  the author's clock — its output is one block, not a gate.

## Receipts

The locked artifact records, per wave: the pick + `advisory: followed /
declined (<why>)`. A wave log with no advisory disposition is the same
failure class as a `used-at` row with no depth — ceremonial process.
pipeline-integrity spot-checks the chain: the advisory must postdate
the options it judged.
