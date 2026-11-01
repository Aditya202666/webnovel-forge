---
name: emotion-check
description: >
  Verify a chapter's emotional depth, impact, and consistency AFTER it's written — the
  dedicated emotional checker. Checks that emotions run deep enough (rendered per the
  novel's checker-config channels — named or shown as the config pins),
  that the three-axis alignment holds (goals × lived-experience × age), that life-glimpses
  exist and land, that the primary POV reads the register their card pins, and that
  nothing is emotionally uniform across chapters. Use for "emotion check", "depth check", "check the feels",
  "emotion pass".
---

> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready. Emotion sourcing: `emotions/emotion-types/*`
> (~800 renders); backstory sourcing: `characters/backstories-and-interiority.md`.
> **Mechanics basis (2026-10-07):** `language/voice-matrix.md` §3 (emotion→speech
> prosody — how feelings mutate mouths: anger=fast/loud/bright, fear=fast/high/short,
> sadness=slow/thin, held-vs-dropped pause-shape) and `narrative/pov-and-distance.md`
> (a felt beat rendered at PD1 is a depth failure — distance is the dial).

# Emotion Checker: Depth, Impact, Consistency

## Execution contract (chapter-gate — author-locked 2026-10-04)

When run as part of a chapter audit, this checker executes as a
**hostile fresh-eyes subagent** spawned by `.devin/skills/chapter-gate/SKILL.md`:

- **Cold context** — no shared memory with the writer or other
  checkers; writer notes and prior PASSes are allegations, never
  evidence.
- **Findings file mandatory** — every issue, however small, lands in
  `work/chapters/ch-NNN/audit/emotion.md` — schema:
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

> **Novel root:** all `story-bible/`, `work/`, and `exports/` paths are relative to the
> active novel in `novels/<slug>/` (pointer: `webnovel-forge/.active-novel`).

Runs AFTER a chapter is written (post-draft, alongside consistency-check — consistency
checks *facts*; this checks *feelings*). The question the checker answers: **does this
chapter make the reader feel what it's trying to make them feel, and do the feelings
belong to the people feeling them?**

## Audit posture (author-locked 2026-10-02 — hostile verification)

**Load (canonical):** `.devin/skills/_shared/load-index.md`
§`emotion-check` — the index row binds; arc/growth files resolve per
its row, cards via `story-bible/index/`.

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

## 0. Pre-load (mandatory — declared)

```
PRE-LOAD: chapter text, characters/<every character appearing> (incl. `Born:`
          — age register derives from Born + calendar.md's current date, and
          the `## Personality Spec` block where one exists — the three-axis
          check reads its engine/emotion-chains as the standard),
          calendar.md + timeline.md, emotional-map.md, style.md (template-resolved via stub)
          + checker-config.md
          (register + markup conventions), habits-and-tells.md,
          emotions/emotion-types/<relevant files>, the last 3 chapters'
          endings (shape/emotion comparison)
