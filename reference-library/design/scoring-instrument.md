# Scoring Instrument — the scorer's doctrine shelf

Anchors: Smith & Kendall / Bernardin (BARS), Preston & Colman +
Lozano et al. (scale granularity), Angoff/Cizek (cut scores), Myford &
Wolfe MFRM + Attali (rater drift/assimilation), Messick/Kane (validity),
Zheng et al. MT-Bench / G-Eval / Prometheus / JudgeBench + ComplexEval +
Rulers + arXiv 2608.25869 (LLM-judge bias), Pollitt/Thurstone + Kinnear
2025 meta + Gill 2022 (comparative judgment), Busselle & Bilandzic NES /
Green & Brock TS / SWAS / Cohen identification / Rubin PSI / Zillmann-Raney
ADT / Sternberg + Loewenstein + Mandler / Oliver & Bartsch appreciation /
Zwaan event-indexing (engagement instruments), Royal Road crowdsourced
retention + progressreads 19,440-review complaint analysis (reader
economics). Synthesized 2026-10-09 — 6-agent research sweep.

Use pattern: `story-scorer` loads this EVERY run — it is the
instrument's operating doctrine (bias rules, anchors, caps, reader
model). The scorer's SKILL.md carries the procedure; this file carries
the judgment. Directors consult §5–§6 when reading a score file.

---

## SI-1. Judge-bias hardening (proven mitigations, in force)

| Bias | Evidence | Rule |
|---|---|---|
| Anchoring on stated intent | arXiv 2608.25869 — prior scores/intent in context shift verdicts d≈0.71; warnings do NOT fix; only removal does | **Cold-context rule:** no plan.md, no engines.md, no writer notes, no gate findings, no prior scores before the verdict. Intent documents enter at the calibration tail only |
| Solution fixation | ComplexEval — judges penalize valid work deviating from a reference | The scorer scores the *chapter as published*, never "plan compliance." Contract-payment is measured against meta.md/blurb.md (the reader-facing promise), not the plan |
| Halo / criteria entanglement | ComplexEval — joint multi-dim scoring collapses dims toward one impression | **Per-dim independent verdict:** each dim carries its own evidence → reasoning → score block, in fixed canonical order. Spread flag: all dims within 1 pt = halo suspect |
| Central tendency / compression | MFRM rater literature; clinical ordinal studies — LLMs cluster mid-scale | Per-dim BARS anchors (SI-3) + a 5/5 requires a *named hunt* — cite what you tried to break before awarding memorable |
| Anchoring on plan (again) | — | context-card carries facts only: ch index, chapter-type tag, structural declarations ("solo by design"), word target — never beats |
| Verbosity bias | Length-Controlled AlpacaEval — judges reward bulk | Score density ("what did this passage accomplish"), never coverage. Word count is never evidence of value |
| Self-preference | LLM-jury: self-scoring captures ~0% of selection gain | Scorer is a fresh subagent, different lineage from the writer where possible — already enforced; keep it absolute |
| Sycophancy/authority | persuasion framing inflates ~8%; authority framing flips 45–88% | No opinion-bearing text in the load: no author notes, no review snippets, no "the author thinks this is strong." Strip front-matter before scoring |
| Rubric-order bias | arXiv 2506.22316 — dim order shifts distributions | One canonical rubric order across all chapters — never shuffled (comparability > randomization for a single artifact) |
| Assimilation | Attali 2011 — the previous artifact contaminates the next score | Scorer never sees prior chapter scores pre-verdict. Pairwise rank-check happens in the calibration tail, post-verdict |
| Pairwise surface-bias | "Comparative Trap" — pairwise calls amplify surface features (35% vs 9% flip under distractors) | **Pointwise primary; pairwise only as post-verdict cross-check.** Never present two chapters for joint scoring |
| Consequence anchoring | ch-005/ch-006 evidence — verdicts framed as "clears the bar / zero headroom" cluster at decision thresholds (a dial landing exactly at band-max under two different bands on the same text) | **Outcome-blind reporting:** the score file reports the number + band only — never "clears," "headroom," or ship status; the CALLER compares to thresholds. At decision edges the mitigation is the mandatory second scorer (SI-4.7), not trust |

**CoT caveat:** reasoning-first is proven, but CoT does not debias
anchoring and can collapse distributions — it grounds, it doesn't
exonerate. The protection is load hygiene, not prompt prayer.

## SI-2. The two-pass discipline

