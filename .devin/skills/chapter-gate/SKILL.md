---
name: chapter-gate
description: >-
  Master chapter-verification skill — the single entry point for ALL checks
  on a draft. Arms the gates from the novel's configs, runs the mechanical
  tool, fans every checker out to independent hostile fresh-eyes subagents,
  tallies findings into per-checker audit ledgers, drives fixes + a
  mandatory recheck loop, and delivers the consolidated verdict. Replaces
  chapter-writer invoking checkers directly (author-locked 2026-10-04).
  Use for "run all the checks", "gate ch.N", "check the chapter",
  "is ch.N clean", "chapter gate", "fresh-eyes pass".
---

# Chapter Gate — the master check

One door into every check. The writer never self-verifies: every checker
runs as a **separate subagent with fresh eyes and a hostile mind**, and
the gate itself is hostile — it re-derives a sample of every clean claim
before declaring done.

## Why this exists

The failure mode this kills: a chapter claimed PASS because the same
context that wrote it also checked it — alarms get rationed, notes get
trusted, and ~50 real faults ship. The gate's doctrine:

1. **Every checker is a subagent.** Cold context, no shared memory with
   the writer or with other checkers.
2. **Hostile mind.** Each checker's standing instruction: assume the
   draft is guilty; a PASS must name the hunt that failed to break it.
   Writer notes and prior PASSes are *allegations to verify*, never
   evidence.
3. **Every finding lands in a file.** `work/chapters/ch-NNN/audit/`
   holds one ledger per checker + a master TALLY. Nothing lives only
   in chat.
