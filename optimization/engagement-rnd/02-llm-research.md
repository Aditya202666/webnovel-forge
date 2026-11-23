# 02 — LLM research: generation quality + engagement measurement

*Sourced research pass (16 searches across judging reliability, generation
techniques, diversity/alignment literature, engagement metrics). Each claim
carries an evidence grade. The redesign spec in 05 builds only on the
strong/moderate rows.*

## Part A — making an LLM generate engaging (not just correct) prose

### A1. The flatness is upstream of the prompt — alignment shrinks the distribution

- "LLM Probability Concentration" (arXiv 2506.17871): alignment tuning
  reduces the branching factor ~an order of magnitude (12 → 1.2) from
  the first token. The aligned model's distribution is already
  concentrated on safe continuations — temperature can't fix what the
  training narrowed.
- Verbalized Sampling (Zhang et al., ICML 2026): "typicality bias" in
  preference data drives mode collapse. Fix is a *prompting* trick —
  ask for a distribution over responses ("5 candidate openings with
  probabilities") instead of one answer → **1.6–2.1× diversity gain,
  no quality loss**. Strong, operationalizable.
- Doshi & Hauser (Science Advances 2024): GenAI raised individual
  novelty +8% but made stories *more similar to each other* — the
  model-contributed text is the homogeneous part.
- Peeperkorn et al. (arXiv 2405.00492): temperature weakly correlates
  with novelty, moderately with incoherence, **not with cohesion**.
  "Decoding Decoded" (arXiv 2410.06097): human-similarity metrics peak
  at temp ~0.9–1.0, mid top-k.

**→ Design rule: diversity is injected by structure, not entropy.
Treat temperature ~0.9 as floor, never as the fix.**

### A2. Explicit engagement instructions are the WEAKEST lever

Ranking by evidence: **scaffolding > priming > exhortation.**

- Bare quality imperatives ("make the reader want the next line")
  give the model an adjective, not a mechanism. Worse:
  instruction-following pulls output *toward the aligned generic
  register* — one style-transfer study found few-shot scored *below*
  zero-shot precisely because "instruction-following pulls toward a
  generic instructed register" (arXiv 2610.03163). The more you
  instruct quality, the more you invoke the flattened register.
- Demonstrative priming: few-shot examples → up to **23.5× higher
  style-matching** (arXiv 2509.24930); raw *completion* prompting
  reached 99.9% style agreement. Priming sets the register — not the
  boldness.
- Structural scaffolding — the only body of work that measured
  *interestingness* directly:
  - **DOC** (Yang et al. 2023): detailed hierarchical outline +
    controller → **+20.7pp human-judged interestingness** vs Re3.
    The mechanism: *"shifting creative burden from the drafting
    procedure to the planning stage."*
  - **Re3** (EMNLP 2022): plan → draft → rerank continuations →
    edit. +14pp coherent plot.
  - **COS(M+O)S** (arXiv 2501.17104): MCTS over story space
    rewarding *moderate surprisal*; 3B model ≈ 70B plot quality —
    search over candidates beats single-shot.

**→ Design rule: "interesting" gets decided at plan time, when the
model isn't locked into a register. Drafting executes; it does not
invent pull.**

### A3. Constraints compose badly — the rulebook drops itself

- Constraint Saturation (arXiv 2608.12426, 370k checks):
  all-constraints-satisfied probability collapses past ~5–6
  simultaneous constraints (41%/constraint at k=8 → 5.7% joint).
- Instruction Stacking Collapse (arXiv 2608.02639): follow rate
  ~96% → ~20% as instructions stack.

**→ Design rule: ≤5 constraints per call. Split the craft rulebook
across stages. A monolithic prompt silently drops rules — and
engagement rules are the easiest to fake, so they drop first.**

### A4. Self-critique is the trap — generation–evaluation asymmetry

- LitBench (EACL 2026): best OTS judge agrees with human
  creative-writing preference only **73%**; trained reward models 78%.
- Chakrabarty et al. (CHI 2024): **no LLM assessor positively
  correlated with expert assessments** of literary creativity.
- The EQ-Bench inversion (arXiv 2604.09854): LLM judges rank zero-shot
  AI stories *above* New Yorker fiction. Rubric-fluent slop beats
  literature to a rubric.
- Self-preference (Panickssery, NeurIPS 2024): models recognize and
  prefer their own outputs; bias scales with self-recognition.
- Self-revision drift: without external signal, revision corrects
  toward *legible* rules and can sand off the idiosyncrasy that
  engagement lives in. Gains are real but only on legible quality
  (SELF-REFINE ~20% on structured tasks; R2-Write finds writing-
  specific improvement *small* without explicit reflection supervision).

**→ Design rule: the writer's own felt-quality self-check is worth
close to zero. Felt evidence must come from a structurally separated
reader — ideally a different context with the intent stripped.**

### A5. What demonstrably improves LLM fiction — table

| Technique | Evidence | Effect |
|---|---|---|
| Plan/outline before drafting | Strong (Re3, DOC) | +coherence, +interestingness |
| Structural revision pass | Moderate | coherence; engagement only if it targets structure |
| In-voice exemplar priming | Strong | register shift, not boldness |
| Verbalized sampling | Strong (ICML '26) | 1.6–2.1× diversity |
| Best-of-N + separate selection | Moderate | plot quality; selection signal is the bottleneck |
| Quality adjectives | Weak/untested | converts to surface markers |
| Temperature tuning | Strong negative | marginal; structure instead |
| Mega-prompt craft rulebook | Strong negative | silent dropping >~5 constraints |
| CoT inside drafting call | Weak/mixed | may leak effortful register |

---

## Part B — measuring engagement on AI fiction

### B1. Why the scorer said 89 and the reader said 60

Any single absolute LLM score on its own fiction ≈ noise. Compounding:
intent-conformance (scorer knows the plan → scores "did it follow"),
self-family preference, legible-proxy collapse (rubric gets satisfied
by surface features), and every LLM judging condition scoring *higher*
than humans (AACL 2026, 25 conditions).

**The 89-vs-60 gap isn't a scorer bug. It's the measured value of
scoring conformance-with-intent instead of reader experience.**

### B2. What works, ranked

**(a) Pairwise comparative judging** — LitBench (43,827 human pairs):
relative ranking ≫ absolute scoring; position-swap + length-match the
pairs.

**(b) Predictive/probe metrics — the strongest direction:**
- **Expectation-modeling** (Toubia et al., arXiv 2412.15239): sample
  LLM continuations of a text, extract uncertainty/path-divergence
  features → **+31% explanatory power for REAL continued-reading/
  commenting behavior** across 30,000 book chapters. Best single
  result — reader-model prediction tracks whether humans keep reading.
- **100-Endings** (arXiv 2604.09854): at each sentence boundary,
  predict the ending 100×; tension = prediction divergence from truth.
  Produces a per-position **tension curve**.
- **Suspense-as-uncertainty** (Wilmot & Keller, ACL 2020): forward
  uncertainty predicts human suspense at near-human accuracy.
- **Curiosity-as-information-gap** (ACL 2025): persistent homology
  over semantic networks predicted curiosity (73% vs 30% deviance).

**(c) Question-ledger (cheapest concrete probe):** a cold reader,
shown only the text up to line N, lists the questions it's still
reading to answer. Empty list = dead zone — unambiguous, no judgment
needed. Grounded in the best formal theory (Sternberg: suspense =
forward uncertainty, curiosity = backward gap, surprise = violated
expectation — computationalized in "What Killed the Cat?", TIME 2024).

**(d) Behavioral anchors:** cliffhanger studies (Media Psychology
2024, N≈475): unresolved endings raise want-next *without* lowering
enjoyment — "would you continue" is a real construct distinct from
"did you enjoy it." IZA WTP study (N=654): stated quality assessment
and behavioral engagement **decouple** — measure pull, not appreciation.

### B3. Breaking self-referentiality — the checklist

| Structure | Why |
|---|---|
| Different model family as judge | kills self-recognition preference |
| Strip the intent/plan from judge context | judge scores experience, not conformance |
| Position-swap + length-match pairs | cheap bias control |
| Judge behavior not quality | "what happens next?" / "what are you waiting for?" are checkable |
| Adversarial continuation test | if a reader-model trivially predicts the next beat, tension ≈ 0 — a *falsifiable* probe, not an opinion |
| Author-vs-reader disagreement | when declared intent and cold report diverge, the intent never reached the page — the disagreement IS the metric |

### B4. A concrete chapter-level pull metric (composable)

1. **Question ledger** — cold reader (no intent context) answers
   per scene: "list the questions you're still reading to answer."
   Empty list = kill-signal for the scene.
2. **Tension curve** — reader-model predicts the next beat N× at each
   beat boundary; rising predictability mid-chapter = sag.
3. **Priced-stakes check** — "if the POV fails, quote the line that
   establishes what is lost." Ungroundable stakes = asserted, not
   priced. Text-grounded, so the judge must verify not vibe.
4. **Continuation probe** — forced choice: "given scene A vs
   [reference scene], which do you continue?" Pairwise beats absolute.
5. **Skim-resistance** (speculative) — cold reader writes a 2-line
   gist; a second model reconstructs the scene from the gist alone;
   high reconstruction = nothing on the page was load-bearing.
6. **Aggregate** = live-questions-at-end + tension-curve shape +
   % priced-stakes + pairwise win rate. **Author-intent-vs-reader-
   report disagreement logged separately — it is the highest-value
   signal, not part of the score.**

**Caveat:** all probes measure *model-simulated* reader experience —
they capture **structural preconditions** for engagement (open loops,
unpredictability, grounded stakes), which are necessary-not-sufficient.
They will catch flat/tensionless/intent-conforming prose far better
than rubric scoring; they cannot certify a human will feel pulled.
Periodic human spot-checks are the calibration anchor.

### B5. Evidence-quality summary

- **Established:** alignment diversity collapse; weak temperature
  effect; plan-before-draft gains; LLM judging unreliability;
  self-preference bias; pairwise > absolute; multi-constraint collapse.
- **Moderate/promising:** expectation-based engagement prediction
  (validated on real reading behavior — the best single result);
  100-Endings tension curve; verbalized sampling; suspense-as-
  uncertainty.
- **Weak/folk-wisdom:** "show don't tell" instruction efficacy;
  explicit engagement imperatives; skim-resistance; CoT-register
  interaction. Usable as heuristics, flag as unproven.
