---
name: consistency-check
description: >-
  Verify a chapter draft against the story bible — facts, dates, state,
  knowledge limits, skill fidelity, naming, and the author-locked hard gates
  (markup, contractions, vocabulary ceiling, no-abstraction, direction,
  intensity — each scoped per the novel's `checker-config.md`; a novel
  may waive a gate or drop a mark and the checker follows the config).
  Mandatory post-sync gate; a chapter does not ship on FAIL.
  Use for "consistency check", "check for errors", "is this consistent",
  "check ch.N".
---

> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready.
> Relevant here: `sensory/, emotions/, food/, language/, economy/currencies-prices`.
> **Mechanics basis (2026-10-07):** `narrative/pov-and-distance.md` — the
> knowledge-matrix + head-hop + knowledge-leak checks are POV-discipline
> violations (the focalee can't know what the narrator knows at PD4–5).

# Consistency Check (post-draft gate)

> **The image test (author-locked 2026-10-13 — hard bar, no silent
> waivers):** every entity description — plant, creature, item,
> working, place, person — must be granular enough that EVERY
> reader pictures the same image: a signature visual + exact spec
> (size/measure, color-shade, structure, behavior, distance-view)
> + quality-tells. Below-bar = FAIL at any gate. Waiving requires
> a clear author reconfirmation (explicit yes/no asked in chat),
> never implicit. Canon: `.devin/skills/_shared/image-test.md`.

## Execution contract (chapter-gate — author-locked 2026-10-04)

When run as part of a chapter audit, this checker executes as a
**hostile fresh-eyes subagent** spawned by `.devin/skills/chapter-gate/SKILL.md`:

- **Cold context** — no shared memory with the writer or other
  checkers; writer notes and prior PASSes are allegations, never
  evidence.
- **Findings file mandatory** — every issue, however small, lands in
  `work/chapters/ch-NNN/audit/consistency.md` — schema:
  `id | line# | verbatim quote | rule | fix-direction` plus a
  `CHAPTER`/`BIBLE` tag per row. Nothing lives only in chat.
- **No flag-only findings** — every row carries a fix-direction; it
  resolves to `FIXED`, `KEEP` (deliberate + reason), or
  `FALSE-POSITIVE` (named evidence why the rule doesn't apply).
  "Minor" is not a disposition.
- **Recheck happens** — a different agent re-verifies each row after
  fixes and re-hunts the edited regions; the checker that filed a row
  never marks it fixed, and the fixer never marks it verified.
- **Independence** — never read another checker's audit file before
  filing yours; disagreement is signal.

This is the verifier that runs **after** the post-chapter sync and before the
chapter counts as done. It checks the draft against the story bible — facts,
dates, state, knowledge limits, skill fidelity, naming — and every
author-locked hard gate below. A FAIL blocks delivery.

## Audit posture (author-locked 2026-10-02 — hostile verification)

**Load (canonical):** `.devin/skills/_shared/load-index.md`
§`consistency-check` — the index row binds; every card the chapter
cites resolves through `story-bible/index/` (a cited card missing
from the index is itself a finding). Role-unique loads stay listed
below.

You are not confirming a draft; you are trying to convict it. Read like
the grumpiest reviewer who gets paid per fault found:

- **Inherit nothing.** The writer's PASS claims, writer-runlog.md, compliance
  reports, and "already checked" lines are allegations, not evidence.
  Re-run the tool, re-count the thing, re-read the line yourself.
- **Assume ≥1 fault is hiding.** A clean read means you haven't looked
  hard enough — keep digging until you find it or can name exactly
  where you hunted.
- **Hunt what could be wrong,** never what looks right. For every
  claim, number, name, state, or convention: ask "how would this be
  broken if someone were sloppy?" and check that.
- **Borderline = FLAG.** "Probably fine" is a flag. Ambiguity resolves
  toward suspicion, not charity. Tiny faults count — report them; the
  author decides severity, the checker doesn't forgive.
- **Report the hunt,** not just the verdict — name what you tried to
  break and how. A PASS without a listed hunt is a PASS nobody proved.

## How this file works (pointer-form — the mirror retired 2026-10-09)

This skill used to carry a full inline copy of the writer's pipeline
(Inputs → Steps 0–5.6 → Passes → gate texts) as verification material.
That mirror drifted twice — a stale density rule and stale re-read count
on 2026-10-08, then stale PRE-LOAD/pass/checklist/gate text on 2026-10-09 —
each time silently arming the checker with superseded rules. **The copy is
retired: this file names WHAT to verify; the canonical rule text lives in
`.devin/skills/chapter-writer/SKILL.md` — load it at run time.** On any
divergence, chapter-writer wins.

What this file itself owns (the checker-side material, kept in full):

- the **pipeline-integrity** verifications below
- the **evidence matrix** (did each writer step run and leave artifacts)
- the **engine-fidelity audit** (Step 0.9 block — CE-1/2/3/7/12/14 +
  MANIFEST coverage)
- the **mechanism-authority** hunt (this checker's, not the writer's)
- the **sibling-checker verifications** (Steps 5.4–5.6)
- the **author-directives + plausibility audit** (Pass 4)
- the **hard-gate registry** (the armed-gate list with text pointers)
- the **writer-runlog.md grep contracts** (check-log, sync stamp)

## Pipeline integrity

Also verify, as pipeline integrity (the full artifact audit lives in
`pipeline-integrity/SKILL.md` — these are this checker's slice):

- **Declared load** — the `PRE-LOAD:` file list exists and every row resolves
  (used-at / skipped-with-reason); a chapter that contradicts a declared
  load = FAIL.
- **Step discipline** — every pipeline step left evidence (plan locked,
  PRE-LOAD declared, gates run, sync written). A step skipped without its
  stated condition or an author waiver = FAIL — soft vocabulary never
  relaxed it.
- **writer-runlog.md artifacts** — check log (`hard-gates | consistency | scene-clock |
  resources | dialogue | nitpick | emotion | story-health` — a missing line
  means the gate didn't run), compliance report, refiner line when triggered.

## The evidence matrix

For each writer step, verify the artifact exists AND the evidence holds.
Then spot-verify the draft against the step's canonical rules by
re-derivation — pick ≥3 rules per pass from the writer's text and re-check
them against the prose yourself (don't trust the writer's checklist
marks). Canonical text: `.devin/skills/chapter-writer/SKILL.md`.

| Writer step | Evidence to verify |
|---|---|
| **Inputs** | Each claimed input resolved from a real source (chapter-spec.md / director-brief / bible files) — or flagged as missing |
| **Step 0 PRE-LOAD** | The declared block carries every required line (files, REGISTER LOAD where a corpus exists, DIRECTION, GROWTH + cadence, SHAPE, PLAN); `loads-used` rows all carry used-at or skipped-with-reason; director-brief loaded — it is not waivable even on planless drafts |
| **Step 0.5 locks** | Prop/term/mechanic/skill/DOB locks + entity-flesh verdicts present in writer-runlog.md; every medium+ entity has a card at needed depth; where `chapter-spec.md` exists, on-page surfaces match its declared render-lines/states — pack-vs-prose drift is a finding |
| **Step 0.75 prose rules** | Draft satisfies each rule — spot-derive ≥3 (density hierarchy, distance dial, register ceiling, why-on-page, dialogue delivery, etc.) |
| **Step 0.9 engines** | See the engine-fidelity audit below — this checker's own audit |
| **Steps 1–4 drafting** | Plan beats rendered (MANIFEST); opening/ending per plan — or planless-waiver recorded + serial-craft taxonomy used |
| **Special modules** | Where a scene type fired (death/flashback/reveal/opening/bridge/system) its module conventions were followed |
| **Step 4.5 re-reads** | writer-runlog.md carries `Self-revision: 4 re-reads` (R1/R2/R4/R6 — numbering kept from the six-pass layout) |
| **Step 4.7 earned-page** | The audit ran; violations fixed or dispositioned |
| **Step 5 self-audit** | The check-output block exists — the writer-verifiable rows all verdicted (engines/canon/plan/clock/surface/emotion/kicker/score) |
| **Satisfaction score** | `READER SATISFACTION — ch.NN: XX/100` block sits in writer-runlog.md with per-dimension evidence cites |
| **Sync stamp** | One line per tracker in writer-runlog.md; `unchanged (why)` rows plausible (pipeline-integrity re-derives them) |
| **Manifest** | Every artifact on the writer's Chapter Output list exists in `work/chapters/ch-NNN/` |

A declared artifact that is missing, empty, or ceremonial = finding,
dispositioned like any other.

*(Scope note 2026-11-09 — presence vs content: existence of the
receipt-class artifacts — chapter-spec.md, register-diff.md,
writer-runlog.md, plan-notes.md, sync.md, loads-used,
conventions (runlog ## conventions or conventions-ok) — is already hard-gated where the matching conf key is
armed (`ENGINES_/PACK_/REGDIFF_/REREADS_/PLAN_AUDIT_/SYNC_/NOTES_/
LOADS_/CONV_GATE`), and advisory rows catch the thin/ceremonial edge.
Don't re-file missing-file rows the mechanical layer emits; an existing
file is where your audit starts — verify the content is real, not
ceremonial.)*

## Step 0.9: Scene-Engine Declaration (verify — chapter-spec.md vs prose)

The writer's Step 0.9 declares one engine card per scene plus chapter
CONSTANTS + TELL-POOLS, and writes the declaration to
`work/chapters/ch-NNN/chapter-spec.md`. This checker owns the engine-vs-prose
fidelity audit (CE-1/2/3/7/12/14 from `narrative/composition-engine.md`):

- **chapter-spec.md exists and is complete** — a SCENE card per scene
  (incl. every `***` block), a CONSTANTS block, TELL-POOLS per
  speaker. Missing or empty engines = FAIL (the mechanical gate also
  hard-fails).
- **CE-1/CE-2 — the engine fired:** each declared scene's WANT is
  measurably pursued on-page and opposed by the declared FRICTION
  (≥2 axes for load-bearing scenes). A want that glides unopposed =
  engine skipped; a texture scene unmarked = engine missing.
- **CE-3 — causal chain:** adjacent beats connect therefore/but, not
  and-then. The chain is also the drafting-side knowledge guard — a
  POV acting on facts the chain hasn't delivered = knowledge-leak
  finding (same class as the matrix checks).
- **CE-7 — the value turned:** each scene's declared CHARGE flips or
  intensifies on-page; a scene that ends at the same charge it opened
  is a non-event finding.
- **CE-12 — constants honored:** every number, distance, cost, count,
  and clock asserted on-page matches the CONSTANTS block or a card.
  A number not in the block = contradiction-class finding (the
  numeric twin of the prop lock).
- **CE-14 — the question survived:** each declared QUESTION is
  openable by the reader from the prose — a declared question the
  prose never opens is a finding.
- **MANIFEST coverage** — every plan-beat row in the engine cards is
  ticked or traced on-page; an unticked beat is a dropped-beat
  finding.

## Checker-owned hunts

These hunts are this checker's own — not mirrored from the writer:

- **Mechanism-authority (mechanics-ledger — where the novel keeps one):**
  every mechanism-claim (how X works, what X costs, where X comes from)
  must trace to the novel's mechanics-ledger VERIFIED/SUSPECTED row, its
  book-canon, or be framed as hypothesis/ignorance/anomaly. A POV
  asserting an undiscovered mechanism as fact = epistemic leakage = FLAG.
  The panel displays state, never explains cause; floors/functions are
  built, never purchased.
- **Bible-vs-page facts** — dates, ages (`Born:` + calendar math), stated
  quantities, locations, inventories, carded traits vs what the draft
  asserts; the draft's own internal consistency (the same fact stated
  twice must agree).
- **Knowledge limits** — the POV and each speaker only know what
  state-board's Knows list + on-page learning delivered; withheld
  reveals stay withheld.
- **Registry-name leaks** — narration using a card's registry label where
  the POV's own name belongs (the guild, not its formal name).
  *(Scope note 2026-11-09: where the novel's checks.conf arms
  `NAMING_GATE`, the mechanical layer already hard-fails unlanded
  canon-names + dialogue-only role-nouns + bible-terms in narration —
  don't re-file those rows. Hunt the semantic cases it can't see: a
  legal-but-wrong form for the moment, a carrier that spoke the name
  to the WRONG listener, a glimpse-owner using the primary POV's
  metonym instead of their own vocabulary.)*
- **POV significance (author-locked 2026-09-27)** — every POV block,
  main scenes AND each glimpse, must deliver something significant
  (felt emotion, decision, consequential action, advanced mystery).
  An observational-only block = cut or rebuilt.
- **Skill/panel fidelity** — skills render at their carded stage
  (no over/under-shoot); readouts match panel-descriptions conventions;
  descriptions on book-first display only.
- **Naming/date/markup** — glossary spellings, calendar/timeline rows,
  POV fences, interiority marks, quote conventions per checker-config.md.

## Pass 4: Author-Directives + plausibility audit (author-locked 2026-10-03 — HARD GATE)

Two layers:

1. **Directives walk** — if the novel's `checker-config.md` carries
   an **Author Directives** section, test every line against the
   draft, one line each — these are canon rules, not advice.
2. **The pattern beneath the directives** — the general audits the
   directives are instances of; run them on EVERY scene, named or
   not:
   - **Economic/logistic plausibility** — every offered, carried,
     worn, eaten, or used thing survives the local reality: who
     could make/buy/grow/steal it, what the space can physically
     hold, what the terrain/ecology produces, what their kitchen
     could do. A detail that needs an unseen supply chain = FLAG.
   - **Explanation proportionality** — the world's frame decides
     what gets explained: systems/mechanics carry their fields and
     numbers; wonders/graces carry effect without arithmetic. A
     mechanic left vague OR a miracle itemized = FLAG.
   - **Self-knowledge limits** — a character cannot assert truths
     about themselves/their own making that they couldn't know;
     claims must have an in-story source.
   - **Reaction-rendering** — stimuli with weight get rendered
     reactions on a body; a load-bearing thing that passes through
     the scene unfelt = FLAG (shared with emotion-check §1.5).
   - **Scene-over-summary (2026-10-06 — the montage trap)** — elapsed
     time covered by an activity checklist = FLAG; compression must
     anchor or carry a textured thread.
   - **Experiential mechanics (2026-10-06)** — a first-meeting
     mechanic taught by display/readout before the world showed it
     = FLAG; a mechanics beat with no felt stake on-page = FLAG.
   - **Rhythm-tension match (2026-10-06 — novel-scoped)** — clipped/
     staccato runs inside the zones checker-config pins = FLAG; the
     shape and zones are the config's.
   - **Antithesis budget (2026-10-06 — novel-scoped)** — "not X but Y"
     family constructions over the cap checker-config pins (e.g. ≤1/
     chapter where capped) = FLAG; the default says what the thing IS.
   Register/emotion subsets are owned by dialogue-check and
   emotion-check — this pass flags what it finds and reports the
   rest as delegated.

## Sibling-checker verifications (Steps 5.4–5.6)

### Step 5.4: Dialogue check (mandatory — author-locked 2026-09-27; invoked inside the chapter-gate since 2026-10-04)
`.devin/skills/dialogue-check/SKILL.md` runs inside the chapter-gate as
a fresh-eyes subagent: voice fingerprints, subtext layer, agendas
colliding, unsaid honored, knowledge limits, delivery beats,
load-bearing lines. Verify its audit file exists and findings were
dispositioned — the writer no longer invokes it directly.

### Step 5.45: Scene-clock + resource spot-check (mandatory — 2026-09-27)
Before consistency-check: confirm scene times/weather/light agree with
the chapter's clock and the calendar's season; confirm every spend has
a ledger row and every gain will get one at sync. Two lines in the
report — `scene-clock: PASS` / `resources: PASS`.

### Step 5.5: Nitpicker pass (mandatory — runs inside the chapter-gate since 2026-10-04)

`.devin/skills/nitpicker/SKILL.md` runs inside the chapter-gate as a
fresh-eyes subagent (report-only under the gate — no inline fixes):
unclear referents, hard words, inconsistent props, awkward mechanics,
register slips, repeated tics, time/logic crumbs, the CE-4/6/9/
10/11/13/16 composition hunts, and the LC/PC/SC craft-file families.
Verify `audit/nitpick.md` exists and every
row was dispositioned — the writer no longer invokes it directly.

### Step 5.6: Compliance Report (mandatory — if the bible defines one)

If the novel's `chapter-pipeline.md` defines a compliance report (Part A
measured counts via the novel's check tool + Part B judgment items with
evidence), it runs **at delivery, after the nitpicker** — the draft is not
delivered without it pasted in the message. Over-cap counts are fixed or
justified in writing; judgment items answer with line refs or explicit
`NONE`s, never "ok". If every item sits at exactly the minimum, suspect
box-ticking — the checklist passed but the chapter didn't.

## The hard-gate registry

The draft must satisfy every armed gate. Canonical rule text lives in
`chapter-writer/SKILL.md`'s tail sections (load it for the current
wording); `checker-config.md` scopes each gate's reach and may waive or
narrow it; `checks.conf` (template-resolved — `templates/<name>/`
+ `checks.local.conf`) arms the mechanical proxies. Verify compliance —
an armed gate the draft fails = FAIL.

| Gate | Canonical text | Scoped/armed by |
|---|---|---|
| Emotion-check gate (MANDATORY PASS) | `emotion-check/SKILL.md` (whole skill) | checker-config |
| Skill/spell bank trace | chapter-writer tail §Skill/spell bank | powers/ cards |
| Progression fidelity | chapter-writer tail §Progression fidelity | progression-log |
| Life-glimpse format + cadence | chapter-writer tail §Life-glimpse + AGENTS.md | checker-config fence rules |
| Chapter header convention | chapter-writer tail §Chapter header | phases-overview |
| Subject-contractions | chapter-writer tail §No contractions | checker-config may waive |
| Vocabulary ceiling | chapter-writer tail §Vocabulary ceiling | checker-config register |
| Direction gate | chapter-writer tail §Direction gate | direction-ledger.md |
| Same-breath self-negation | chapter-writer tail §Self-negation | — |
| Emotional intensity floor | chapter-writer tail §Intensity floor | checker-config |
| No-abstraction | chapter-writer tail §No-abstraction + AGENTS.md | checker-config may waive named-emotions |
| Action-density mandate | chapter-writer tail §Action-density | runlog ## beats reconciliation |

## Check log (mandatory — author-locked 2026-09-27)
`ch-NNN/writer-runlog.md` carries a **CHECK LOG** before the sync stamp — one
line per gate, machine-auditable:
```
checks: revision=3r | reader-xp=PASS | dialogue=PASS | nitpick=Xf/Yfl |
hard-gates=PASS | consistency=PASS | scene-clock=PASS | resources=PASS |
emotion=PASS | story-health=PASS | satisfaction=NN/100
```
No line = the check didn't run; a missing line blocks delivery.

## Sync stamp (mandatory — author-locked 2026-09-27)
The post-chapter sync isn't done until `ch-NNN/writer-runlog.md` carries the
SYNC STAMP — one line per tracker (`updated` / `unchanged (why)`),
covering the full tracker list from chapter-pipeline.md's GATE STACK.
A chapter without the stamp isn't delivered.
