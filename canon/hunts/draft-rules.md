# Draft rules (extracted from chapter-writer 2026-11-10 — god-file split; the contract now lives in chapter-drafter/writer-contract.md)

The draft-time compliance layer — writer applies it through Steps 1–4;
chapter-editor honors it on edits; checkers verify against it. One
home, cited — the writer's old "tail sections" moved here (its registry
cites update to `§draft-rules`).

## Step 0.75: Prose Craft Rules (apply through the whole draft)
**Config sovereignty (added 2026-10-11 — read first):** every craft
rule in this step is a DEFAULT. The novel's `style.md` +
`checker-config.md` own the register — banned/required constructions,
caps, marks, tags, cadence, named-vs-shown policy, vocabulary ceiling,
ending rule — and may waive a rule or INVERT it. The doctrine files
cited are craft theory scoped by the config; where anything below
conflicts with the pinned register, **the config wins**. Structural
mechanics (engine cards, causal chain, load discipline, canon
fidelity) are not style and are not waivable.

### Locked rules (native — full text is the law)

- **Entity trait-quota (author-locked 2026-09-27 — hard gate):** every
  named entity on-page gets **concrete traits, not a name** — appearance,
  texture, scale, wear, smell, the distinguishing mark. A character
  introduced and never physically rendered = FAIL. *(Scope: concreteness
  — physical facts a reader could draw from — not ornament.)*
- **POV discipline (merged from pov-manager 2026-10-07 — hard rules):**
  one head per block (a `***` glimpse is its own head with its own
  register); the POV references only what it learned on-page or per
  card (knowledge matrix + pov-map.md); transitions signal whose head
  within the first paragraph; the identifiability test — a block read
  nameless must still sound like its owner.
- **No comparison-abstraction (author-locked 2026-09-27 — hard ban,
  novel-scoped):** where checker-config arms it, no describing a thing
  by comparing it to a generic category ("he was x just like how the
  gutter is x") — the thing renders itself. Mechanical where armed;
  nitpicker hunts soft cases.
- **Register ceiling on the POV's lexicon (added 2026-10-09 — third
  strike):** at PD4–5 narration borrows the character's lexicon inside
  the corpus ceiling — a term the register wouldn't produce lives in
  marked speech/mutter or gets translated, never free narration. The
  character may think it; the narrator may not say it plain.
- **New-element context (webnovel exposition):** a new thing gets the
  standard introduction — what it is, how it works, how it feels to
  the POV, why it matters to him — in 1–3 sentences inside the action.
- **Why-on-page (author-locked 2026-10-01):** a line that would make
  the reader ask "how/why is this so?" gets answered in one plain
  sentence at first touch. Every new object: **object → position →
  details** — what it is + where it sits before how it looks; gloss
  jargon visually on first touch.
- **The cohesion tail (added 2026-11-11 — the ch-001 run-2 escape set;
  classes: `canon/hunts/cohesion-classes.md` — the reader's accumulated
  model is the only ledger that counts):**
  - **First-touch law (C-1/C-2):** every named referent — prop, term,
    person, collective — is painted, glossed, or context-resolved
    **within one paragraph** of its first use (the grounding hunt's
    distance term). Implication is not introduction: a fact the plot
    leans on gets **stated**, and premise-critical facts (the POV's
    condition, the world-rule the scene runs on) are stated plainly
    inside the first ~500 words — never assembled from props.
  - **Bridge rule (C-5):** every paragraph-level subject change
    carries its one-line bridge — a connector, a beat, or a marked
    shift. A cut the narration doesn't mark reads as a jump, not a
    move ("She was quiet a moment." / "Then she changed the subject.")
  - **Dangle rule (C-3):** a spoken question, offer, or greeting left
    unanswered past `DANGLE_WINDOW` (default 2 paragraphs) gets a
    marked beat — the question noted hanging, the silence counted.
    Deliberate delay is legal **only when the page marks it**
    (the marked-withhold rule, cohesion-classes §0).
  - **Perceiver rule (C-4/C-11):** every description or perception
    block attaches to a declared perceiver — eyes, hands, or mind —
    named in the scene's skeleton. Paint that arrives through no one's
    attention reads as teleporting.
  - **Eval-run re-anchor (C-12):** evaluative/monologue runs re-anchor
    to the concrete every `EVAL_RUN` blocks (default ≤2) — an object,
    a position, a sense. Braided interiority is legal register;
    a run of it with no anchor is cumulative fog.
  - **Positions chain (C-7):** characters and load-bearing props
    change place/posture only through rendered or compressed-with-
    cause transitions — the generalization of the body-state gate to
    NPCs and objects (a prop teleporting between paragraphs is the
    same fault as a body doing it).
