<!-- extracted from story-director/SKILL.md 2026-11-10 as score-response; rewritten 2026-11-12 — the scorer died, the author-grade loop is what remains -->

## The grade line + director-notes.md (the learning loop)

The chapter-gate verifies *correctness*; there is no engine-side
quality score. The only quality mark a chapter can carry is the
author's own letter grade — `story-bible/grades.md`, ladder
F < D < C < B < A < S < SS < SSS — author-issued, optional forever.
The engine never assigns a grade, never asks for one, never blocks
on one. Every director run loads `grades.md` (when it has rows) and
does two things with it:

1. **Acknowledge in provenance.** The brief's grade line reads
   `last author grade: B (ch.6)` or `ungraded`. A fresh grade since
   the last brief is acknowledged there — that is the whole response.
2. **One honest note when it lands low.** A grade ≤ C, or a ≥2-letter
   drop vs the previous graded chapter, earns one "why it landed
   there" note in director-notes — the director's honest read of the
   cause, cross-referenced with the prose-window's evidence.
   **No grade ever triggers rework, re-gates, or redo loops** — the
   author rules their own book.

**Maintain `story-bible/director-notes.md`** — the director's
private notebook (never presented in chat, never canon — its
working memory across runs). Append/refine, don't rewrite; every
entry dated. Three living sections:

```markdown
# Director's notebook — private working notes
## What works (the playbook)
- <date>: <pattern prescribed> → <effect observed> — e.g.
  "want landed by beat 2 in ch.5 → window flipped PROGRESSING"
## Grade/window trends
- ch1→chN author grades (when given) + prose-window verdicts
  (PROGRESSING/STALLING/DRIFTING) — which prescriptions moved the
  felt read vs which moved nothing
## Calibration
- <where my own read disagreed with the window's or the author's —
  and who was right when the next chapter landed>
```

The notebook is how prescriptions stop being guesses: over chapters
it accumulates the causal map of *what actually moves the read in
this novel* — which compensations worked, which mends changed
nothing, which weaknesses never respond to local fixes (those
escalate to skill-audit findings).

**Escalate recurring weakness.** The same window-flagged family
across **2+** chapters — or the same low-grade cause repeating — is
no longer a chapter problem: it's a pipeline problem. Name it in the
notes and route it (planner wave gap → skill-audit, writer step gap
→ skill-audit, checker's blind spot → checker-config amendment).
Every finding answers at filing time: *what does this change
permanently?* One-off → next-chapter constraint. Recurring execution
→ writer-skill amendment. Recurring design gap → planner-wave
amendment. Blind spot → checker-config/tool amendment. An unrouted
finding is a dropped ball.
