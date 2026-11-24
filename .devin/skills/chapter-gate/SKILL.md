---
name: chapter-gate
description: >-
  Master chapter-verification skill — the single entry point for ALL checks
  on a draft. Arms the gates from the novel's configs, runs the mechanical
  tool, fans every checker out to independent hostile fresh-eyes subagents,
  tallies findings into per-checker audit ledgers, drives fixes + a
  mandatory recheck loop, and delivers the consolidated verdict. Replaces
  chapter-drafter invoking checkers directly (author-locked 2026-10-04).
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
   holds the scratch ledgers through the loop (one per checker + the
   TALLY); at delivery they consolidate into the shipped
   `work/chapters/ch-NNN/audit.md` — `## TALLY` first, then `## mechanical`,
   then one `## <checker>` section per ledger, and audit/ is removed
   (consolidated 2026-11-10: 8–13 files → one ledger). Nothing lives only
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
- The target chapter's folder: `work/chapters/ch-NNN/` — chapter-spec.md
  (ONE merged spec — the plan + the Step 0.9 scene-engine
  declarations incl. their PAINT/BLOCKING/STATES/DISPLAYS surface rows;
  the `## Scene Engines` cards are the declared-vs-rendered evidence
  checkers diff against — absent = a finding unless the chapter is
  planless-waived `PLAN: none (author-waived, W-NN)` in loads-used), writer-runlog.md, loads-used, **register-diff.md** (the
  Re-read 6 corpus side-by-side — mandatory where style.md cites a
  reference text; missing = a finding, and it means every corpus-
  register claim in writer-runlog.md is unverified), **writer-runlog.md** (the
  Step 4.5 self-revision receipts — the mechanical gate FAILs its
  absence), **plan-notes.md** (the §5.4 hunt receipts, planned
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

**The demotion rule (2026-11-10 — check-accumulation discipline):**
every new gate-row is a tax on every future chapter. A finding-class
that produces **zero rows for 3 consecutive gated chapters** demotes
into `draft-check.sh` (the writer's pre-pass owns it; the gate row
silences-but-arms — a single violation re-arms it at full weight).
Rows are added on evidence, removed on evidence — the gate's own
finding-count is the metric, not the checklist's length.

## Step 2 — Fan-out (independent hostile subagents)

**The check-bundle (v2.0, 2026-11-11):** before the fan-out, the
gate-runner emits `work/chapters/ch-NNN/check-bundle.md` — the pinned
load manifest: chapter-spec.md + canon-pins.md + the draft + the armed
config rows + the prior chapter's `audit.md` tail + the tracker
sections the spec's `## touched-files` row names. Each checker loads
the bundle's set and **resolves-on-cite** — a thin pin opens the owning
tracker section (cited in its ledger); the full ledgers are never
pre-loaded whole. A starving-bundle pattern (repeated resolves past the
manifest) is itself a ledger row — the bundle under-delivered.

Spawn one subagent per checker **role** — consistency-check,
prose-integrity, pipeline-integrity. They run in parallel and **never
see each other's findings** — disagreement between checkers is signal,
not noise (a line one flags and another deliberately keeps gets
arbitrated, not averaged). prose-integrity internally runs three
ordered passes (nitpick→dialogue→emotion — consolidated 2026-11-09);
its three ledgers keep the per-hunt granularity the TALLY consumes.

Checker subagents (each gets: the chapter path, the bible file list,
checker-config + checks.conf, and the hostile mandate — and **NOT** the
gate-runner's suspicions or other checkers' output):

| Checker | Finds-file | Hunts |
|---------|-----------|-------|
| consistency-check | `audit/consistency.md` | bible/tracker/claims-vs-page, clocks, quantities, registry-name leaks, knowledge limits, corpus register drift — **re-derive, don't trust**: open the corpus itself and set ≥3 draft lines beside it; the writer's register-diff.md is an allegation to spot-check, not evidence (CE-1/2/3/7/12/14 engine-fidelity — prose vs chapter-spec.md); **edge-state legality when a named edge-event runs** (RT-§ — bond promoted without credit, repaired edge missing its scar/flag, a betrayal species firing outside its preconditions) |
| prose-integrity | `audit/nitpick.md` + `audit/dialogue.md` + `audit/emotion.md` + `audit/cohesion.md` | ONE hostile close-reader running the nitpicker → dialogue-check → emotion-check → cohesion passes in order (`.devin/skills/prose-integrity/SKILL.md`; the three checker SKILL.mds + `_shared/cohesion-classes.md` remain the canonical hunt specs): line-level faults + CE-4/6/9/10/11/13/16 + LC/PC/SC/CM hunts · voice fingerprints/never-words/subtext/agenda-collision/unsaid/delivery/humor-lane · depth/goal/age/POV-register/variety/restraint axes + intensity floor + body-channel sourcing + CE-5/8/15 landing + edge-event landing rules + **cohesion (Pass D, added 2026-11-11):** C-1…C-12 against the reader's accumulated model — use-before-intro, premise-withheld, dangled speech-acts, unattached narration, cold topic-cuts, smuggled position-changes; the marked-withhold rule adjudicates (unmarked gap = finding, marked gap = mystery) — plus declared-vs-rendered diff vs `## introductions`/`## skeletons` + **pull-manifest delivery (v2.0):** every `## Pull manifest` row in the spec → landed / cut-dispositioned — a pull declared-but-not-landed is a finding (conformance to the pull-plan; felt-success stays with the scorer/window/author, never this row). **Report-only in gate mode** — files all four ledgers (merged 2026-11-09: 53 combined FIXEDs in 7 chapters prove the hunts; three contexts did not add protection — checker independence vs the *writer* is what matters) |
| pipeline-integrity | `audit/pipeline.md` | procedure: `.devin/skills/pipeline-integrity/SKILL.md` — loads-used vs claimed loads (incl. **corpus rows — a REGISTER LOAD claim with no corpus file in loads-used = the load never ran**; **director-brief + PLAN line present**), writer-runlog.md completeness (every mechanical history-claim row present, every quote verbatim-real — C-10's phantom-quote fault), `## beats` receipt existence, **chapter-spec.md presence + MANIFEST coverage + CONSTANTS block declared, register-diff.md presence + ≥3 verdict pairs**, sync-stamp rows actually in trackers, **audit completeness (every mandatory checker has a `## <c>` section in audit.md or an audit/<c>.md file — H7), battery-status of every entity card the chapter touches** |

Conditional subagents:
- **refiner** — `audit/refiner.md` — **boundary-gated (2026-11-10):** fires on triggers only: phase-boundary chapter, every-4th-chapter standing sample, or the author asks. (The "any checker found-and-fixed" trigger retired — it fired on every gated chapter and duplicated what the recheck loop already re-verifies.) Full fresh-eyes claim re-verification when it does run.
- **story-health** — `audit/health.md` — **boundary-gated (2026-11-09):** no longer a routine every-chapter tail — the routine holistic pass produced ~0.7 FIXEDs/chapter while a holistic read costs a full context. It fires ONLY on triggers: (a) the shipped chapter is the active phase's LAST chapter (same mapping bible-audit uses — fires together), (b) the shipped chapter number equals the phase doc's `**Halfway chapter:**` field → drift-gate mode (`story-health/SKILL.md` §2h), (c) the author asks. On a triggered run it files the holistic pass plus top-3 priorities.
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

## Step 3 — Tally + arbitrate (the gate ledger)

Merge all finding files into the gate ledger — `audit.md`'s
`## TALLY` section (top) as the working ledger through the loop;
the `audit/<checker>.md` files are scratch that get folded into
`## <checker>` sections at delivery — with columns:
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

**Post-fix mechanical sweep (2026-11-10 — the fix-bypass class):**
after the fixer applies all `FIXED` rows, run
`work/tools/draft-check.sh work/chapters/ch-NNN.txt` before the
recheck spawns. The fix-path is the only edit that skips the writer's
pre-pass — a disposition can splice grammar or re-import an
echo/tic/naming-drift no diff-window catches (ch-010's L114 doubled-
subject shipped exactly this way). A fix that fails draft-check gets
re-fixed here — it does not reach the recheck.

**Scorer concurrency (v2.0, 2026-11-11):** when the post-fix sweep
returns clean, spawn the story-scorer **concurrently** with the
recheck — it reads the fixed text while the re-hunt runs; its wall-time
hides inside the recheck's instead of stacking after it. Recheck edits
beyond fix-regions (the >30% rule) → re-score; edits inside them →
score.md carries `score-basis: ±N lines` (the scored text predates the
local fix by that window — honest basis, not a re-run).

## Step 5 — Recheck loop (mandatory, non-negotiable)

**Findings-proportional depth (v2.0, 2026-11-11):** when the tally
carried ≤15 findings AND every `FIXED` row is mechanical-enumerable,
the recheck runs in the **gate-runner's own context** — same three
steps below, no cold spawn; the fix-region re-hunt still runs in full.
`shortcut: same-context KEEP/FP re-argue on this path — the
deterministic re-sweep (chapter-check + draft-check + ±15-line
re-hunt) verifies FIXED rows without trusting the fixer, but the
KEEP/FP re-argue re-judges the runner's own calls; re-arms to a cold
subagent the first time a KEEP/FP row is proven wrong here.` >15
findings, or any canon/semantic class in play → a cold recheck
subagent, same steps. A mechanical-sweep-only recheck never happens
while unfixed rows stand.

After fixes:

1. **Verify** — every `FIXED` row re-checked against current text;
   every `KEEP`/`FALSE-POSITIVE` row re-argued. Run by an agent that
   did not apply the fixes.
2. **Regress** — re-run `chapter-check.sh` **and `draft-check.sh`**; **re-hunt every fix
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

**Severity floor (v2.0, 2026-11-11):** at the cap, surviving rows
escalate as **`SHIPS-WITH-RESIDUE`** only when **every survivor is a
prose-integrity row (nitpick/dialogue/emotion)** — line-level micros
only. Any consistency-check, pipeline-integrity, or mechanical-FAIL
survivor (a CHAPTER-tagged row can still be a canon fault — the tag
names the fix site, not the severity) escalates `NEEDS REVISION` as
before. Residue rows log in the ledger as waiver-candidates; the
author rules ship-or-fix. (ch-010 spent its cap-3 on micros — the
loop had no "these don't block" tier.)

## Step 6 — Deliver the consolidated report

First, **consolidate the ledger** (added 2026-11-10 — the artifact
collapse): assemble `work/chapters/ch-NNN/audit.md` as
`## TALLY` (the working ledger verbatim) + `## mechanical` (the
mechanical gate's verbatim output) + one `## <checker>` section per
audit/ file — then **remove `audit/`** (the shipped chapter carries
one ledger, not a directory; the consolidation is a cat, the evidence
is identical). Recheck sections stay inside their checker sections.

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

When the chapter counts as done (clean recheck), the chain completes —
the scorer already spawned at fix-clean (Step 4's v2.0 concurrency):

1. **story-scorer** (`.devin/skills/story-scorer/SKILL.md`) — the
   concurrent subagent files
   `work/chapters/ch-NNN/score.md` (the /100 judgement + weakest-3);
   at a phase close it also runs phase mode
   (`story-bible/scores/phase-NN.md`). The gate asked "is it broken" —
   the scorer asks "how good is it." **After the scorer files, the
   gate-runner appends the blind-pairs reveal** (SI-10): open the
   `<!-- KEY -->` footer in `blind-pairs.md`, score the scorer's
   pair-verdicts against it, and append `BLIND: draft won N/M —
   <classes lost>` to score.md's Calibration block + a row in
   `story-bible/scores/first-pass-log.md` — plus `score-basis: ±N
   lines` when the recheck edited text after the scorer's read (v2.0).
   Corpus-side wins carry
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
exist — either a real second score (agreement validates; >±5
divergence = `DISPUTED`, the author rules) **or an
`EDGE-RESOLVED: blind` receipt** where the filed blind win-rate was
decisive (≥3/4 up, ≤1/4 down; 2/4 or unanchored pairs still require
the scorer — SI-4.7). And
`story-bible/scores/first-pass-log.md` must carry this chapter's row
(the survivorship ledger — a missing row is a dropped step, same
class as a missing sync-stamp). A missing score, second-verdict,
ledger row, or a stale brief = the chain didn't run — fire it, don't
hand off without it.

**The author's own read (added 2026-11-09 — the metric of record;
enforced v2.0, 2026-11-11):** with the score filed, the chain asks the
author for their own 1–10 — it fills the score file's `AUTHOR-SCORE:`
row, the only rating that isn't self-assessment. **Chain-completion
requires the row filled OR an explicit `author-deferred: <return-by
ch.N>` stamp** — an unfilled placeholder is a dropped step, same class
as a missing score (10 chapters shipped with the row blank — the
metric of record was dark). Left blank, the /100 stays an engine's
tripwire; the author's number is the floor. The ask rides the same
breath as the next-part handoff — one question, not a new part.

**The chain ends at the filed brief (author-locked 2026-10-14 —
pipeline parts):** gate → scorer → director is ONE automatic part
(Closeout); what follows it — chapter-planner — is a *new* part that
runs only on the author's go. The director's own ask-first handoff
(Presenting step 5) owns that ask; the gate never chains past the
brief.