```

## 1. Depth check — is the emotion ON the page?

For each emotional beat, verify:
- **Channels, not labels** — "he was sad" fails; "his hands kept doing
  the stew-work while the rest of him went somewhere else" passes.
  **Novel-scoped:** where `checker-config.md` waives named emotions,
  naming is legal — but a *bare* label still reads thin at load-bearing
  beats; check for the body/consequence pairing the novel's style.md
  prescribes.
- **Multi-channel weight** — major beats need 2+ channels (a face-tell
  alone is thin for a grief-beat).
- **Interiority congruence** — marked-interiority blocks (the mark named in
  checker-config.md) must carry emotion, not just analysis. If the
  interiority is all cold-read and no weather, flag it.
- **The beat lands** — every emotional beat must have a reader-facing
  impact line: does this beat register, or does it pass unfelt?

## 1.5. Earned-emotion + reaction-render audit (author-locked
##        2026-10-03 — pattern-level, per checker-config.md)

- **Earned by the life lived on-page** — every rendered emotion must
  trace to something this mind actually lived. Backstory and
  body-history can produce physical states (a starved body's
  shaking hands) but NOT feelings about time the character wasn't
  conscious for; a reborn/day-old/amnesiac POV can't grieve a
  past it didn't experience. Flag any emotion whose only warrant
  is the card, not the page.
- **Stimulus → rendered reaction** — offered things, witnessed
  wonders, insults, departures, arrivals: somebody on-page renders
  a reaction sized to the stimulus. A beat with weight that passes
  unfelt = FLAG; a trivial beat weeping = FLAG (proportion).
- **Every emoting head is its own age + experience** — a child's
  interior carries child feeling + child reaction (open mouth,
  grabbed skirts), an elder's carries elder patience — not the
  narrator's analysis wearing a nametag. Companion to §3's format
  gate: this audits the interior, not the fence.
- **Concern-register fidelity (author-locked 2026-10-05 — generalized
  from a gate escape):** narration/interiority assigns *weight* —
  lack, worry, grievance, dread, guilt — only to what the character
  files as weight. The reference table is the bible's own filing:
  direction-ledger wants, emotional-map edge registers, pending
  debts. A curiosity or deferred want rendered with grievance-weight
  = FLAG (a doorway that intrigues him is not a lack; a deferred
  weapon is a project, not a worry) — and a real lack shrugged off =
  FLAG; the audit runs both ways. Lists/audits are the mechanical
  special case (nitpicker's list-frame hunt owns those); this gate
  owns the rest — interiority dwell, beat weighting, what a scene or
  close leaves him holding.
- **Mechanics beats carry felt stake (author-locked 2026-10-06 —
  ch.7 author notes):** system/farming/base-building beats are
  anchored to what the POV wants or owes — the cost, the want, the
  face it lands on (the novel's Author Directives own the specifics).
  A mechanic rendered motive-free (toured, not needed) = FLAG — the
  same audit as concern-register, pointed at the system text.

## 1.6. Character-lock audit (author-locked 2026-10-06 — generalized
##        from author notes on progression chapters; _shared/author-directives.md
##        directives 15–18)

Runs on every chapter; bites hardest on bridge/system chapters and
progression beats. Four hunts:

- **Optimization stretch without a human break** — a stretch where
  the POV only calculates (rates, yields, optimal allocation, KPI-
  thinking) and neither breaks the math for a human reason nor
  renders the conflict = FLAG. The project-manager trap.
- **Mask calcification** — external role-performance beats
  (god/lord/leader/expert/impostor — whatever the POV performs and
  isn't) running consecutive with no interiority beat of the real,
  vulnerable self (mark or braided monologue, per the novel's
  interiority convention) = FLAG. One honest clause discharges it.
- **Metric-stakes** — an emotional beat whose object is a number or
  collective label (the village, the residents, the pool, the
  kingdom) rather than a collapsed face/visceral detail = FLAG.
  Macros may be named; they may not be felt.
- **Frictionless progression** — a power-up (level, rank,
  breakthrough, promotion, new ability/tool) rendered pure-positive,
  no cost/alienation/hard-truth = FLAG. Patch note, not arc beat.

Genre-note: "system" = any optimization frame (panel, ledger,
logistics, court math, army tables); "power-up" = any advancement
beat. The audit is system-agnostic — it hunts the same four locks
in a merchant's counting house as at a status screen.

## 1.7. Growth-lane check (author-locked 2026-10-06 — MANDATORY)

The chapter's PRE-LOAD `GROWTH:` declaration names which lane it
evidences (knowledge / emotion / character-direction, per the phase's
MC growth row + `character-growth.md`). Verify:

- **The declared lane is actually evidenced on-page** — a chapter that
  claims an emotion-lane move but renders none = FLAG.
- **The evidence matches the stage-map** — a character can't render a
  stage they haven't reached (confidence before the crack) or regress
  below a locked stage without a rendered cause = FLAG.
- **"None (marked hold)"** is legal only when the chapter's texture
  honestly carries no growth beat — a growth-shaped scene marked "none"
  = FLAG (the checker's lane-call stands over the writer's label).
- **Cadence audit (author-locked 2026-10-06):** count consecutive hold
  chapters from `growth-ledger.md` — a 3rd straight "none" = FLAG (the
  MC must visibly struggle/evolve at least every 2–3 chapters; no
  silent stall-runs).

## 1.8. Composition-engine landing audit (added 2026-10-08 —
##        `narrative/composition-engine.md`; cite as CE-#)

Where `work/chapters/ch-NNN/chapter-spec.md` exists, verify against its
declared engines; the hunts apply either way:

- **CE-5 reflex-skip** — a load-bearing stimulus answered
  stimulus→action with no visceral middle = FLAG (the "lands unfelt"
  shape: the body never got to vote). The ordering law: stimulus →
  reflex → thought → action/speech.
- **CE-8 filed-not-landed** — an intel/reveal/threat beat that changes
  no POV behavior = FLAG. The landing rule: perception → body-cost →
  changed behavior; information that alters nothing was filed, not
  felt.
- **CE-15 decorative turn** — a scene whose declared value-flip
  produces no behavioral consequence downstream = FLAG: notation, not
  drama. Verify against `chapter-spec.md`'s CHARGE rows where the file
  exists.

## 2. The three-axis alignment (HARD GATE — per character)

Every emotional signature on-page must fit — check **every named
character who emotes** against their card — and where the card carries a
`## Personality Spec`, the spec is the standard (added 2026-09-30): the
on-page emotion must match the spec's emotion-chain for that feeling
(trigger→tell→does→says→recovery→residue), not merely the palette label
(not just the POV; the report lists each one with an axis verdict):
- **GOALS:** does the emotion serve what they want? (a card that frames
  curiosity as professional renders differently than personal curiosity —
  check which the card prescribes)
