# 08 — Plan-time engagement: which pull-decisions must be locked before word one

*2026-11-11. Fresh R&D pass + keeper audit of `chapter-planner/`, feeding
its rebuild. The question: which properties of an engaging chapter are
decided at plan time — and how does the locked spec carry them so the
chapter-drafter's reader-model machinery runs on ground, not sand.
Sources fetched and graded measured / documented / inferred / vibes.
Builds on 01–07 (writer-side); this doc is the plan-side twin of 06.*

## §0 The one-paragraph answer

The incumbent already knows the doctrine — PITQ, question-stack,
promise-ledger math, three tension structures, pace grammar all sit in
loaded files — and ch-001's spec proves that doctrine *audited* is not
doctrine *derived*: the plan carried pull intent (PITQs, a pull
manifest, [P+] deltas) and still produced a chapter the author scored
60, because the pull was verified in a review hunt, never generated as
plan content. The research is sharper on this than the writer-side
question was: **discourse ordering is a measured plan-time
determinant** (the same events yield suspense, curiosity, or surprise
purely by where information sits — Brewer & Lichtenstein); **reader
knowledge-state is a formal, per-position object** (disclosure
timelines, dramatic-irony processing); **reader-response trajectories
are a working generation-time control target** (ReaderScope,
trajectory-guided generation — the field's own diagnosis is verbatim
ours: generators optimize plot, not reader response); and **LLMs
mis-place turning points by construction** (climax/setback land early;
+40% improvement when discourse features are declared). A plan cannot
write the pull — but it can and must *locate* it: the chapter-question,
per-scene reader-state deltas, prices and where they become visible,
which escapes close, the temperature curve and its peak, what the
opening owes by paragraph three, and which loops stay open at the
close. Those are the spec fields the drafter's pull-cards consume —
and the incumbent left every one of them to draft-time invention.

---

## §1 PLAN-TIME DETERMINANTS — what a plan can and cannot decide

*Ranked by evidence strength, mapped to where each lands in the spec.*

### 1.1 Discourse ordering — the strongest plan-time lever the incumbent never pulled

- **Brewer & Lichtenstein, structural-affect theory (1982, reader
  studies):** suspense, curiosity, and surprise are produced by the
  *discourse's* arrangement relative to the event order, not by the
  events. Suspense = initiating event early + delayed outcome.
  Curiosity = a significant event withheld *but the reader is told
  something is missing*. Surprise = critical information omitted
  *silently*, revealed late. **Measured.** The repo already carries
  the same triad (`scene-and-tension.md` §2's three tension
  structures) — as doctrine the planner loads and the review hunts
  nothing with.
- Consequence: **every reveal/question in a plan carries an implicit
  discourse-order decision** — whether the reader knows more than the
  POV (suspense/irony), the same (discovery), or less (curiosity,
  when the gap is visible). The incumbent's `## Withhold` names *what*
  stays hidden and never names *what the reader knows about it*.
  Ch-001's blank window worked as curiosity-structure only because the
  drafter rendered the gap visible at plan-unpinned moments.
