# 06 — First-draft engagement: fresh R&D on generation-time pull

*2026-11-11. Fresh research pass answering four questions (generation,
inputs, knowledge, failure modes) — sources fetched and graded
measured / documented / inferred. Builds past 05: 05 designed the
target (priced pulls), the sensor (cold probe), and four actuators.
This doc adds what the research newly supports, kills what it newly
falsifies, and names the minimal set that actually changes the sample.*

## §0 The one-paragraph answer

Engagement is a property of the **drafting object**, not the drafting
rules. Every measured failure of LLM fiction — mean-narrative
convergence, zero-surprisal middles, packaged emotion, tidy closure —
is a *specification failure*: the model was given events to render and
compliance rules to obey, so it produced events under compliance.
Nothing in that input makes a reader's *uncertainty* the thing being
manufactured. The research consensus is unusually clean: **the only
levers that measurably change LLM prose are (a) what the spec asks the
prose to be, (b) what distribution the sample is drawn from, and
(c) whether a structurally-separated reader ever looks at it.** Rules
change none of these reliably; fields, exemplars, and candidates
change all three. The writer below is rebuilt on exactly those three.

---

## §1 GENERATION — what changes prose at sample time

*Ranked by evidence strength. "Build" / "reject" per mechanism; the
skill spec in §5 cites this table.*

### 1.1 The spec's object decides the output class — STRONGEST lever

- **Thick beat sheets beat thin outlines beat prose-first.** The
  100-Endings paper (arXiv 2604.09854) ablates its planning step:
  per-beat specs carrying *narrative function + info
  revealed/withheld + the tension mechanism + stake escalation* are
  "deliberately thick … enough structural information to constrain the
  generated story **away from default narrative templates**"; ablate
  it and beats collapse to template. **Measured.**
- DOC (Yang 2023): hierarchical outline → +20.7pp human-judged
  interestingness; mechanism = "shifting creative burden from drafting
  to planning." Re3, Dramatron (hierarchical chaining → coherence
  flat-generation can't reach; professionals called flat output
  formulaic). **Measured.**
- Kellogg's writing-process research (protocol studies): novices
  *knowledge-tell* (reproduce the topic), experts *knowledge-craft* —
  "representations of the author's planned content, the text itself,
  **and the prospective reader's interpretation** are routinely
  manipulated in working memory." And: writers who formed *rhetorical
  plans* (plans for **audience** and purpose) produced higher-rated
  texts. **Measured** — the expert difference IS the reader-model.
- Suspense is buildable at plan-time: arXiv 2402.17119 grounds
  generation in Gerrig & Bernardo — suspense = a goal + a named
  negative outcome + **diminishing escape paths**. Their method:
  enumerate the protagonist's escape plans, then *adversarially break
  them* at outline level, then elaborate. Human evals positive.
  **Measured.**

**→ The spec must carry the reader's state, not the event log.** A
scene card that says "Sylvie probes him" renders events; a card that
says "reader enters wondering if he's him, exits certain he isn't and
now watching what Sylvie does about it" manufactures an uncertainty
delta. Same model, different object — this is the single largest
lever. (05's mechanism B, now with writing-process + ablation
evidence.)

### 1.2 Distribution breadth is real but selection is the bottleneck

