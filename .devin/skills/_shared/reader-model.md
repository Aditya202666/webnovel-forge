# The reader model — pull as a generation-time object

*Added 2026-11-11 (evidence: `optimization/engagement-rnd/02` + `06`).
The generation grammar for first-draft pull — the object a scene is
built against. Consumed by chapter-drafter (render spec), chapter-planner
(the reader-side fields it may pre-fill), reader-probe (verification
vocabulary), and the gate (declared-vs-rendered diff rows). IDs (RM-#)
are checker-citable. This file is the doctrine; the procedure lives in
`chapter-drafter/SKILL.md`.*

Anchors: the reader's running model (predictive processing — reading is
continuous next-line prediction); Maass micro-tension; Sternberg's
suspense/curiosity/surprise triad; Gerrig & Bernardo (suspense = a goal +
a named negative outcome + shrinking escape paths); Zeigarnik (open
loops stay active, then sour); Zacks event segmentation (boundaries are
the attention slots); Kellogg knowledge-crafting (expert writers model
the reader's interpretation — the measured expert difference); Green &
Brock transportation; Loewenstein's information gap; Reagan hedonometer
arcs + LitBench preference features (tonal shifts win pairs).

**Config sovereignty (same rule as composition-engine.md):** the
STRUCTURE here (reader-side fields, loop economics, skeleton protocol,
candidate discipline) is mechanics — not waivable. Every STYLE-flavored
threshold (temp bands, loop density, rest-beat length) is a DEFAULT the
novel's `checker-config.md`/`style.md` owns and may re-pin or invert.

## 1. The object — what a paragraph is FOR

The reader runs a prediction engine. Pull is **productive uncertainty**:
the reader is always predicting, never confirmed flatly, never lost.
Three failure signs, each a different dead zone:

- **Nothing to predict** (no live loop) — the reader skims; measured as
  an empty question-ledger.
- **Prediction always confirmed** (zero surprisal run) — the reader's
  model is never taxed; the "eyeball-flattening" tell of AI fiction.
- **Prediction impossible** (incoherence) — the reader stops building;
  confusion, not mystery.

A paragraph's job is keeping the model fed: confirm at an angle, violate
with visible cause, never leave nothing open. Correctness keeps a reader
from objecting; pull keeps a reader *reading* — and transported readers
provably overlook small faults (Green & Brock), so pull is the higher
priority of the two once canon-walls hold.

## 2. The reader-side scene card (the fields)

Every scene declares these BEFORE prose. `—` means the field answers a
different question than its neighbors:

| Field | It pins | The render rule it creates | Failure signature |
|---|---|---|---|
| `READER-ENTRY:` | the questions/beliefs the reader holds at scene open — **cited only from page-state** (prior pages + summaries), never the plan's secrets | every paragraph renders under what the reader *currently* thinks | entry cites plan-knowledge → the scene explains what the reader doesn't doubt (taught-not-found) |
| `READER-EXIT:` | the delta — new question / shifted belief / paid curiosity / new debt | the scene must produce a *felt* change in the reader's model, not just an event | exit = entry restated → the scene was a postcard |
| `PRICE:` | what's lost if the want fails — named, and **the line where it becomes visible** | a quotable line carries the cost; asserted stakes are unpriced stakes | unquotable price → the reader holds a question it doesn't care about |
| `ESCAPE:` | the exits the reader counts on — and **which one this scene closes or narrows** | closing an escape renders as a door visibly shutting (the reader must see it) | a closed escape the reader never saw open is a cheat; a never-narrowed story has no suspense geometry |
| `TEMP:` | hot / warm / cold — the intended felt temperature, and the previous scene's | alternation is the rule; a same-temp run must be a marked rest-beat | uniform band → the 241-line flat stretch (ch-001) |
| `SPIKE:` | the single highest-charge line the scene exists for — **written verbatim, first** | drafting proceeds toward the committed spike; the hot beat can't fail to materialize | a scene whose hottest line was discovered mid-pour usually reads warm throughout |
| `LOOP:` | `opens:` / `pays:` / `holds:` — the question-ledger delta this scene owes | the ledger is maintained; a scene with all three empty is texture and must be marked as such | declared loop a cold reader isn't holding = false declaration |

Event-side fields (WANT/FRICTION/ESCALATION/TURN/COST/QUESTION/CHARGE/
MANIFEST/MODE-MIX/CAPS) unchanged — the engine card is the same artifact;
the reader-side block sits **first** because it's the object.

## 3. Loop economics — the question-ledger invariant

The chapter maintains a running ledger of open questions — the questions
a reader is holding at this line. Rules:

- **At least one live loop at every line** outside marked rest-beats.
  A texture scene still carries a held loop (the phase-question, an open
  reveal, a debt) — a scene with no engine AND no live loop is a
  postcard; postcards get folded, not polished.
- **Open visibly.** A loop the reader can't name isn't open — the
  question must be formulable from page-state alone.
- **Pay on schedule.** Loops decay: unresolved pulls sour into "they
  forgot." Every loop gets a resolution, a progress-payment, or a logged
  deferral — the pending-ledger is the record.
- **Holds are load-bearing.** A question kept open past its scene is a
  resource, not a failure — declare it in `holds:` so the deferral is
  intentional.
- Ledger form: `S<n> — opened: <q> · paid: <q> · held: <q> · net: +N
  live`. Filed per scene in the writer's receipts.

## 4. Suspense geometry — price + escape

Suspense is not a mood; it's a shape the reader's options make. The
reader counts exits — the ways the POV could still get out. Scenes
manufacture pull by closing them *visibly*: the ally who was the backup
plan turns, the door the reader assumed open is barred, the clock the
plan needed is spent. Rules:

- An escape only exists if the reader saw it open — closing an unseen
  door is a cheat (plant before you close).
- The close must be *felt*: a beat that lands on the POV (the landing
  rule), not narration noting a fact.
- A chapter that never narrows options reads safe; a chapter that only
  narrows reads grim — TEMP handles the mix.
- The priced-loss must be concrete: "he fails" is abstract; "Sylvie
  turns him out before the thaw — he's back on the road with the thing
  still inside him" is priced.

## 5. Temperature — the alternation rule

Felt temperature is the paragraph-level valence the reader experiences —
and readers prefer alternation (arc-level: Reagan's six shapes; pair-
level: tonal shifts are a top preference feature in LitBench). Rules:

- **Declared before drafting** (`TEMP:` per scene = the intended curve).
- **No unmarked uniform run** — >4 consecutive same-temp paragraph-
  blocks without a marked function (rest-beat, compression, setup) is a
  flag. A marked rest is legal; an unmarked flat band is the ch-001
  failure.
- **Peaks need floors.** A hot scene lands against a warm/cold floor —
  an all-hot chapter is monotone upward and reads exhausted.
- **Charge-flip = boundary = attention** (Zacks): place temperature
  deltas at scene/glimpse boundaries — that's where the reader's model
  updates.

## 6. The spike-first rule

Before a scene's prose exists, commit its `SPIKE:` line — the sentence
the scene exists for (the flip, the confession, the door slamming, the
number that re-prices everything). Written verbatim into the skeleton.

- Drafting toward a committed spike keeps the hot beat hot: the prose
  can't talk itself out of the moment, and the scene's temperature is
  anchored before the pour starts.
- The spike is NOT necessarily the last line — it's the apex. The
  scene's turn usually carries it.
- If you can't name the spike, the scene is texture — mark it, cap its
  length, and give it a held loop instead.

## 7. The skeleton protocol — the scene's decision layer

Per scene, before prose: an 8–12-line telegraphic skeleton. It is the
scene's *decisions*, not a mini-outline — the register can't flatten
what has no register. Contents, in order:

```
S<n> SKELETON
  entry:  <reader-state at open — one line, page-state only>
  s1: <stimulus — the thing that lands>
  r1: <reaction chain — visceral → appraisal → act/speak (MRU order)>
  s2/r2: <escalation beat>
  verbs: <per exchange: what each line DOES to the listener — press/
         deflect/concede/test — dialogue scenes only>
  ODD:   <the off-detail planted unpriced — optional>
  WITHHELD: <the thing present-but-not-said — optional>
  PRICE-LINE: <the sentence where the cost becomes visible>
  SPIKE: "<the committed line, verbatim>"
  exit:  <reader-state at close — the delta>
```

Rules: telegraphic register (fragments legal); the price-line and spike
are drafted at full weight; the skeleton is filed to `writer-runlog.md
## skeletons` — it's the receipt that the decision layer ran.

## 8. Candidate discipline — where candidates pay

The first answer is the flattened-distribution answer (alignment
collapsed the branching factor before word one). Candidates escape the
modal sample — at the points where pull is made or lost:

- **Opening (every chapter):** 3 candidates differing on a NAMED axis —
  different entry moment, different first-priced-question. ~80–120
  words each.
- **Turn (load-bearing scenes):** 2 candidates differing on the flip —
  yes-but vs no-and.
- **Kicker (every chapter):** 2–3 candidate closing lines (existing
  kicker-selection rule — unchanged).

Selection rules — the signal is the bottleneck, so make it structural:

1. **Criteria declared before generating** (can't be rationalized
   post-hoc): earliest priced-question landing · latest entry point ·
   closes a declared escape while holding ≥1 loop · leaves a live loop
   at close.
2. **Never "which feels best"** — same-context felt-selection is
   self-preference.
3. **Hook-critical beats** (ch-1, arc-opens, designated scenes per the
   spec) get the cold-select: a fresh-eyes subagent sees candidates only
   and answers "which makes you want the next paragraph, and what are
   you waiting to learn?" — an answerable question, not a grade.
4. Default tiebreak: the structurally **hotter** legal option (closes
   an escape, opens a loop, lands a body-cost).

## 9. The AI-tells counterlist

Documented failure signatures of model fiction — each with its counter:

| Tell | Counter |
|---|---|
| Theme explained outright (77% of AI stories vs 52% human) | theme rides choice and dialogue; narration never files the thesis |
| Staged philosophical debate (59% vs 34%) | disagreement renders as agenda-collision — deflection, silence, action — not articulated positions |
| Packaged emotion ("tightening chest, cold sweat") | the body's vote comes from the character's tell-pool, not the stock list |
| Flattened escalation (Claude's documented tic) | ESCALATION field is a raise the reader *feels* — cost climbs, clock shortens, second want collides — not "things got worse" |
| Tidy single-track closure | a chapter ends holding ≥1 loop; scenes exit holding charge |
| Cliché-image Rolodex | discriminating detail + image-test; the POV's attention-pattern picks the detail, not the stock photo |
| Every-line-advances-plot rush | mode-mix: breathe where the register breathes; a rest-beat with a held loop is legal |
| "Not X, but Y" / rhetorical-question habit | the config's tics caps (existing machinery — these live on the repeat-offender watch) |

## 10. RM-checklist (checker-citable)

- **RM-1** IF a scene's `READER-ENTRY` cites plan-secrets, not page-
  state → flag: omniscient spec — the scene will explain what the
  reader doesn't doubt.
- **RM-2** IF `PRICE:` can't be quoted on the shipped page → flag:
  unpriced stakes.
- **RM-3** IF the loop-ledger hits zero outside a marked rest → flag:
  dead zone (the scene folds or reopens).
- **RM-4** IF a scene closes an escape the reader never saw open →
  flag: unearned narrowing.
- **RM-5** IF >4 consecutive paragraph-blocks share a temperature with
  no marked function → flag: uniform band.
- **RM-6** IF `SPIKE:` isn't verbatim on the page → flag: the apex was
  renegotiated mid-pour.
- **RM-7** IF `READER-EXIT` = `READER-ENTRY` restated → flag: postcard
  scene — no felt delta.
- **RM-8** IF the opening's first priced question lands after the
  declared line → flag: opening-pull breach.
- **RM-9** IF a skeleton section is missing/empty and the scene isn't
  marked texture → flag: the decision layer skipped.
- **RM-10** IF a beat that was skeleton-declared (PRICE-LINE / ODD /
  WITHHELD) is absent from the prose → flag: skeleton-to-prose drop.
