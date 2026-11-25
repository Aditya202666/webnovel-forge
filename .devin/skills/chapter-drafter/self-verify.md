<!-- extracted from chapter-writer/SKILL.md 2026-11-10 — the post-draft phase: earned-page audit, self-audit, check output, satisfaction, sync stamp, chapter output, summary, gate handoff, revision-propagation. Moved under chapter-drafter/ 2026-11-11 (writer retired); the contract it documents lives in writer-contract.md, cites resolve to this path. -->

### Step 4.7: Earned-page audit (author-locked 2026-10-03 — distilled
from ch.3 revision notes; novel-agnostic, applies to every draft)

Six questions, run once after the re-reads, answered against the
draft itself:

1. **Is the emotion earned by THIS life's experience?** A POV who
   woke yesterday doesn't grieve a body's ten-year backstory —
   hunger is physical; grief needs witnessed cause. (Rule: feelings
   must come from what the character lived, not what the card says.)
2. **Does everyone behave per their social relation to the POV?**
   Worshippers defer (bows, eyes down, apologies) — they don't
   banter. Superiors intimidate. Strangers don't confide. If a
   named character treats the POV as an equal when the world says
   they shouldn't — rewrite the interaction, not the world.
3. **Does every secondary POV sound like their age and world?**
   Children get child emotions + child reactions (open mouth,
   grabbed skirts), not adult analysis in a small head.
4. **Does every beat land ON somebody?** Offered things, witnessed
   wonders, departures — someone renders a reaction. A beat that
   floats past every character is a wasted beat.
5. **Is the mythic mythic and the mechanic mechanical?** Wonders
   don't get itemized (no cost-lists for grace); systems always do
   (skills carry cost/limit/description per the novel's rules).
6. **Is every line legible on first read?** A clever line the
   reader has to decode twice is cut, not defended. When torn:
   simpler, more literal, more sincere.

### Step 5: Self-Audit — the writer-only checks (mandatory)

*(Restructured 2026-11-09: the three-pass checklist this section used
to run — macro / line-level / style-consistency, ~140 rows — duplicated
the checkers' hunts. The gate runs those with fresh eyes and catches
what the author's eye provably misses; a paraphrased copy inside the
writer was drift bait. What remains is the check surface only the
writer can verify — declared in the delivery report's **check output**
block. The line-level and style hunts are gate-owned now — see
nitpicker/consistency/prose-integrity.)*

- [ ] **Engines fired** — every scene ran its declared engine (want
  opposed → escalation → turn → cost) or its marked texture beat;
  every MANIFEST row ticked in chapter-spec.md.
- [ ] **Canon walls held** — POV knowledge, custody, dates, counts,
  and named-vs-metonym forms consistent with the loaded state; every
  `## conventions` declaration is TRUE of the shipped text (naming-map,
  custody, interior count, never-words, tics). **And every
  `canon-pins.md` row the draft touches renders the pinned form —
  not a neighboring one** (v2.0: the staged-state class — a pinned
  "work-table under the south window" rendered at "the west window"
  is a pins breach, not a style choice; ch-001 CC-06/07).
- [ ] **Plan-vs-page** — every locked beat landed or dispositioned in
  writer-runlog.md's `## notes`; the draft is the chapter the plan specified (shape, open,
  close); deviations logged.
- [ ] **Clock & resources** — scene times/weather/light agree with the
  chapter's clock and the calendar's season; every spend has a ledger
  row and every gain will get one at sync (the 5.4 spot-check's two
  lines: `scene-clock: PASS` / `resources: PASS`).
- [ ] **Surface compliance** — the config-armed rows the draft must
  satisfy BEFORE the gate sees it (the DRAFT-BOUNDARY tail, walked
  once against the finished text): subject-contractions where banned,
  banned-register vocabulary, interiority marks + fence conventions,
  markup/quote conventions, vocabulary ceiling.
- [ ] **Emotional phrasing** — beats render through the config's
  pinned channels (body + image + consequence + the named state where
  required); the named-interior count meets the floor.