- **LIVED EXPERIENCE / DESIGNATION:** does the emotion's *form* match
  what they've lived? (a gutter kid's fear vs a noble's; a handler's
  guilt vs a mother's — the FORM must differ, not just the label)
- **AGE:** does the register match their years? (a teen MC reads
  hot/immediate/unnamed; adults read named/priced/delayed; a small child
  reads pure unmediated — the card's Born: + register decides)

**Fail any axis on any character → FAIL.** The signature's wrong even
if the emotion's technically present. An emotion rendered off-age or
off-experience for its owner — an adult emoting like a teen, a teen
pricing feelings like a quartermaster, a child narrating dread in
adult precision — is a FAIL, not a style choice.

## 3. Life-glimpse check

- **≥1 glimpse per 2–3 chapters** (author-locked minimum) — a micro-POV
  scene of **at least 3–4 paragraphs** in another character's head.
  Format: **named-open fence** (`*** <Name>'s POV ***`) + bare `***` close
  (the fence convention in checker-config.md); the word "glimpse" never on-page.
- **Fence-name = narrator (author-locked 2026-09-27):** the name on the
  open-fence must be the character whose interiority runs the block.
  Verify against the first paragraph — if the "I" inside isn't the named
  character (the block watches them instead of being them), the label's
  wrong even when the fence count balances. This check exists because a
  shipped chapter once labeled a block for one character while another
  narrated it — verify, don't assume.
- **Time/place reconciliation (author-locked 2026-09-27):** a glimpse cut
  into a live scene shares the host chapter's clock — its time-of-day,
  light, and the whereabouts of the main-POV must reconcile (a night-
  rendered glimpse inside a daytime scene, or a watcher assuming the
  subject's across town while the subject sits in his building, is a
  FAIL). When the glimpse overlaps the host scene spatially, the overlap
  must be acknowledged or exploited, never ignored.
- **Quality:** the glimpse shows THEIR OWN emotional weather, not just
  MC-adjacent content. "Meanwhile, the watcher counted exits" ✓;
  "Meanwhile, the watcher worried about the MC" — borderline (still
  MC-centric).
- **Register-matched:** the glimpse's interiority matches the
  character's card (a kid's simple worry ≠ an adult's priced dread).
- **Substantive:** 3–4 paragraphs minimum — enough for a complete
  moment (what they're doing → what they're feeling → a beat that
  lands), not a caption.
- **Anchor-fast:** even with the named fence, the FIRST
  paragraph must establish the location or the person — anchor-object
  (the ledger, the good wax, the mill-roof), place-detail, or
  voice-tell. A block that leaves the reader guessing who/where past
  the first para FAILS.
- **Inside-the-head voice (author-locked):** the block must be narrated
  from inside the named character's head, in the novel's narration
  person/tense and interiority conventions per checker-config.md —
  same conventions as the MC (a 3rd-person novel runs 3rd-person
  glimpses; a 1st-person novel runs "I"-blocks). Outside-looking-in
  observation in a `***` block FAILS.
- **Source-check:** the glimpse's emotional content is consistent with
  the character's palette/internal-thought line.
- **Voice-difference (author-locked 2026-09-30):** name in one line how
  the glimpse's voice *differs* from the primary POV's — sentence-shape,
  attention-hierarchy, register. Can't name the difference = FLAG:
  the block is the MC in a nametag. Interiority marks are available
  but never owed inside a glimpse; plain-narrated interiority is legal.

## 4. Primary-POV register check

The POV's register lives in their card + checker-config.md (this novel:
whatever the config pins — teen, controlled, naive, jaded). Verify the
page reads that register, e.g. for a teen/survivor register:
- **Hot/immediate emotions:** does at least one beat show emotion
  arriving BEFORE control? (hands shaking, flash of anger, naive read)
