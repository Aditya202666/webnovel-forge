# chapter-spec schema — the plan→draft contract

The one contract between chapter-planner and chapter-drafter — ~1pp.
The pull layer is IN the spec (not derived at draft): CQUESTION,
PULL-CURVE, LOOP-SEED, per-scene pull-cards, OPENING-PULL,
EXIT-STATE all come from the planner's Pull Pass. Grammar canon:
`canon/hunts/reader-model.md`.

```markdown
# Chapter N Spec
**STATUS:** presented | locked      (presented → decision-table +
                                    plan-review; locked → handoff-able)
**Premise:** <ch job per the brief>
**POV:** <char> · **target:** ~<w>

**SHAPE:** opens=<opening> · macro=<form> · closes=<closing>
  (legal rows per bible/chapter-shapes.md — never 2x running)
**DIRECTION:** <char> — <want> advances via <engine>
  (the brief's direction row, author-locked)
**CQUESTION:** <the chapter-question — resolves or pivots by the close>
**PULL-CURVE:** first priced question lands by <¶/%> · peak scene
  <n> @~<%> · rests marked <scenes> · temp seq <hot|warm|cold>
**LOOP-SEED:** <loops inherited — each: due-state fresh|owing|souring
  → disposition resolve|progress-pay|hold; or "none — reason">
  (a loop the plan doesn't mention = a dropped thread)
**OPENING-PULL:** <first priced question + where it lands> ·
  READER-GROUND: <¶3 state-able: POV condition + one live question;
  premise-critical facts ≤~500w, stated plainly — T-1 is a plan fault>
**PAYS:** <contract.md rows this ch delivers — zero = plan-gate FAIL>
**PACE:** dial <N> · band <quoted> · budget <P-events ~X (~X/1k,
  ≥1 [P+] named irreversible> · T-share ~Z% · tempo-profile
  <movement seq 3–4 settings> · hook-type <rotated from last 2>
**GROWTH:** <lane evidenced — knowledge/emotion/direction — or
  "none (marked hold)"> (max 2 consecutive holds → ARC-STALL)

## Anchor
[who opens / where / the connecting moment to last chapter's close]

## Beat Chain
1. [P|T] [who/where / talk|move|act|react|reveal: what / result /
   → THEREFORE|BUT|MEANWHILE → next]   (never and-then)

## Scene Engines          (one card per scene — engine + pull-card)
SCENE <n> — <where> (<chars>)
  READER-ENTRY: <page-state only — never plan-secrets>
  READER-EXIT:  <felt delta — ≠ entry restated>
  PRICE:    <what's lost if the want fails — concrete> · visible @<beat>
  ESCAPE:   <exits the reader counts on> — closes/narrows <which>
            (the door was shown open) or "holds all — marked"
  TEMP:     <hot|warm|cold> (prev <t>) — rest? y/n
  SPIKE:    <the apex beat + charge it lands>
  LOOP:     opens <q> · pays <q> · holds <q>
  K-MODE:   reader<POV | reader=POV | reader>POV (+per-thread note)
  WANT / FRICTION / ESCALATION / TURN / COST / QUESTION / CHARGE /
  MANIFEST / MODE-MIX / CAPS (armed numeric caps from checker-config)

## Constants             (every number the page will assert — derived,
  each row shows its derivation: base + rate×elapsed − spends,
  card cite, or `est.` — a number that can't derive is a guess)

## Displays              (genre: which panels/skills show, when,
  what contents — block convention per craft/systems-fantasy §4)

## Interactions          (each talk/react beat: participants · about ·
  accomplishes · edge-value · palette emotions · agendas · unsaid)

## Reveals & Setups      (learned / planted / withheld)

## Payoffs               (mid-chapter payments + the ending hook's type)

## Pull manifest
| # | what the reader holds | mode | opens | pays | due-by | price |
  (mode: declared-gap / irony / silent-omission; a row with no
   due-by decays; a row with no price is an unpriced stake)

## Withhold              (each row: awareness-mode + due-by —
  declared-gap vs silent-omission; unmarked withholds are T-1 bait)

## Ending                (cliffhanger type + hook + EXIT-STATE —
  the ≥1 loop the chapter exits holding)

## Owed Beats Delivered  (pipeline obligations met/deferred+reason)
## Deviations vs brief   (departures + reason — "none" is an answer)
## New Elements          (name — kind — needs card at depth? y/n)
## Inventions register   (non-canon pins: new props/spatial facts/
  labels/times — the draft's legal-to-invent set; "none" is an answer)
## Risk register         (top 2–3 ways this plan fails at draft —
  each a named failure-mode + mitigation or accepted-risk reason)
```

## What died from v1 (the ceremony cut)

Kept: beats/engines/pull layer/constants/displays/interactions/
reveals/payoffs/withhold/ending/owed-beats/new-elements/inventions/
risk/deviations. Cut: the `PRE-LOAD:`/`SPEC:`/`world-threads:` header
rows (loads are pack-resolved; threads live in `plot.md`), the
separate `canon-pins.md` extraction (replaced by compiled
`pack.md`), Emotional Arc section (folded: the emotional beat is
inside engine cards' CHARGE + the Interactions palette), the
presented↔locked ceremony beyond the STATUS row.