- [ ] **The kicker** — the last line satisfies the novel's ending
  rule (pointing-concrete where pinned).
- [ ] **Cohesion surface** — the `INTRODUCTIONS` ledger landed (every
  declared referent resolves in-window; premise-critical rows stated
  in the first ~500 words), skeleton `positions:`/`perceiver:` rows
  honored, and every probe confusion-row dispositioned — the
  row-level contract lives in `post-draft.md` (the drafter file;
  `_shared/cohesion-classes.md` is the doctrine).
- [ ] **Reader-satisfaction floor** — the mandatory score block below
  is filed; <80 revises before delivery.

## Check Output

After the self-audit, generate a report:

```markdown
# Chapter [X] — Writer Self-Audit (check output)

## Writer-verifiable surface
- [ ] Engines fired: [pass/fail — MANIFEST coverage]
- [ ] Canon walls held: [pass/fail — conventions rows all true]
- [ ] Plan-vs-page: [pass/fail — deviations logged]
- [ ] Clock & resources: [scene-clock: PASS / resources: PASS]
- [ ] Surface compliance: [pass/fail — DRAFT-BOUNDARY walked]
- [ ] Emotional phrasing: [pass/fail — named-interior N vs floor M]
- [ ] The kicker: [pass/fail]
- [ ] Reader satisfaction: [see the mandatory block — /100]

## Gate-owned hunts (not re-run here)
- Line-level polish, restraint, register density, naming, canon
  semantics → nitpicker / consistency / prose-integrity inside the
  chapter-gate; findings land in audit/.

## Overall
- Status: [ready / needs revision / needs rewrite]
- Issues fixed: [N]
- Issues flagged for author review: [N]
```

## Reader Satisfaction Score (author-locked 2026-09-27 — MANDATORY; self-estimate only — amended 2026-10-08)

**This is a self-check, not the verdict** — the authoritative score is
filed post-gate by story-scorer (a fresh-eyes subagent, into
`work/chapters/ch-NNN/score.md`). Write this estimate anyway: the
scorer's calibration tail reads the divergence — a self-score that
runs hot vs the independent read is itself diagnostic signal.

Every chapter delivery ends with a scored report — **out of 100** —
built from validated reading psychology, not vibes:

| Dimension | Pts | Grounded in |
|---|---|---|
| **Transportation** — sensory anchoring, scene presence | /10 | Green & Brock: narrative immersion predicts enjoyment |
| **Curiosity gap** — a priced need-to-know | /10 | Loewenstein's information-gap theory |
| **Emotional impact** — the spike at felt size | /10 | affect intensity + embodiment |
| **Emotional contrast** — peaks on a floor, not monotone | /10 | affective pacing / hedonic contrast |
| **Character bond** — recognizability + interiority | /10 | parasocial attachment / identification |
| **Payoff delivery** — mid-chapter reward + hook | /10 | reward anticipation (the serial dopamine loop) |
| **Peak-end** — the peak lands + the last line lingers | /10 | Kahneman's peak-end rule |
| **Direction felt** — the POV's striving is legible | /10 | self-determination (agency/competence read) |
| **Tension pacing** — varied pressure, no sag | /10 | excitation-transfer / suspense pacing |
| **Prose fluency** — zero-friction reading | /10 | processing fluency → liking |

Scoring rules: each dimension scored with a one-line evidence cite —
never "fine." A 7 is competent; 8+ is memorable. **<80 = revise before
delivery is final.** Report format:

```
READER SATISFACTION — ch.NN: XX/100
<dimension>: <score> — <one-line evidence>
...
```

The scored block is written into writer-runlog.md's `## notes` at delivery — a chapter
whose `## notes` lacks the `READER SATISFACTION` block has a dropped
mandatory step (ch-002 shipped without it; the scorer's calibration
caught the absence). Tooling recommendation: the mechanical gate can
grep writer-runlog.md for the block header.

