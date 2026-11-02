---
name: nitpicker
description: >-
  Meticulous micro-pass over a chapter draft — reads word-by-word for small
  details that are unclear, inconsistent, awkward, or harder than they need to
  be — so every line is easy, understandable, and appropriate. Runs inside
  chapter-gate as a report-only hostile subagent (one full pass covering ALL
  check types; the gate's recheck loop re-invokes it). Standalone
  author-invoked runs may fix inline and run three rounds minimum until a
  round runs clean. Use for "nitpick", "polish pass", "micro edit", "check
  the small stuff".
---

> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready.
> Relevant here: `sensory/, emotions/`.
> **Line-mechanics basis (2026-10-07):** `prose-craft/line-energy.md` — the
> greppable readability rows (given→new ordering, pronoun-referent density,
> filter-verb distance, repetition radius, adjective piles) are this checker's
> mechanical list, not craft-vibes. Every doctrine threshold is a DEFAULT —
> `story-bible/checker-config.md`/`style.md` may reset, waive, or invert it
> (see the Config sovereignty note below).
> **Composition basis (2026-10-08):** `narrative/composition-engine.md` — the
> CE-# rows (MRU ordering, dead zones, template-face, wallpaper, mode-stretch,
> voiceless perception) are this checker's line-level composition list; cite
> the ID in the `rule` column same as LE-#.

# Nitpicker — the micro-pass skill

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
- **Report-only under the gate** — the nitpicker's legacy inline-fix
  mode is suspended inside the gate: it *files* findings; the fixer
  applies them. Standalone author-invoked runs may still fix inline.
- **One pass under the gate (clarified 2026-10-09):** in gate mode the
  nitpicker runs ONE full pass — every check type, the whole chapter —
  and files. The ≥3-rounds-until-clean loop governs STANDALONE runs;
  under the gate, iteration is the gate's recheck loop re-invoking the
  nitpicker on fixed text. Three report-only passes over identical
  text would re-file identical rows.
- **Findings file mandatory** — every issue, however small, lands in
  `work/chapters/ch-NNN/audit/nitpick.md` — schema:
  `id | line# | verbatim quote | rule | fix-direction` plus a
  `CHAPTER`/`BIBLE` tag per row. Nothing lives only in chat.
- **No flag-only findings** — every row carries a fix-direction; it
  resolves to `FIXED`, `KEEP` (deliberate + reason), or
  `FALSE-POSITIVE` (named evidence why the rule doesn't apply).
  "Minor" is not a disposition.
- **Recheck happens** — rounds continue until a full round runs with
  zero flags AND zero edits; a different agent re-verifies each row
  after fixes and re-hunts the edited regions; the checker that filed
  a row never marks it fixed, and the fixer never marks it verified.
- **Independence** — never read another checker's audit file before
  filing yours; disagreement is signal.

The last set of eyes before the author reads a chapter. Macro checks ask
"does the story work"; the nitpicker asks "does every *line* land clean."

## Audit posture (author-locked 2026-10-02 — hostile verification)

**Load (canonical):** `.devin/skills/_shared/load-index.md`
§`nitpicker` — the index row binds; cards resolve through
`story-bible/index/` (a cited card missing from the index is a
finding). **Plus, always:** `story-bible/checker-config.md` +
`story-bible/style.md` (template-resolved — under `Template:` the
novel's file is a pointer stub + deltas; follow it to
`templates/<name>/style.md`; see `_shared/load-index.md` §style-
bundle-resolution) — loaded before the first line is read.

**Config sovereignty (added 2026-10-11):** every rule in this file is
a DEFAULT. The novel's `checker-config.md` + `style.md` own the
verdicts, thresholds, banned shapes, required constructions, marks,
and caps — and may waive a gate or INVERT it (a register requiring
told interiors, ornate delivery tags, echo-texture, or a floored
connector family turns the matching hunt off, or flips it into a
presence-check). Where a rule below conflicts with the novel's
config, the config wins — no exceptions, no "author-locked" reading
that ignores it.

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

## When It Runs

**Automatically, inside the chapter-gate** — the gate spawns this checker
(report-only) after every chapter write/edit; standalone author-invoked
runs ("nitpick ch.N") may still fix inline per the contract above.
Not optional; a chapter delivered without the nitpick pass is unfinished.

## What It Hunts

Work line by line. For each finding, fix it in place (small) or flag it
(bigger). Categories:

- **Unclear referents** — a pronoun, "it", or "that" whose target a tired
  reader could misassign; a noun reused for two different things in one scene.
- **Harder-than-needed words** — vocabulary above the ceiling the
  novel's checker-config/style.md pins (its vocabulary-ceiling rule
  owns the bar, not this skill); jargon without its in-line context.