4. **Nothing is flag-only.** Every finding resolves to one of three
   dispositions — `FIXED`, `KEEP` (deliberate, with a reason), or
   `FALSE-POSITIVE` (named evidence of why the rule doesn't apply).
   An unresolved flag is a fix not yet done. "Minor" is not a
   disposition.
5. **Fixes are checked.** After fixes, every ledger row is re-verified
   and the edited regions are re-hunted for new introductions — by an
   agent that did not do the fixing.

## Step 0 — Arm the gates (before any checker runs)

**Canonical list:** `.devin/skills/_shared/load-index.md` §`chapter-gate`
(arming set) + the per-checker rows — each checker's load resolves
through its index row; a checker with a hardcoded list that disagrees
is a drift finding. `story-bible/index/INDEX.md` is the card registry
all checkers resolve citations through.

Read first — these decide which gates are armed:

- `story-bible/checker-config.md` — gate profile, waiver table
  (e.g., contractions), markup conventions, POV fences, banned shapes.
- `work/tools/checks.conf` — mechanical thresholds (template-resolved:
  `templates/<meta.md Template:>/checks.conf` + `checks.local.conf`
  overlay when `Template:` is set).
- `story-bible/style.md` — register corpus the checkers compare against
  (template-resolved — under `Template:` the novel file is a stub;
  follow it to `templates/<name>/style.md`).
- The target chapter's folder: `work/chapters/ch-NNN/` — plan.md,
  notes.md, loads-used, claims-ok, beats-ok, **engines.md** (the
  Step 0.9 scene-engine declaration), **render-pack.md** (the
  renderer's surface spec — present when the render part ran;
  its Touch-Manifest + sweep rows + inventions table are the
  declared-vs-rendered evidence checkers diff against; absent with no
  `PACK: none (author-waived, W-NN)` row in loads-used = a finding — an
  uncited waiver row is itself a finding under Waiver Discipline), **register-diff.md** (the
  Re-read 6 corpus side-by-side — mandatory where style.md cites a
  reference text; missing = a finding, and it means every corpus-
  register claim in notes.md is unverified), **rereads.md** (the
  Step 4.5 self-revision receipts — the mechanical gate FAILs its
  absence), **plan-self-audit.md** (the §5.4 hunt receipts, planned
  chapters). Missing artifacts are findings themselves.
- `story-bible/chapter-pipeline.md` — compliance report shape, if defined.

Produce an arming table in the tally: each checker, each sub-gate,
ON / OFF / AUTHOR-WAIVED (waiver rows carry the author-lock + date, so
a real ruling reads different from a stealth change). A gate that
can't run (missing tracker file) is a **finding**, not a skip.

**Config-drift check (mandatory — author-locked 2026-10-04):** the
arming table is only as honest as the files it was read from — and no
agent "remembers" what the config said last chapter. Before trusting
any arming, run `bash work/tools/gate-diff.sh` (novel-local; it diffs
`checker-config.md`, `style.md`, `checks.conf` against the frozen
copies in `story-bible/.gate-baseline/`). Any drift is a **finding
row** that must be dispositioned before the fan-out: confirmed author
ruling → `gate-diff.sh --accept` re-freezes the baseline with the
change; unreviewed change → the gate stops and reports. A quietly
edited config is how a stubborn flag gets "fixed" without fixing the
chapter — the diff is the memory that makes that impossible.

## Step 1 — Mechanical gate (the deterministic floor)

Run `bash work/tools/chapter-check.sh work/chapters/ch-NNN.txt` and save
the full output verbatim to `work/chapters/ch-NNN/audit/mechanical.txt`.

**Blind-pairs prep (CORPUS novels — added 2026-10-16, SI-10):** while
the mechanical gate runs, the gate-runner writes
`work/chapters/ch-NNN/blind-pairs.md` — 3–4 passage pairs, each one
draft passage vs one corpus passage matched by beat-class (one quiet
stretch, one spike beat, one dialogue exchange, +1 free choice),
comparable length, labels stripped, order randomized. The label key
sits in a `<!-- KEY -->` footer below an explicit do-not-read line —
the key is the gate-runner's, never the scorer's. No corpus armed =
write `BLIND: unanchored` and move on (the scorer files the gap, not
a pretend verdict).

Then **convert every advisory into a ledger row**: each `!` and `?`
line is a finding that must be dispositioned (verified-clean rows get
`KEEP — traced to <file>` with the trace written). A hard-gate FAIL
short-circuits to the fix phase — no subagents until the gates pass.

## Step 2 — Fan-out (all checkers in parallel, independent)

Spawn one subagent per checker. They run in parallel and **never see
each other's findings** — disagreement between checkers is signal, not
noise (a line one checker flags and another deliberately keeps gets
arbitrated, not averaged).

Checker subagents (each gets: the chapter path, the bible file list,
checker-config + checks.conf, and the hostile mandate — and **NOT** the
gate-runner's suspicions or other checkers' output):

| Checker | Finds-file | Hunts |
|---------|-----------|-------|
| consistency-check | `audit/consistency.md` | bible/tracker/claims-vs-page, clocks, quantities, registry-name leaks, knowledge limits, corpus register drift — **re-derive, don't trust**: open the corpus itself and set ≥3 draft lines beside it; the writer's register-diff.md is an allegation to spot-check, not evidence (CE-1/2/3/7/12/14 engine-fidelity — prose vs engines.md); **edge-state legality when a named edge-event runs** (RT-§ — bond promoted without credit, repaired edge missing its scar/flag, a betrayal species firing outside its preconditions) |
| dialogue-check | `audit/dialogue.md` | voice fingerprints, never-words, subtext, agenda collision, unsaid edges, delivery beats, register/class; **humor-lane + unit legality when comic dialogue runs** (CM-§ — the joke from the wrong lane, tsukkomi-boke circuit severed, wrong-foot lines that reveal nothing, talking-past coherence) |
| emotion-check | `audit/emotion.md` | depth/goal/age/POV-register/variety/restraint/glimpse axes, intensity floor, body-channel sourcing, concern-register fidelity (weight assigned matches the POV's own filing), **landing audit (CE-5/8/15)**; **edge-event landing rules when a named event fires** (RT-§ — reset-button fights, absorb-flat reveals, unearned secrets, underwritten forgiveness-decision, the confrontation's two-ledgers rule) |
| nitpicker | `audit/nitpick.md` | line-level: unclear referents, reader-model grounding (reference-before-gloss), list-frame membership, hard words, prop consistency, awkward mechanics, tics, clock crumbs, **composition faults (CE-4/6/9/10/11/13/16)**, **craft-file hunts (LC/PC/SC §-classes: filters, purge list, echoes, monotone, on-the-nose, status-flatness, talking-heads, scene-boundaries, description economy)**, **the comedy failure index when the chapter runs comic beats** (CM-§ joke-mechanics §D.6: explained-joke, early-punchline, over-returned gag, register-collapse, distance-dial slip, serial amnesia) — **report-only in gate mode** (no inline fixes under the gate) |
| pipeline-integrity | `audit/pipeline.md` | procedure: `.devin/skills/pipeline-integrity/SKILL.md` — loads-used vs claimed loads (incl. **corpus rows — a REGISTER LOAD claim with no corpus file in loads-used = the load never ran**; **director-brief + PLAN line present**), claims-ok completeness (every mechanical history-claim row present, every quote verbatim-real — C-10's phantom-quote fault), beats-ok existence, **engines.md presence + MANIFEST coverage + CONSTANTS block declared, register-diff.md presence + ≥3 verdict pairs**, sync-stamp rows actually in trackers, **audit-dir completeness (all mandatory checker files exist + non-empty), battery-status of every entity card the chapter touches** |

Conditional subagents:
- **refiner** — `audit/refiner.md` — when triggers fire: any checker found-and-fixed this chapter, phase-boundary chapter, every-4th-chapter standing sample, or author asks. Full fresh-eyes claim re-verification.
- **story-health** — `audit/health.md` — holistic pass after the ledger settles: relationship/plot/thread/emotional/foreshadow/pacing/world status + top-3 priorities. **Drift-gate trigger (mandatory check):** if the shipped chapter number equals the active phase doc's `**Halfway chapter:**` field (phase located via `chapter-pipeline.md`'s chapter→phase mapping), the story-health subagent ALSO runs drift-gate mode (`story-health/SKILL.md` §2h) — the trigger is the gate's job; nobody has to remember it.
- **bible-audit** — `story-bible/health-reports/bible-audit-<phaseNN>.md` — **phase-close trigger (mandatory check, added 2026-10-16):** if the shipped chapter is the active phase's LAST chapter (same chapter→phase mapping — the phase doc's chapter range end), spawn `bible-audit/SKILL.md` as an additional subagent: the reverse audit — living trackers re-derived against the shipped span's prose, tracker-side corrections dispositioned. Ledger rot is invisible to the forward checkers; this is the sweep that catches it before compaction bakes it. Its one-line summary lands in TALLY like the other checkers' (`bible-audit: N drift rows — <worst>`); the report itself lives in health-reports/, not audit/ — it's a bible artifact, not a chapter artifact.