## Sync stamp (mandatory — author-locked 2026-09-27)
The post-chapter sync isn't done until `ch-NNN/writer-runlog.md`'s `## notes` carries the
SYNC STAMP — one line per tracker (`updated` / `unchanged (why)`),
covering the full tracker list from chapter-pipeline.md's GATE STACK.
A chapter without the stamp isn't delivered. **Ordering (2026-11-11 —
the stamp-overclaim class):** the manifest is written LAST — tracker
writes land first, then sync.md records what exists, each stamped row
carrying a `verbatim mark` from the target it wrote. A stamp whose
mark isn't on disk is an overclaim (SYNC_GATE verifies marks now).

## Chapter Output

```
work/chapters/ch-X.txt   — the chapter draft (plain text — chapters are
                           written and kept as .txt, platform-ready)
work/chapters/ch-X/      — EVERYTHING else lives here (author-locked
                           2026-10-03): only the .txt sits outside
  chapter-spec.md — THE spec (merged 2026-11-10 — was the plan /
                    chapter-spec.md `## Surfaces` / `## Engines`): planner's beats +
                    dimensions + risk-register, the spec's per-scene
                    surfaces, and the Step-0.9 `## Engines` declaration
                    (engine cards + CONSTANTS + TELL-POOLS appended by
                    the writer before drafting)
  canon-pins.md   — the planner's distilled pin-set (names / derived
                    numbers / reserved-terms / dates / contract rows the
                    chapter must honor — the downstream load)
  writer-runlog.md — the merged writer receipt (2026-11-10 — was
                    rereads / claims / notes / conventions / beats
                    files): `## conventions` (Step-0.5 convention lock —
                    naming map / custody / quotas), `## rereads`
                    (Step-4.5 pass-blocks), `## claims` (history-claim
                    reconciliation — each flagged claim traced),
                    `## beats` (action-compression reconciliation —
                    each flag's verdict), `## notes` (check-log / style
                    results / sync-stamp / reader-satisfaction /
                    deviation-flags)
  register-diff.md — the Re-read 6 corpus side-by-side (mandatory where
                    style.md cites a reference text — added 2026-10-08)
  loads-used      — the mandatory load log (PRE-LOAD rows + used-at/skipped)
  summary.md      — 3-5 sentence chapter summary (for long-range context)
  sync.md         — the post-chapter sync record (incl. bible-updates
                    rows — merged 2026-11-10)
```

## Chapter Summary (for long-range context)

After writing, generate a 3-5 sentence summary covering:
- What happened (plot)
- What was revealed (information)
- What the emotional arc was (emotions)
- What was set up (foreshadowing)
- What the cliffhanger was (hook)

Save to `story-bible/chapter-summaries/ch-X.md`. This is what the AI reads for long-range context
instead of full chapters.


### Step 5.4: Chapter-gate (mandatory — author-locked 2026-10-04)

**Before the handoff, run the mechanical pre-gate** (added 2026-11-09):
`work/tools/draft-check.sh work/chapters/ch-NNN.txt` — the deterministic
scan for classes the gate's checkers hunt by eye (cross-chapter
verbatim-echoes, underived on-page numbers). Every row resolves FIXED
or whitelisted-in-`echo-ok.conf` (audited — one row per intentional
callback) before the gate sees the file; `draft-check: clean` lands as
a row in the runlog's `## conventions`. Then `work/tools/chapter-check.sh` itself runs
early for the same reason — its FAILs are cheaper at writer-time than
gate-time. (draft-check now enforces canon-pins.md's `never:`/
reserved-terms rows too — v2.0.) **Every numeric cap the spec
declares (Constants/Deviations "at most N" rows) gets a `grep -c`
receipt, not an eyeballed count** — the cap surface, the real count,
and the cap, logged in the runlog (ch-001's runlog claimed "afraid ×2"
against a ×3 page — an un-receipted count is a claim the gate convicts).

The writer never checks its own draft beyond the steps above — the
four re-reads (4.5), the earned-page audit (4.7), and the
writer-only self-audit (5). All further verification hands off
to **`.devin/skills/chapter-gate/SKILL.md`** — it owns the armed
gates, the hostile fan-out, the `audit.md` ledger, the fix/recheck
loop, and the SHIPS verdict. A chapter is not delivered until the
gate's consolidated report says SHIPS.

