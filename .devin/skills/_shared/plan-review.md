# The plan self-audit (extracted from chapter-planner §5.4 2026-11-10 — god-file split)

The thirteen pre-gate hunts — the planner runs them, the hostile
plan-gate reviewer uses them as its own checklist, pipeline-integrity
verifies the plan-notes.md rows. One home, three consumers.
(Hunts 11–13 added 2026-11-11 — the pull rebuild: they audit the
reader-side declarations Wave 2.4 writes.)

## 5.4. The pre-gate self-audit (mandatory — added 2026-10-09)

Before the hostile pass, the planner convicts its own plan — the gate
exists to catch what survives this, not to do this work. Thirteen
hunts, each mapped to a fault-class the gate kept finding. Every check's
result lands in `work/chapters/ch-NNN/plan-notes.md` — one row
per hunt (`<hunt>: <what ran> → <finding, or "clean — hunted: X">`);
an unrecorded check is an unrun check, and a hunt with no file-row
is one the reviewer assumes never ran.

1. **Ground-truth diff** — every position/continuity claim (who was
   where, in what state, what was said or seen) traced to the shipped
   text of the last chapter, not to trackers or summaries — they
   record *planned* state, not post-revision state.
2. **Constant derivation** — every number in Constants shows its
   derivation: ledger/pool sims as `base + rate × elapsed − spends`
   per row, card cites, or `est.` Compute the table; don't assert it.
3. **Multi-site sweep** — every pinned fact (number, label, name,
   object) appearing in ≥2 sections (Anchor / Beats / Constants /
   Interactions / Displays / Tally) is grep-checked: one canonical
   form, owned by Constants — narrative sections may render it,
   never restate it differently. A fact that exists in two versions
   across the plan is a fault before the gate sees it. **The
   canonical form is checked against its *source*** — narration-names'
   orthography locks, established-facts, the touched cards — not just
   internally: a fact consistently wrong in five sites is still a
   fault (ch-004: "gray-templed" vs the locked "grey-" — consistent
   inside the plan, wrong against canon; recidivist from ch-003's
   lock-pass).
4. **Object-name diff** — every named place-object, prop, and
   location feature traced verbatim to a touched card's inventory;
   untraced names are `NEW` pins and land in the Inventions register
   (the ward-stone/offerings-edge class — real names, swapped
   referents).
5. **Inventions register** — filled; the gate diffs membership
   instead of hunting for unpinned inventions.
6. **Deviations table** — filled; "none" written, not assumed.
7. **Hard-constraint diff** *(added 2026-10-10)* — every row in the
   director brief's `## Hard constraints handed to the planner` (plus
   its named rations, bans, and register locks) checked verbatim
   against the plan: each constraint named + where the plan complies,
   in the self-audit notes. A constraint that sits in the planner's
   own Wave-0 load and still reaches the hostile reviewer violated is
   the most expensive fault-class there is — a full subagent round
   spent finding what a diff finds free (ch-004: the mutter-ration
   BLOCKER; the brief's line was quoted verbatim in the load).
8. **Closed-set diff** *(added 2026-10-11)* — grep the plan for the
   hedge-pins: `optional`, `if any`, `may cut`, `if rendered`,
   `as needed`. Every element is IN, OUT, or DEFERRED-WITH-REASON —
   a maybe can't be membership-diffed, and the plan's own cut-order
   pre-commits every maybe to death (ch-004: five optional beats
   starved the middle band exactly where the scorer priced it).
   Hedge-pins rewrite to a decision before the gate sees them.
9. **Template conformance** *(added 2026-10-11)* — every §5 plan-
   template field present in chapter-spec.md: the header rows (world-threads ·
   SPEC · PRE-LOAD · Premise · POV · Tension · Target length · SHAPE ·
   DIRECTION · PAYS · PACE · GROWTH) and the `##` sections (Anchor ·
   Beat Chain incl. unit-typing + PITQ + [P]/[T] + Result + connectors ·
   Scene Engines · Constants · Inventions register · Deviations vs
   brief · Interactions incl. edge/palette/agenda · Reveals & Setups ·
   Payoffs · New Elements · Emotional Arc · Withhold · Ending · Owed
   Beats Delivered · Risk Register). Sections the template itself marks conditional
   (Displays — "(omit section if none)") may be absent with the
   template's own reason. Any other dropped section is a finding,
   not a style choice — ch-006's plan drifted ~10 sections under
   the spec and the gate had no hunt for it.
10. **Fake-fill diff** *(added 2026-10-11)* — every Scene Engine
   card's fields read for honest content, not just presence:
   `COST: none` / `minimal` / `negligible` / a cost that restates
   the want = a dishonest fill = plan-gap, fix the chain at plan
   price. Every engine has a cost — attention, position, exposure,
   time, a resource, or a relationship. A card that can only be
   filled falsely is a scene that can't pay for itself.
11. **Pull-card diff** *(added 2026-11-11 — the pull rebuild)* — every
   scene's reader-side block present and honest: `READER-ENTRY` cites
   page-state only (a plan-secret in an entry is the RM-1 class at
   plan price) · `READER-EXIT` ≠ entry restated (a postcard declared
   in advance) · `PRICE` concrete *and placed* at a named beat
   (`PRICE: abstract` / no visibility beat = reader-side fake-fill) ·
   `ESCAPE` status named · `TEMP` + rest-marks present · `SPIKE`
   assigned to a beat · `LOOP` rows not all-empty outside marked
   rests · `K-MODE` declared and legal (a reader>POV mode needs the
   privileged info installed on prior pages).
12. **Curve diff** *(added 2026-11-11)* — `PULL-CURVE` names a peak
   scene + position and its temp sequence isn't uniform-unmarked
   (the ch-001 241-line band declared in advance = plan-gap);
   `OPENING-PULL` carries a landing bound the beat chain can actually
   meet (inventory before the first priced question = the fault
   reproduced); `EXIT-STATE` holds ≥1 named loop; `CQUESTION`
   present and actually a question.
13. **Loop-seed diff** *(added 2026-11-11)* — `LOOP-SEED` accounts
   for every row of the prior spec's pull manifest + the last
   `## pulls` ledger: each inherited loop dispositioned resolve /
   progress-pay / re-declare-hold. A held loop that vanishes between
   specs is a dropped thread, not a plan choice — and every `[T]`
   beat in the chain names the pull it carries (a ledger row, or a
   clock / friction / withheld info it keeps alive).