- **Impulse beats:** does the POV ever act before the think finishes?
- **Un-named feelings:** does at least one beat render emotion as
  pressure/location/direction rather than a label?
- **The swing:** do the register's poles take turns within the chapter
  (kid-and-survivor, warmth-and-mask)? A fully-controlled POV across
  2k words, when their register calls for cracks, = emotionally flat.
- **Reaction-before-perception (author-locked 2026-10-02):** an emotion
  that lands before the perception it reacts to reads UNEARNED —
  flag it like a flat beat. The state precedes the verdict: blur →
  confused → resolve → react; never verdict-first.
- **Spectacle response (author-locked 2026-10-02 — novel-scoped):**
  spectacle beats must make somebody or something RESPOND — the
  response protocol the novel's directives pin where pinned (e.g.
  orientation + posture + voice at witness scale), or simply a felt
  response where unpinned — not scenery alone. A power-display that
  changes nothing's posture = an unfelt beat; flag it like a flat one.

## 5. Emotional variety check (cross-chapter)

Compare against the last 3 chapters:
- **Same emotion-set repeated?** (three chapters of "quiet watchfulness"
  in a row = uniformity flag)
- **Same signature tells recycled?** (a POV's signature tell doing the
  same thing every chapter — vary the channels)
- **Emotional range:** does the chapter have at least 2 distinct
  emotional registers? (a chapter that's all tension = flat)
- **Cadence arrival:** does a signature motif/cadence (per
  checker-config.md, when one is pinned) arrive the same way as last
  chapter? (formulaic cadences get flagged)

## 6. Impact summary

The checker's final line answers two questions:
- **What does this chapter make the reader FEEL?** (name the dominant
  emotion(s) it delivers — if you can't name one, the chapter's flat)
- **Which beat carries the most weight?** (identify the chapter's
  emotional peak; if there isn't one, flag)

## 6.5. Intensity audit (author-locked 2026-09-26, strengthened
##        2026-09-27 — MANDATORY)
Render is not enough — the emotion must hit at felt size. Check:
- **Intensity floor (author-locked 2026-09-27 — novel-scoped):**
  chapters run at the intensity floor the novel's style.md/
  checker-config pins (e.g. hot-as-normal; a measured register pins
  its own bar — unpinned = felt-size only). Chapters running under
  the pinned floor must be justified (a declared breath-point in the
  plan); unexplained under-floor = flag, and a chapter under-floor
  throughout without cause = FAIL, regardless of craft.
- **Spike present?** Where the config pins a spike floor: does the
  chapter have ≥1 moment where feeling overloads the body —
  disobedient hands, broken breath, fragmented thought,
  action-before-mind? A chapter where every feeling stays under the
  pinned floor is FLAGGED as flat, whatever its render-quality.
- **Felt-size vs. moment-size** — does each major beat's emotion
  match its stakes? A rescue-fear rendered at mild-unease volume is
  a flag even if the craft is perfect.
- **Cast-wide voltage, per character** — every character who emotes
  on-page must reach the intensity *their* register calls for: NPC
  weathers reach the reader through their card's channels (a burn
  under flat eyes, grief under a desk-voice), glimpses run at full
  emotional voltage, and no character is rendered emotionally flat or
  muted when their moment carries stakes. Bland supporting-feeling =
  FLAG. **And the register must match the person:** an adult's
  unmediated child-burst or a child's priced adult-dread = FAIL,
  whatever the craft.
- **Mask cracks?** If the POV's register carries a controlled mask,
  did it *fail* somewhere — a leak, a slip, a reaction that lands
  before they bank it? Unbroken control across the whole chapter
  (when the register calls for cracks) = flag.
- **Residue?** Do the big beats leave after-effects (hands still
  shaking, sleep that won't come, the wrong laugh)? Emotions that
  vanish at scene-break were performed, not felt — flag.
- **Contrast?** Do peaks sit on a floor, or is everything one
  volume? Monotone-high is as flat as monotone-low.
- **Legible stakes (amended 2026-09-30 — novel-scoped):** does every
  big emotion's *why* read clearly — stakes, history, cost — rendered
  at the same voltage as the feeling? A spike whose stakes aren't
  legible reads as noise. How the ledger renders is the config's:
  under a shown-register, interiority after a spike reckons forward
  (what now, what it cost) and does not name what the moment *meant*;
  under a didactic register, the annotation is the convention —
  enforce the config's interiority rule either way.

## 6.7. Restraint audit (author-locked 2026-09-30 — the soul audit)

The over-explain failure-mode: every beat rendered → interpreted →
synthesized leaves the reader with nothing to complete, and what the
reader never completes, they never feel. Check:

- **Withhold floor (novel-scoped — inverted registers flip it)** —
  the floor and its render convention come from style.md/checker-
  config: where the novel pins an uninterpreted-beats quota, ≥2 beats
  land rendered-then-left (no verdict, no meaning-line); where the
  register requires loaded beats *annotated*, the floor reads as ≥2
  questions kept open past their scene — the information stays
  withheld even though the beat's meaning gets named. Follow the
  novel's files, including the inversion.
- **Synthesis cap (novel-scoped)** — the cap and the mark it counts
  come from checker-config (≤1 meaning-synthesis interiority block
  per chapter where pinned; interiority-stack runs per the novel's
  spacing rule where it pins a mark — a braided-monologue register
  has no stack cap); the closing stretch ends per the config's
  ending rule.
- **Motif freshness** — the chapter's device-lexicon mentions (e.g.
  the file/fold cluster and its kin) sit within the budget
  tics.conf/checker-config pins (e.g. ≤6 per chapter for a
  device-cluster, ≤2 for "X is nothing. X is Y" redefinitions); where
  unpinned, flag accumulation rather than enforcing a number.
- **Screenshot test** — name ONE line a reader would screenshot or
  quote. If none exists, the chapter has no memorable residue — flag
  as flat regardless of the other checks' color.

## Report format

```
EMOTION CHECK — ch.NN
- Depth:    PASS/FLAG — <beats that pass; beats that read thin>
- Axes:     PASS/FLAG — <per character: goal/experience/age fits>
- Glimpse:  PASS/FLAG — <count + quality + register>
- POV-reg:   PASS/FLAG — <register moments, impulse, unnamed feelings, swing>
- Variety:  PASS/FLAG — <uniformity, recycled tells, range>
- Restraint: PASS/FLAG — <unsaid beats, stacks, ending shape, screenshot line>
- Impact:   dominant emotion = X | peak beat = <line>
- Fixes:    <concrete suggestions for flagged items>
```

**This is a mandatory PASS gate (author-locked 2026-09-26).** Flags block
the chapter the same way consistency-check's do — a chapter that's
factually clean but emotionally flat is still a failed draft. The chapter
is not done, not synced, not summarized until every section reports PASS
(or the flag is explicitly downgraded with a stated reason the author
accepts). Fix and re-check; do not annotate-and-move-on.