**Scene-clock + resource spot-check (still mandatory — pre-gate):**
confirm scene times/weather/light agree with the chapter's clock and
the calendar's season; every spend has a ledger row and every gain
will get one at sync. Two lines in the report —
`scene-clock: PASS` / `resources: PASS` — before the gate runs.

**Ask-first handoff (author-locked 2026-10-14 — pipeline parts):** the
writer's part ends at the delivery block — draft + sync manifest +
the report. The gate is the *next part*, not the next step: **ask
"Run the chapter-gate?"** before invoking it.

- **Yes** → invoke `.devin/skills/chapter-gate/SKILL.md` with the
  chapter folder as context.
- **Anything else** → stop and report state: draft + sync filed at
  `work/chapters/ch-NNN/`, gate pending, resume with "gate ch.N".
  A declined gate leaves the chapter **undelivered** — the ask moves
  the *when*, never the *whether*: a chapter is not delivered until
  the gate's consolidated report says SHIPS.

### Step 5.5: The revision-propagation rule (mandatory — added
2026-10-09, learned from ch-002's escape set)

The gate covers the draft it was shown. **Any text changed after the
gate's last full pass — a score-redo edit, an author tweak, a
post-refiner touch — re-enters through this rule**, because fixes and
revisions breed their own faults and stale evidence (ch-002: the
CS-18 fix added a corpus-banned line no check re-ran; the 83→92
revision left chapter-spec.md contradicting the shipped text and trackers
recording the pre-revision close — which is what ch-003's plan then
inherited as M1). **Scope (2026-11-11):** the rule binds ANY mutation
after the pre-gate `draft-check`/`chapter-check` pass — gate-prep
touch-ups included (ch-001's 21:19 comma-space→em-dash edit landed in
that window: new corruption + stale mechanical). Between the check-
bundle's draft-freeze and the gate's own fix-pass, mutation is a
protocol violation — not just a re-hunt trigger.

1. **Delta re-hunt** — the changed surface re-runs the check-types it
   can interact with: register-card banned shapes, never-words,
   vocabulary ceiling, POV/knowledge walls, canon nouns, panel-render
   byte-matches, the ±15-line adjacency hunt (gate Step 5's own rule —
   it applies to post-gate edits too). **Then re-run
   `work/tools/chapter-check.sh <chapter>.txt` (added 2026-10-11 —
   the CITE layer is the instrument: a post-edit stale quote in
   writer-runlog.md/regdiff/beats-ok only surfaces when the script runs,
   and nothing else schedules it). Every new `!` row gets a
   disposition in the same pass.** "The fix landed" is not the
   check; "what did the change break" is.
2. **Evidence-artifact sweep** — a revision sweeps every companion
   artifact that cites the changed text: writer-runlog.md `## claims`,
   chapter-spec.md's engine-manifest + surface rows (a revised
   scene's paint/blocking/states must still match),
   `## beats` cites, sync.md bible-rows. **Cites
   carry quote-anchors, not bare line numbers** — a line-number-only
   cite dies on every revision; an anchored cite can be grep-verified
   stale in one pass. Any cite whose anchor no longer matches the
   shipped text gets corrected or struck in the same pass.
3. **Tracker-invalidation queue** — the revision names which synced
   rows its delta invalidates (state-board positions, chapter
   summary's quoted lines, engines/claims declarations, lookahead
   numbers, emotional-map's quoted close). Correction rows land at the
   next sync — and the revision's notes section lists them so the next
   chapter's planner never inherits pre-revision state. **A revision
   that changes the chapter's close, its on-page numbers, or who did
   what is never allowed to leave the old record standing.**
4. **Plan-delta honesty** — a post-score revision that departs from
   the locked plan (a scene added, a close changed, a constant
   renumbered) logs the departure in the plan's `## Deviations vs
   brief` / a `## Post-gate revisions` note — the plan stays the
   record of intent; the revision note is the record of what shipped.


