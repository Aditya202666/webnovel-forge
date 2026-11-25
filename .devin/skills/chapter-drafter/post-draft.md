<!-- chapter-drafter's post-draft phase — parallel to self-verify.md (same folder). Same artifact contract; the audit surface gains the pull rows. Section numbering follows the contract's so downstream citations stay stable. -->

### Step 4.7: Earned-page audit (unchanged — the six questions)

Run `self-verify.md`'s six questions verbatim — they're
novel-agnostic craft-truth: emotion earned by THIS life · social
relation honored · secondary POVs sound their age · every beat lands
ON somebody · mythic mythic/mechanic mechanical · first-read legible.
Receipt block in `writer-runlog.md ## rereads`.

### Step 5: Self-Audit — the writer-verifiable surface

- [ ] **Engines fired** — every scene ran want-opposed → escalation →
  turn → cost, or its marked texture beat; MANIFEST ticked.
- [ ] **Canon walls held** — knowledge, custody, dates, counts,
  naming-vs-metonym forms; every `## conventions` row TRUE; every
  canon-pins.md row renders the pinned form.
- [ ] **Plan-vs-page** — locked beats landed or dispositioned;
  deviations in `## notes`.
- [ ] **The pull surface** — the rows only the drafter can verify:
  - every `READER-ENTRY` cites page-state, not plan-knowledge (RM-1);
  - every `PRICE` is quotable on the page (RM-2) — cite the line;
  - the loop-ledger never hit zero outside a marked rest (RM-3);
  - closed escapes were seen open first (RM-4);
  - `SPIKE` lines are verbatim on the page (RM-6);
  - `READER-EXIT` ≠ entry restated anywhere (RM-7);
  - `OPENING-PULL` landed at/before its declared line (RM-8);
  - every skeleton element (PRICE-LINE/ODD/WITHHELD) landed or got a
    logged disposition (RM-10);
  - the chapter exits holding ≥1 live loop.
- [ ] **The cohesion surface** — the comprehension rows only the
  drafter can verify (`_shared/cohesion-classes.md`):
  - every `INTRODUCTIONS` row landed — the referent resolves on-page
    inside the window; and no referent on the page slipped in
    undeclared (C-1/C-2 — claim-vs-page, conventions discipline);
  - premise-critical rows are *stated* inside the first ~500 words —
    implied-by-props does not discharge them;
  - every skeleton `positions:`/`perceiver:` row is honored — a
    position that changed without a transition or a paint block with
    no perceiver is a finding (C-4/C-7/C-11);
  - every spoken question tracks its response or its marked delay
    (C-3 — the dangle window);
  - every reader-probe confusion-ledger row (P5) is FIXED or
    dispositioned-with-reason — unmarked-withhold vs marked-mystery
    adjudicated per the §0 rule; "deliberate" without the mark is
    not a disposition.
- [ ] **Clock & resources** — `scene-clock: PASS` / `resources: PASS`.
- [ ] **Surface compliance** — the DRAFT-BOUNDARY tail walked once.
- [ ] **Emotional phrasing** — pinned channels; named-interior floor.
- [ ] **The kicker** — satisfies the novel's ending rule.
- [ ] **Probe findings resolved** — every reader-probe.md row is FIXED
  (with the structural fix named) or dispositioned-with-reason —
  "minor" is not a disposition.
- [ ] **Reader-satisfaction diagnostic** — the block below is filed.

## Check Output

```markdown
# Chapter [X] — Drafter Self-Audit (check output)

## Writer-verifiable surface
- [ ] Engines fired: [pass/fail — MANIFEST coverage]
- [ ] Canon walls held: [pass/fail — conventions rows true]
- [ ] Plan-vs-page: [pass/fail — deviations logged]
- [ ] Pull surface: [RM-1…RM-10 walked; N findings → fixed]
- [ ] Cohesion surface: [INTRODUCTIONS+positions+P5 walked; N findings → fixed]
- [ ] Clock & resources: [scene-clock: PASS / resources: PASS]
- [ ] Surface compliance: [pass/fail — DRAFT-BOUNDARY walked]
- [ ] Emotional phrasing: [pass/fail — named-interior N vs floor M]
- [ ] The kicker: [pass/fail]
- [ ] Probe findings: [N findings → N fixed / N dispositioned]
- [ ] Reader satisfaction: [diagnostic — /100]

## Gate-owned hunts (not re-run here)
Line-level polish, register density, canon semantics → chapter-gate.

## Overall
- Status: [ready / needs revision / needs rewrite]
- Issues fixed: [N] · flagged for author: [N]
```

## Reader Satisfaction Score (diagnostic — unchanged contract)

File the /100 block per `self-verify.md` — **self-
estimate only, never the verdict**: its value is the divergence signal
against scorer + probe + AUTHOR-SCORE. A hot self-score on a draft
whose probe ledger is empty is itself a finding (self-preference is
measured, not hypothetical). <80 → revise before delivery.

## Sync stamp (unchanged)

`ch-NNN/writer-runlog.md`'s `## notes` carries the SYNC STAMP — one
line per tracker (updated / unchanged-why) covering the sync-set —
each stamped row carrying a `verbatim mark` from the target, written
LAST after the writes land (a stamp quoting nothing on disk is an
overclaim; SYNC_GATE verifies marks).
Plus `loop-ledger final state` — the live loops the NEXT chapter's
`LOOP-SEED` inherits.

## Chapter Output

```
work/chapters/ch-X.txt   — the draft
work/chapters/ch-X/
  chapter-spec.md  — spec + appended ## Engines (pull-cards)
  canon-pins.md    — the distilled pin-set
  writer-runlog.md — ## conventions · ## rereads · ## claims ·
                     ## beats · ## skeletons · ## pulls ·
                     ## introductions · ## notes
  register-diff.md — the R6 artifact (mandatory where style.md cites
                     a reference text)
  reader-probe.md  — the cold-reader report (Step 4.8)
  loads-used       — the declared load log
  summary.md       — 3–5 sentence summary
  sync.md          — the post-chapter sync record
```

## Chapter Summary — unchanged (plot / reveals / emotional arc /
setups / cliffhanger → `story-bible/chapter-summaries/ch-X.md`).

### Step 5.4: Chapter-gate handoff (unchanged)

Pre-gate mechanics first: `draft-check.sh` then `chapter-check.sh`
early — FAILs are cheaper at writer-time. Then the ask: **"Run the
chapter-gate?"** — yes invokes `.devin/skills/chapter-gate/SKILL.md`;
anything else stops and reports state ("gate ch.N" resumes). The
scene-clock + resources two-liner still precedes it. `run-log.md`
gets its `draft:` / `hostile-review:` rows per AGENTS.md's run-log
rule (every chapter, every run-mode).

### Step 5.5: Revision-propagation (unchanged + probe-delta)

The four rules carry over verbatim (delta re-hunt, evidence-artifact
sweep, tracker-invalidation queue, plan-delta honesty). **Added:** any
text changed *after the probe ran* gets a windowed re-probe on the
changed scene(s) — a revision that rewrites a scene's exit can empty
a ledger the earlier probe verified; post-probe edits re-enter the
same way post-gate edits do.