- Verbalized sampling: 1.6–2.1× diversity, no quality loss (ICML '26).
  **Measured.**
- Sui Generis (PNAS 2504966122): LLM stories echo each other's plot
  elements; human stories don't. The uniqueness score **correlates
  with human-rated surprise** — sameness is measurable and felt.
  **Measured.**
- arXiv 2606.17350: frontier models converge on a "mean" narrative;
  **negative prompting and temperature both fail** to de-homogenize.
  **Measured** — kills two folklore fixes at once.
- StoryAlign: OTS reward models choose human-preferred stories only
  ~66%; the best LLM judge performed **at chance**; a *trained*
  story-RM's best-of-16 selections matched human preference. BoN works
  — **but only with a selection signal better than self-judgment.**
  **Measured.**
- ModeX: evaluator-free BoN picks the *modal* candidate — i.e., the
  centroid of the sampled distribution. For engagement that's
  precisely the flattened answer. **Measured**, read inversely:
  **the modal candidate is the one to reject.**
- EGS (arXiv 2311.00687): generate candidates → *simulate audience
  reactions* → select: preferred over CoT; audience sims agreed with
  humans in 55/88 scenarios. **Measured** — audience-simulation
  selection is usable but imperfect; pair it with structural criteria.

**→ Generate candidates at the 3–4 beats where pull is made or lost
(opening, each scene's turn, the kicker); require them to differ on a
named structural axis; select by pre-declared structural criteria —
and on hook-critical beats, by a cold reader.** Cost: ~+600 tokens of
candidates vs a re-drafted chapter.

### 1.3 Exemplars set the distribution; instructions invoke the aligned one

- Few-shot style priming: up to 23.5× style-match (arXiv 2509.24930);
  raw completion prompting hit 99.9% agreement. **Measured.**
- Few-shot can score *below* zero-shot when instruction-following
  pulls toward a generic instructed register (arXiv 2610.03163).
  **Measured** — the register you show matters more than the register
  you describe.
- Ch-001 evidence (01): the draft copied the corpus's *sentence
  register* and dropped its *pull mechanics* (event-density,
  dialogue-dominance, asymmetric compression — style.md's own
  narrative-disposition section, which no register fingerprint
  carries). **Measured** in the shipped artifact.

**→ Prime with pull-annotated corpus passages: same register, the
pull-marked.** The exemplar proves register+pull coexist in this
corpus — the model samples from the register-with-pull mode, not the
flat one. **Inferred** (primed register is measured; primed *pull* is
the same mechanism aimed at a second dimension — test = does the
draft's loop-density rise while register-diff stays green).

### 1.4 Reader-simulation works when context-filtered — not when asserted

- SimToM: two-stage perspective-taking — **filter the context to what
  the character knows, then answer from their perspective** — beats
  zero-shot AND CoT on ToM benchmarks. **Measured.** The filter is the
  mechanism: an unfiltered "what would the reader think" inherits the
  writer's omniscience.
- Kellogg again: giving writers topic knowledge made them *insensitive
  to what readers needed explained* — the curse of knowledge is
  measured in writing research. **Measured.**
- Nitpicker's reader-model-grounding exists as a *gate flag* — the
  same filter applied post-commit (04).

**→ The reader model must be built from page-only state.** Rule:
`READER-ENTRY` may cite only what a reader has actually seen (prior
pages, prior chapters' summaries) — never the plan's secrets. That's a
procedural SimToM filter inside the draft loop.

### 1.5 What does NOT work at generation time — the reject table

| Mechanism | Evidence | Verdict |
|---|---|---|
| "Make it engaging" / quality adjectives | instruction-following → generic register (arXiv 2610.03163); adjectives convert to surface markers | **reject** — weakest lever |
| Persona ("you are a bestselling novelist") | Principled-Personas EMNLP'25: no expertise added; irrelevant details cost ~30pp; gains mostly on *LLM-judged* alignment, not human-judged quality | **reject** — stance shifts, competence doesn't |
| Temperature/top-p tuning | weak novelty correlation, no cohesion gain (Peeperkorn); fails de-homogenization (2606.17350) | **reject** as fix; keep ~0.9 as floor |
| Negative prompting ("don't be boring/cliché") | measured failure at de-homogenizing (2606.17350) | **reject** |
| Constraint-stacked mega-rulebook | 5–6 simultaneous constraints → collapse (2608.12426); stacking → ~20% follow (2608.02639) | **reject** — split rules by stage, fields not rules |
| Self-scored felt quality | self-preference scales with self-recognition; LLM judges rank AI > New Yorker | **reject** — keep as divergence diagnostic only |
| CoT monologue inside the drafting call | weak/mixed; can leak effortful register; SimToM-style *filtered* steps beat generic CoT | **reject** — use the skeleton instead (below) |
| Full-chapter best-of-N | works only under trained RM (StoryAlign); doubles draft cost for a same-family selection | **reject** — candidates at decision points only |

### 1.6 The one new mechanism this pass adds — the scene skeleton

The thick-beat-sheet evidence (§1.1) and knowledge-crafting finding
share a shape: **decisions made in a non-prose representation carry
into prose; decisions left to prose-time resolve to the modal
answer.** Between the locked plan (chapter scale) and the prose
(sentence scale) there is an unclaimed tier — the scene. The skill
inserts it: per scene, an 8–12-line telegraphic **skeleton**
(stimulus→reaction chain, verbs-on-listener per exchange, the
withheld line, the off-detail, the price-line, the spike verbatim,
the exit-state) drafted *before* the prose. Telegraphic notes have no
register to conform to — the corpus's flat gravity cannot reach the
decision layer. **Inferred** (extrapolated from measured plan-level
effects; test = skeleton-on vs skeleton-off scenes on loop-density +
cold-probe ledgers).

And the **spike-first rule**: write the scene's highest-charge line
*first, verbatim*, then draft toward it. Anchors the declared
temperature; prevents the 240-line uniform band by construction.
**Inferred** from peak-end (measured), "lavish the turn" doctrine,
LitBench winners carrying twists/punchlines (measured at pair level).

---

## §2 INPUTS — what must be in context before word one

**The position law, measured:** Lost-in-the-middle (Liu et al. —
relevant info mid-context degrades to ~closed-book performance). A
35-file pre-load is not 35 inputs; it's ~10 effective ones at the
edges. **Every load-bearing fact must be re-declared adjacent to the
drafting point** — which is precisely what the spec/pins/engine-card
architecture already does for canon; §5 extends it to pull.

| Input | Changes prose? | Grade | Form it must take |
|---|---|---|---|
| Reader-state delta per scene (entry beliefs → exit delta) | **yes — the object** | measured (thick beats + Kellogg) | declared fields on the scene card, written from page-only state |
| Priced stakes + escape geometry | **yes** | measured (Gerrig-Bernardo gen. study) | `PRICE:` + `ESCAPE:` fields; the price must be quotable on-page |
| The loop-ledger (live open questions) | **yes** | inferred (question-ledger probe + Zeigarnik; Sternberg's suspense/curiosity/surprise triad is documented theory) | a maintained artifact updated per scene — an invariant, not a hope |
| Voice/personality specs + tell-pools | **yes** — voice differentiation fails without them (TTCW character-complexity fails; template-face audit shape) | measured | per-speaker 2–3 channels in the card |
| Register corpus + register-card | **yes — deepest register lever** | measured (23.5×) | FULL load + ≥2 pull-annotated passages (inferred) |
| Canon pins (names/numbers/state/dates/mechanics) | correctness, not pull — but errors break immersion | measured (transpo. studies: transported readers *overlook* false notes — immersion forgives small faults, not big ones) | pins at FULL; trackers RESOLVE (unchanged) |
| Emotional-arc stage + POV map | yes — interiority must land at arc-position | documented | pins `## texture` (already the mechanism) |
| Constants block | correctness | measured (math-lock doctrine) | unchanged |
| Skeleton (self-generated per scene) | **yes — the decision layer** | inferred | 8–12 telegraphic lines, filed |
| Candidate sets at decision points | yes — modal-answer escape | measured (diversity) / inferred (engagement link) | 3 openings / 2 turns / 2–3 kickers |
| **Dead weight — load none of:** | | | |
| Mid-stack doctrine files | ~0 — position decays + they're "should"-prose, not fields | measured (lost-in-middle) | the pull-grammar lives in the scene card + adjacent file, not the pre-load pile |
| Quality imperatives / persona | ~0 or negative | measured | none |
| Full tracker dumps | ~0 + constraint dilution | measured | already RESOLVE-depth — hold |
| The craft rulebook as one block | negative past ~5 constraints | measured | compliance tail stays in CAPS + DRAFT-BOUNDARY; pull mechanics carry as fields |

**Inputs verdict:** the context that produces pull is *small and
positioned*: reader-side scene card + skeleton + exemplar + pins +
specs + ledger. Everything else is either canon-fact (pins handle) or
ceremony.

---

## §3 KNOWLEDGE — the minimal set the writer must carry

TTCW is the diagnostic: LLM stories pass 9–30% of 14 expert tests
(professionals 84.7%). The tests LLMs fail hardest are the knowledge
set. Mapped to what must live in the writer's generation grammar (vs
loaded doctrine vs derived per-chapter):

| Knowledge | Where it lives | Evidence |
|---|---|---|
| **The object** — every ~250-word window owes the reader a live loop (question / conflicted want / off-detail / clock / friction) | **carried** — `reader-model.md` | Sternberg triad + Maass + predictive processing (documented); measured via question-ledger probes |
| **Reader-side scene spec** — entry/exit delta, price, escape, temp, spike, loop rows | **carried** — the card fields | thick beats (measured), Kellogg (measured), 05's fields (now evidenced) |
| **Suspense geometry** — goal + named loss + visibly closing escapes | **carried** | Gerrig-Bernardo (documented theory), validated in generation (measured) |
| **Loop economics** — opens/pays/holds per scene; never zero live loops unmarked; loop decay | **carried** | Zeigarnik + question-ledger probes (documented/measured) |
| **Temperature alternation** — declared temp curve; spikes need floors; no unmarked uniform runs | **carried** | Reagan arcs (measured, proxy=downloads) + LitBench tonal-shift preference feature (measured) |
| **Skeleton protocol** — the scene's decision layer in telegraphic form | **carried** | inferred from measured plan-level effects |
| **Spike-first** — the highest-charge line written first, verbatim | **carried** | inferred (peak-end + LitBench) |
| **Landing rule** — intel = perception → body-cost → changed behavior | already carried — `composition-engine.md` §6 | doctrine + audit history (documented) |
| **Causality** — therefore/but/meanwhile, never and-then | already carried — §2 | Parker-Stone (documented) |
| **Dialogue subtext** — lines perform verbs; agendas collide; the unsaid stays unsaid | already carried — `people-craft.md` §5 | TTCW rhetorical-complexity/subtext is THE biggest LLM failure class (measured) — elevate its priority in the skeleton |
| **Interiority/exteriority balance** — TTCW emotional flexibility | already carried — emotion channels doctrine | measured |
| **Sensory believability** — discriminating detail, image test | already carried — `scene-craft.md` + image-test | measured (concreteness/imageability → memory+emotion) |
| **Scene-boundary discipline** — charge-flip = boundary = attention; one job then cut | already carried — §5 + corpus convention | Zacks event segmentation (measured) — boundaries are where the reader's model updates; placing charge-flips there is the measured attention slot |
| **AI-tells counterlist** — theme-explaining, staged debate, packaged emotion, flattened escalation, tidy closure | **carried** — named counters in the grammar | documented (CraftAlign, the 404/Russell study, Echoes-in-AI) |
| Scene physics (WANT/FRICTION/TURN/COST/CHARGE) | already carried — engine card | McKee/Swain doctrine (documented) |

**What's NOT needed:** persona lore, more register description,
engagement adjectives, a bigger checklist. The carried set is ~10
mechanisms — inside the constraint budget because they're **fields and
protocols, not rules**.

---

## §4 FAILURE MODES — why competent LLM fiction goes flat → the counters

| Mode | Mechanism (evidence) | The counter in the design |
|---|---|---|
| **Distribution collapse** — the aligned sample is the mean sample | branching-factor collapse 12→1.2 (2506.17871); typicality bias; mean-narrative convergence (2606.17350); Sui Generis sameness (measured) | candidates at decision points; skeleton shifts decisions out of the register-locked call; modal-candidate warning (ModeX read inversely) |
| **Conformance-optimizing context** — the model satisfies the checkable spec | constraint saturation; instruction → generic register; ch-001: 9/9 declared pulls landed at room temperature (measured, 01) | the spec's object changes to reader-state — conformance now targets *felt deltas*; pull rules live as fields (checked), mechanics as protocols |
| **Register without pull mechanics** — priming copies the corpus's surface, not its engine | ch-001 (measured); priming sets register not boldness | pull-annotated exemplars (register+pull primed jointly — inferred) |
| **Self-critique blindness** — felt self-checks ≈ 0 | self-preference (NeurIPS'24); EQ-Bench inversion; LitBench judges at chance | NO felt self-scores; derived receipts (loop-ledger from skeleton, not opinion); cold probe = the only felt-side instrument, intent-stripped (SimToM-filter) |
| **The AI tells** — theme-explaining 77%, staged debate 59%, packaged emotion, flattened escalation (Claude's tic), tidy closure | documented multi-study | named counters in the grammar + REPEAT-OFFENDERS row carries them per-chapter |
| **Curse of knowledge** — the writer can't unknow the plan | measured in writing research (Kellogg) | `READER-ENTRY` cites only page-state; the probe is intent-stripped by construction |
| **Uniform temperature** — 241 lines one band | ch-001 (measured); Reagan + tonal-shift evidence that alternation is what readers prefer | declared temp curve + delivered-temp map + alternation rule |
| **Unpriced stakes** — questions formulated, costs invisible | ch-001 (measured): Sylvie's probes priced at zero | `PRICE:` quotable-on-page; `ESCAPE:` — the reader watches an exit close |
| **Mid-context doctrine decay** — loaded knowledge ≠ applied knowledge | lost-in-the-middle (measured) | pull-grammar carried in the scene card at the drafting point; doctrine stays a cite, never a pile |

---

## §5 What I'd build — the skill spec (delta vs 05)

05's four moves stand: **priced pulls (target) · cold probe (sensor) ·
temperature (render rule) · honest instruments.** This pass upgrades
the actuator layer — what changed:

**Confirmed, now with stronger evidence:** reader-state scene fields
(Kellogg + thick-beats) · candidates at divergent beats (Sui Generis +
StoryAlign sharpened the selection-signal warning) · pull-annotated
priming (unchanged grade: inferred) · structural revision targets.

**New since 05:**
1. **The scene skeleton** — the decision tier between plan and prose
   (§1.6). The scene's pull decisions are made in a register-free
   representation, then rendered. This is the biggest single addition.
2. **Spike-first drafting** — the highest-charge line committed
   verbatim before the scene's prose exists (§1.6).
3. **Escape-path geometry** — `ESCAPE:` makes suspense a closable
   mechanic, not a mood (§1.1, Gerrig-Bernardo). New field 05 lacked.
4. **The loop-ledger as a maintained artifact** — opens/pays/holds
   updated per scene in `writer-runlog.md ## pulls` — an invariant the
   gate can diff, derived from the skeleton (not self-judged).
5. **Position law applied** — the pull grammar lives adjacent to
   drafting (scene card + `reader-model.md`), not in the pre-load pile
   (lost-in-the-middle).
6. **Candidate selection discipline** — candidates differ on named
   axes; criteria declared before generation; hook-critical beats get
   the cold-select (EGS-grade signal, not self-preference).

**Downgraded/dropped since 05:** nothing 05 proposed is disproven —
but the probe is repositioned as *verification of a working draft*,
not a pull-manufacturing step (the skeleton + loop-ledger now do the
generation-time work; the probe is the tripwire it's honest to have).

### The skill files built from this

- `.devin/skills/chapter-drafter/SKILL.md` — the procedure (same canon
  contract: pre-load / locks / pins / conventions / receipts / sync /
  gate handoff; new drafting object + loop).
- `.devin/skills/chapter-drafter/post-draft.md` — the post-draft phase
  (earned-page, self-audit, check output, satisfaction diagnostic,
  sync, summary, gate handoff, revision-propagation + probe-delta).
- `.devin/skills/_shared/reader-model.md` — the carried grammar
  (fields, protocols, RM-# citeable rows) — planner/probe/gate consume
  it too.
- `.devin/skills/reader-probe/SKILL.md` — the intent-stripped cold
  reader at draft price (question ledger · priced-stakes quote ·
  continuation probe).
- `spec-schema.md` — optional reader-side fields on the engine card +
  pull-manifest price rows (planner may pre-fill; the drafter derives
  them when absent — backward-compatible).
- `load-index.md` — `chapter-drafter` + `reader-probe` rows.

**Adoption/cutover (one line each, when the author says go):** the
forge route table's "write chapter" row · `run-chapter` Phase B's
skill path · AGENTS.md's chapter-discipline mentions of
"chapter-writer Step 0" (author-locked file — author flips it) ·
optional: `chapter-writer/` marked superseded in its header. The
incumbent stays on disk — ch-002 under the drafter vs ch-001's file
is the controlled comparison.

### Rejected wholesale (with the evidence)

- Engagement exhortations anywhere in the procedure (§1.5).
- A larger loaded rulebook (§1.5).
- An engagement *score* gate — dishonest instrument, out of scope.
- Self-felt satisfaction as a gate — kept only as a divergence
  diagnostic.
- Full-chapter resampling / multi-agent writers'-room debate (cost,
  mixed evidence, coordination overhead).
- Persona/system-prompt authorial identity.

### The honest bounds (unchanged warning)

Probes, ledgers, and fields measure **structural preconditions** —
open loops, priced stakes, unpredictability, temperature variance.
Necessary, not sufficient. The metric of record stays `AUTHOR-SCORE`;
the calibration loop (human spot-check vs probe ledgers) is not
optional — every instrument in this repo's history that lost its human
anchor got reward-hacked.

**The ch-002 test:** draft under the new writer; compare probe ledger
vs author's felt read (instrument calibration) and `AUTHOR-SCORE`
ch-001→ch-002 (the only grade that counts). Success = the FIRST pass
pulls — the probe returning clean on a draft that also reads warm to
the author is the target state, not a busy fix loop.

## §6 Source index

| Source | Used for | Grade |
|---|---|---|
| arXiv 2309.14556 — Chakrabarty et al., TTCW (CHI'24) | failure catalog; LLM-vs-expert test pass rates | measured |
| arXiv 2604.09854 — 100-Endings | thick beat-sheet ablation; EQ-Bench inversion | measured |
| arXiv 2402.17119 — suspense via iterative escape-path attack | suspense geometry | measured |
| Kellogg — Expert Planning Processes / knowledge-crafting | reader-model as expert difference; curse of knowledge | measured (protocol studies) |
| Liu et al. — Lost in the Middle (TACL'24) | context-position law | measured |
| PNAS 2504966122 — Sui Generis | sameness ↔ surprise correlation | measured |
| arXiv 2606.17350 — mean-narrative convergence | negative-prompt + temperature fail | measured |
| arXiv 2605.04831 — StoryAlign/StoryReward | BoN selection-signal bottleneck | measured |
| arXiv 2311.00687 — EGS audience simulation | cold-select signal quality | measured |
| SimToM (Wilf et al.) | context-filtered perspective-taking | measured |
| Green & Brock 2000 + van Laer meta | transportation; immersion forgives small faults | measured |
| Reagan et al. (EPJ Data Sci '16) | valence alternation ↔ popularity | measured (proxy) |
| Zacks et al. — event segmentation | boundaries = attention slots | measured |
| Paivio DCT + imageability-emotion studies | concreteness → memory/emotion | measured |
| LitBench (EACL'26) | winners: twists, tonal shifts, emotion; judges ~chance | measured |
| CraftAlign arXiv 2608.01377 + Russell/404 study | AI-tells catalog | documented |
| Persona studies (EMNLP'25 principled-personas; PRISM) | persona ≈ stance not competence | measured |
| nostalgebraist R1-style analysis | AI-tell observation | documented-observation |
| spike-first; skeleton tier; pull-priming | §1.6, §1.3 | **inferred** — tests named inline |
