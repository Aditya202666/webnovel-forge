# chapter-spec.md schema (extracted from chapter-planner 2026-11-10)

The one output contract for the merged spec — planner writes it;
the planner's engine-cards carry the surface rows; writer renders them; plan-check / plan-gate /
PIN_GATE / NAMING_GATE verify it. One schema, cited — never re-taught.

```markdown
# Chapter [N] Plan
**world-threads:** <threads surfaced this chapter — or `none — <reason>`> — LOCKED [date]
**STATUS:** presented | locked  *(v2.0 — the spec writes at `presented`
for the decision-table + concurrent hostile review; `locked` only
after pick-deltas + dispositions + verify land clean)*
**SPEC:** chapter-planner as of <YYYY-MM-DD>  *(the skill-version the plan
was built against — post-dated rules read as not-yet-required, never violations)*
**PRE-LOAD:** <literal file list the planner actually opened — director-brief,
prose-window, contract.md, the writer Step-0 stack, the phase plan, the
touched cards, the last chapter's audit.md + score.md weakest-3
(the repeat-offender watch — plan-level recurrences get named: "pool-math
recycled dusk value last chapter → dawn sim re-derived from ledger rate,
not copied")>. An undeclared load is an unproven one — the plan-gate
reviewer checks this list against the plan's claims.

**Premise:** [...]
**POV:** [...]  **Target length:** [...]
**SHAPE:** opens=<opening>, macro=<form>, closes=<closing>  *(author-locked — validated against chapter-shapes.md: macro <3x run, closing never 2x)*
**DIRECTION:** <char> — <want> advances via <this chapter's engine>  *(author-locked)*
**CQUESTION:** <the chapter-question — what the chapter is about in question form; resolves or pivots by the close>  *(added 2026-11-11 — the pull rebuild; the question-stack's chapter radius as a declared row, not a review hunt)*
**PULL-CURVE:** first priced question lands by <¶/% bound> · peak scene <n> at ~<%> · rests marked: <scenes> · temp sequence: <hot|warm|cold per scene>  *(added 2026-11-11 — the declared felt shape the drafter renders against; a uniform sequence with no marked rest is the ch-001 fault declared in advance. Replaces the unconsumed `Tension: 1-10` scalar.)*
**LOOP-SEED:** <loops inherited open from the last chapter — each named with due-state: fresh / owing / souring → disposition: resolve / progress-pay / re-declare hold; or "none — <reason>">  *(added 2026-11-11 — derived from the prior spec's pull manifest + last `## pulls` + promise-board + pending-ledger; a loop the plan doesn't mention is a dropped thread)*
**OPENING-PULL:** <the first priced question the reader holds + the line/¶ it lands by> · READER-GROUND: <what the reader can state by ¶3 — the POV's condition + one live question; premise-critical facts scheduled ≤~500 words, stated plainly>  *(added 2026-11-11 — every chapter, not just hook-phase; the T-1 comprehension fault is a plan decision)*
**PAYS:** <the `contract.md` rows this chapter delivers — which tag(s)/promise it pays on-page; a plan paying zero contract rows fails the plan-gate>  *(contract-mapped, author-ruled 2026-10-10)*
**PACE:** dial <N> · `band: <quoted verbatim> @<contract changelog date>` · budget: <P-events ~X (≈X/1k at ~Y target words, of which ≥1 `[P+]`: <the irreversible named>) · T-share ~Z% · pressure ~P pulls/1k · elapsed ~H story-hrs · tempo-profile <movement sequence — summary/scene/stretch/pause/iterative, 3–4 settings> · hook-type <question/stake/reveal/status-change — rotated from last 2> · dead-band cap 400w> · material: <~M P-events supplied by owed beats — covered / PACE-THIN (fix carried: lowered dial / pulled <thread> / split / pay <droughted currency>) / PACE-STUFFED (deferred <material>)>  *(author-ruled 2026-10-11 — designed per pacing-and-tempo.md §pace-budget + pace-craft.md §P-4; the scorer measures delivery against this; a dial with no counted budget is a vibe)*
**GROWTH:** <lane(s) evidenced — knowledge/emotion/character-direction — or "none (marked hold)">  *(max 2 consecutive holds)*

## Anchor
[who opens the chapter / where / moment — connecting line to last chapter.
READER-GROUND details land here when they need more than the header
row: the premise-facts scheduled into the first ~500 words and the
¶3 state-able answer.]