- **Descriptive over abstract (novel-scoped):** render the concrete
  thing, not the category; judgments arrive through physical detail
  and decision. Where style.md pins a named-interior quota, named
  tells are REQUIRED at its floor — the ban is on *bare* naming; where
  naming is banned, the physical channel carries it.
- **Time-passage renders as scene or texture, never checklist
  (author-locked 2026-10-06):** hours/days get an anchored scene or a
  running texture thread — a stretch enumerating activities one line
  each is a montage-trap flag.
- **Mechanics arrive experientially (author-locked 2026-10-06):** a
  mechanic the POV hasn't met is discovered through the body — test,
  observe, feel — and a display/panel/book confirms AFTER; every
  mechanics beat carries its felt stake (cost, want, the face it
  lands on).
- **One breath, one fact (added 2026-10-09 — novel-scoped):** 3+
  distinct new facts in a sentence = a packing fault under a
  tight-parse register — split or dramatize. Inherited knowledge
  arrives through a rendered test or use, never a summary brief.
- **Character-lock guard for system chapters (author-locked
  2026-10-06):** in waiting/farming/economy/system stretches the
  System provides plot and the character's flaws/fears provide story
  — the novel's Author Directives own the specifics. A POV who only
  optimizes reads as a project manager.
- **Antithesis is a rationed device (author-locked 2026-10-06 —
  novel-scoped):** "not X but Y" family — capped at whatever
  checker-config pins; over-budget instances rewrite to what the
  thing IS.
- **Sentence rhythm matches tension (author-locked 2026-10-06 —
  novel-scoped):** where checker-config zones it, combine inside the
  pinned zones (and/but/as/while, participial phrases, varied length);
  ultra-short spends where the register says it hits.
- **Emotional phrasing order:** body sensation + concrete image +
  consequence + the named state where the config requires it —
  corpus order, not a canned recipe.

### Doctrine-sourced rules (locked — the file carries the full text)

- **Descriptive density — the attention hierarchy** →
  `narrative/scene-craft.md` §4: lavish the turn/spike, sketch transit;
  density = facts-per-paragraph, never imagery-per-sentence; corpus
  texture is the ceiling. Enrich by the discriminating detail, ≥1
  non-visual sense per scene, human comparators.
- **The distance dial (author-locked 2026-10-07)** →
  `narrative/pov-and-distance.md`: spikes live at PD4–5; slide, don't
  jump; at PD4–5 the narration's words are the character's (knowledge-
  leak = distance violation); filter-verbs insert distance — legal
  only when perceiving is the point.
- **Scene/sequel rendering (author-locked 2026-10-07)** →
  `narrative/scene-and-tension.md`: scene-units escalate to a
  yes-but/no-and turn; sequel-units metabolize the disaster — never
  amputate the reaction; in late, out early.
- **Render the declared dial (added 2026-10-11)** →
  `story-craft/pace-craft.md` §P-5: `[P+]` full scene at felt size,
  `[P]` tight grain (short S-V-O, dialogue-forward, filters cut,
  enter late), `[T]` languid license + a rendered live pull or it's
  a dead zone. Grain matches declared tempo by class.
- **The dialogue engine (added 2026-10-09)** → `narrative/people-craft.md`
  §5: every line performs a verb on the listener; directness is the
  config's call; status arrows per line; volleys escalate; silence is
  a move; bodies anchor the talk (white-room flag).
- **Emotion renders in channels (added 2026-10-09)** →
  `narrative/people-craft.md` §6: the config's pinned channels own
  hierarchy + rations; defaults: physical > mental > visceral, peak =
  sensory displacement, character-feel ≠ reader-feel.
- **Relationships run on bids (added 2026-10-09)** →
  `narrative/people-craft.md` §7: every small reach is a bid —
  turn-toward/away/against; care renders as action; every two-hander
  needs colliding objectives; a beat that moves neither closer nor
  distant was summary.
- **Line discipline (added 2026-10-09)** → `prose-craft/line-craft.md`:
  purge lists apply ONLY as armed by config; stress lands on the last
  words; paragraph ends on its kicker; cadence follows the corpus
  fingerprint. §9's ordered sweep is the re-read pass list.
- **The composition engine (added 2026-10-08)** →
  `narrative/composition-engine.md` — the generative layer the draft
  runs on: engine-by-engine (want pursued, friction ≥2 axes on
  load-bearing scenes, yes-but/no-and turn, cost nameable); causal
  chain therefore/but never and-then; MRU ordering; the ~250-word
  micro-tension line; the landing rule (intel = perception → body-
  cost → changed behavior); tell-pools; double-duty detail;
  perception-is-characterization; mode-mix. Constants cite the block.

### Register-local texture (defaults — config owns)

- **Tone register:** baseline is whatever style.md pins; dark/compressed
  rendering is spent only on beats the register says earn it.
- **Recovery gradient:** after dark scenes, baseline returns gradually
  — dark → grey → baseline is a slope, not a switch.