- **Pass 0 — Calibration (when anchors exist):** score each anchor
  excerpt in `story-bible/scores/anchors.md` on the 4 core dims
  (A1/A2/B2/D1) + the anchor's pinned weak dim — blind; the pins live
  in `anchor-pins.md` (never scorer-loaded). The caller diffs:
  per-dim deviation ≥2 or anchor dim-total >3 → `CALIBRATION-DEVIATION`
  stamped on the filed score. Consistent same-direction drift across
  anchors = recalibrate the prompt, don't adjust the scores.
- **Pass 1 — Cold reader pass (chapter file ONLY, no context):**
  read as a platform reader who has no plan, no cards, no contract.
  Mark: attention sag/spike lines · drop-moments (where a tired
  reader would close the tab) · the "click next at 2am?" instinct ·
  confusions before context (a confusion that the cards later explain
  is still reader-cost — log it). Predict the top comment complaint.
- **Pass 2 — Judge pass (context now loads):** per dim — evidence
  quote → reasoning → score, per SI-6 probes and SI-3 anchors.
- **Pass 3 — Caps & verdicts:** apply the conjunctive overlay (SI-4),
  dual-report capped dims, file ceiling/drop-risk/continue verdicts.
- **Calibration tail — now it may read** plan.md, engines.md, gate
  TALLY, prior scores, notes.md: plan-fidelity divergence note (not
  a score), gate-overlap map, pairwise rank-check vs the previous
  chapter (flag if rank contradicts totals by >±4), score-line for
  the director.

## SI-3. The rubric — anchored dims (chapter mode, 100 pts)

◆ = core dim (SI-4 caps apply). Every dim scores /5 with a quoted
cite. Level descriptors are behavioral — "what the page does," never
adjectives.

### Front A — Character /25

**A1 Bond & identification** ◆ *(ADT disposition formation + Cohen
identification; distinguish sympathy-for / identification-with /
parasocial-over-time)*
- 5: a felt-with moment cited (succeeds→glad, suffers→hurt) + a
  vulnerability or aspiration inviting merge; moral valence unambiguous
- 4: attachment real; ≥1 felt moment; reader would root
- 3: trackable, likable; no pull-quote felt moment
- 2: distant or one likeability drag (unearned praise, asserted-trait
  contradicted by action)
- 1: repelling — passive/cruel/dishonest pattern the text doesn't mark

**A2 Want legibility** ◆ *(Zwaan intentionality index)*
- 5: want on-page early, active, re-priced or complicated mid-chapter;
  reader could bet on the next move
- 4: concrete want drives choices; end-state legible
- 3: want present but soft/late
- 2: want asserted but inert — errands, drift, deciding without deciding
- 1: no legible want — the chapter is a tour

**A3 On-page change**
- 5: earned delta (belief/resource/state/self-knowledge) rendered
  through cost; behavior differs after
- 4: legible earned delta, epistemic-class, rendered per the novel's
  named-vs-shown register (told deltas are legal where the corpus tells)
- 3: differently-informed, not differently-behaving
- 2: change asserted or resettable
- 1: zero-delta interior

**A4 Voice fidelity**
- 5: blind-attribution works — strip names, voice still identifies;
  ≥2 heads audibly distinct where both appear
- 4: carded channels fire; minor generic patches
- 3: consistent but interchangeable with a competent-protagonist voice
- 2: channels missed, register slips off-card
- 1: wrong head / narrator-character bleed

**A5 Relationship motion** *(PSI development slope; dual-reported)*
- 5: two-way motion — a dyad shifts AND the other side renders;
  web-state changed at close
- 4: one-way motion with a rendered other side, or two-way half-earned
- 3: interactions present; states unchanged
- 2: reported movement only (told shifts)
- 1: no relational surface where one was owed — solo-by-design gets
  `cap: structural`, not a 1

### Front B — Story /25

**B1 Gap economy** *(Loewenstein gap × stakes; Sternberg typing)*
- 5: multiple priced open loops across ≥2 Sternberg types (suspense /
  curiosity / surprise-setup); ≥1 progressed or paid
- 4: clear priced loops, one type dominant
- 3: gaps present but unpriced or all one type
- 2: deferral-pattern repetition (the same "later" gesture recurring)
- 1: no open question, or a cheat-reveal

**B2 Causality engine** ◆ *(Zwaan causality index + therefore/but)*
- 5: every transition reconstructs therefore/but; ≥1 opposing will or
  resistant force shapes a turn; costs land — **the disjunction is
  real: a resistant force (a slab that won't move, a hostile crowd-
  mass, weather) satisfies it; solo chapters are NOT automatically
  capped below 5 on B2** (adjudicated 2026-10-09, ch-002 runs)