- **Ungrounded system terms** — in-world ranks/tiers/units/terms used without
  enough context to parse. First use per chapter must carry its meaning:
  "Iron-level" tells a reader nothing until they know Iron is the ladder's
  bottom rung.
- **Reader-model grounding (author-locked 2026-10-05 — generalized from a
  gate escape):** hunt every reference whose premise the reader has not
  been given on-page — a thing, plan, role-word, or concept invoked
  before its first on-page introduction. The test is the READER's
  accumulated model, not the bible's: a carded-but-never-rendered
  entity is not a referent (the whip carded in the bible but never
  shown is still ungrounded). Reference-before-gloss = flag — gloss
  same-scene, move the reference behind its introduction, or cut.
  Extends the system-terms hunt to ALL referents.
- **List-frame membership (register-of-concern — author-locked
  2026-10-05):** hunt lists, tallies, inventories, and audits: the
  frame declares a category ("what he lacked," "what he knew") and
  every member must satisfy it — a curiosity or a deferred want
  sitting in a deficiency-list fails membership even when the claim
  itself is true. Test: would the POV file this item under this
  heading? A member that satisfies the letter but violates the
  register = flag. (The general rule — narration assigning weight the
  POV doesn't carry — is emotion-check's concern-register gate; this
  hunt owns the list-shaped special case.)