- **Dramatic irony is measurable processing load** — neurocinematics
  corpus (Cabañas et al., Frontiers 2023; the Lloyd DI corpus):
  viewers shown privileged information the character lacks produce
  spontaneous false-belief tracking — longer viewing at
  representational conflict, more mental-state inference. "Entirely a
  product of directorial choices regarding the distribution of story
  information." **Measured** — knowledge asymmetry is a director's
  (planner's) knob, not a prose emergent.
- **Volpe & Viganò** formalize the reader's information state per
  *disclosure step*: the character's epistemic state is fixed on the
  narrative timeline while the reader's evolves along the disclosure
  timeline. **Documented** (formal model) — i.e., "reader knows X at
  scene N" is a definable field, exactly what `READER-ENTRY` needs.

**→ Plan-time decision:** per scene, the **knowledge mode** —
reader<POV (curiosity-structure), reader=POV (joint discovery),
reader>POV (irony/suspense) — plus per thread the awareness rule
(visible gap vs silent omission). This is the single highest-leverage
field set the spec lacked.

### 1.2 Turning-point placement — LLMs get it wrong by default; declaration fixes it

- **arXiv 2407.13248** (human-vs-LLM narratives, discourse analysis):
  LLM stories are "homogeneously positive and lack tension"; turning
  points TP4/TP5 (major setback, climax) land *systematically early*
  vs human stories — the model nails setup pacing and compresses the
  load-bearing back-half. **Measured.** And: explicit discourse-
  feature integration improved diversity/suspense/arousal >40%.
  **Measured** — declaring the structure is the counter.
- **Sui Generis expert read** (arXiv 2501.00273): human twists are
  foreshadowed and developed under near-uniform information density;
  LLM stories "rapidly accelerate over time without fully resolving
  the plot." **Measured** — tempo mis-scheduling is a plan-shape
  fault, not a sentence fault.
- **Ch-001, measured locally:** the priced question (the blank
  window) assembled at ~82%; ~130 lines of inventory preceded it. The
  plan *said* "state-change event in ¶1" for the arrival — but the
  chapter's actual pull-peak had no declared position, and the spec
  let the first ~40% run unpriced. A hook-phase event-budget pin
  existed and covered only the *first* event — nothing pinned where
  the chapter's pull *peaks*.

**→ Plan-time decision:** the **pull-curve** — where the first priced
question lands (bound, not hope), which scene carries the chapter's
peak and roughly where it sits (~%), which scenes are marked rests,
and the per-scene temperature sequence. A curve the drafter renders
against and the probe can diff.

### 1.3 Per-scene reader-state deltas — the object, now at plan granularity

- **Kellogg / Flower & Hayes protocol studies:** writers who formed
  *rhetorical plans* — plans for audience and purpose — produced
  higher-rated texts; expert knowledge-crafting maintains three
  representations (author's content, the text, **the reader's
  interpretation**). **Measured** — the expert difference IS the
  reader-model, and it lives in the plan.
- **ReaderScope (EMNLP 2026):** "existing LLM-based generators
  typically optimize plot structure, consistency, or local text
  quality, without explicitly modeling reader-response dynamics as
  generation-time control targets" — response-trajectory control
  improves pairwise human eval. **Measured.**
- **Trajectory-guided generation (arXiv 2611.00469):** predicting
  future reader responses as low-dimensional trajectories and
  steering generation along them improves trajectory fidelity
  12–35% while preserving coherence. **Measured** — a declared
  reader-state sequence is a usable control object.
- **Ch-001 run-2, local:** the drafter appended reader-side cards at
  Step 0.9 to the *same locked plan* → probe held scene 1 completely,
  author est. +10–15. Confounded (register swap + probe loop ran) —
  **inferred**, not clean attribution — but the only ablation pair
  the repo has.

**→ Plan-time decision:** per scene `READER-ENTRY → READER-EXIT`
(page-state-derived, beat granularity), `PRICE` + *the beat it becomes
visible at*, `ESCAPE` closes/narrows, `SPIKE` assignment (which beat
carries the apex + what it re-prices — the verbatim line is the
drafter's), `LOOP opens/pays/holds`, `TEMP`. The drafter's Step-0.9
"derive-when-absent" becomes confirm-and-refine — the derivation the
run-2 log shows working *moves upstream*.

### 1.4 The chapter-question — the one loop the whole chapter exists for

- The doctrine exists (`scene-and-tension.md` §5 question-stack: a
  healthy chapter opens ≥1 question at each radius it touches and
  pays at its own radius) — but only as a *review hunt* (whole-plan
  review: "name the open question at each radius"). Ch-001's spec
  never declared one; the review didn't require it (the hunt asks
  whether questions exist, not which one the chapter is *about*).
- StoryWriter ablation (arXiv 2506.16445): reducing the outline to
  generic sentences dropped all six quality criteria — detail *in
  the plan representation* is the lever. **Measured.**

**→ Plan-time decision:** `CQUESTION:` — a header field naming the
question the chapter is about (resolves or pivots at close). Cheap,
top-attention, and it converts "connective-tissue chapter" from a
review verdict into a design choice the author can accept or reject.

### 1.5 Hook placement, opening-pull, exit-state — the boundaries are decidable

- **Royal Road retention evidence** (platform-scale but informal —
  measured-by-aggregation, grade: documented-real): reader drops
  cluster at specific chapters and are observable per-chapter; the
  chapter-end question "click next or close tab" is the platform's
  atomic unit; first-chapter promise-delivery (title/synopsis/
  chapter-1 alignment) drives 75–90%+ retention deltas; one author's
  drop at ch.7 traced to *structure* (exposition before complication)
  and fixed by reordering — the same words, different order.
- **Cliffhanger studies** (02.B2(d), Media Psychology 2024, N≈475):
  unresolved endings raise want-next *without* lowering enjoyment —
  "would continue" is a real construct. **Measured.**
- **100-Endings (arXiv 2604.09854):** thick per-beat specs
  (narrative function + info revealed/withheld + tension mechanism +
  stake escalation) constrain generation away from template;
  ablation → collapse. **Measured** — the *fields* are the lever.

**→ Plan-time decisions:** `OPENING-PULL:` (first priced question +
landing bound — every chapter, not just hook-phase), `READER-GROUND:`
(what the reader can state by ¶3 — POV condition + one live question;
the T-1 comprehension fix is a *plan* decision: premise-critical
facts owed ≤~500 words are scheduled, not improvised), `EXIT-STATE:`
(≥1 loop held open + hook type + the kicker's job — the chapter
exits holding, per reader-model §9's tidy-closure counter).

### 1.6 What a plan demonstrably cannot decide

- **Line-level pull** — the verbatim spike, the price-line sentence,
  the micro-question per paragraph-block: render decisions. The plan
  that tries to write them becomes prose-in-disguise (and 06's
  constraint-budget evidence says they fail there anyway).
- **Delivered temperature** — the plan declares intended TEMP; the
  delivered map is a draft receipt (R4). Plan asserts shape; draft
  delivers band.
- **Felt success** — unchanged honest bound: the spec carries
  *structural preconditions*. AUTHOR-SCORE stays the metric of
  record.
- **Candidate openings/turns/kickers** — stay draft-side (§8 of
  reader-model; the model's distribution breadth is only exploitable
  at generation). The plan's job is to declare the *decision points*
  and the *axes* the candidates must differ on — a plan that marks
  hook-critical scenes *is* the drafter's cold-select trigger.

---

## §2 INPUTS — what must be in the planner's context for pull

*The incumbent's Wave-0 load is canon-complete and pull-poor. Rows
below are the delta; the canon stack is unchanged (audit §5).*

| Input | Pull-relevant? | Grade | Form it takes in the rebuilt Wave 0 |
|---|---|---|---|
| `director-brief.md` | **yes — the prescription layer** | measured (its BEST/WORST rows are already pull-shaped: "starves the armed arrival," "nothing bad happens") | unchanged — mandatory, never waivable |
| `director-state.md` promise-board | **yes — the cross-chapter loop-ledger** | documented (the board is promise-aging at span granularity) | FULL read of the pressure-sort rows — feeds LOOP-SEED + due-bys |
| `prose-window.md` | **yes — the only felt evidence about shipped pull** | measured (promised-not-felt / dead bands are pull findings by definition) | unchanged mandatory block — its flags land in the frame |
| **Last chapter's `reader-probe.md` + `writer-runlog.md ## pulls`** | **yes — the delivered pull truth** | measured locally (the probe caught the sag the plan never saw; the ledger is what actually opened/paid/held vs declared) | **NEW load** — the planner currently inherits nothing about whether the last plan's pulls *landed*; this is the LOOP-SEED source and the engagement repeat-offender watch |
| `pending-ledger.md` + `lookahead.md` | yes — due/opened questions | documented | unchanged — feeds loop due-bys |
| `reveal-plan.md` | yes — the withholding budget | documented | unchanged — feeds withhold-mode rows |
| `emotional-map.md` closing emotion | yes — the carried felt-state | documented | unchanged — carryover rule input |
| `state-board.md` knowledge rows | yes — needed for K-MODE (what the POV legally knows vs the reader) | documented | unchanged — but now *used* for knowledge-mode, not just canon walls |
| Last chapter's summary + shipped .txt tail | yes — page-state ground truth for READER-ENTRY | measured (ch-003 R1: trackers record planned state; the reader's model is built from the page) | unchanged — now additionally the page-state base for reader-deltas |
| `story-bible/reader-signal.md` (when exists) | yes — real pull signal | conditional, unchanged | unchanged |
| Mid-stack doctrine files | ~0 at Wave 0 — they're already saturated (04); the gap is translation not doctrine | measured (lost-in-the-middle: 35-file load ≈10 effective inputs) | `_shared/reader-model.md` joins the load at **FULL — adjacent to the Pull Pass**, not buried (position law); craft files stay cited doctrine |
| Dead weight to not add | — | — | full tracker dumps (already pins-first), more craft files, any felt-self-judgment instrument |

**Inputs verdict:** the pull-informative set is *small and already
half-loaded*: brief + promise-board + prose-window + pending-ledger +
**last-probe+pulls** (new) + reveal-plan. The planner's load grows by
one artifact pair and one doctrine file — everything else is a
re-pointing of files already opened.

---

## §3 KNOWLEDGE — what the planner must carry vs load vs derive

The 04 census's operative verdict holds at plan tier: **the write side
is doctrine-saturated; the gap is translation.** Almost nothing new is
needed as *knowledge* — what was missing is a derivation step that
consumes what's already loaded.

| Knowledge | Where it lives | Evidence |
|---|---|---|
| Reader-side field semantics (the pull grammar) | **loaded** — `_shared/reader-model.md` at FULL adjacent to the Pull Pass | the contract the drafter consumes (measured-design) |
| Suspense/curiosity/surprise as ordering decisions | **loaded** — `scene-and-tension.md` §2 + §5 | Brewer-Lichtenstein (measured) — the file already names the three structures; the plan needs the *assignment procedure* (K-MODE per scene), not more theory |
| Suspense geometry (goal + named loss + closing escapes) | **loaded** — `reader-model.md` §4 | Gerrig-Bernardo (documented) + arXiv 2402.17119 escape-path attack (measured — adversarial plan-breaking works at outline level) |
| Loop economics — open/pay/hold, decay, progress payments | **loaded** — `scene-and-tension.md` §3 promise-ledger math + `reader-model.md` §3 | documented; decay horizon is craft-calibrated (20-ch decay threshold = doctrine, vibes-grade — mark it) |
| Temperature alternation | **loaded** — `reader-model.md` §5 | Reagan + LitBench tonal-shift (measured at arc/pair granularity; per-scene is inference) |
| Scene/sequel units, PITQ, question-stack | **loaded** — `scene-and-tension.md` §1/§2/§5 | Swain + Köppe & Onea (documented/measured) |
| Turning-point mis-placement counter | **carried** — the pull-curve declaration format itself | arXiv 2407.13248 (measured): LLM puts climax early — the counter is a declared peak position, not a rule |
| Plan-time candidates axis | **carried** — option-generation discipline (rows must differ on pull-structure axis, not costume) | 06 §1.2 diversity evidence + ModeX modal-warning (measured, applied one tier up — inferred) |
| Page-state filter for READER-ENTRY | **carried** — the SimToM rule (reader-model §2 already encodes it) | SimToM + Kellogg curse-of-knowledge (measured) |
| Foreshadow/payoff distance | **loaded** — promise-ledger + pending-ledger | documented (event-boundary distance beats page distance — Hahamy event-reactivation at boundaries is measured; the "obviousness × distance" craft rubric is documented-secondary) |

**Minimal knowledge set = the Pull Pass procedure itself** — a
derivation order + the field formats. Everything it applies is already
in files the planner loads or in `reader-model.md`. **What's NOT
needed:** new doctrine files, a pull-scoring rubric, reader-persona
simulations, a second probe at plan price (the hostile review's new
hunts cover plan-level pull structure; a cold *reader* at plan price
scores conformance-to-intent — the plan IS intent, so a probe can't
experience it. The honest plan-side instrument is the *deltas diff*:
does declared pull exist and is it priced — checkable structure, not
felt judgment.)

---

## §4 FAILURE MODES — why plans go flat, and the counter per mode

| Mode | Mechanism (evidence) | Counter in the rebuilt planner |
|---|---|---|
| **Event-list planning** — the chain is a timeline, not a causality | and-then joints are the tell (Parker/Stone — documented); the incumbent's connector rule already hunts this | keep the connector hunt — but it's necessary-not-sufficient: ch-001's chain was fully THEREFORE/BUT-linked and still flat. **Causally-linked flatness is real**: a beat can be caused and still carry no live question → the Pull Pass's per-scene delta is the second test (a beat whose READER-EXIT≈ENTRY and LOOP rows are empty is unpowered even when caused — fold or re-price at plan price) |
| **Planning plot, not reader experience** — the spec says what happens, never what the reader holds | ReaderScope's diagnosis verbatim (measured); Kellogg's rhetorical-plans finding (measured); ch-001 spec: 9/9 manifest rows "landed" nominally, every price invisible until the drafter invented it | the Pull Pass derives reader-deltas *before* event-engines — the plan's object changes from event-log to reader-model at derivation time |
| **Uniform scene weight / no declared tempo** — every scene the same charge, no peak | LLM turning-point mis-placement (measured, 2407.13248); Sui Generis acceleration-without-resolution (measured); ch-001 241-line uniform band (measured locally) | the pull-curve: per-scene TEMP + declared peak scene + marked rests — the plan that can't name its peak has none |
| **Unpriced questions** — QUESTION measures formulability, not cost | ch-001 (measured): probes priced at zero until the drafter invented "the house already priced his death once"; 100-Endings thick beats carry stake-escalation per beat (measured) | `PRICE:` mandatory at plan level with a named visibility beat; `ESCAPE:` closes visible doors — a QUESTION whose PRICE can't be named is a plan-gap, same class as a COST that restates the want |
| **Canon-coverage planning** — beats chosen because owed, not because they pull | the frame's owed-beats are obligations; a plan that delivers them with zero pull is conformant and dead | the Pull Pass runs on the *picked* beats — owed beats that can't carry a delta get the missing-material treatment (escalate/re-cause), not a texture pass |
| **Tension-free middles as connective tissue** | doctrine anti-pattern (toll-booth / mystery-without-awareness); whole-plan review hunts sag zones post-hoc | pull-derivation is per-scene: a [T] beat names the *specific ledger row* it carries, from the chapter's own loop-ledger — not a vague "live pull" |
| **Curse of knowledge in the plan itself** — READER-ENTRY written from plan-secrets | Kellogg (measured); SimToM (measured) | page-state rule carried at plan level: READER-ENTRY cites only prior pages/summaries — the plan-gate's RM-1 hunt applies to the spec too |
| **The plan reads as prose** — a lyric plan is a style suggestion | incumbent rule already exists | keep: functional-register plan rule |

---

## §5 THE KEEPER AUDIT — every mechanism of the incumbent, verdicted

*Read line-by-line of `chapter-planner/SKILL.md` + `plan-gate.md` +
`spec-schema.md` + `_shared/plan-review.md` + `tools/plan-check.sh`,
cross-checked against ch-001's actual spec/review/run-log. Verdicts:
KEEP (carries forward, named reason) / REWORK (right idea, wrong form
for the engagement goal) / KILL (dead weight or flatness-
manufacturing). Nothing drops silently.*

### 5.1 Loads & context machinery

| # | Mechanism | Verdict | Evidence / what it becomes |
|---|---|---|---|
| L0 | Contract header — procedure/doctrine separation ("rules accreting here without an enforcement row are conventions"); the mechanics-base + pull-layer + engine-layer header blocks | **KEEP** | the header is where the binding contract lives — gains one new block (the pull-layer paragraph) pointing at `reader-model.md` + this doc |
| L1 | `reference-library` mandatory loads (scene-and-tension + composition-engine + pov-and-distance; serial-craft for opening/ending waves; editorial-diagnosis; pacing-and-tempo + pace-craft; event-banks on trigger) | **KEEP** | doctrine-saturated is not the problem (04) — these are the files the Pull Pass *applies*. Add `_shared/reader-model.md` at FULL adjacent to the pull-derivation step (position law) |
| L2 | Image-test hard bar | **KEEP** | structural, unrelated to pull — stays |
| L3 | Planning load (director-brief + powers + pipeline + calendar/timeline + state-board + arc/phase + reveal-plan + emotional-map + foreshadow + progression + arcs/growth + last-summary/txt-tail + story-health + prose-window) | **KEEP + 1 add** | every row earns its place (each feeds a named decision); **add last chapter's `reader-probe.md` + `writer-runlog.md ## pulls`** — the delivered-pull truth the planner currently never sees; and `reader-model.md` FULL |
| L4 | Wave-0 frame (owes / opens-from / must-not + material audit INSUFFICIENT-MATERIAL/WIPE → STOP+escalate) | **KEEP + extend** | the veto is the planner's spine against waving on sand — **add a pull-inventory row**: inherited live loops (LOOP-SEED), last-probe dead zones, promise-board aging rows due — the frame now states the chapter's *tension debt*, not just its canon debt |
| L5 | `reader-model.md` not in planner load | **REWORK** | the pull grammar is cited as "the planner may pre-fill" — upgrade to the Pull Pass's working grammar, loaded adjacent to that wave |

### 5.2 The derivation spine (shape → anchor → beat chain → engine pass → constants → dims)

| # | Mechanism | Verdict | Evidence / what it becomes |
|---|---|---|---|
| S1 | Wave 0.5 chapter-shape (shape log, never-2x-closing, coverage-ledger nominations, SHAPE declaration) | **KEEP** | variety-at-macro is real pull structure (serial-craft reader-fatigue math); the shape row is also where temperature *shape* partially lives |
| S2 | Beat-type menu (conflict/transaction/intel/craft/world/emotional/turn/pressure/discovery) + tracker nominations | **KEEP** | feeds beat-class variety — the anti-flat-band mechanism at content granularity |
| S3 | Wave 1 anchor (who/where/moment + POV check + must-connect) | **KEEP** | the opening-position decision; gains READER-GROUND (¶3 state-able) |
| S4 | Beat chain who/where/do-what/result/then-what | **KEEP** | the spine's event skeleton — necessary, feeds engines |
| S5 | Unit-typing (scene/sequel + amputation flags) | **KEEP** | Swain discipline; sequel-vs-scene is also the rest-beat machinery the temp-curve needs |
| S6 | PITQ per goal-vs-opposition beat | **KEEP** | the formulable-question test — but see S10: formulable ≠ priced |
| S7 | Content-type per beat | **KEEP** | variety bookkeeping |
| S8 | Pace-class `[P+]/[P]/[T]` + delta rule + `[T]`-needs-pull | **KEEP + sharpen** | the `[T]`-pull rule was right but weak ("names its live pull" — vague). Sharpened: a `[T]` names the *specific loop-ledger row* it carries (from the chapter's declared ledger), or folds |
| S9 | Connectors THEREFORE/BUT/MEANWHILE (and-then = unpowered) | **KEEP** | causality machinery — genuinely prevents event-list planning at the joint. **But insufficient alone**: ch-001 was fully causal and flat. The verdict: keep the hunt, stop believing it tests pull — the reader-delta is the second test |
| S10 | Wave 2.5 Engine Pass (scene grouping + event-side card WANT/FRICTION/ESCALATION/TURN/COST/QUESTION/CHARGE/MANIFEST/MODE-MIX/CAPS + surface rows) | **REWORK — reorder + re-front** | the engine pass is the incumbent's closest thing to reader-model machinery — and it ran *after* the beats were already picked with no pull layer. Becomes the **second half of a two-part Pass**: (a) **Pull Pass** derives per-scene reader-side fields from the chain; (b) engine pass fills event-physics *under* those constraints. Order flips from events→engines→(review audits pull) to beats→**pull**→engines. The unfillable-field rule extends to reader-side: an underivable PRICE or entry=exit is a plan-gap — same class, new fields |
| S11 | Constants derivation (rate-sim, derived-not-asserted) | **KEEP** | measured necessity (ch-002's CS-02) — untouched |
| S12 | Time-passage guard (named passage shapes) | **KEEP** | montage-trap counter — orthogonal to pull, working |
| S13 | Mechanics-stake guard (felt stake per system beat) | **KEEP** | a pull-relevant guard already — it is a PRICE-adjacent field |
| S14 | Relational planning (edge + palette + agenda + unsaid per talk/react beat) | **KEEP** | agenda-collision IS pull fuel in dialogue scenes — the Interactions section stays |
| S15 | Carryover (closing-residue acknowledgement) | **KEEP** | the reader's model continuity — now also feeds READER-ENTRY of scene 1 |
| S16 | Callbacks 0–2 | **KEEP** | cheap, capped |
| S17 | Soft-beat cadence | **KEEP** | bond-economy — orthogonal |
| S18 | "5 options per beat when genuinely open" | **KEEP + axis rule** | options must differ on the *pull-relevant axis* when the beat is pull-bearing (different question opened / different peak placement / different knowledge-mode) — not costume changes. ModeX warning applied one tier up: the modal option is the flat one |
| **NEW** | **The Pull Pass** (Wave 2.4 — between beat chain and engine pass) | **BUILD** | the core addition — see §6 |
| **NEW** | The missing-tension stop-rule (parallel of "unfleshed mechanics stop the line") | **BUILD** | a wave touching an underivable pull — no question, no price, no delta — stops and fixes the beat *there* (fold / merge / re-cause / escalate), never delegates flatness to prose |

### 5.3 Chapter-dimension bundles (Pass A surface / Pass B texture)

| # | Mechanism | Verdict | Evidence / what it becomes |
|---|---|---|---|
| D1 | Skill/panel displays + confirm-don't-teach | **KEEP** | orthogonal |
| D2 | POV & knowledge dimension | **REWORK — extend** | today: POV-legality + balance + transitions. Extend to **K-MODE per scene**: reader<POV / reader=POV / reader>POV — the Brewer-Lichtenstein ordering assignment. The dimension already asks "what does the POV know/not know"; the new question is *where does the reader sit relative to that* — the irony structure is a plan decision |
| D3 | New elements + forge-debts | **KEEP** | working |
| D4 | Special-scenes modules + hook-phase event budget | **KEEP + generalize** | the hook-phase pins (first state-change ≤30%, first non-POV voice, first payoff) measured their absence in ch-001 — **generalize to OPENING-PULL for every chapter**: first priced question + landing bound, not just ch.1–3 |
| D5 | Life-glimpse pick | **KEEP** | mandated cadence — its own pull-card at draft (per drafter contract) |
| D6 | Reveals + fairness check | **KEEP + awareness-mode** | every reveal/withhold gains its Brewer-Lichtenstein mode: declared-gap (curiosity-structure) vs silent-omission (surprise-structure) + due-by. The withhold map currently names *what* stays hidden; add *what the reader knows about the hiding* — "mystery-without-awareness" is the doctrine anti-pattern this kills |
| D7 | Payoffs + mid-chapter-payoff rule | **KEEP** | promise-ledger math — working (ch-001's weakest-3 shows it earned: payoffs weren't the failure) |
| D8 | Emotional arc + spike beat + want-timing | **KEEP — wire to curve** | the spike-beat assignment *is* the pull-curve's peak; merge: the arc names the emotional shape, the pull-curve owns the apex position + per-scene SPIKE. No duplicate declarations — the arc's spike-row cites the curve |
| D9 | Withhold map (≥2 beats) | **REWORK** | as D6 — gains mode + due-by + reader-awareness per row |
| D10 | Theme touch | **KEEP** | orthogonal |
| D11 | B-plot touches | **KEEP** | orthogonal |
| D12 | Ending (hook taxonomy + rotation + debt-due + cut-at-imbalance) | **KEEP + exit-state** | add `EXIT-STATE:` — the ≥1 held loop named (the tidy-closure counter; reader-model §9 + cliffhanger-want-next evidence) |
| D13 | Mandatory checks (joy cadence / direction / character-lock / phase-close intensity / register check) | **KEEP** | all five are span-level machinery with measured histories — untouched |
| D14 | Bundle scaling by chapter size | **KEEP** | sane |

### 5.4 Table, gate, and artifact machinery

| # | Mechanism | Verdict | Evidence / what it becomes |
|---|---|---|---|
| T1 | ONE decision-table + concurrent hostile review | **KEEP + pull-band** | the constraint is explicit. The table gains a **pull-spine band** — CQUESTION, pull-curve/peak, opening-pull, exit-state — presented as option-rows like everything else, so the author *sees pull being decided*. Pull decisions can't hide inside prose descriptions of beats |
| T2 | Whole-plan review (~18 hunts: load/budget, shape integrity, weakest beat, sag zone, payment curve, question-stack, scene/sequel sanity, pace-budget, engine completeness, causal-chain, pull-map, landing plan, beat-class runs, character load, knowledge walls, mechanic completeness, missing thing, social-relation, risk register) | **KEEP — but two hunts get promoted upstream** | the question-stack audit + pull-map dead-zone move from *review* to *derivation* (the Pull Pass produces what the review then diffs). The review keeps its hunts — now running against *declared* pull, which makes them sharper, not redundant |
| T3 | §5.4 self-audit (10 hunts + plan-notes receipt) | **KEEP + 3 rows** | add: pull-card completeness (every scene's reader-block honestly filled — fake-fill extended: `PRICE: abstract` / `READER-EXIT≈entry` = dishonest fill); curve sanity (uniform TEMP unmarked; peak declared); opening/exit (opening-pull bound named; ≥1 held loop at close) |
| T4 | §5.5 hostile plan-gate (mechanical pre-pass → cold review → dispositions → residual sweep a–d → 1-cold-round verify + mechanical → converge/escalate → handoff) | **KEEP + hunts** | add pull hunts: reader-side fake-fill; page-state violation in READER-ENTRY (RM-1 at plan price); uniform-TEMP run unmarked; opening-pull bound missing/late; no held loop at close; K-MODE undeclared; withhold rows missing awareness-mode; `[T]` beats carrying non-ledger pulls. The verify-cap and sweep rules are load-bearing cost machinery — untouched |
| T5 | `plan-check.sh` mechanical pre-pass | **KEEP + extension** | add cheap mechanical rows: pull-manifest `price:` column present; `## Pull manifest` exists (already advisory); reader-side block present per SCENE card; `CQUESTION:`/`PULL-CURVE:`/`LOOP-SEED:`/`OPENING-PULL:`/`EXIT-STATE:` header rows present |
| T6 | `spec-schema.md` sections (all `##` + canon-pins emission) | **KEEP + fields** | schema gains: header `CQUESTION:` + `PULL-CURVE:` + `LOOP-SEED:` + `OPENING-PULL:` (chapter-level) + `READER-GROUND:` under Anchor; per-scene reader-side block promoted optional→required-from-planner; `## Pull manifest` gains `mode:` + `price:` + `due-by:` columns; `## Withhold` gains awareness-mode; `## Ending` gains `EXIT-STATE:` |
| T7 | `**Tension:** 1-10` header scalar | **KILL** | an underived, uncheckable scalar — nothing consumed it (no tool greps it; the plan-review reads everything *else*). The pull-curve + per-scene TEMP carry the actual information |
| T8 | `STATUS: presented → locked` + decision-table picks | **KEEP** | the author-ruled spine |
| T9 | Choice advisory on assembled plan | **KEEP** | batched, load-bearing at lock (its ch-001 verdict priced the design-cost honestly — the one instrument that *named* the risk the author later scored 60) |
| T10 | Ask-first handoff ("Write the chapter?") | **KEEP** | author-locked pipeline discipline |
| T11 | Ask rules (always-ask, unfleshed-mechanics stop) | **KEEP + parallel** | the mechanics-stop is the template the new pull-stop copies |
| T12 | Closed-set ban (no `optional`/`if any`/`may cut`) | **KEEP** | measured necessity (ch-004 starvation) |
| T13 | Plan-prose-functional rule | **KEEP** | prevents the plan itself becoming a style suggestion |
| T14 | Pending-ledger integration | **KEEP** | feeds loop due-bys |
| T15 | Owed-beats-obligations + deviations-required | **KEEP** | tension-debt and pull-debt now join the same accounting |
| T16 | canon-pins.md emission + PRIOR-RENDERS grep | **KEEP** | the pins carry canon-facts; pulls are *not* canon facts — pins unchanged, the loop-ledger lives in the spec proper |
| T17 | `## Engines` appender contract (drafter's Step-0.9) | **KEEP — mostly pre-filled now** | the drafter's "derive-when-absent" becomes confirm-and-refine; the spec that ships pull-cards is "strictly better" becomes *standard* |
| T18 | Spec ≤35KB advisory | **KEEP** | the pull layer adds ~2–4KB of fields — the compression duty already exists |

### 5.5 The audit's verdict on the interrogated candidates

- **Derivation order:** the spine is sound; the fault is *position* —
  pull was derived nowhere and audited once. **REWORK by insertion,
  not reorder-by-destruction.**
- **Beat-chain connectors:** genuinely good causality machinery —
  **KEEP**, but explicitly demoted from "pull test" to "causality
  test"; the reader-delta becomes the pull test.
- **Engine Pass:** genuine keep — **REWORK into the second half of
  the pull-first pass.** Its unfillable-field rule was the honest
  stop-rule; it now also covers reader-side dishonesty.
- **ONE decision-table:** stays; pull surfaces as a band of rows —
  the author sees CQUESTION/curve/opening/exit as *picks*, the same
  way they see shape and anchor.
- **Wave-0 loads:** pull-relevant already (brief promise-board,
  prose-window, pending-ledger) — **+1 artifact pair** (last probe +
  ## pulls) closes the delivered-vs-declared blindspot.
- **"Unfleshed mechanics stop the line":** the best rule in the file —
  **KEEP + clone for tension**: an underivable pull stops the wave.
- **plan-gate.md:** hunts are conformance-grade — canon, template,
  fake-fill, design-cost. **Zero engagement teeth today** — its
  pull-map hunt diffs a self-report. New hunts make the *declared*
  pull checkable (fields present + honest + page-state-legal +
  curve-shaped). The felt-success bound stays honest: the gate checks
  pull *structure*, never pull *quality*.

---

## §6 What I'd build — the rebuilt planner spec (delta)

**The derivation order becomes:**
`load (+probe/pulls + reader-model) → frame (+pull-inventory) → shape →
anchor (+READER-GROUND) → beat chain → **PULL PASS** → engine pass →
constants → dims → assemble → self-audit(+3) → table(+pull-band) +
concurrent review(+pull hunts) → deltas → verify → lock → ask`

**The Pull Pass (new Wave 2.4) derives, in order:**
1. `CQUESTION:` — the question the chapter is about (options on
   different candidate questions; the answer may be "X, pivoting to Y").
2. `LOOP-SEED:` — loops inherited open + due-state (prior manifest +
   pending-ledger + promise-board + last ## pulls).
3. `K-MODE:` per scene — reader vs POV position (curiosity / joint-
   discovery / irony-suspense) + per-thread awareness rule.
4. Per-scene reader-deltas — `READER-ENTRY → READER-EXIT` (page-state
   only), `PRICE` + visibility beat, `ESCAPE` closes, `TEMP` (+prev +
   rest-flags), `SPIKE` assignment (beat + charge — verbatim is the
   drafter's), `LOOP opens/pays/holds`.
5. `PULL-CURVE:` — opening-pull landing bound, peak scene + position,
   marked rests, the temp sequence.
6. `OPENING-PULL:` — first priced question + bound + premise-facts owed
   ≤~500w (`READER-GROUND`).
7. `EXIT-STATE:` — ≥1 held loop + hook type (rotation-checked) + kicker
   job.
8. `## Pull manifest` — the chapter ledger written from the cards:
   `| what the reader holds | mode | opens | pays | due-by | price |`.
   Stop-rule: any underivable field = plan-gap → fix the chain.

**Plan vs draft — the assignment ledger:**

| Decision | Plan (locked) | Draft (drafter-owned) |
|---|---|---|
| Chapter-question | `CQUESTION:` | — |
| Discourse order / knowledge-mode | `K-MODE:` per scene + withhold awareness-modes | renders the modes legal (plants before closes) |
| Reader-state deltas | `READER-ENTRY/EXIT` at beat granularity | re-derives at skeleton, RM-1s plan-secret leaks |
| Price | `PRICE:` + visibility **beat** | the price-**line** verbatim |
| Escapes | which doors close/seen-open | renders the door visibly shutting |
| Temperature | `TEMP:` per scene + curve | delivered-temp map (R4) |
| Spike | `SPIKE:` beat assignment + charge | the verbatim committed line |
| Loops | manifest + per-scene opens/pays/holds + due-bys | maintained `## pulls` ledger |
| Opening | `OPENING-PULL:` + `READER-GROUND:` | 3 candidates at the declared point |
| Exit | `EXIT-STATE:` + hook type | 2–3 kicker candidates |
| Skeleton | — | full ownership |
| Candidates | mark the decision points + axes | generate + select |

**Decision-table placement:** a **pull-spine band** between the spine
rows and the engine rows — CQUESTION (options on candidate questions) ·
PULL-CURVE (peak-placement options) · OPENING-PULL (first-question
options) · EXIT-STATE (which loop holds) · then the scene cards
(reader-block first, event-block second, both in the row). The author
picks pull the same way they pick shape — visibly, once, at lock.

**plan-check.sh additions (mechanical, cheap):** presence rows for the
new header fields + `price:`/`mode:`/`due-by:` manifest columns +
reader-block per scene card.

**plan-gate new hunts:** pull-card fake-fill · RM-1-at-plan-price ·
uniform-TEMP unmarked · opening-pull missing/late · zero held loops at
close · K-MODE undeclared · withhold rows without awareness-mode ·
`[T]` beat carrying a pull not in the ledger · LOOP-SEED disagreement
with prior manifest (a held loop that vanished = a dropped thread,
not a plan choice).

## §7 Rejected wholesale (with the evidence)

- **A plan-time cold-reader probe.** The plan IS intent — a cold reader
  can't experience a spec; it would score conformance. The plan-side
  instruments stay structural (fields present + honest + shaped), the
  felt check stays the draft-price probe. Same honesty bound as 05.
- **More doctrine files.** 04 proved saturation; lost-in-the-middle
  proves addition is dilution. The rebuild consumes what's loaded.
- **Pull-scoring in the gate** — any absolute pull-score on self-output
  is the fake-instrument class (02.B1). Structural diffs only.
- **Per-beat verbatim pull lines in the plan** — plan-as-prose. The
  plan declares decision points and axes; the draft writes the lines.
- **A second full wave-sequence for pull** — the pull decisions ride
  the existing spine (they're rows in the same table), not a parallel
  pipeline. Constraint-budget: the Pull Pass adds ~6 field-rows to a
  process that already handles ~14 per scene card — same declaration
  class, inside the budget.
- **Retiring the QUESTION field** — keep: formulability is still a
  test, now joined by PRICE. The pair beats either alone.
- **`Tension: 1-10` scalar** — killed (T7); nothing read it.

## §8 Source index

| Source | Used for | Grade |
|---|---|---|
| Brewer & Lichtenstein 1982, structural-affect theory | discourse-order → suspense/curiosity/surprise | measured (reader studies) |
| arXiv 2407.13248 — human-vs-LLM narrative discourse | turning-point mis-placement; +40% on declared discourse features | measured |
| arXiv 2506.16445 — StoryWriter ablations | outline-detail → all-6-criteria drop; ordering (NLN) ablation drops complexity | measured |
| arXiv 2501.00273 — Sui Generis | human foreshadow+develop vs LLM accelerate-unresolved | measured |
| ReaderScope (ACL Anthology 2026.emnlp-main.1074) | reader-response trajectories as control targets; "generators optimize plot not reader-response" | measured |
| arXiv 2611.00469 — trajectory-guided generation | predicted reader-response steering | measured |
| Cabañas et al., Frontiers Psych 2023 + DI corpus | dramatic irony = directorial info-distribution; measurable processing load | measured |
| Volpe & Viganò — disclosure-timeline formalism | reader information-state per disclosure step | documented (formal) |
| Kellogg / Flower & Hayes / Carey et al. protocol studies | rhetorical plans → higher-rated texts; curse of knowledge | measured (protocol studies) |
| arXiv 2402.17119 — escape-path attack planning | suspense geometry manufacturable at outline level | measured |
| arXiv 2604.09854 — 100-Endings | thick beat sheets; tension=prediction-divergence | measured |
| Yang 2023 DOC + Re3 + DOME (NAACL'25) | outline granularity → interestingness; dynamic outline co-adaptation | measured |
| Royal Road retention datasets + Litopia account | per-chapter drop visibility; hook economics; promise-delivery retention | documented-real (platform-scale, informal) |
| scene-and-tension.md / serial-craft.md / pace-craft.md (repo) | PITQ, question-stack, promise-ledger math, three tension structures, hook taxonomy | doctrine (the loaded knowledge) |
| Swain; Maass; Parker/Stone | scene/sequel errors; micro-tension; therefore-but | documented (craft canon) |
| Hahamy 2023 + Smith/Kurby/Bailey — event segmentation & memory reactivation | promise-aging measured in event-boundaries not pages | measured |
| ch-001 spec + review + run-log + run-2 probe (repo) | the incumbent's real output; the plan-vs-draft gap; confounded drafter improvement | measured locally |
| Per-scene TEMP granularity; LOOP-SEED-as-planner-output; pull-band in table | §6 assignments | **inferred** — tests named (drafter seed-vs-derive agreement; probe-vs-declared deltas) |
| Pull-peak placement heuristics (~% positions) | curve format | **vibes** — declared as shape-flags, not thresholds; the honest test is probe-reported sag positions |