- 4: clean spine; impersonal friction
- 3: and-then patches, or friction all circumstantial
- 2: errands dominate — adjacent, not causal
- 1: coincidence/motivation-free sequencing

**B3 Payoff delivery** *(ADT outcome evaluation — deservingness legible)*
- 5: candy cadence + ≥1 payoff that re-prices — gains read earned, or
  the violation of deservingness is marked intentional
- 4: mid-chapter candy + closing pull; payoffs trace to setups
- 3: payoff thin/telegraphed, or all-at-close
- 2: promised beat off-screen or defused
- 1: no payoff, or an unmarked unearned win (double-flag at SI-5)

**B4 Tension pacing** *(excitation transfer + Mandler interruption)*
- 5: deliberate modulation; a structural risk lands
- 4: pressure varies; no ~250w dead-zone; quiet earns spikes
- 3: even/predictable; low-pressure stretches without cost
- 2: extended flat band or same-class enumeration run
- 1: monotonic or fake-out defused throughout

**B5 Peak-end** ◆ *(Kahneman peak-end — close judged per the novel's
pinned ending convention: concrete-residue under a pointing-concrete
register, verdict-charged under a didactic one)*
- 5: strongest beat lands back-third + last line lands hard per the
  novel's ending rule — a specific residue or a verdict that cuts
- 4: peak lands; close points forward on-convention
- 3: peak mid-chapter; close serviceable but off-convention
- 2: diffuse peak; close spends the withhold on vagueness
- 1: no peak; dead air or defused cliff

### Front C — Design /20

**C1 Presence & imagery** *(NES narrative presence + TS/SWAS imagery)*
- 5: inhabited — continuous embodied anchoring + imageable concrete
  detail; a reader forms vivid images unprompted
- 4: anchored; isolated info-space stretches
- 3: legible stage-direction; generic imagery
- 2: floating heads / teleporting positions
- 1: no physical reality

**C2 Mechanics-as-experience** *(rescoped 2026-10-09 — post-gate
correctness is the gate's 5/5; this dim measures pleasure in the
mechanism)*
- 5: rule-discovery produces delight — mechanics arrive as
  world-answers in teaching order; learning-by-watching
- 4: legible mechanics used meaningfully; mostly discover-first
- 3: correct but inert — readouts as data, not experience
- 2: mechanic unexplained where needed, or told-what-test-should-show
- 1: on-page self-contradiction (gate-level fail — flag catastrophic)

