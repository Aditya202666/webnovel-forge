---
name: cohesion-check
description: >-
  The whole-chapter comprehension audit — reads a draft against the
  reader's accumulated model and hunts the C-1…C-12 cohesion classes
  (use-before-intro, premise-withheld, dangled speech-acts, unattached
  narration, cold topic-cuts, smuggled position-changes, unanchored
  eval-runs) that no line-level hunt can see. Runs inside chapter-gate
  as prose-integrity's Pass D; standalone "cohesion ch.N" runs use this
  file directly. Use for "check cohesion", "is the chapter readable",
  "whole-chapter audit".
---

# Cohesion Check — the chapter-scope pass

> Evidence: `optimization/engagement-rnd/07` — the author's live read of
> ch-001 run-2 (pull improved, comprehension taxed). The structural gap
> this file owns: **"story is not cohesive" is a whole-chapter verdict —
> no line-level hunt can carry it.** Canonical spec:
> `.devin/skills/_shared/cohesion-classes.md` — load it first; the class
> table, on-page signatures, and the marked-withhold adjudication rule
> all live there.

## Execution contract

Same contract as every gate checker (chapter-gate Step 2):

- **Cold context** — hostile fresh-eyes, no shared memory with the
  writer; writer declarations (`## introductions`, `## skeletons`) are
  allegations to diff against the prose, never evidence.
- **Findings file** — `work/chapters/ch-NNN/audit/cohesion.md`, schema
  `id | line#/span | verbatim quote | C-# | fix-direction` +
  `CHAPTER`/`BIBLE` tag. C-2 premise-withheld legitimately carries a
  span cite, not a line — the fault is an absence.
- **Dispositions** — FIXED / KEEP-with-reason / FALSE-POSITIVE-with-
  evidence. **The marked-withhold rule is the adjudicator:** an
  unmarked gap is a finding; a marked gap is mystery, not confusion.
  "Minor" is not a disposition; "deliberate" without the on-page mark
  is not KEEP.
- **Declared-vs-rendered** — diff the draft against its own
  `writer-runlog.md ## introductions` + `## skeletons`
  positions/perceiver rows: a declared intro that never landed, a
  position that moved without a transition, a perceiver-less paint
  block, an undeclared referent — all findings.

## The read

Two sweeps, different goggles:

1. **Referent walk** — track every `the <noun>` and in-world term
   forward: does each resolve from page-state within the armed
   `INTRO_WINDOW`? Track positions backward: does every body/prop's
   location chain hold?
2. **The tired-reader accrual** — read the whole chapter as a reader
   who reconstructs nothing: at each paragraph boundary ask what you
   actually hold — referent, position, condition, cause — and where
   the page gave it to you. The gaps between what you hold and what
   the page assumes = the C-class rows.
