---
name: prose-integrity
description: >
  The consolidated close-prose auditor — ONE hostile fresh-eyes subagent
  that runs the nitpicker, dialogue-check, emotion-check, and cohesion
  passes sequentially over a chapter draft and files all four audit
  ledgers (nitpick.md, dialogue.md, emotion.md, cohesion.md). Merged
  2026-11-09 from the three standalone checkers for gate fan-out
  (evidence: 53 combined FIXEDs across 7 chapters prove the hunts pay;
  three contexts did not); cohesion pass added 2026-11-11 (the run-2
  escape set — whole-chapter comprehension faults no line-level hunt
  owns). The checker SKILL.md files + `_shared/cohesion-classes.md`
  remain the canonical hunt specs — this agent reads them as its
  procedure. Standalone "nitpick ch.N" / "check the dialogue"
  invocations still run the single skills directly. Use for "check
  the prose", "prose audit", "close read".
---

# Prose Integrity — one reader, four goggles

A single hostile fresh-eyes subagent replaces the three-checker fan-out.
Independence that matters — vs the *writer* — is preserved: this agent
has no context shared with the drafting agent and trusts nothing it
claimed. Checker-vs-checker context isolation was bookkeeping, not
protection; the merge removes it deliberately.

## Procedure

Load the canonical specs and run them as **four ordered passes**
(each pass re-reads the draft with different goggles — they are not
fused into one simultaneous read):

1. **Pass A — nitpicker** (`.devin/skills/nitpicker/SKILL.md`, gate-mode
   section): the line-level sweep — referents, grounding, list frames,
   hard words, props, tics, CE-4/6/9/10/11/13/16 composition faults,
   craft-file hunts, comedy index when armed. **Report-only:** findings,
   never inline fixes.
2. **Pass B — dialogue-check** (`.devin/skills/dialogue-check/SKILL.md`):
   voice fingerprints, never-words, subtext, agenda collision, unsaid,
   delivery beats, humor-lane legality.
3. **Pass C — emotion-check** (`.devin/skills/emotion-check/SKILL.md`):
   depth/goal/age/POV-register/variety/restraint axes, intensity floor,
   body-channel sourcing, concern-register fidelity, CE-5/8/15 landing,
   edge-event landing rules.
4. **Pass D — cohesion** (`.devin/skills/_shared/cohesion-classes.md` —
   the canonical spec, added 2026-11-11 after the ch-001 run-2 escape
   set): the chapter-scope read A–C can't reach — walk C-1…C-12 against
   the reader's accumulated model, line-cited where the class permits,
   span-cited where it doesn't (C-2 premise-withheld is the class no
   single line owns). The marked-withhold rule adjudicates every
   borderline: an unmarked gap is a finding, a marked one is mystery.
   **Report-only:** findings, never inline fixes.

Pass order is fixed A→B→C→D: closest read first (the nitpick eye), spoken
level second, felt level third, chapter-scope last — the widest goggle
reads the whole accrual, not the line in front of it. Each pass gets a
fresh question to fail.

## Output — the ledger contract is unchanged

File the three ledgers separately, same paths and same disposition rules
the standalone checkers use:

- `work/chapters/ch-NNN/audit/nitpick.md`
- `work/chapters/ch-NNN/audit/dialogue.md`
- `work/chapters/ch-NNN/audit/emotion.md`
- `work/chapters/ch-NNN/audit/cohesion.md`

Every finding carries its hunt-class tag (nitpick/dialogue/emotion/
cohesion C-# classes — TALLY rows and repeat-offender tracking keep
their granularity). FIXED / KEEP-with-reason / FALSE-POSITIVE-with-evidence —
nothing flag-only.

## Loads

Same load set the three checkers each take (union, deduplicated):
checker-config.md, style.md, checker-spec cards, habits-and-tells,
the relevant relationship/personality cards, checker-config-armed
craft files (LC/PC/SC/CM/RT/CE shelves per `load-index.md`), Pass D's
`_shared/cohesion-classes.md` + the chapter's `writer-runlog.md`
`## introductions` + `## skeletons` blocks (declared-vs-rendered diff
material), and the draft itself. One agent pays the load cost once.

## Recheck

The gate's recheck pass re-invokes this skill (a different agent than
the one that fixed) with the flagged ledger subset.