## Beat Chain
1. [P|T] [who / where / talk|move|act|react|reveal|describe: what / result /
   → THEREFORE|BUT|MEANWHILE → next]
2. ...
(P/T pace-class per beat — the P-count feeds the PACE budget)

## Scene Engines
[added 2026-10-08 — one engine card per scene from the Engine Pass;
the writer's Step 0.9 seeds work/chapters/ch-NNN/chapter-spec.md from
these. SEQUEL and texture blocks carry the reader-side pull-card
(LOOP + TEMP at minimum — the marked rest they are) with only
QUESTION + `SEQUEL: <dilemma>` / `texture (marked)` on the event
side — the reader-side block is never skipped: a sequel is a scene
too, and the pull-card is what marks its rest legal.
Amended 2026-11-11 (the pull rebuild): the reader-side block is
**required from the planner** — derived at the Pull Pass (Wave 2.4);
the drafter's derive-when-absent becomes confirm-and-refine. A spec
missing the reader-side block isn't invalid — it's an engagement
blind-spot the plan-gate's pull-card hunt will flag as a plan-gap.]
SCENE <n> — <where> (<chars>)
  READER-ENTRY: <questions/beliefs the reader holds at scene open —
                page-state only, never plan-secrets>
  READER-EXIT:  <the felt delta — new question / shifted belief / paid
                curiosity / new debt — ≠ entry restated>
  PRICE:        <what's lost if the want fails — concrete> — visible
                at: <the beat where the cost shows>
  ESCAPE:       <exits the reader counts on> — closes/narrows: <which —
                the door must have been shown open> (or "holds all —
                marked")
  TEMP:         <hot|warm|cold> (prev: <temp>) — rest? y/n
  SPIKE:        <the apex beat + the charge it lands — the planner
                assigns; the drafter commits the verbatim at skeleton>
  LOOP:         opens: <q> · pays: <q> · holds: <q>
  K-MODE:       <reader<POV (curiosity) | reader=POV (joint discovery)
                | reader>POV (irony/suspense) — + per-thread note where
                a thread's mode differs>
  WANT:      ...
  FRICTION:  ...
  ESCALATION:...
  TURN:      ...
  COST:      ...
  QUESTION:  ...
  CHARGE:    ...
  MANIFEST:  ...
  MODE-MIX:  ...
  CAPS:      <armed numeric caps the scene sits inside — resolved from
             checks.conf + tics.conf + checker-config.md (2026-11-11:
             compose-inside-locks; the cap binds at write-time, not just
             at conventions-ok receipt-time)>

## Constants
[added 2026-10-08 — every number the chapter will assert: distances,
costs/pool math, counts, clocks, ages — derived from cards, verified
at plan-gate. The writer transcribes; nobody improvises on-page.
Amended 2026-10-09: **derived, not asserted** — each row shows its
derivation (base + rate × elapsed − spends, card cite, or `est.`).
A number that can't show its derivation is a guess — mark it or cut it.]

## Inventions register
[added 2026-10-09 — every non-canon pin the plan asserts: new props,
spatial facts, times, labels, invented objects. The gate diffs
membership — anything the draft would have to guess that this list
didn't name = a finding. "none" is a required answer.]

## Deviations vs brief
[added 2026-10-09 — every departure from the director-brief's letter,
with reason (locked-cards-override included). "none" is a required
answer — silence reads as an unlogged deviation.]

## Interactions
[each talk/react beat expanded: participants / about / accomplishes /
edge value (−100…+100 per relationship-map) / palette emotion(s) the
beat draws from / each side's agenda-in-scene / unsaid. A dialogue
beat with no edge-emotion chosen is a beat that will render generic.]

## Displays
- Skills shown: [which, how rendered]
- Panels shown: [which, when, contents] (omit section if none)

## Reveals & Setups
[learned / planted / withheld]

## Payoffs
- Mid-chapter: [beat # — what the reader is paid — type (advancement / win /
  reveal / set-piece / candy)]
- Ending hook: [from Ending — its own payoff]

## Pull manifest
[added 2026-11-11 (v2.0) — the chapter's declared pull-ledger, derived
from the QUESTION fields + payoff rows + withhold map, NOT new design:
| row | what the reader holds | opens beat | pays beat | landed-by |
Each open-question raised, each payment promised, the [P+] delta, the
hook owed. The gate diffs declared-vs-rendered: a pull declared but not
landed is a finding (conformance to the pull-plan — felt-success stays
with the scorer/window/author, never the gate).
Amended 2026-11-11 (the pull rebuild): the manifest is written FROM
the Pull Pass's scene pull-cards — required columns:
| # | what the reader holds | mode | opens | pays | due-by | price |
`mode` = the awareness-structure (declared-gap / irony / silent-
omission) · `due-by` binds against reveal-plan / pending-ledger /
promise-board · `price` = what the reader stands to lose / not-know
for that pull (the reader-model.md PRICE semantics at ledger
granularity). A row with no due-by decays untracked; a row with no
price is an unpriced stake — the class ch-001 shipped nine of.]

## New Elements
[name — kind — needs card at [depth]? yes/no]

## Emotional Arc
[opening → beats → turn → closing]

## Withhold
[beats whose full meaning stays withheld (≥2) / questions kept open
past their scene / ending register — render convention per
checker-config.md/style.md.
Amended 2026-11-11: each row names its awareness-mode + due-by —
`declared-gap` (reader knows a question exists — curiosity-structure)
or `silent-omission` (reader isn't told — surprise-structure) +
where/when it's owed. A withhold with no mode defaults to whatever
the draft drifts into — the mystery-without-awareness class.]

## Ending
[cliffhanger type + hook + `EXIT-STATE:` — the ≥1 loop the chapter
exits holding + the hook's type + the kicker's job (added 2026-11-11 —
a fully-closed chapter is a stop-reading invitation)]

## Owed Beats Delivered
[pipeline obligations fulfilled — or deferred, with reason]

## Risk Register
[the top 2–3 ways this plan fails at draft time — each a named
failure-mode + its mitigation or an accepted-risk reason. Required:
`tools/plan-check.sh` and the §5.5 review both read this section; a
plan without it is a plan that never priced its own fragility.]
```


7. **Emit `work/chapters/ch-NNN/canon-pins.md`** (added 2026-11-10 —
   the load-distillation): while the full load is still hot, extract
   the pin-set every downstream stage needs — **over-include: a pin
   too many costs a line, a pin too few costs a draft invention.**

   ```markdown
   # canon-pins — ch-NNN (extracted at plan-lock)
   ## names/forms      <entity → pinned page-form, from narration-names>
   ## numbers          <the Constants rows + every derived value the
                       chapter asserts — pool/census/wages/distances/clocks>
   ## reserved-terms   <registry rows declaring `reserved for` — the
                       forms that must not leak outside their entity>
   ## dates/clock      <the in-world date this chapter opens on +
                       elapsed-time pins + deadlines in force>
   ## mechanics        <the mechanics-ledger rows the touched
                       powers/lanes bind — costs, caps, preconditions>
   ## contract         <the contract.md rows this chapter's PAYS rows
                       deliver + any PACE band pins>
   ## pending          <pending-ledger rows due/touched this chapter>
   ## state            <the state-board rows the chapter inherits —
                       who is where, in what condition, carrying what,
                       knowing what — at open>
   ## lookahead        <armed/due lookahead rows this chapter surfaces>
   ## facts            <established-facts rows the chapter asserts —
                       habits, prior uses, named claims it relies on>
   ## surfaces         <the carded physical facts of each scene-set the
                       chapter touches — floor/material, window
                       orientation + light direction, colors/livery,
                       furniture + prop form & count, wear-marks,
                       mechanism details — verbatim from the touched
                       location/character cards (2026-11-11 — the
                       card-conflict class: 14 findings where cards
                       carried the fact and the draft invented through
                       it). PAINT rows name the chosen surface; this
                       section names the legal fact-set — inside carded
                       territory the card wins, invent-space is what
                       the cards don't carry>
   ## direction        <the direction-ledger row(s) this chapter
                       advances — name it, the direction-check binds>
   ## texture          <the layer the fact-pins don't carry — voice-channel,
                       tells, edge-values, arc-state, dyad-unsaid rows for
                       the touched entities only (2026-11-11: covers
                       habits-and-tells, pov/emotional maps,
                       character-arcs, relationship-map at resolve-depth)>
   ## touched-files    <the tracker/cards the sync will write — so the
                       gate knows which registries this chapter owns>
   ```

   Completeness is the contract: every entity the spec's beat-chain +
   naming needs must resolve against these pins, or the writer
   invents. The gate's pin-coverage row diffs spec-entities vs
   pin-rows — **a spec touching an unpinned entity is a FAIL, not a
   gap to improvise around.** The same contract holds for surfaces: a
   scene set whose location/person cards carry physical facts the
   pins don't is a draft-invention license — distill them, don't
   discover them at gate.
