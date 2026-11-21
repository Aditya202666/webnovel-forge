---
name: story-scorer
description: >-
  The judge layer — scores shipped chapters and closed phases on a
  research-grounded 100-point rubric, with fresh eyes. Runs AFTER the
  chapter-gate (the gate asks "is it broken"; the scorer asks "how good
  is it"). Chapter mode reads the whole chapter plus intent artifacts;
  phase mode re-reads the entire phase chapter by chapter — deliberately
  slow, never skimmed. Outputs a score file per chapter
  (`work/chapters/ch-NNN/score.md`) and per phase
  (`story-bible/scores/phase-NN.md`) naming what was strong and what was
  weak, which the story-director consumes into its brief and its private
  director-notes.md playbook.
  Use for "score the chapter", "score ch.N", "score phase N", "how good
  is it", "reader experience score", "rate the chapter".
---

> **Novel root:** all paths relative to the active novel
> (`novels/<slug>/`, pointer: `webnovel-forge/.active-novel`).

> **Reference library:** `design/scoring-instrument.md` is this
> skill's shelf — the judge-bias taxonomy + mitigations (SI-1), the
> two-pass discipline (SI-2), the per-dim BARS anchors (SI-3 — **the
> scoring law**, loaded every run), the conjunctive overlay (SI-4),
> the reader model + drop-risk checklist (SI-5), the unscored
> verdicts (SI-6), dual-reporting + machine-tail spec (SI-7),
> calibration & drift protocol (SI-8), honest limits (SI-9).

# Story Scorer — the independent judge

> **The image test (author-locked 2026-10-13 — hard bar, no silent
> waivers; waiving needs an explicit author reconfirmation, never
> implicit):** canon: `.devin/skills/_shared/image-test.md` — every
> entity description must be granular enough that EVERY reader
> pictures the same image. Below-bar = FAIL at any gate.

## Why this exists

The pipeline asks every artifact the same hostile question — *where is
it broken?* — and never asks the next one: *how good is what survived?*
A chapter can pass every gate and still be a 70. The scorer is the
second instrument: it does not hunt faults (that's the gate's job), it
**weighs the whole chapter as a reader-experience instrument** and
files the number with the evidence.

Three rules make it honest:

1. **Fresh eyes, always.** The scorer runs as a dedicated subagent —
   cold context, no shared memory with the writer, the gate, or other
   checkers. The writer's own satisfaction estimate in writer-runlog.md is an
   allegation; the scorer never reads it before forming its own.
2. **It really reads.** Full chapter top to bottom — never skimmed,
   never sampled. Phase mode reads every chapter of the phase in
   order. This skill is intentionally slow; speed is not a virtue here.
3. **Every number cites.** A score with no quoted evidence is a vibe.
   Each dimension carries a one-line cite (quote or line reference).

## Where it sits in the chain

```
chapter-gate fix-clean → story-scorer **concurrent with the recheck**
(v2.0, 2026-11-11 — chapter mode; + phase mode at phase close) →
story-director (reads score into the brief + maintains
director-notes.md)  [— one automatic part: Closeout —]
then ASK "Plan the chapter?" (pipeline parts, 2026-10-14 — never
auto-invoked) → chapter-planner Wave 0
```

Scoring is **advisory, with one author-locked trigger**
(2026-10-09): **a chapter scoring <88 does not ship — it returns to
revision and re-scores until it lands ≥90** (the author's bar, not
just the floor). The gate still owns craft
compliance; the scorer owns the quality floor. A score in 88–89 or
the sub-90 band fires the director's learning protocol; a score <88
re-opens the chapter: the score file's `LOSS-ITEMIZATION` +
`WATCH-FLAGS` + weakest-3 become the **rework spec** — the writer
revises against it, the gate re-verifies the touched surfaces, the
scorer re-runs blind (the redo is a fresh verdict, not a patch-note
review). The scorer still never edits the chapter. **Re-score cap
(v2.0 — cap value author-flagged):** two re-passes — a chapter that
can't reach ≥90 in two revises escalates to the author with the
score trail; it does not loop (same converge-or-escalate law as the
gate's recheck cap).

**Outcome-blind reporting + edge governance (author-ruled
2026-10-11):**

- The score file reports number + band + interval — **never**
  ship-status framing ("clears," "headroom," "SHIPS at NN"). The
  caller compares the interval to the thresholds; the verdict stays
  a measurement, not a decision. A `90 ±4` contains both ship and
  redo — it reports as an interval, not a clearance.
- **DECISION-EDGE (SI-4.7):** if the ±4 interval contains the ship
  floor or the author's bar (currently [84,94]), the edge needs an
  adjudicating second read. **First check the filed blind win-rate
  (Pass-0's `BLIND REVEAL: draft won N/4`):** ≥3/4 resolves the edge
  UP — the caller files `score-second.md` as a receipt
  (`EDGE-RESOLVED: blind 3/4+ — decisive instrument read, no second
  scorer`); ≤1/4 resolves DOWN — revise before ship. **2/4, or
  `BLIND: unanchored`/missing pairs = no tiebreak** — a second
  independent fresh-eyes scorer run is then **mandatory** before the
  chapter counts as done — `score-second.md` (a real score, not a
  receipt); agreement validates, >±5 divergence stamps `DISPUTED` and
  the author decides. (2026-11-11 — the blind read is a different
  instrument's decisive answer to the same edge-question; it is
  instrument-diversity, not context-independence — that's the trade
  this rule makes, and why a 2/4 can't substitute.)
- **First-pass ledger:** every chapter's first post-gate score
  appends a row to `story-bible/scores/first-pass-log.md`
  (`date | ch | text-state | total | weakest-3`) — append-only,
  never rewritten; re-scores append new rows. The shipped archive
  is survivorship; the ledger keeps it honest.
- **Multi-run rule:** the first canonical post-gate verdict owns
  `score.md`. Advisory re-runs file as `score-<purpose>.md`, declare
  "does not overwrite score.md" in the header, and never govern —
  a divergence >±5 stamps `DISPUTED` on the canonical file instead.

## The rubric — chapter mode (100 points)

Five fronts, each decomposed into named dimensions with a cited
research basis. Each dimension scores **/5** with a quoted evidence
cite — never "fine." A 4 is strong; 5 is memorable **and requires a
named hunt** (cite what you tried to break before awarding it).
◆ = core dim — the conjunctive overlay's catastrophic set (SI-4).
**The full behavioral anchors per level live in SI-3 of
`design/scoring-instrument.md` — score against the anchored
descriptor, never against the adjective alone.**

### Front A — Character /25

| dim | pts | grounded in |
|---|---|---|
| A1 Bond & identification ◆ | /5 | ADT disposition formation + Cohen identification — sympathy-for vs identification-with; does the reader attach, and through which channel? |
| A2 Want legibility ◆ | /5 | Zwaan intentionality index — the POV's striving reads as agency, not drift (style rule 6: the want must be on-page and active) |
| A3 On-page change | /5 | character-arc motion — somebody ends the chapter different, and the change is earned |
| A4 Voice fidelity | /5 | blind-attribution — strip names, the carded channels still identify the speaker |
| A5 Relationship motion | /5 | PSI development slope — interactions move the web; dual-reported when structurally capped |

### Front B — Story /25

| dim | pts | grounded in |
|---|---|---|
| B1 Gap economy | /5 | Loewenstein gap × stakes + Sternberg typing — classify each open loop (suspense / curiosity / surprise-setup); monomodal is a named cap |
| B2 Causality engine ◆ | /5 | Zwaan causality index + therefore/but — every transition reconstructs; costs land on-page |
| B3 Payoff delivery | /5 | ADT outcome evaluation — candy cadence + deservingness legible (gains read earned, or violations marked intentional) |
| B4 Tension pacing | /5 | excitation-transfer (Zillmann) + Mandler interruption — pressure varies; no ~250-word dead zone; quiet floors earn spikes |
| B5 Peak-end ◆ | /5 | Kahneman's peak-end rule — strongest beat lands back-third; the last line is concrete-charged |

### Front C — Design /20

| dim | pts | grounded in |
|---|---|---|
| C1 Presence & imagery | /5 | NES narrative presence + TS/SWAS imagery — inhabited scenes + imageable concrete density |
| C2 Mechanics-as-experience | /5 | rescoped 2026-10-09 — not "is it consistent" (the gate owns that, post-gate it's always 5) but does rule-discovery produce pleasure: discover-first ordering, learning-by-watching |
| C3 Contract meter | /5 | contract-slot — derived per-novel from `story-bible/contract.md` (locked tags + reader contract + cadence; older novels: meta.md/blurb.md "reader is here for") — LitRPG → countable progress; romance → relationship-progress legibility; mystery → clue economy; instantiation pinned in anchors.md |
| C4 Seed economy | /5 | planted details earn presence — ≥1 same-chapter payment beats all-forward planting |

### Front D — Prose /15

| dim | pts | grounded in |
|---|---|---|
| D1 Cognitive ease ◆ | /5 | NES ease-of-access inverse (Reber fluency → liking) — zero re-parse friction; no >~150w dead passage |
| D2 Register fidelity | /5 | the corpus sit-test — sentences sit undetected among the reference text's |
| D3 Emotional render | /5 | affect intensity + hedonic contrast — spikes at felt size; residue after |

### Front E — Overall /15

| dim | pts | grounded in |
|---|---|---|
| E1 Memorability & meaning | /5 | von Restorff distinctiveness + Oliver & Bartsch appreciation — a carry-out AND the eudaimonic axis (moving/provoking, not only fun) |
| E2 Contract payment | /5 | rescoped — the reader-facing promise (meta/blurb) pays on-page; plan-fidelity moved to the calibration tail (obedience ≠ goodness) |
| E3 Unit coherence | /5 | a complete beat-shape that also teases forward — works alone and in sequence |

**Score bands:** ≥85 excellent · 75–84 strong · 65–74
competent-with-soft-spots · <65 weak (the director must disposition
every sub-70 dimension in the next brief). **The overlay (SI-4) runs
after the sum:** core-dim ≤2 caps at competent (core =1 caps at
weak); any front <55% caps the band one below; a CRITICAL drop-flag
caps at strong; a below-excellent ceiling verdict caps at strong.
Totals report `NN/100 ±4`; a total within ±4 of a band edge flags
SECOND-PASS.

## Chapter mode — procedure

The pass order is engineered around the judge-bias research
(`design/scoring-instrument.md` SI-1/2): **cold context is
load-bearing** — prior scores, plans, and gate findings anchor
verdicts even as metadata (d≈0.71) and no warning fixes it; only
removal does. Intent documents enter post-verdict only.

1. **Spawn the scorer** — a dedicated subagent with the hostile-judge
   mandate: *"You are an independent literary judge scoring a shipped
   chapter for a serial platform. Read the chapter as a reader first;
   score what the page does, not what anyone hoped. Every number cites
   a line. Reason before you score — evidence, then verdict. If every
   front comes back ≥4, you weren't reading — name the soft spot and
   re-derive."*
2. **Pass 0 — Anchor calibration** (skipped only when
   `story-bible/scores/anchors.md` doesn't exist yet — the novel's
   first runs): read `anchors.md` (excerpt pointers ONLY — the pinned
   gold values live in `anchor-pins.md`, which the scorer NEVER
   loads) and score each anchor excerpt on the four core dims
   (A1/A2/B2/D1) + its flagged weak dim. File the anchor scores in
   the score file's `Anchor run` block. **The caller** (the skill
   run that spawned it) then diffs anchor-scores vs anchor-pins.md:
   **per-dim deviation ≥2 on any scored dim, or an anchor's
   dim-total deviation >3** → stamp `CALIBRATION-DEVIATION` +
   signed offset onto the filed score.
3. **Pass 1 — Cold reader pass (the chapter file ALONE):** read
   `work/chapters/ch-NNN.txt` top to bottom with NO other context —
   the reader has no plan, no cards, no contract. Mark: attention
   sag/spike lines · drop-moments (where a tired reader closes the
   tab) · confusions-before-context (a confusion cards later explain
   is still reader-cost) · the click-next instinct · the predicted
   top comment. This pass is the only reader simulation the
   instrument owns — protect its blindness.
4. **Pass 1.5 — Blind sit-test** (CORPUS-flagged novels; the external
   anchor per SI-10): read `work/chapters/ch-NNN/blind-pairs.md` —
   3–4 passage pairs, labels stripped. For each pair: which passage
   pulls harder + one line why, filed per-pair. **Do not read the
   `<!-- KEY -->` footer** — the test is only honest blind; a verdict
   that shows label-knowledge is non-conformant and re-runs. Missing
   file = `BLIND: unanchored` in the score file's Calibration block.
5. **The context load** (declare literally — judge pass only —
   canonical list `.devin/skills/_shared/load-index.md` §`story-scorer`;
   cards resolve via `story-bible/index/characters.md`):
   ```
   LOADED: work/chapters/ch-NNN.txt (already read cold) ·
     design/scoring-instrument.md (the doctrine — anchors, caps,
     reader model) · story-bible/scores/anchors.md (Pass 0 excerpt
     pointers — anchor-pins.md is NEVER loaded) ·
     style.md · the register corpus/_register-card.md where cited ·
     meta.md + blurb.md (reader contract — feeds E2/C3) ·
     contract.md (the shared steering layer — C3's slot, the
     contract-delivery tag table, and the armed pace band + its
     changelog date, all cited verbatim; novels without it fall
     back to meta/blurb only) ·
     CONTEXT-CARD: ch index · chapter-type tag · structural
     declarations ("solo by design", "survey chapter") · word target
     (facts only — never beats, never intent)
     · cards of every on-page character (voice fidelity) ·
     relationship-map.md (A5 baseline) ·
     story-bible/reader-signal.md when present (reader-derived
     signal — the scorer's only outside-voice input; absent →
     `reader-signal: none` stamp in the file header). *Population is
     author-owned: real reader comments/analytics get pasted there
     verbatim (platform, date, quote) — nothing auto-generates it;
     an unpublished novel ships with `reader-signal: none` honestly.*
   ```
   It does **not** load before the verdict: `chapter-spec.md`, writer `writer-runlog.md`, the audit TALLY, prior
   scores — anchoring vectors, proven. Those enter at step 6.
6. **Pass 2 — Judge pass:** each dim gets its own independent block —
   evidence quote → reasoning → score (reason-before-verdict order;
   ComplexEval: joint scoring collapses to one impression). Canonical
   rubric order, always — never shuffled. Then **Pass 3 — caps &
   verdicts:** apply SI-4's overlay (core/front/drop-flag/ambition
   caps), dual-report capped dims, file the SI-6 verdicts (CEILING /
   DROP-RISK / CONTINUE / WATCH-FLAGS / PREDICTED-TOP-COMMENT).
7. **Calibration tail — now it may read** chapter-spec.md
   (when present — the declared-vs-delivered surface
   read: which plan rows the draft rendered, which it cut, whether
   the cuts paid) + gate
   TALLY + prior scores + writer-runlog.md: (a) **plan-fidelity note** —
   where the chapter deviated from intent and whether the deviation
   paid (informational, never a score); **+ the pace reconcile
   (2026-10-11):** declared budget (plan's `**PACE:**` field —
   P-count, T-share, pressure, `[P+]` delta) vs the measured mix
   from step 5 — one line each: `declared → measured`, and whether
   the gap reads as plan-overreach or draft-drift (the director's
   prescription audit consumes this diff); **+ the typed-event
   reconcile (2026-10-11):** when the plan/brief names an event-type
   (conflict bank), edge-event (relationship-taxonomy), comedic
   type (comedy shelf), or org type/event (`org-craft/` — added
   2026-10-11: an org scene must deliver the domain file's systems
   on-page — a sect chapter with no rank/resource/faction texture,
   or a business chapter with no prices/costs, is thin even when
   the dialogue sparkles; the scale-ladder tier gates what's
   possible), load the owning entry — its yield-class and
   named rules are the delivery contract the verdict cites: a
   declared earned-secret that skipped its earning-beats, a comic
   breather carrying zero P-events (dead band — the delete-test),
   a relation payout that repriced nothing (relation-P requires an
   ask-rights/exposure delta; two names sharing a scene doesn't
   count). (b) **gate-overlap map** —
   which weak spots the gate already dispositioned vs which are new
   signal (new signal is the scorer's real value); (c) **pairwise
   rank-check** — read the previous chapter's score summary and state
   plainly "ch.N is better/worse than ch.N−1" — a rank contradicting
   the totals by >±4 is a flag; (d) **writer self-score divergence**;
   (e) **author-delta** — when prior score files carry filled
   `AUTHOR-SCORE:` rows, file `author-delta: scorer − author` for the
   scored chapter. The scorer's only real calibration is agreement
   with the author — anchors it co-parented are a weaker signal.
8. **Write `work/chapters/ch-NNN/score.md`** (format below).

### Chapter score file

```markdown
# SCORE — ch-NNN (story-scorer, fresh-eyes, <date>)

**TOTAL: XX/100 ±4** — band: <excellent | strong | competent | weak>
**AUTHOR-SCORE:** <author's 1–10, filled post-read — the metric of
record; the /100 above is self-assessment, a tripwire for failures,
not proof of quality — or `author-deferred: <return-by ch.N>` — an
unfilled placeholder fails chain-completion (v2.0, 2026-11-11)>
<DECISION-EDGE flag if the ±4 interval contains a ship/no-ship
threshold (floor or bar) — the blind win-rate adjudicates it first
(≥3/4 up · ≤1/4 down); only a 2/4 or unanchored pairs runs the
mandatory second scorer — see SI-4.7>
<SECOND-PASS flag if within ±4 of a band edge — advisory>
<CALIBRATION-DEVIATION flag if Pass 0 anchors offset >±5>
<This file never frames the verdict against thresholds — no
"clears the bar," "headroom," "SHIPS at NN." The caller compares;
the scorer reports the interval.>

| Front | Score | Weakest dim | Note |
|---|---|---|---|
| A Character | /25 | A2 (3/5) | want lands at ~74% — late by design, reader bonds late |
| B Story | /25 | … | |
| C Design | /20 | | |
| D Prose | /15 | | |
| E Overall | /15 | | |

## Reader verdicts (unscored, mandatory)
- **CEILING:** <this design tops out at ~NN-class; the chapter hit ~NN% of it — ambition vs execution>
- **DROP-RISK:** <SI-5 flags with severity, or "clean">
- **CONTINUE: X/10** — <would a platform reader click next at 2am + why> · `hook_type: <danger|mystery|emotion|cost|none>` · `delta_type: <power|plot|relation|information|settlement|none>`
- **PACE: N/10** — <dial pinned to the ABSOLUTE ladder (1–3 fast · 4–6 webnovel · 7–9 slow burn · 10 slice-of-life) from the measured mix BEFORE the band is consulted — the 5-signal composite per SI-6's pinned counting grammar: magnitude-weighted re-pricing density (cosmetic ~0.3 / re-priced 1 / irreversible 2 — the chapter's `[P+]` delta named or flagged absent) · texture share (live-pull paragraphs count HALF) · pressure (live pulls/1k) · time-covered · tempo-profile variance (≥3 NT/ST settings or uniform-flagged) · longest dead-band with location/function. **Grain check:** prose render vs declared tempo mismatch → filed to D2, doesn't move the dial> · `band: <armed band quoted verbatim from contract.md> @<band-rule changelog date>` · verdict: <in-band | under (fast) | rare-case (+1) | over (≥+2)> — a dial landing exactly at band-max must defend the margin with its numbers; +1 tolerated once (declared emotional chapter, never two consecutive) · ≥+2 = **PACE-FLAG** filed to the director as structural · ≥+3 = PACE-FLAG + CRITICAL drop-flag
- **PREDICTED-TOP-COMMENT:** <one line — the likely top complaint or delight>

## Contract delivery (measured against `contract.md` — author-ruled 2026-10-10; hardened 2026-10-11)
**tags armed:** <beat/held/cadence set quoted verbatim> @<contract changelog date>
**PAYS declared (plan-lock):** <the plan's PAYS rows as locked> · **N/M beat-tags paid**
| contract row | verdict (paid / idle / starved / held) | evidence |
|---|---|---|
| <tag or promise-row> | | <the line/beat that re-priced — or the absence + idle streak> |
| <post-hoc row if any> | declared-late — informational, not countable | <where it was declared + when> |
<Rules: locked verdict set (no "paid — thin" / "idle (seeded)" / qualified
verdicts — texture goes in evidence); `paid` needs a re-pricing event per
SI-6's counting grammar; every idle carries its streak (`idle ×N — last
paid ch.M`); idle ×2 consecutive = starved; cadence rows report
win-vs-clock (due by ch.C — early/on-time/late), never "this IS the
scheduled win"; rows declared after drafting file as declared-late,
not countable. Full spec: scoring-instrument.md SI-6 CONTRACT-DELIVERY.>

## Motion (the second axis — did the book MOVE? author-flagged 2026-10-10)
Tags measure presence; motion measures progress — a chapter paying
4/4 can still be a treadmill. Lanes moved (of 6 — capability /
situation / domain / relationship / knowledge / internal):

*A lane counts "moved" only when the change RE-PRICES — the delta
changes what things mean (new leverage, new cost, new meaning on
old facts), not a cosmetic tick. +1 counter ≠ moved; a name learned
≠ moved; a power used without consequence ≠ moved. Count strictly —
the treadmill fails on cosmetic lanes marked real.*

| lane | moved? | evidence |
|---|---|---|
| capability | | <power grew or re-priced — or didn't> |
| situation | | <the world responded — or didn't> |
| domain | | <the kingdom visibly expanded — or didn't> |
| relationship | | <an edge moved — or stalled> |
| knowledge | | <a mystery opened or paid — or held> |
| internal | | <arc-step evidenced — or marked hold> |
**MOTION VERDICT:** <N/6 lanes moved> — severity gradient:
  - **0/6 (zero-delta)** — CRITICAL drop-flag → band caps at strong
    (≤84) → below the 88 floor → forced redo, full coverage or not
  - **1/6** — WATCH-FLAG + director disposition owed (the next brief
    must name which lane the next chapter unsticks) — the chapter
    ships on its number, but the mid is *filed*, not forgiven
  - **2+/6** — clean motion, no flag
  - **"by design" note** — a deliberately quiet slot (bridge,
    aftermath, aftermath-deferral) may dual-report 1/6 as design-
    intent; the pattern, not the single, is the cap — ×2+ consecutive
    1-lane chapters escalate to structural-debt regardless of intent

## Per-dimension
- A1 Bond & identification: X/5 — "<evidence line or line-ref>"
- …

## Dim table (machine-readable)
| dim | raw | vs-ceiling | cap | confidence |
|-----|-----|------------|-----|------------|
| A1 | /5 | /5 | none | solid |
| A5 | 3/5 | 5/5 | structural | solid |
| …  |    |            |     |            |

## LOSS-ITEMIZATION (points under 90 — feeds the director's sub-90 protocol)
| pts | dim | class | upstream owner |
|-----|-----|-------|----------------|
| 2 | B5 | execution-fault | writer Step-4 kicker-selection |

## WATCH-FLAGS
<accumulations not yet over threshold — e.g. "genre-brain family ×2 —
one more sighting = pipeline fix under the two-sighting rule">

## Weakest three (what the next chapter should compensate for)
1. <dim + why it dragged + fix-direction>
2. …
3. …

## Strongest two (protect these)
1. …
2. …

## Blind sit-test (Pass 1.5 — CORPUS novels; per SI-10)
| Pair | Class | Picked | Why it pulled harder |
|---|---|---|---|
| 1 | quiet | A/B | <one line> |
(<caller appends the reveal line: `BLIND: draft won N/M — <classes lost>`>)

## Calibration (post-verdict)
- Plan-fidelity: <deviations from plan/engines + whether they paid — informational, not scored>
- Gate TALLY overlap: <which weak spots were already dispositioned>
- New signal: <what the gate never saw>
- Rank-check: <"better/worse than ch.N−1" — flag if contradicts totals by >±4>
- Writer self-score vs this score: <divergence, if writer-runlog.md has one>
- Blind reveal: <win-rate vs corpus; losing classes named — filed by the caller after the verdict, never by the scorer>

## Anchor run (Pass 0 — blind)
| anchor | A1 | A2 | B2 | D1 | weak-dim (name) | score |
|--------|----|----|----|----|------------------|-------|
| high   |    |    |    |    |                  |       |
```

## Phase mode — procedure (the slow pass)

Fires when the scored chapter closes a phase, and on demand ("score
phase 1"). This is the longest pass in the engine — it re-reads the
phase as a reader experiences it, in order.

1. **Load:** every `work/chapters/ch-NNN.txt` in the phase **in
   chapter order** (full reads — not summaries), each chapter's
   `score.md` if present, the phase plan + arc plan, phases-overview,
   question-stack/pending-ledger state, meta.md.
   If a chapter lacks `score.md`, run a quick chapter-mode score on it
   first (backfill) — the phase file needs the per-chapter column.
2. **Running log:** after each chapter, one paragraph — what it paid,
   what it cost, where the phase's spine moved.
3. **Phase rubric** (below) — same five fronts, phase-zoom dimensions.
4. **Insensitivity audit (added 2026-10-11):** tally each dim's
   5-rate across the phase's chapter scores and report the table in
   the phase file. A dim at ≥90% 5-rate is filed as **insensitive**
   — a detector that never fires — with the suspected cause named
   (descriptor too soft / anchor drift / untestable dim). This is
   the distribution-monitoring instrument SI-8 prescribes.
5. **Write `story-bible/scores/phase-NN.md`** + append the phase row
   to `story-bible/scores/INDEX.md` (create on first use).

Phase mode inherits all of SI-1's bias rules (cold context, no prior
scores before the verdict, per-dim independent reasoning) — and it's
where the drift machinery lives: the phase file's per-chapter dim
table is the instrument the director's distribution-monitoring reads
(3-share creep, leniency drift). A phase score that reports the
lowest-scoring chapter's floor WITHOUT its cap-context (a solo-by-
design chapter's `cap: structural`) misleads the phase verdict —
carry the cap class through.

### Phase rubric (100 points)

| Front | Dimension | pts |
|---|---|---|
| **A Character /25** | Arc progression (the designed transition landed — evidence per chapter) | /5 |
| | Bond compounding (attachment grew across the phase, not just in peaks) | /5 |
| | Cast differentiation (secondaries hold distinct voices/roles across chapters) | /5 |
| | Relationship-map motion (the web moved — net change across the phase) | /5 |
| | Growth cadence (earned beats, no stalls — vs growth-ledger lanes) | /5 |
| **B Story /25** | Question-stack management (opened vs paid ratio — open-loop salience, none rotting) | /5 |
| | Spine delivery (the phase's declared job — delivered?) | /5 |
| | Escalation coherence (rises in kind, never regresses to a softer peak) | /5 |
| | Payoff rhythm (candy distributed — no 3-chapter starvation streak) | /5 |
| | Cliff/hook alternation (ends vary — no repeated skeleton) | /5 |
| **C Design /20** | World-state evolution (the world moved — kingdom/setting progress on-page) | /5 |
| | Mechanics legibility (system understanding compounds in order) | /5 |
| | Continuity integrity (phase-internal consistency — clocks, facts, renders) | /5 |
| | Weakest link (the lowest-scoring chapter = the phase's retention cliff — scored as its floor) | /5 |
| **D Prose /15** | Register stability (drift across the set — is the voice holding or wandering) | /5 |
| | POV differentiation (glimpse owners sound like their own people) | /5 |
| | Polish trend (are later chapters cleaner or sloppier than early ones) | /5 |
| **E Overall /15** | Phase shape (reads as a designed movement — promise → peak → residue) | /5 |
| | Reread value (setups re-pay on second read) | /5 |
| | Contract payment (is the phase paying what the blurb promised) | /5 |

### Phase score file

```markdown
# PHASE SCORE — phase-NN "<name>" (ch.A–B) — <date>

**PHASE TOTAL: XX/100** · per-chapter mean: XX · weakest link: ch.NN (XX)

| ch | A Char | B Story | C Design | D Prose | E Overall | Total | one-line verdict |
|----|--------|---------|----------|---------|-----------|-------|------------------|
| 1  |        |         |          |         |           |       | |

## Phase fronts
- A: /25 — evidence
- …

## Where the phase was strong
<2–3 lines, cited>

## Where the phase was weak
<2–3 lines, cited — the real cost named>

## Contract delivery (the phase's promise-report — from `contract.md`)
| contract row | verdict (paid / starved / idle) | evidence |
|--------------|-------------------------------|----------|
| tags delivered | | which tags the phase actually paid on-page |
| cadence (growth-win every N ch / domain larger per phase) | | dated wins + the growth rows |
| pace (band held — mean dial ≤ contract band-max) | | per-chapter PACE reads: mean, max, streaks + per-chapter `[P+]` delta presence (a chapter with no irreversible = a row in the weak section) |
| register held (warm / no stat-soup / soft-LitRPG density) | | corpus sit-tests |
| spine forward (kingdom+army building visible) | | the phase's forward rows |

## Dim insensitivity audit (5-rate per dim across the phase)
| dim | 5-rate | verdict (sensitive / insensitive + suspected cause) |
|-----|--------|-----------------------------------------------------|
| A1  | 6/6 = 100% | INSENSITIVE — <why> |
| …   |    | |

## Trend lines (what's rising / what's rotting)
<dimension → direction across chapters>

## Carries into the next phase (director-facing)
<what the next phase review must compensate for>
```

## The director contract

Scores are evidence, not verdicts — the director decides what to do
with them:

- The director's Step 0 load includes the latest `score.md` (and the
  phase score at boundaries).
- The brief's State read carries a **score line**: last total + the
  weakest front, and the brief's direction options disposition it (a
  low Bond score → the next chapter owes want-forward beats).
- `story-bible/director-notes.md` is the director's private notebook —
  updated every run with what the scores taught (see story-director
  SKILL.md §director-notes).

## Rules

- **Fresh-eyes subagent or it didn't happen.** Never the writer, never
  the gate-runner, never shared context — and never the same model
  lineage as the writer where avoidable (self-preference captures
  ~0% of achievable judgment quality).
- **Cold context is absolute.** chapter-spec.md, writer-runlog.md, the
  gate TALLY, and prior scores are proven anchoring vectors (d≈0.71)
  — they enter at the calibration tail, never before the verdict. No
  "disregard this" warning substitutes for removal.
- **Reason before verdict.** Per dim: evidence quote → reasoning →
  score. A score emitted first is rationalized post-hoc.
- **A score file with no named weak front is a failed pass** — re-read
  until the soft spot is named. Same doctrine as the gate: everything
  ≥4 means you weren't looking. And a 5/5 without a named hunt —
  what you tried to break and failed — is a non-score.
- **Scores cite or don't count.** Every /5 carries a quote or line
  number — and any number cited about an external artifact (a corpus
  count, a tool's output) is quoted verbatim with its source named;
  never paraphrased.
- **Caps are law, not advisory.** The SI-4 overlay's core-dim floor,
  front floor, drop-flag cap, and ambition cap bind the filed band —
  an overlaid cap is reported with the cap named, never silently
  bypassed by the sum.
- **Density, not bulk.** Length is never evidence; a 4k chapter and a
  6k chapter face the same bar. Verbosity bias is measured and real.
- **The scorer never edits the chapter.** Findings route to the
  director's brief or the next chapter's plan — scoring and fixing are
  different jobs.
- **Band honesty.** A 7x chapter is a good serial chapter; 8x is
  memorable; 9x is what readers theorize about. Grade against the
  platform's actual bar (SI-5's behavior bands), not against
  perfection — but never grade against the last chapter's weaknesses.
- **Blind the artifact.** No author name, no series reputation, no
  editorial opinion in scorer context — sycophancy/authority bias
  is measured (~8% inflation) and real.