- **Floating qualifiers** — "older", "big", "far", "expensive", "soon" with
  no comparison point. Anchor it (older *than what* → "fifty years if he was
  a day") or cut it.
- **Cleverness tax (author-locked 2026-10-03)** — any line a tired
  reader must read twice to decode is a FLAG, not a style flex:
  riddly compressions, inverted aphorisms, joke-lines that withhold
  their referent ("Alphabet, not words"). When torn, rewrite
  simpler, more literal, more sincere — the reader's speed is the
  budget being spent.
- **Under-explained mechanics (HARD GATE — author-locked 2026-09-26,
  split 2026-09-30):** every place, object, action, term, or decision
  must carry its *mechanism-why* on the page within a paragraph of its
  arrival. For each new thing ask:
  - *Why is this here?* (the wall-gap: why not the gate — the gate has
    a ledger and a Seer; the gap's off-book)
  - *Why does the character do it this way?* (habits need their history:
    "I've used it a dozen times for herb runs")
  - *Where did it come from?* (first-mentions carry their gloss
    same-sentence or next-line)
  The scaffold explains *world*, not *meaning* — event →
  why → implication holds for mechanisms, procedures, prices, routes.
  A chapter whose events *just happen* without the in-text accounting
  is under-dressed: flag the line, write the missing scaffold.
  chapter-check.sh's scaffold count (≥6 / ≥3 per 1k) is the density
  proxy; this hunt is the semantic pass behind it.
- **Declared meaning (HARD GATE — author-locked 2026-09-30, the
  over-explain audit):** the inverse hunt — a beat whose *emotional or
  thematic meaning* gets stated after being rendered is a flag, not a
  fix. **Scope first:** rows tied to interiority marks or the
  uninterpreted-beats quota apply only where the novel's
  checker-config/style.md still carries them — where waived, hunt
  declared-meaning alone. Hunt and fix/flag on sight:
  - **Synthesis interiority** — a thought-block (the interiority mark
    per checker-config — e.g. '…'; skip where the novel pins no mark)
    whose job is concluding what
    the moment *means* ("the channel is me; secrets become weight").
    Reckoning (count/price/plan/question) is legal; verdict-by-aphorism
    budgets are per checker-config — where the config rations them
    (e.g. ≤1 per chapter) enforce that; a register that runs on
    verdict-closes has no cap here.
  - **Interiority pile-ups** — arms only where the novel pins an
    interiority mark + spacing rule in checker-config/style.md;
    enforce the novel's own cap and closing rule (e.g. a run of 2
    flagged, 3+ a FAIL; closing ~15% carrying ≤1 mark). A register
    whose narration IS braided interiority (unmarked monologue
    paragraphs) has no pile-up cap — hunt the config's own spacing
    rule instead, or skip the hunt.
  - **Instant interpretation** — arms only where the novel's config
    bans declared emotional/thematic meaning. Where armed: a rendered
    beat followed within a paragraph by narration naming what it
    *meant* (not what it *is* — mechanisms keep their gloss) is a flag;
    the strong fix is deletion. Where the config REQUIRES naming what
    loaded beats meant (a didactic register), the hunt inverts —
    un-annotated subtext is the flag.
  - **Uninterpreted floor** — ≥2 beats per chapter must land
    unexplained (style.md's uninterpreted-beats rule, where the novel
    still carries one); a chapter where every beat arrives
    pre-digested fails this gate the same as abstraction.
  - **Motif-lexicon overuse** — signature device-words are tics too:
    the motif caps are whatever tics.conf/checker-config pins (e.g. ≤6
    mentions for a device-cluster, ≤2 for the "X is nothing. X is Y"
    redefinition); where unpinned, flag accumulation rather than
    enforcing a number. A device that appears on every page has
    fossilized — cut or vary.
- **Unused required resource (HARD GATE — author-locked 2026-09-26):**
  calendar/timeline audit (author-locked 2026-09-29): on-page ages,
  deadlines, and date-claims must equal card `Born:` + calendar.md's
  current date — drift is a bug, not a vibe. Cards missing `Born:`
  fail via the checker gate before this pass even runs.
  read the chapter's `loads-used` file first, then cold-verify:
  (a) every LOADED row marked `used-at` actually surfaced in the text —
      find the beat it fed; a card loaded but invisible in the chapter
      is a fail;
  (b) every `skipped` row carries a real reason — "didn't need it"
      isn't a reason if the chapter touches its domain;
  (c) reverse-check the chapter's domains against INDEX.md — a climb
      scene with no infiltration.md row, a court scene with no
      court-procedures row = required resource never pulled = FAIL;
  (d) MISSING rows must have been resolved, not written around.
  Any unverified/missing/unjustified row = the draft redoes the load,
  not the check.
- **Formulaic invocation (HARD GATE — author-locked 2026-09-27):**
  recurring devices must not repeat their arrival formula verbatim —
  a signature invocation once shipped ×11 word-for-word before this
  gate existed. Hunt any 4+ word stock-phrase used to invoke a recurring
  device across chapters; the device may recur, the doorway may not.
- **Direction-drift (HARD GATE — author-locked 2026-09-27):** every
  chapter must measurably advance a logged direction from
  `direction-ledger.md` — a want pursued, a fact learned, a price
  paid, a position shifted. Flag chapters where characters only spend
  days; flag dialogue/interiority that names no stake; flag a main character
  whose scenes contradict their logged direction without a stated
  reason (drift must be a *beat*, not an accident). Open-vs-close
  state must differ — same-state chapters fail.
- **POV-fence naming (author-locked 2026-09-27):** every glimpse block
  must carry the fence format the novel's checker-config markup section
  pins (e.g. open `*** <Name>'s POV ***`, close bare `***`; anonymous
  owners take a role-name). The owner must be identifiable from the
  glimpse's own evidence (card traits, voice, place) — a wrongly
  named fence is a contradiction-class bug.
- **Subject-contraction (novel-scoped HARD GATE — author-locked
  2026-09-26):** arms only where `checks.conf` sets
  `SUBJECT_CONTRACTIONS_BAN=1` or checker-config bans subject
  contractions; where the config frees contractions this gate is OFF.
  When armed: hunt pronoun-auxiliary contractions — *'s* on pronouns
  (it is/she is/he is/that is/there is/what is), *'re*, *'ll*, *'ve*,
  *'d*, *'m* — and expand them. **Negative auxiliaries stay
  contracted** (*don't, won't, can't, didn't* — legal). Possessives
  stay (*the wall's*, *the captain's*, *tonight's*). Watch the
  ambiguity: *she'd said* = she **had** said, *she'd like* = she
  **would** like; *it's been* = it **has** been. Expand to the true
  auxiliary.
- **Same-breath self-negation (HARD GATE — author-locked 2026-09-26):**
  hunt sentences that assert a claim then qualify it in the same
  breath — especially *first time… for real/really/properly/that
  counts/that mattered* following any admitted prior occurrence
  ("used it once", "last summer", "before"). The test: read the
  sentence and ask whether both halves survive as stated. If the
  qualifier exists to explain why the first clause wasn't lying —
  and the qualifier is scalar (*for real*, *that counted*) rather
  than factual (*for scraps nobody'd miss* vs *a packet someone
  hunts*) — the sentence reads as self-contradiction. Fix by naming
  the concrete difference (stakes/object/observer), never by
  turning the qualifier louder.
- **Quantity vs action (HARD GATE — author-locked 2026-09-26):** hunt
  every stated number — counts, seconds, meters, distances, speeds,
  ages, durations, prices — and check it against the action it claims
  to contain or the fact it claims to support. A six-count window
  can't hold a 12-meter climb; a five-kilometer run doesn't take an
  hour; a price must sit inside the established economy. Numbers are
  the lies prose tells quietly — when the text gives a quantity and
  an action, verify they fit each other AND that the same quantity
  means the same thing every time it's referenced. Found via
  contradiction with itself (two passages disagreeing) = the worst
  kind; flag it, fix it, and reconcile it in writer-runlog.md's `## beats` section (the beats-ok receipt).
- **Register word (novel-scoped HARD GATE — author-locked 2026-09-26):**
  the ceiling is whatever the novel's checker-config vocabulary rule +
  style.md register pin — hunt any word or sentence-shape that exceeds
  it (where the config pins a plain-English ceiling: architectural/
  literary terms — *parapet, merlon, coping, silhouette, edifice,
  vestibule, notwithstanding…* — formal vocabulary where a plainer
  word exists, jargon the narrator's mouth wouldn't produce; an ornate
  register pins a different bar). The checker's regex catches the
  config-listed offenders; this pass catches what the list can't: a
  sentence whose *shape* exceeds the register the card pins (clauses
  nested in clauses under a plain register; slack phrasing under an
  ornate one). The fix follows the config's own idiom — plain
  descriptive English where the ceiling is plain, or a taught
  in-context gloss on first use. Dialect/slang policy is config's too.
  **POV carve-out (added 2026-09-30):** inside glimpse fences the
  register calibrates to the *owner's* card, not the primary POV's —
  a watcher's terse tally-lines or a pricer's column-thinking are
  legal sentence-shapes, and differing from the primary POV's voice
  is the *requirement* (the novel's POV-register rule), not a slip. The
  word ceiling still applies inside every head.
- **Register drift (HARD GATE — author-locked 2026-10-02):** hunt
  sentence shapes the novel's register never produces — *writerly
  drift*, not wrongness. The banned-shape list lives in the novel's
  checker-config + register-card (one corpus bans verdict-declarations
  and withhold-flips; another REQUIRES narrator verdicts — hunt what
  the config names, never a canned list). The checker's register audit
  catches the mechanical proxies; this hunt catches the shape the
  regex can't. Two measured signals ride this hunt (added 2026-10-09):
  **modern-vocab in narration** — where the config bars modern idiom
  from bare narration, terms legal inside marked speech are drift in
  narration ("his genre-brain offered"); and the **connector
  fingerprint** — when the corpus runs on a named pivot-family and the
  chapter ships zero, that absence is register distance, not restraint.
  When a sentence couldn't plausibly sit beside the corpus lines in the
  novel's register-card, it's drift — rewrite the sentence, don't
  defend it.
- **Anchor-before-detail ordering (HARD GATE — author-locked
  2026-10-02):** hunt every scene-open and every first-appearance:
  object → position → details, sensory anchor BEFORE verdict. A
  paragraph that evaluates ("warm, and that was wrong", "beautiful",
  "strange") before it names a concrete thing the reader can see is a
  fail — the reader has nothing yet to attach the judgment to. First
  lines get one short reaction-beat of grace (corpus: "…was stunned.")
  then must anchor. The checker's scene-anchor audit is the proxy;
  this hunt covers mid-scene first-mentions the proxy can't see.
  Same family, one level deeper: **reaction-before-perception** —
  an emotion/evaluation landing before the perception it reacts to
  ("…and was stunned" while the eyes are still blurry). Locked beat
  sequences (blur → confused → resolve → react) are beat-order, not
  decoration — a state can't be skipped to reach a verdict faster.
- **Body-state chain (HARD GATE — author-locked 2026-10-02):** hunt
  physical teleports — any beat where the body arrives in a position
  or action whose transition never rendered (walking while last seen
  seated, pushing while last seen lying, kneeling without lowering).
  The reader must be able to place the body at every line; trace the
  full chain per scene (wake → sit up → feet to floor → stand → walk
  → reach → push). Missing transition = render it, even compressed
  ("he got up and went"). The checker's body-state audit is the
  mechanical proxy; this hunt covers implied positions the verb-list
  can't model.
- **Flat set-piece (HARD GATE — author-locked 2026-10-02):** a
  power-display, phenomenon, or mass-reaction beat must carry scale
  (numbers, spread, witnesses — "visible for miles", "every doorstep",
  "anybody with eyes was looking"). Where the novel's world/config
  pins a response-protocol for such beats (e.g. this novel's devotion
  directive — orientation + ritual + voice, per the novel's author
  directives), enforce the novel's shape — the protocol is
  config/world canon, not engine law. A spectacle rendered as scenery
  only, or a pinned response-protocol left unrendered, = fix. The
  checker's phenomenon-gravity audit is the mechanical proxy.
- **Flat emotional beat (HARD GATE — author-locked 2026-09-26):**
  hunt beats where the feeling is rendered at less than its felt
  size — a grief passing in a sentence, a fear that never reaches
  the body, a win that lands like a shrug, control that never
  cracks, NPC emotion that stays scenery. Where the novel's
  style.md/checker-config pins an intensity floor, the chapter owes
  what the floor sets (e.g. ≥1 true spike — body overloaded, breath
  wrong, thoughts fragmenting); where the config pins a measured
  register, hunt mismatch against it instead. Fix by deepening
  channels at the volume the register prescribes. **And check the
  flip side:** a spike
  that hits without its explanation — the why, the stakes, the
  cost — is noise, not intensity. Big feelings demand MORE
  explanation, not less; the marked interiority after a spike should
  read the bill.
- **Compressed major action (HARD GATE — author-locked 2026-09-26):**
  find every load-bearing action (climb, crossing, fight, chase, theft,
  drop, escape, hunt) and check its render length: the approach, the
  micro-beats (hands, feet, breath, weight, tools, terrain, timing),
  the cost, and the result must all be on-page — at the sequence
  length checker-config pins (default ≥3–4 paragraphs where
  unpinned). A single-sentence or single-paragraph render of a
  load-bearing action FAILS the chapter: expand it, don't excuse it.
  Also check: if the POV owns a skill governing the action (Climb for
  a climb, Dash for a sprint, Locks for a pick) and the skill's texture
  doesn't surface in the moment, that's a fail — the status block is
  not the display.
- **Unlogged history claim (HARD GATE — author-locked 2026-09-26):**
  every asserted habit, past-use, or frequency claim ("a dozen times",
  "always", "used to", "for years", "since I was", "never missed",
  "first time") must trace to `story-bible/established-facts.md` or the character's
  section in `story-bible/characters/habits-and-tells.md`. If
  it's new lore being planted, the chapter isn't done until the claim
  is logged there as deliberate — asserted history that doesn't trace
  is a hole the reader will find before you do.
- **Abstraction (HARD GATE — author-locked 2026-09-26):** every line must
  render the concrete — physical detail, specific verb, sensory fact.
  **Scope first:** each sub-rule's reach is set by the novel's
  checker-config/style.md — a register that runs on lyric comparison or
  evaluative verdict narrows the ban to what the config names. Hunt
  and fix/flag on sight:
  - Named emotions as summary ("he was afraid", "a chill of dread",
    "the sadness of it") → convert to what the body/face/hands do.
    **Novel-scoped:** where checker-config waives named emotions, a
    bare label is legal — flag only when the label replaces a beat
    that needed weight (load-bearing moments still need body/consequence).
  - Category-nouns standing for the thing ("the difference between X and
    Y", "the kind of", "a thing about", "the shape of") → replace with
    the concrete instance — where checker-config's comparison rules
    ban them; a didactic register that keeps category-comparison is
    exempt.
  - Aphorism-enders / poetic close-offs ("the ghost of the work", "a
    page turning", "the place where true things live") → end on the
    physical residue (the wax-smell, the cold floor) or cut — where
    the novel's register pins verdict/didactic closes, the close-shape
    follows the config's ending rule instead.
  - Abstract interiority — an interiority block that describes a feeling's shape
    rather than doing the concrete reckoning → the thought must carry
    the counted exits / the priced copper / the named detail.
  - A chapter that FAILS this hunt does not ship — same gate weight as
    consistency-check.
- **Placement plausibility** — does this element belong *here*, per the
  world's own logic? Run an explicit checklist on every installation,
  structure, post, route, and working role in the chapter:
  - *Position serves function*: a watch post sits where the watching happens
    (at/on the gate — not alone on open ground); a checkpoint sits ON the
    boundary it checks.
  - *Queues live where processing happens*; guards stand where their orders
    are; defensible things are built defensibly.
  - *Routes connect*: walk the chapter's geography step by step — every leg
    must physically join the next (no teleporting between districts).
  - *Roles match setting*: a character doing a job the setting hasn't
    justified is a hole — ask who assigned it and why.
  - *Crowd realism*: a busy facility must carry the traffic its function
    implies. A frontier trade gate without hunters, gatherers, coolies,
    caravans, garrison, and foreign traders is a hole; a market without
    merchants, a road without travelers. Populate scenes with the people
    the place's function would actually draw — including the kinds who'd
    be there that aren't obvious (trade, labor, military, foreign).
  - *Nobody acts without reason*: every named/un-named presence needs a
    purpose visible from the setting's logic — a courier delivering
    somewhere must be going somewhere a courier would go; a watch post's
    counter must serve the side of the wall its work happens on.
  A mark-check at an inner street arch is wrong when marks get checked at
  boundaries. Ask "why here, and what does this do to the people it
  processes?"
- **Genre texture missing** — the webnovel candy absent where it belongs:
  skills engaging without a panel beat, jobs without task-ritual texture,
  kit unshown, power-scaling unspoken. The genre's pleasures are mandatory —
  a chapter that reads as literary fiction missed them.
- **Dialogue that doesn't land** — every line's *implication* must be
  readable: quips, deflections, coded answers. If a reader can't parse what
  a line means or why it works ("Born unlucky" — born to whom? unlucky
  how?), give it a beat of context or cut it.
- **Inconsistent props/terms** — a named thing described differently from its
  locked card; an object that teleports or changes state without cause.
- **Awkward mechanics** — sentences where the action is physically unclear;
  blocking that doesn't track; direction words that don't fit the map.
- **Wrong-shaped details** — concrete details that are physically clear but
  semantically wrong for their cause. For every sensation, image, or
  comparison, ask: *what does this detail actually mean, and does it match
  the thing producing it?* ("Skin between shoulders itching" means being
  watched from behind — wrong for a creature that can't see him and has no
  back.) Pick the detail that matches the real source of the feeling —
  mechanics, geometry, the POV's own trade-thinking.
- **Register slips** — a word or image that breaks the scene's tone register
  (a joke inside a dark beat, ornate phrasing in a plain scene).
- **Repeated tics** — the same word/simile/sentence-shape used twice in
  noticeable range; crutch phrases.
- **Antithesis budget (novel-scoped HARD GATE — author-locked
  2026-10-06):** the negation-contrast family is rationed to whatever
  checker-config pins (e.g. ≤1 per chapter where the config caps it;
  unpinned = no cap) —
  "not X but Y" / "n't … but/rather/instead" contrasts, "Not A, not
  B" fragments, "no <noun> verbing" litanies ("No light burning… no
  knees folding"), ", and not the kind…" tails, self-canceling
  images ("waking in a body that was already awake"). Each
  over-budget instance rewrites to say what the thing IS — "not
  stronger exactly, but more there" → "his grip felt denser." A
  narrator who keeps negating reads as the author correcting
  himself and ages the POV's voice up; the checker's antithesis
  count is the mechanical proxy, this hunt owns the shapes the
  regex can't see (paradox-images, withhold-comparisons).
- **Staccato/clipped runs (author-locked 2026-10-06 — novel-scoped):**
  the banned shape and its zones come from checker-config (one novel
  bans 3+ ≤~8-word runs in low-tension stretches only; another bans
  clipped narration runs outright). Where armed: hunt the pinned
  shape — the pattern that read as urgency in the spike reads as
  jerky monotone where the config zones it. Fix by combining two of
  the run (and/but/as/while, participial phrases), never by
  lengthening all three. Inside a spike/panic/action beat the run is
  deliberate and legal where the config says so — the checker's
  staccato audit prints candidates; this hunt reads the tension they
  sit inside.
- **Checklist montage (HARD GATE — author-locked 2026-10-06):** hunt
  stretches where elapsed time is covered by activity-enumeration —
  "The first day he re-read… He sorted… He hauled…", each item a
  self-contained summary line. Elapsed time renders as anchored
  scene or textured compression with one running thread (weather,
  body, place, what the POV keeps doing); a stretch that reads like
  a to-do list drains the momentum the previous chapter built = fix
  by anchoring one or two items as scenes or weaving the passage
  around a textured thread — never defended as "efficient." The
  checker's montage audit (elapsed-time markers per paragraph) is
  the proxy; this hunt owns enumeration without the markers.
- **Mechanic-by-readout (HARD GATE — author-locked 2026-10-06):** a
  rule/rate/limit the POV hasn't met arriving via display, panel,
  book, or ledger *before* the world showed it = flag — info-dump
  wearing the system's clothes. The legal order is test → observe →
  the text confirms or prices; "the panel's small lines laid it out
  flat" is the banned shape, "the tuber swelled in seconds, then
  `[T1 Growth x20]`" is the legal one. Also flag a mechanics beat
  rendered motive-free: the beat needs its felt stake — the cost, the
  want, the face it lands on (per the novel's author directives where
  pinned).
  (Bible-locked constants the POV already knows are exempt — this
  hunts first-meeting rules.)
- **Time/logic crumbs** — small mismatches: a lamp lit then unlit, morning
  that stays morning too long, counts that don't add.
- **Consequence gaps** — a scene claims an effect (an anomaly, suspicion,
  a deduction, a clue noticed, a pattern flagged) — verify the mechanism
  actually produces it. Ask: who holds the evidence, what does the record
  show, and does it distinguish the target from the ordinary case? If the
  ordinary case produces identical evidence, the claimed effect is a hole.
  (Ch.1 miss: "a name in the ledger, absent from the web" sounded like an
  anomaly — but the ledger already recorded *unpledged*, which fully
  explains the web's silence. Nothing to notice.) When two systems are
  compared (ledger vs. web, law vs. practice, rumor vs. fact), check what
  each one actually records before believing the mismatch.
- **Dialogue tags (novel-scoped)** — per the register-card's tag
  economy: said-isms that overreach under a plain-tag register (an
  ornate-tag corpus pins its own delivery rules), missing beats where
  delivery is implied but not rendered, tags on lines that could carry
  themselves — measured against the config's convention, not a canned
  one.
- **Composition-engine hunts (added 2026-10-08 —
  `narrative/composition-engine.md`; cite as CE-# in the rule column):**
  the line-level composition faults —
  - **CE-4 effect-before-cause** — a reaction renders before its
    stimulus (he ducked, then the stone whistled) without established
    anticipation. The reader must meet the cause at or before the
    effect.
  - **CE-6 dead zone** — any ~250-word window with no live pull: no
    open question, conflicted want, dialogue friction, off-detail, or
    clock. A window the reader has nothing to predict is a window
    they skim — flag it, don't grade it.
  - **CE-9 template-face** — a state-render reusing words or shape from
    another character's pool, or from the same character's different
    state. Same emotion wears different hands; different states wear
    different channels. Grep suspicious render-blocks for their second
    occurrence.
  - **CE-10 wallpaper** — ≥3 consecutive single-duty detail sentences
    (detail doing one job only: no characterization, mood, plant, or
    clock riding on it).
  - **CE-11 single-mode stretch** — one fictional mode (dialogue /
    action / description / interiority / summary) running 3+
    paragraphs unbroken.
  - **CE-13 voiceless perception** — close-distance narration noticing
    indifferently: generic attention, nothing misread through the
    POV's lens, daily surroundings rendered like first-sightings.
  - **CE-16 abstract kicker (novel-scoped)** — applies per the novel's
    ending rule in checker-config/style.md: where the config pins a
    pointing-concrete close, a named feeling or verdict-declaration
    carrying the whole landing while a pointing-concrete sits a
    paragraph up is a flag; a register that pins verdict/didactic
    closes follows its own rule.
- **Craft-file hunts (added 2026-10-09 — research sweep; doctrine in
  `prose-craft/line-craft.md`, `narrative/people-craft.md`,
  `narrative/scene-craft.md` — cite LC-#/PC-#/SC-# section numbers in
  the rule column). Every hunt below is a DEFAULT: the novel's
  checker-config/style.md owns each verdict and may waive or invert it
  — a corpus requiring told interiors, ornate delivery tags,
  echo-texture, or a floored connector family turns the matching hunt
  off or flips it to a presence-check:**
  - **LC filter/thought-verb purge** — hunt `saw/heard/felt/noticed/
    realized/knew/wondered/seemed` and `thinks/knows/wants/remembers/
    believes` in narration; each converts to rendered evidence unless
    perceiving is the point. A thought-verb paragraph-opener is a
    thesis statement — flag the shape.
  - **LC purge list** — zombie nouns (>2 -tion/-ment per sentence),
    light-verb burials, wan intensifiers (very/really/just/actually),
    "suddenly," "began to" (keep only where the interruption is the
    point), paired modifiers (1+1=½), throat-clearing openers.
    **Inverted where the config floors a connector family** — a corpus
    that requires "Suddenly,"/"However," at a per-1k rate waives that
    row; the fingerprint hunt then flags its *absence* instead.
  - **LC echo detection** — any non-function word repeated within ~300
    words with no changed charge = tic (motif exempt only where the
    echo is loaded); dialogue echoes repeating the question's words;
    elegant variation ("the blade / the weapon / the steel").
  - **LC monotone shape** — ≥3 same-length narration sentences
    (Provost window: ≥3 length classes per 5); a paragraph ending on
    trailing logistics instead of its kicker; subject–verb separation
    >5 words; embedding depth >2.
  - **PC on-the-nose dialogue** — a character stating their exact
    feeling/want; every question getting a straight free answer;
    volleys restating instead of escalating; "informing" lines with no
    verb on the listener. The unsaid-inventory test: name the thing
    being avoided — none exists = the scene's subtext failed.
  - **PC status flatness** — draw ↑/↓ arrows per dialogue line; a
    conversation whose arrows never move is flat regardless of content.
  - **PC talking-heads-in-void** — 5+ exchanges with no blocking, beat,
    or interiority; bodies untracked in 3+-speaker scenes.
  - **PC face-dependency / visceral overuse** — emotion routed only
    through eyes/smiles/brows; >2 heart/stomach/breath hits in one
    scene; named emotions at load-bearing beats (novel-scoped by the
    interior quota).
  - **PC asserted-bond / stalled-burn** — a relationship claimed but
    never proven by one of the four bond-scene types; a romantic beat
    after which nothing can no longer be pretended; "why doesn't she
    just tell him?" with no dramatized cost of speaking.
  - **SC scene-boundary faults** — throat-clearing opens (the real
    start at ¶2–3); debrief closes (past the last meaningful beat);
    landing-the-plane releases mid-chapter; transitions that don't
    orient in sentence one; static front-loads (description wall
    before anyone acts); bathtub scenes (thinking with no decision or
    state-change).
  - **SC description economy** — catalogs where one discriminating
    detail carries; wallpaper paragraphs doing one job; scale-by-
    adjective with no comparator; 0 non-visual senses in a scene;
    travel that changed nothing between A and B.

## Method — Three Full Rounds + Rescan Loop

Always run **three complete rounds**, in order. **Every round runs ALL check
types** — not one type per round. A single lens catches what it's looking for
and skips what it isn't; three full sweeps of every lens catch what tired eyes
miss. Findings must shrink round over round — if they don't, something is
being written in by the fixes.

**Each round is a full read of the whole chapter applying, in order:**

1. **Paragraph & Line Sense** — every paragraph and line: does it *make
   sense*? Context (does the line know where it is — time of day, who's
   present, what the reader already knows, what came just before), tone
   (register fits the scene's emotional job), timing (effect after cause,
   reaction after stimulus, reveal after its cue), pacing (length/rhythm
   matches the scene type per style.md —
   template-resolved via the stub), wording (each sentence says what it
   means to say).
2. **The Micro-Hunt** — the full category list above, line by line: unclear
   referents, harder-than-needed words, ungrounded system terms, floating
   qualifiers, placement plausibility, genre texture, dialogue that doesn't
   land, inconsistent props/terms, awkward mechanics, wrong-shaped details,
   register slips, repeated tics, time/logic crumbs, consequence gaps,
   dialogue tags. Plus the system-level flags the bible defines (if present):
   **first-mention exposition** (every newly named thing gets its next-
   paragraph explanation), **skill-desc format** (desc on its own line,
   book-first display only), **vague mood-labels** ("seemed uneasy"),
   **voice-fingerprint drift** (named speakers whose lines are
   interchangeable), **edge-congruence** (an interaction warmer/colder than
   its edge value allows without shown cause), **soft-beat floor** (a
   soft-side moment rendered as a passing gesture instead of paragraph-
   scale expression/dialogue doesn't count).
3. **The Human Read** — the whole chapter fresh, as a human reader who
   doesn't care about the author's plans: is it compelling (where would eyes
   glaze, where would they speed up)? Did it earn its ending? Is anything
   missing a human would notice — a beat that needed one more breath, a
   moment that passed too fast to land? Does the machinery hold — for each
   hook/reveal/notice beat, does the claimed consequence actually follow
   from what the world records, or would the ordinary case look identical?
   A hook that collapses under one logic question is a finding, not a pass.
   **Deliberate-keeps (added 2026-09-30):** each round must also name ≥2
   things it *chose not to sand* — an odd phrasing that IS the voice, a
   roughness that reads human, a silence left empty. A pass that only
   removes converges on the median; the keeps are how texture survives.
   Report them per round: `kept: <what> — <why deliberate>`.

Between rounds: apply fixes, then the next round **re-reads the current text
fresh** — never from memory of what was written. Round 3's human-read lens
produces the overall verdict: ship / needs a named improvement (list them).

Three rounds is a **floor, not a cap** — the pass ends only when a full round
completes with zero edits and zero flags. If round 3 still produces fixes,
run a fourth (and so on).

Findings that are craft-level get fixed; anything touching story goes to the
author as a recommendation.

### Rescan rule

After any fix — in any round — re-scan the edited region and the paragraph
around it. Then continue. A fix that creates a new problem isn't done.

**Two stronger triggers — do not skip:**

- **New category = full re-run.** When a hunt category is added to this
  skill, the active chapter gets a *complete* re-run of all rounds — the new
  lens applied to every line, not just edited regions. A lens that only
  scans what just changed would have missed the border post forever.
- **No verdict without the read.** A round may only report clean if the
  full chapter text was actually re-read under it during that round — never
  carry forward a clean verdict from memory or from a partial scan. If the
  chapter changed since the round last ran, the round runs again in full.

Report per round:

```
Nitpick — ch.N
R1 all-types: X fixed · Y flagged
R2 all-types: X fixed · Y flagged
R3 all-types: X fixed · Y flagged · human-read verdict: [ship / needs N improvements — list]
```

## Rules

- Fix the line, not the story — never change plot, dialogue meaning, or
  pacing to satisfy a nitpick.
- Match style.md and the character's voice; a fix that breaks voice is wrong.
- When unsure whether something is deliberate (a repetition, an odd image),
  flag it — don't sand off intentional texture.