Prompt contract for every checker subagent (state all of it):
- "You are a hostile auditor. Assume at least one fault exists; hunt
  until you find it or can name what you checked."
- "Every issue — however small — goes in the ledger file. Report
  verbatim; do not waive on severity."
- "Each row: `id | line# | verbatim quote | rule broken | fix-direction`."
- "Where a numbered rule applies, cite its ID in the rule column —
  `LE-#` (`prose-craft/line-energy.md`), `CE-#`
  (`narrative/composition-engine.md`), `LC-§` (`prose-craft/line-craft.md`),
  `PC-§` (`narrative/people-craft.md`), `SC-§` (`narrative/scene-craft.md`),
  `SL-§` (`narrative/serial-craft.md`), `CT-§` (`power-systems/
  conflict-taxonomy/` — the type entry's name), `RT-§`
  (`relationships/relationship-taxonomy/` — the event type +
  named rule), `CM-§` (`story-craft/comedy/` — the unit/lane/
  cadence rule), `OC-§` (`org-craft/` — added 2026-10-11: the
  domain file's failure mode or organ-system rule), or the
  checker-config gate
  name — findings route to named doctrine, not vibes. **An audit file
  whose fault-rows never attempt an ID where a numbered class plainly
  applies returns non-conformant** — re-run it; a checker that can't
  map its own findings to the doctrine isn't hunting the doctrine.
  **Conditional doctrine load:** when the chapter's plan/brief names
  an event-type, edge-event, comedic type, or org type/event, load
  the owning bank's entry — its preconditions and failure modes are
  the hunt-list for that chapter."
- "Borderline = FLAG (the author weighs it), never forgiveness."
- "Read the whole chapter fresh for every hunt pass — do not skim."
- "Distinguish text-faults (fix in chapter) from bible-faults
  (fix in trackers) — tag each row `CHAPTER` or `BIBLE`."

## Step 3 — Tally + arbitrate (`audit/TALLY.md`)

Merge all finding files into `audit/TALLY.md` with columns:
`id · checker · line · quote · finding · severity · disposition · fix/keep evidence`.

- **Dedupe** overlapping rows (same fault, two checkers = one row, two
  sources).
- **Arbitrate conflicts:** when checkers disagree on the same line,
  the FLAG stands by default — re-derive it against the spec file
  yourself; escalate to the author only when the spec genuinely permits
  both readings.
- **Citation conformance (added 2026-10-09):** a checker file whose
  findings carry zero `LE-#`/`CE-#`/`LC-§`/`PC-§`/`SC-§`/`SL-§`/gate-name
  citations where the classes plainly apply is non-conformant — send it
  back, don't merge uncited vibes into the ledger.
- **Hostile self-sample:** before trusting any checker's clean sweep,
  the gate-runner personally re-derives ≥20% of the claimed-clean rules
  (spot-verify against the text). A checker that reports zero findings
  in a domain where the gate's own sample finds faults gets its whole
  file re-run.

## Step 4 — Fix phase

Apply every `FIXED`-destined row (chapter fixes via the editor skill's
systematic rules — plot preserved, prose repaired; bible fixes in the
tracker that owns the claim). The fixer updates the ledger row:
`status: FIXED · new text: <quote>`. Fixer ≠ the agent that filed the
finding.

`KEEP` rows carry a written reason ("deliberate: <why>") and the
gate-runner's sign-off. `FALSE-POSITIVE` rows carry the named evidence
of why the rule doesn't apply — and get re-argued at recheck, because
FP claims are allegations too.

New canon introduced by a fix (a name, a history detail, a number)
goes to the owning bible file in the same pass — an unlogged fix is
tomorrow's consistency fault.

## Step 5 — Recheck loop (mandatory, non-negotiable)

After fixes:

1. **Verify** — every `FIXED` row re-checked against current text;
   every `KEEP`/`FALSE-POSITIVE` row re-argued. Run by an agent that
   did not apply the fixes.
2. **Regress** — re-run `chapter-check.sh`; **re-hunt every fix
   region fresh — the ±15-line window around each `FIXED` row, all
   check types** (register shapes, prop/continuity, grammar,
   composition CE-#, quota re-measure) — never just the diff. Repairs
   breed adjacency collisions the diff can't see (ch-1's duplicated
   line was the fix's own fault; ch-2's CS-18 fix introduced a banned
   register shape no diff-check caught; ch-7's refiner filed
   shape/shape echoes created by the repair). Counts and claimed
   quotas inside a touched window get **re-measured, never
   re-claimed** — a "still 1" restated from the fixer's notes is an
   allegation. If >30% of lines changed, the nitpicker re-reads the
   whole chapter.
3. **Ledger append** — a `## Recheck R<n>` section in each audit file
   recording per-row verdicts + any new rows found.

Loop until a full pass produces **zero new findings and zero
regressions**. Cap at 3 iterations — if the chapter still isn't clean,
stop and escalate to the author with the remaining rows.

## Step 6 — Deliver the consolidated report

Paste in chat: arming table → per-checker verdict with find/fix/keep/FP
counts → the surviving open items (author decisions only) → final
verdict: **SHIPS** / **NEEDS AUTHOR RULING** / **NEEDS REVISION**.

A gate PASS means: *every armed check ran, every finding was
dispositioned, and the recheck came back clean* — not "no faults were
found." Report it that way.

**Escape log (mandatory — locked 2026-10-05):** every fault that escapes
the gate — surfaces to the author, at recheck, or post-delivery — gets
classified in the TALLY and appended as a named hunt to the skill or
checker-config that owns it. A gate that doesn't learn from its escapes
keeps re-missing the same axis.

## Step 7 — Handoff (auto, locked 2026-10-08; scorer inserted 2026-10-08)

When the chapter counts as done (clean recheck), the chain runs in
order:

1. **story-scorer** (`.devin/skills/story-scorer/SKILL.md`) — a
   fresh-eyes subagent reads the whole chapter and files
   `work/chapters/ch-NNN/score.md` (the /100 judgement + weakest-3);
   at a phase close it also runs phase mode
   (`story-bible/scores/phase-NN.md`). The gate asked "is it broken" —
   the scorer asks "how good is it." **After the scorer files, the
   gate-runner appends the blind-pairs reveal** (SI-10): open the
   `<!-- KEY -->` footer in `blind-pairs.md`, score the scorer's
   pair-verdicts against it, and append `BLIND: draft won N/M —
   <classes lost>` to score.md's Calibration block + a row in
   `story-bible/scores/first-pass-log.md`. Corpus-side wins carry
   LOSS-ITEMIZATION-style rows naming what the corpus passage did
   that ours didn't.
2. **story-director** (`.devin/skills/story-director/SKILL.md`) —
   reads the score file into its State read, dispositions the weak
   fronts in the brief, updates its private `director-notes.md`
   playbook, and files `story-bible/director-brief.md` for the next
   chapter, which chapter-planner requires before Wave 0.

A chapter isn't fully shipped until its score and its successor's
brief exist — and the gate **verifies both files before declaring the
chain complete**: `work/chapters/ch-NNN/score.md` non-empty with the
weakest-3 named, and `story-bible/director-brief.md` re-filed with a
date/scope covering ch.N+1. **Plus (added 2026-10-11):** if score.md
carries `DECISION-EDGE`, `work/chapters/ch-NNN/score-second.md` must
exist — agreement validates the total; >±5 divergence = `DISPUTED`
and the author rules before the chain closes. And
`story-bible/scores/first-pass-log.md` must carry this chapter's row
(the survivorship ledger — a missing row is a dropped step, same
class as a missing sync-stamp). A missing score, second-verdict,
ledger row, or a stale brief = the chain didn't run — fire it, don't
hand off without it.

**The chain ends at the filed brief (author-locked 2026-10-14 —
pipeline parts):** gate → scorer → director is ONE automatic part
(Closeout); what follows it — chapter-planner — is a *new* part that
runs only on the author's go. The director's own ask-first handoff
(Presenting step 5) owns that ask; the gate never chains past the
brief.