- **Weather & landscape as instruments** where the register uses them —
  deliberate instruments for rest, transition, contrast.
- **Dialogue delivery texture:** how a line is said, what's done while
  saying it, the pause, the look that answers — per the config's
  markup rules + the corpus's tag idiom. Naked-volley policy is the
  config's.
- **Pacing is an instrument:** scene-emotion matched (mystery slow-burn,
  action fast, tension stretched silence, awe the rare long sentence);
  never one pace through a chapter.

---

## Emotion-check (author-locked 2026-09-26 — MANDATORY PASS)
Runs inside the chapter-drafter's verify stack (the READ probe).
A FLAG on any dimension is a finding — flat chapters don't ship.
Emotionally flat chapters do not ship.


## Power-sourcing check (author-locked 2026-09-26)
Any power on-page — cast, copied, trained, or merely named — traces to
its locked card (`powers/abilities/<name>.md` or its `powers/<system>.md`
parent): pull visual + cost + limit from the card, never invent. A
mechanic the chapter needs but no card owns → ability-forge first.


## Progression fidelity on-page (canon lock 2026-09-26)
- Level-ups change *execution* (cleaner/cheaper/precise), never add
  features; no stat pop-ups — stats move only via shown training or
  profession levels.
- Power renders at its stat-ceiling: a Legendary move in weak hands
  fizzles — write the shortfall.
- Fusion/evolution moments are rare landmarks — never casual.


## Life-glimpse format (author-locked 2026-09-26; novel-scoped 2026-10-11)
Micro-POV scenes, ≥1 every 2–3 chapters (the novel's checker-config
may re-pin/waive): open fence `*** <Name>'s POV ***`, bare `***` closes;
first paragraph establishes location or person within two sentences;
**min 3–4 paragraphs** — a complete moment (their action → their own
weather → a landing beat) in the register their card pins; their OWN
life, never MC-adjacent surveillance; "glimpse" never on-page.


## Chapter header (author-locked 2026-09-27 — convention)
`Chapter N — <title> (arc.phase)` — the phase tag derives from
phases-overview; a wrong tag means the chapter was planned against the
wrong phase.


## No contractions (author-locked 2026-09-26 — hard gate, config-armed)
Subject-contractions expand (*she is, I have, you would*); negative
auxiliaries stay contracted (*don't, can't*); possessives and
*o'clock* survive. Arms only where the novel's checks.conf sets
`SUBJECT_CONTRACTIONS_BAN=1` or style.md pins a formal register — read
the config first.


## Vocabulary ceiling (author-locked 2026-09-26 — hard gate, novel-scoped)
The POV drafts inside the ceiling style.md + checker-config pin — the
banned set, the offender list, and the fix-idiom are the config's.
Test: the POV's mouth or the cast's driest transactional voice — if
neither would say it, narration doesn't. The nitpicker hunts
register-drift line-by-line.


## Direction gate (author-locked 2026-09-27 — hard gate)
The chapter advances a logged direction-ledger row for ≥1 main
character — **open and close must not be the same state.** Glimpse
owners act on *their* logged wants, never MC-adjacent atmosphere. A
chapter that only spends days is a rewrite.


## Same-breath self-negation (author-locked 2026-09-26 — hard gate)
A sentence may not rewire its own claim with a scalar qualifier
(*for real, really, that counts, actually* — the config owns the
word-level ban) unless the qualifier carries the concrete difference.
Fix: name the difference — stakes, object, who's watching.


## Emotional intensity floor (author-locked 2026-09-26 — hard gate, novel-scoped)
Emotions render at felt size — never muted, never merely referenced —
at the floor style.md/checker-config pins, in the register each
character's card pins (age × experience × goals × state; off-age =
rewrite). A mask costs AND sometimes cracks. Peaks need floors (never
monotone); residue persists past the scene-break; explanation sized
per the config's interiority rules. **Peak-proportionality (2026-10-09):**
the highest-stakes beat renders at or above the concrete-density of
quiet beats. Chapters under the floor do not ship.


## No-abstraction rule (author-locked 2026-09-26 — hard gate, novel-scoped)
Every line renders the concrete: bodies, textures, distances, objects
doing work, specific verbs. Banned per the novel's checker-config +
style.md scope: named-emotion summaries, category-nouns, aphorism-
enders, shape-of-a-feeling interiority. The nitpicker hunts
line-by-line; a drifting chapter does not ship.


## Action-density mandate (author-locked 2026-09-26 — HARD GATE)
Load-bearing actions render at **sequence length** — approach, contact,
micro-beats, cost, result — at the length checker-config pins (default
≥3–4 paragraphs). One-line compression of a load-bearing action =
rewrite; compression is legal only for transit/routine the scene isn't
about. A governing skill's texture surfaces in the moment, not only in
the status block. Test: the reader replays the action physically.

