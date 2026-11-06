You are redesigning a webnovel-production system that works but has grown
by accretion into something bloated. "It works" is not evidence it's good —
every fault the system ever escaped became a new layer, and nothing was
ever removed. Two goals, both non-negotiable:

  GOAL 1 — SPEED: chapter production under 30 minutes.
  GOAL 2 — ENGAGEMENT: chapters readers actually want to read —
  pull-dense, paced, voice-true, serialized-hook-strong. Canon-clean
  but boring is a failure the current system can produce silently.

Your job: question the foundation itself, design v2.0, then rebuild it
one skill at a time.

THE SYSTEM (read before judging)
- Repo: ~/aditya/Projects/webnovel-forge — ~58 markdown skills + ~8 bash
  tools driving a 4-part pipeline: Direction → Planning → Drafting →
  Closeout (gate + scorer).
- Product: ~3k-word chapters with canon continuity protected via trackers,
  receipts, mechanical gates, and hostile fresh-eyes checker subagents.
- Per-chapter cost today: ~2-4.5 hours.

MEASURED EVIDENCE (already gathered — ground truth, not vibes)
- ch-009: ~2h15 · ch-010 (boundary): ~4.5h
- ~34 files / ~426KB of meta-artifacts per ~23KB chapter (18× overhead)
- Hostile review IS proven for CORRECTNESS: ~679 faults fixed / 10 chapters,
  ~6% FP, ~0 shipped-prose escapes — question WHICH layers earn their cost
- Finding trend: ~136 → ~57/chapter as mechanical checks front-loaded
- ENGAGEMENT evidence is THIN: the scorer is a self-referential tripwire,
  not reader-truth; reader-signal.md exists but is unproven; nothing
  measures whether a chapter was actually engaging
- Per-chapter audit trail in work/chapters/ch-NNN/audit/ + TALLY.md
- tools/chapter-cost.sh measures per-phase wall-time

YOUR MISSION — three phases, strict order

PHASE 1 — HOSTILE FOUNDATION AUDIT (no code changes)
For EVERY skill and tool, answer with file:line evidence:
  What fault-class does this exist to prevent? When did it last fire?
  What would break if it died? What does it cost (lines, loads, wall-time,
  author-prompts)? AND: does this layer produce ENGAGEMENT or only
  CONFORMANCE — does it make the chapter better to read, or just
  safer to ship?
Verdict per item: KEEP / MERGE / DEMOTE / KILL — cited to numbers.
Question the axioms, not just the parts:
  Do trackers need to be files? Do checkers need to be subagents?
  Does the writer need 15 loads? Is the part-boundary itself the bloat?
  Which layers manufacture engagement (engine pull-fields, voice doctrine,
  pacing rules) vs which only police conformance — and what's the ratio?
  What SHOULD carry the engagement signal — the plan's pull-map, the
  scorer, a reader-model pass, actual reader feedback?

PHASE 2 — v2.0 ARCHITECTURE DESIGN
One design doc covering BOTH goals:
  SPEED: minimal pipeline that still protects canon; per-chapter artifact
  set; load model; checker model; author-interaction points. THE <30min
  BUDGET MUST BE ALLOCATED — minutes per chapter with a stated mechanism
  for each saving (parallel checkers, pins, batched contexts, single-pass
  draft — mechanism, not aspiration). If a phase can't fit, then re-design
  with measured data.
  ENGAGEMENT: where engagement gets DESIGNED (plan pull-map? engine
  QUESTION rows? voice spec?), where it gets VERIFIED (scorer? reader-
  model? reader-signal.md? what counts as evidence a chapter worked —
  and is any of it real or all self-assessment?), and which skills own
  the craft doctrine (pull/pacing/hooks/voice) vs process machinery.
  If engagement currently has no honest measurement, design the smallest
  real signal — don't fake one.
  DESIGN: After designing the architecture, create a detailed plan for the system, and how it will be changed. Current state should be documented in the design doc. A design should be created from scratch, not modified from the existing system. Design should be comprehensive and cover all aspects of the system. 

PHASE 3 — REBUILD ONE SKILL AT A TIME (strictly sequential)
Highest-cost first → replan against v2.0 → smallest change → test →
measure delta → commit → next. Never two skills at once.

HARD RULES
- Canon-safety AND engagement AND speed are all non-negotiable — a system that
  ships canon-perfect boring chapters in 20min fails. A system that
  ships engaging chapters with canon drift fails equally.
- Keep what evidence proves earns its cost; kill what exists by accretion.
- Every kill cites evidence: dead code, unfired trigger, duplicated check.
- Mechanical-enforceable vs literary-judgment stays separate — a gate
  enforces contracts; it never judges prose. But be honest about WHERE
  judgment lives in v2.0 — if engagement can't be gated mechanically,
  design the honest advisory/tripwire, don't pretend a gate.
- No speculative rewrites; measure the delta after every change
  (wall-time, file-count, load-size, findings caught, pull-density).
- Selftest stays green; every killed check gets a fixture or a
  deletion-proof. Commit each skill separately.
- One live novel is mid-production (ch-010 done, ch-011 next) — the
  migration runs on the empty novel first or between chapters.

FAILURE MODES TO AVOID (name them in your report)
- Rubber-stamp: accepting the current architecture because it produces
  results. Results ≠ efficiency — the 18× overhead is the crime scene.
- Burn-down: killing layers without checking what fired them.
- Conformance-capture: rebuilding a system that's great at process
  and blind to whether readers care. If the v2.0 design's engagement
  layer is just "the scorer," it has learned nothing.

START: read AGENTS.md + forge/SKILL.md + the ROI evidence; run
tools/chapter-cost.sh on all chapters; then write Phase 1. Report as:
foundation audit → v2.0 design → approval → per-skill rebuild log.
No code until Phase 1+2 are written and approved.