**C3 Contract meter** *(contract-slot — the dim's content derives from
`story-bible/contract.md` — the locked tags + reader contract + cadence;
older novels without the file derive it from meta.md/blurb.md "reader is
here for"; instantiated in anchors.md at the novel's first score run)*
- LitRPG/progression → countable progress · romance → relationship-
  progress legibility · mystery → clue economy · cozy → mastery/
  community deltas
- 5: the meter advances visibly AND re-prices (number → new meaning)
- 4: meter advances legibly on-page
- 3: touched but cosmetic — displayed not consequential
- 2: absent where the chapter could carry it
- 1: contract violation — the advertised pleasure starved

**C4 Seed economy**
- 5: dense planting + ≥1 seed pays same-chapter; nothing wasted
- 4: legible forward-price; minimal orphans
- 3: all-forward planting — nothing earns its keep now
- 2: careless plants or an unfired gun forgotten
- 1: seed spam

### Front D — Prose /15

**D1 Cognitive ease** ◆ *(NES ease-of-access inverse; drop-risk)*
- 5: zero re-parse friction; no >~150w dead passage
- 4: near-frictionless; isolated dense pockets
- 3: readable with effort; packed briefings, multi-clause stalls
- 2: repeated re-reads; comprehension tax
- 1: broken comprehension

**D2 Register fidelity**
- 5: sits undetected inside the corpus — fingerprint matches
- 4: corpus family; named residuals only
- 3: consistent but a tier off (more lyric/polished)
- 2: marked drift
- 1: wrong voice entirely

**D3 Emotional render**
- 5: spikes at felt size — biggest beats render biggest; residue;
  contrast engineered
- 4: lands through body/behavior; minor flats
- 3: present but uniformly scaled
- 2: render-channel mismatch with the novel's pinned convention
  (e.g. unlabeled where the config requires naming, or labeled where
  it requires showing); muffled peaks
- 1: flatline or unearned melodrama

### Front E — Overall /15

**E1 Memorability & meaning** *(von Restorff + Oliver & Bartsch
appreciation — the eudaimonic axis, not just hedonic)*
- 5: a carry-out image/line/moment AND meaning-resonance — touches
  something true beyond plot
- 4: distinctive carry-out; meaning implicit
- 3: competent episode; nothing repeated
- 2: interchangeable with genre output
- 1: actively generic

**E2 Contract payment** *(rescoped — reader-facing promise, not plan
compliance)*
- 5: the book's advertised pleasure pays AND ≥1 prior hook converts
- 4: core pleasure present; hooks respected
- 3: correct genre, thin dose
- 2: a promised beat shelved again or perfunctory
- 1: reads as a different book

**E3 Unit coherence**
- 5: complete beat-shape + a tease that earns its open loop
- 4: complete shape; tease present
- 3: close promissory, not transactional
- 2: fragment — withheld half bigger than delivered half
- 1: connective tissue only

## SI-4. The conjunctive overlay (caps & floors)

Pure compensatory sums let strength mask failure (ETS cut-score
literature). The overlay runs AFTER the sum:

1. **Core-dim floor** — A1/A2/B2/D1 are catastrophic dims: any core ≤2
   caps the band at competent (≤74); any core =1 caps at weak (≤64).
2. **Front floor** — any front <55% of its max caps the band one below
   the summed band (Character 10/25 under an 85 total → strong).
3. **Drop-flag cap** — any CRITICAL drop-risk flag (SI-5: passive-MC,
   unearned-win, zero-delta, manufactured-cliff-on-beatless) caps at
   strong (≤84); ≥2 criticals cap at competent (≤74).
4. **Ambition cap** — if the ceiling verdict judges the chapter's
   design intent tops out below excellent-class (a plan whose perfect
   execution is forgettable), band caps at strong. The Glass test lives
   inside the scorer now.
5. **Divergence flag** — analytic sum vs the scorer's holistic
   impression diverging >10 pts = adjudication flag (the Overall front
   is the holistic proxy — protect it; analytic rubrics systematically
   lift the weak and flatten the strong).
6. **Spread flag** — all 17 dims within 1 pt = halo suspect, flag it.
   A named weakness with no dim ≤2 = flag it.
7. **Decision-edge double-score (rewritten 2026-10-11 — the edge
   moved to where the consequences live).** Two tiers:
   - **Mandatory — `DECISION-EDGE`:** the total's ±4 interval
     *contains a ship/no-ship threshold* (the novel's ship floor or
     the author's bar — currently 88/90; totals in **[84,94]** always
     fire). The verdict cannot stand on one scorer: a second
     independent fresh-eyes scorer MUST run before the chain
     completes; agreement validates, divergence >±5 stamps
     `DISPUTED` + both scores, and the author decides. A total that
     could be a redo reported as a ship — or a ship reported as a
     redo — is the instrument's worst single failure mode; the
     band-edge check never guarded it because the consequences sit
     at 88/90, not at 85.
   - **Advisory — `SECOND-PASS`:** total within ±4 of a *band* edge
     (85/75/65) with no decision edge in range — an independent
     re-run is recommended; the director decides whether to spend it.

## SI-5. The reader model (drop-risk + platform calibration)

**The kill-order (progressreads 19,440-review analysis, lift in
low-star reviews):** unlikable MC ~12× · immature MC 10× · mary sue
9.3× · inconsistency 7.7× · selfish MC 7.6× · cliché 7.2× · cringe
dialogue 6.5× · plot armor 6.1× · boring 5.4× · repetitive 4.8× ·
grindy 4.3× · **grammar 1.19× (near noise)**. **Character-lethality >>
craft-lethality** — the dominant kill is "reader stops wanting to spend
time with the MC." Weight vigilance accordingly.

**Drop-risk checklist** (score file emits flags; CRITICAL items cap):

1. MC passivity/unreactivity — events accepted without agency *CRITICAL*
2. Unearned win — gain without visible cost or MC-caused effort *CRITICAL*
3. Zero-delta — no state change and no new question *CRITICAL*
4. Stat-dump padding — in-scene system blocks >~80w without milestone
5. Told-not-shown competence — narration asserts what action contradicts
6. Sycophantic side-cast — praise for baseline decency
7. Predictable chapter — forecastable from the first page
8. Promise violation — prior hook's beat dropped or off-screen
9. Manufactured cliff on a beat-less chapter *CRITICAL*
10. POV switch at tension peak / close with no forward pull
11. Preach/author-mouthpiece or unearned shock content
12. Broken power-legibility — system state unreconstructable
13. No hook in the first ~200 words (early chapters: near-fatal)
14. Same scene-shape as the previous chapter (repetitive 4.8×)

**Platform behavior bands (what scores mean in retention):**

- **9x** ≈99%+/chapter behavior — motion <200w, delta + new promise +
  rotated hook, zero flags; comments = speculation, not summaries
- **8x** ≈95–98% — full delta; weak hook or one soft flag; polite
  comments
- **7x** ≈90–95% — inert in one axis (paid without new promise, or
  all-setup); the 95%→46-chapter-death-spiral band — *competent but
  leaking*
- **<7x** — any hard flag; measurable per-chapter drop. Same text at
  ch.1–3 costs ~5× the readers it costs at ch.40 — `position_context`
  is reported, not scored.

**Retention priors (crowdsourced, treat as priors not truth):**
ch1→2 ~50–60% normal · ch2→3 ≥80% · steady state ≥95% good, <90%
very bad · best-in-class ~99.5%.

## SI-6. Reader-experience verdicts (unscored, mandatory)

Every score file carries these beside the number:

- **CEILING** — `this chapter's design tops out at ~NN-class; it hit
  ~NN% of it` — ambition measured separately from execution (the
  diving model: difficulty × execution). A safe chapter can no longer
  farm a perfect score.
- **DROP-RISK** — flags from SI-5's checklist with severity; none =
  "clean."
- **CONTINUE** — /10 — "would a platform reader click next at 2am?"
  Judged on: hook strength/type, unresolved-priced-gaps, delta
  recency, the whole closing page. Report `hook_type` (danger /
  mystery / emotion / cost / none) + `delta_type` (power / plot /
  relation / information / settlement / none).
- **WATCH-FLAGS** — accumulations not yet over threshold (the
  scorer's best informal output, formalized — e.g., "shelf ×4,"
  "genre-brain family ×2"). Feeds the director's two-sighting rule.
- **PACE** — the 1–10 pacing dial, read on the **absolute semantic
  ladder** (1–3 fast · 4–6 webnovel · 7–9 slow burn · 10
  slice-of-life) and *then* compared to the novel's contract band.
  **Protocol (author-ruled 2026-10-11 — the band-edge magnet fix):**
  1. **Count first, band second.** The dial verdict is derived from
     the measured evidence mix and pinned to the absolute ladder —
     the contract band is consulted ONLY after the dial number is
     fixed. A scorer that knows the armed band before measuring
     produces verdicts that park at band-max (ch-005: 7 under band
     6–7, 5 under band 4–5, same text, same day). The number is
     read off the evidence, never off the edge.
  2. **The counting grammar is pinned** — two scorers must produce
     the same numbers on the same text:
     - *re-pricing event:* a beat where a state changes hands at a
       price — a lane-move, a counter delta that re-prices (number →
       new meaning), a decision executed, a verdict rendered, a cost
       landed. NOT counted: restatements of a standing state, texture
       without delta, repeat ticks of the same counter within one
       scene (count a counter's moves once per scene).
       **Magnitude-weighted (2026-10-11 — the boring-action fix):**
       events count by consequence — cosmetic tick ~0.3 · re-priced
       1 · irreversible (can't be undone/unsaid/unlearned) 2. Twenty
       trivial ticks ≠ fast; one irreversible can carry a chapter.
       The delta check: every chapter is required to produce ≥1
       irreversible change — name it.
     - *re-pricing density:* weighted events / total words × 1000
       (report median-bucket + spread, not a lone mean — a long
       tail of texture hides under a fat average).
     - *texture share:* interiority/description/rest paragraphs vs
       action/dialogue/state-change paragraphs, by paragraph count.
       **The live-pull distinction (2026-10-11 — the tense-slow
       fix):** a texture paragraph carrying a live pull (open
       question / ticking clock / active friction / withheld info)
       counts HALF — pressure-bearing texture isn't slow; only
       decorative texture is.
     - *pressure:* live pulls / total words × 1000 — the fourth
       axis (added 2026-10-11): open questions, clocks, friction,
       withheld info. ≥2/1k fast-side · ~1–2/1k mid · <1/1k needs
       the texture to justify itself.
     - *time-covered:* elapsed in-world story-time / total words.
     - *dead-band:* longest run of words with no re-pricing event and
       no live pull — report line-range + length + LOCATION (a rest
       after a crest resensitizes; a sag mid-chapter doesn't — judge
       bands by function, not just length).
     - *tempo-profile variance (added 2026-10-11):* count the
       chapter's NT/ST settings (summary / scene / stretch / pause /
       iterative). A healthy chapter visits 3–4; uniform tempo
       across the whole chapter is a pathology regardless of dial.
  3. **Dial mapping (the composite):** density ≥5/1k pushes fast ·
     2–5/1k mid · <2/1k slow; texture ≤30% pushes fast · 30–55% mid ·
     >55% slow; time-covered <1hr/1k pushes fast · 1–4hrs/1k mid ·
     >4hrs/1k slow; pressure ≥2/1k pushes fast · <1/1k pushes slow
     and requires the texture to carry a pull. The dial sits where
     the composite sits; a dead-band >400w pulls one notch toward
     slow; uniform-tempo pathology pulls one notch toward slow.
     The verdict states the measured values AND the composite — a
     dial that lands exactly at band-max must defend the margin
     with its numbers, not its vibes. **Grain check (2026-10-11):**
     the prose render must match the declared tempo — staccato under
     a stretch beat, subordination inside a fast beat = a noted
     mismatch (feeds D2, doesn't move the dial).
  4. **Band citation (drift detection):** the PACE line quotes the
     armed band verbatim from `contract.md` + the contract's
     changelog date of the band rule (`band: <verbatim> @<date>`).
     A score filed against a superseded band is a config-drift
     finding, same class as the gate's gate-diff check.
  Out-of-band reads follow the contract's escalation (default
  grammar: **band+1 = rare-case** — tolerated once, declared
  emotional chapter, never two consecutive · **≥ band+2 =
  PACE-FLAG** structural · **≥ band+3 = PACE-FLAG + CRITICAL
  drop-flag**).

- **CONTRACT-DELIVERY** — the tag table, measured not vibed
  (author-ruled 2026-10-11 — the same hardening as PACE):
  1. **Locked verdict set — exactly four:** `paid` / `idle` /
     `starved` / `held`. No qualified verdicts in the verdict cell
     ("paid — thin", "idle (seeded)", "held — bonus" are banned
     shapes; texture belongs in the evidence column). The contract's
     own held-tag grammar `held (beat-bonus)` is the single legal
     qualifier — the contract wrote it, the scorer didn't.
  2. **Dose floor for `paid`:** a beat-tag is `paid` only when its
     payment registers as a **re-pricing event** under this file's
     pinned counting grammar — a lane-move or a priced delta
     (a spend, a growth, a domain-expansion, a thing built — the
     contract's own words, now bound to the motion rules). A token
     gesture (a panel ding with no cost, a tag-name mentioned) =
     `idle`, and the evidence column says what it touched without
     re-pricing.
  3. **The idle→starved clock:** every beat-tag row carries its
     streak (`idle ×N — last paid ch.M`). A beat-tag `idle` in two
     consecutive chapters reads `starved` on the second — matching
     the contract's "starved tag ×2" escalation; `starved` is a
     count, not a mood. A tag can't park in idle forever.
  4. **Cadence rows run on the clock, not the crown:** a cadence
     row reports `win #N of window ch.A–ch.B · due by ch.C —
     paid-early / on-time / late / missed`. "This IS the scheduled
     win" is a banned verdict — any win declaring itself the
     scheduled one is a tautology, not a measurement.
  5. **Declared-before-draft rule (the post-hoc ban):** countable
     PAYS rows are the plan's `**PAYS:**` rows as they stood at
     plan-lock plus the standing contract tags. A row declared
     after the draft was written (a "post-hoc declaration" in
     loads-used, a plan edited post-draft) files as
     `declared-late — informational, not countable` — ch-005 scored
     3/3 on rows painted after the shot; that's a hit on a moved
     target, not a delivery. A plan carrying NO declared rows is
     itself noted (`plan carried no PAYS — contract tags measured
     only`), never silently back-filled.
  6. **Contract-version citation:** the table header cites the
     armed tag-set + the contract's changelog date (`tags:
     <beat/held/cadence set> @<date>`). A verdict filed against a
     superseded contract row (the "Pace band 6–7 → held" row on
     ch-005's pacecheck) is a config-drift finding, same class as
     the gate's gate-diff check.
- **PREDICTED-TOP-COMMENT** — one line, the likely top complaint or
  delight — cheap reader-affect simulation.

## SI-7. Dual reporting & the machine-readable tail

- **Capped dims dual-report:** `A5: 3/5 raw · 5/5 vs solo-ceiling ·
  cap: structural`. Raw feeds the ledger + sub-90 trigger (a bought
  spend still costs the reader); vs-ceiling feeds execution trend.
  `cap:` values: structural (chapter-type), no-cast (B2/A5 solo),
  contract-absent (C3 where no meter owed), none.
- **Dim table** — one row per dim: `| dim | raw | ceiling | cap |
  evidence-line | confidence (solid/soft) |`. The director's
  loss-itemization reads this directly — no re-derivation.
- **LOSS-ITEMIZATION** — every point under 90 classified:
  `pts lost → dim → structural-debt | execution-fault |
  tic-accumulation → upstream owner (planner-wave / writer-step /
  checker-blind-spot / scorer-instrument)`. This is the sub-90
  protocol's raw material.
- **Rank-statement** (calibration tail): "better than ch.N−1 / worse
  than ch.N−2" — ordinal claims are more defensible than point gaps;
  a contradiction vs totals (>±4) is a flag.
- **Uncertainty** — totals report `83/100 ±4` — bands carry the
  decision; points carry the rank; ± kills false precision.
  **At decision edges the interval is the verdict (added
  2026-10-11):** a `90 ±4` is an interval containing both "ship"
  and "redo" — it may never be reported as "clears by +0 headroom."
  The score file reports the interval; the caller decides.
- **Outcome-blind file (added 2026-10-11):** score files carry no
  ship-status framing — no "CLEARS the bar," "headroom," or "SHIPS
  at NN." The scorer is a judge, not a customs officer; the
  consequence-comparison lives with the caller (gate → director),
  never inside the verdict.
- **First-pass ledger (added 2026-10-11 — the survivorship fix):**
  every chapter's FIRST post-gate score appends one row to
  `story-bible/scores/first-pass-log.md` (`date | ch | text-state
  (vN / post-fix) | total | weakest-3`) — append-only, never
  rewritten. Re-scores after revision append new rows. The shipped
  archive is left-truncated by design (redo until ≥90); the ledger
  is what keeps "everything reads excellent" honest — first scores
  stay visible.
- **Multi-run governance (added 2026-10-11):** the first canonical
  post-gate verdict owns `score.md`. Instrument re-runs (pace
  probes, calibration checks, audits) are advisory-only: they file
  as `score-<purpose>.md`, declare "does not overwrite score.md"
  in the header, and name their run-order. A later run diverging
  >±5 from the canonical total doesn't replace it — it stamps
  `DISPUTED` on the canonical file and the author decides which
  stands. Three score files beside each other with no rule for
  which governs is a shopping surface, not redundancy.

## SI-8. Calibration & drift control

- **Anchor set** — `story-bible/scores/anchors.md`: 2–4 excerpt
  pointers (chapter file + line range) spanning the scale, each with
  pinned dim-scores + one-line rationale. Seeded from the first scored
  chapters; grown as chapters ship. Anchors are facts, not anchors to
  match — the scorer scores them blind at Pass 0.
- **Recalibration triggers** — every scorer change (prompt/model),
  every ~5 chapters, or on a flagged divergence: re-run the anchor
  set; per-dim ≥2 or dim-total >3 = CALIBRATION-DEVIATION, surfaced
  in the score file.
- **Distribution monitoring** — the director tracks per-dim means and
  3-share over time in director-notes; rising 3-share = central
  tendency creep; rising mean = leniency drift. Both = anchors stale.
  **Insensitivity audit (added 2026-10-11):** the phase file reports
  each dim's 5-rate across the phase; a dim at ≥90% 5-rate over a
  phase isn't excellence — it's a dim that can't see losses (the
  dataset's losses concentrate in countable dims — D2 register, B5
  peak position — while vibe dims never dip below 4). A dim that
  never fails is a detector that never fires.
- **Anchor self-reference warning (added 2026-10-11):** anchors are
  excerpts from the novel's OWN chapters — the instrument measures
  *relative* quality ("as good as the best this book has written"),
  not absolute. If the whole book sits at a real-world 80, the
  anchor set can't detect it. Mitigation: pin anchors once and do
  NOT re-pin upward as chapters improve (a rising anchor silently
  re-baselines "5"); consider seeding one external published excerpt
  per scale point when a suitable corpus exists.
- **Assimilation rule** — the scorer never sees prior scores
  pre-verdict; the rank-check runs post-verdict.
- **Second-pass rule (rewritten 2026-10-11):** decision-edge
  ±4 → `DECISION-EDGE` — mandatory second scorer before the chain
  completes (see SI-4.7); band-edge ±4 → advisory `SECOND-PASS`.
  The second scorer is a different fresh-eyes run; agreement
  validates, disagreement >±5 reports both scores + `DISPUTED`.

## SI-9. Honest limits

- One scorer over one corpus = no true inter-rater reliability; all
  validity rests on anchors + seeds. Accept and monitor.
- Reader-state instruments (NES/TS/SWAS) were validated for reader
  self-report; as text-probes they're justified heuristics, not
  psychometrics — treat dim scores as argued judgments with evidence,
  not measurements.
- Retention thresholds are crowdsourced priors; a text scorer predicts
  content-share of drops, never packaging/mismatch drops.
- The scorer reads back-to-back in one session — no week-wait, no
  comment-section, no genre hunger. The proxies (cold-open pass,
  CONTINUE, predicted-comment) are the best available and remain
  proxies.
- 17 heterogeneous dims summed presume a latent "chapter goodness"
  factor (Messick). The Overall front + divergence flag are the
  partial corrective; after ~30 scored chapters, a factor check on
  dim intercorrelations is owed.
- **±4 vs point-decisions (added 2026-10-11):** the instrument's
  honest uncertainty (±4) is coarser than the decisions it feeds
  (a 2-point window between floor and bar). Inside the uncertainty
  band it cannot certify ship/no-ship — the mandatory second scorer
  is the resolution mechanism, not a confidence nicety.
- **Anchor scope (added 2026-10-11):** self-anchored calibration
  detects drift *within* the book, never the book's absolute level.
  "Excellent" means excellent-for-this-instrument; the reader model
  (SI-5) and external anchors are the only bridges to absolute.

## SI-10. The blind sit-test (added 2026-10-16 — the external bridge SI-9 names)

Absolute scoring can't be gamed deliberately, but it *drifts* —
anchors are self-drawn, dims are self-defined, and the judge learned
to write in the same house style it's judging. The blind sit-test
converts the question from "how good is this chapter (by our
instrument)" to **"can the judge tell our prose from the corpus's
published prose, and which does it prefer"** — comparative, unlabeled,
unfakable by the rubric.

**Mechanics:**

1. **The caller prepares the pairs** — the scorer never sees labels.
   Before the judge pass, the spawning run (the chapter-gate) writes
   `work/chapters/ch-NNN/blind-pairs.md`: **3–4 passage pairs**
   (draft vs. a corpus chapter the register card cites), matched by
   beat-class — one quiet/texture stretch, one spike/peak beat, one
   dialogue exchange, +1 free choice. Each pair is two unlabeled
   passages of comparable length, order randomized. The label key
   sits in a `<!-- KEY -->` footer at the file's tail, below an
   explicit do-not-read line.
2. **The scorer judges blind** — for each pair: which passage pulls
   harder (more specific, more alive, more *there*) + one line why.
   Verdicts file into score.md's `## Blind sit-test` block. The
   scorer is told the passages are "two candidates" — not which is
   ours. Pair-judgments must precede reading the key; a score file
   whose sit-test section shows knowledge of the labels (a
   verdict that argues "ours" or "corpus") is non-conformant —
   re-run it.
3. **The reveal is the caller's** — after the scorer files, the
   gate-runner appends the reveal to score.md: `BLIND: draft won
   N/M — <which classes lost>`. The scorer never self-reveals.
4. **What it feeds** — the win-rate is NOT part of the /100 (it's a
   different instrument reading a different question). It lands in
   the score file's Calibration block + `first-pass-log.md`, and the
   director reads it in its State read: a draft losing its quiet-beat
   pair three chapters running is a register-ceiling signal no dim
   carries. Corpus wins get LOSS-ITEMIZATION rows naming what the
   corpus passage did that ours didn't — the most honest diff the
   system owns.

**Scope:** fires where `CORPUS` is armed (style.md cites a reference
text). Novels without a corpus report `BLIND: unanchored` — an
honest gap, never a pretend verdict.

**Why it's safe where anchors aren't:** the anchors calibrate *within*
the book; the sit-test measures *against* the field. A whole-book
drift that lifts every anchor still loses pairs it can't see coming —
the corpus doesn't drift with us.
