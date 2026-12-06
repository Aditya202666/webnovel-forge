# checker-config.md — TEMPLATE STARTER COPY

> **This file resolves NOVEL-LOCAL** — it binds per-novel voice
> fingerprints, POV-owner notes, and name-lists. A novel adopting
> this template copies it into `story-bible/checker-config.md` and
> replaces the worked-example content.
>
> **REPLACE-WITH-YOUR-NOVEL:** except the `## Markup`,
> `## POV & Register`, `## Narration Discipline`, and
> `## Engine craft rules` sections (register conventions and
> universal engine law that apply as-is), everything named below — voice fingerprints (Rowan et
> al.), Author Directives, whiteroot/DM/tower mechanics, name
> lists — is WORKED EXAMPLE / ONE NOVEL'S CANON. Strip it or
> re-derive yours; do NOT ship it as your novel's directives.

# Checker Config — Everyone Cultivates Blind. I Have a System. (kingdom-building, light progression)

Conventions every checker loads before auditing a chapter. This file is the
canon the engine's generic skills reference — change rules here, not in skills.
Warm-baseline world survives; **register restyled 2026-10-01 to the
Rise-of-Plants copy** — plain-telling xuanhuan serial register (reference
chapters: `webnovel-forge/rise of plants/`). Named emotions are ALLOWED
(author waived the no-abstraction gate 2026-10-01 — see style.md).

## Markup

- **Dialogue:** `"…"` straight ASCII double quotes — REQUIRED for all
  spoken lines. Muttered thoughts carry the SAME mark — `"…," he
  muttered` — they are half-spoken.
- **Interiority:** NO `'…'` marks anywhere. Interiority renders as
  muttered quoted speech or free-indirect narration (rhetorical-question
  chains are the signature: "…wouldn't he?", "could it?").
- **Attribution:** natural prose — `"...," Rowan said, frowning.` Said-verbs
  + delivery beats; **no parenthetical `(Name)` tags anywhere.** Emotion
  may be named directly (gate lifted) AND/OR ride punctuation + the
  beat's body.
- **POV fences:** open `*** <Name>'s POV ***` (anonymous owners take a
  role-name, `*** the watcher's POV ***`); close bare `***`. Opens must
  equal closes.
- **Italics `*…*`:** emphasis + quoted-material + tagged interior-thought
  (`*Four mouths,* he thought`) — de-facto convention, precedent
  shipped ch.4/5; registered here at the ch.7 gate (2026-10-07).
- **Narration:** third-person limited, PAST tense (glued to Rowan).
  Present-tense narration anchors capped at ≤3.
- **Panel displays:** `[ … ]` lines for System output — medium crunch:
  plain lines, concrete numbers/statuses, shown at gains and milestones.
  Bare brackets; no backticks.
- **Felt numbers (Life-sense):** bare digits glossed "felt as fact"
  (`40/40`) — no bold/markup channel (ch.7 gate decision).
- **Scene breaks:** none — scenes transition on blank lines (POV
  switches use `***` fences). `---` rejected at the ch.7 gate.

## POV & Register

- **Primary POV:** Rowan — third-limited, **plain-telling genre-savvy
  register**: intelligent, self-aware, warm underneath a wary surface.
  Genre-awareness voices as desperate meta-pleas and panic-mutters
  ("come out, panel!"-energy), not detached captions; rhetorical-question
  chains are the interiority signature. His guard cracks at least once
  per chapter. A chapter where he stays cool-headed and jokey through
  real stakes = FAIL (the wit is armor, not absence).
- **Glimpses (POV-switch scenes):** mandatory every 2–3 chapters, ≥3–4
  paragraphs, owner's own weather sourced from their Personality Spec —
  never MC-adjacent surveillance. "Meanwhile, <X> counted exits" ✓;
  "Meanwhile, <X> worried about Rowan" ✗. **Voice must differ audibly:**
  the owner's cadence per their `## Voice Spec` — Rowan-in-a-nametag =
  FAIL.
- **Cast voltage:** NPC emotion reaches the reader through channels,
  not labels.
- **Age-registered emotion (hard gate):** every character emotes in the
  register their card pins (Born: + experience + goals + current state).
  Off-age or off-experience emotion = FAIL; muted supporting emotion =
  FLAG. **Rowan's register-note:** a ~24yo mind in a ~16yo-presenting
  body (replan lock — rowan.md, calendar.md) — his wit and restraint
  are adult, his body is not; adolescence shows in the body's weather
  (the flush, the flinch) even when the mind is calm.

## Voice Fingerprints

Canonical source: `## Voice Spec` blocks in `relationships/<name>.md`
(syntax band, grammar posture, vocabulary domain, never-words,
never-says, pressure-shift, signature moves, canonical lines,
interiority shape, closest-voice guard — built by voice-forge from the
card's `## Personality Spec`); falls back to
`characters/habits-and-tells.md` + card one-liners where no spec exists
yet. The checker's never-word gate greps each `Never-words:` list
against that speaker's attributed quotes (`"…," Name said` and
`Name said, "…"` both count) — a banned word in their own mouth = FAIL.
**[Named hunt added at gate R2, 2026-10-08 — escape-log]:** the
Name-attribution census misses pronoun-attributed mutters (`he
whispered`, `she told it`) — in ch.1, ~12 of ~13 Rowan mutter-units
and Morra's closing line all escaped the grep, and two real never-word
breaches ("forever"/"always") shipped through the hole. Checkers must
grep every `"…"` line inside a POV-owner block, not only Name-tagged
ones; a script-level unattributed-quote advisory count is recommended
to the author.
**[Named hunt added at gate R2]:** the mechanical antithesis count is
regex-bound and under-counts the family (it read 1 where a semantic
recount found ~7: "No A, no B" litanies + ", not X" tails + "Not X."
fragments). The cap is enforced semantically by the nitpicker — never
trust the machine count alone.
**[Named hunt added at ch-005 gate-post, 2026-10-10 — scorer-family
routing, 3rd sighting]:** the writerly-residual family —
**verdict-leaning genitives / gloss-tails** — scored weak across three
consecutive score files (ch-004 v1: ~10 lines a polish-tier above
corpus; ch-004 v2: ~6 half-tier lines; ch-005: "the X of Y" poetic
genitives — "a debt and he was carrying it," "carrying whatever the
day had given him"). Per-instance legal, per-accumulation a tier-
drift: the construction *grades the scene for the reader* instead of
rendering it. **Cap: ≤2 per chapter, zero in kickers/closers** —
enforced semantically by the nitpicker (regex can't catch the family;
hunt the pattern: `the <abstract-noun> of <noun>` and trailing
`-ing <abstract>` glosses after a rendered concrete beat — if the
concrete already carries it, the gloss is the residual).
**[Named hunt added at gate R2]:** the body-state heuristic flags
sit/lie+verb paragraphs but misses state-gaps that span paragraph
boundaries (kneeling→standing+walk unrendered). Hunt the chain
position-by-position, not flag-by-flag.
Reference fingerprints (two characters whose lines could swap = FLAG):

- Rowan — building-care: horticulture idiom + care-directives +
  genre-savvy panic-mutters/rhetorical questions; politeness scales with
  danger; never permanence-claims or self-rescue asks (spec:
  relationships/rowan.md)
- Posy — sleeve-hand + tribute: run-ons under joy, trail-offs under
  fear; announces not petitions; never-words lord/god/grace/Rowan;
  fear lives off-mouth (quieter+closer); concrete found-things/
  ground-and-growing lexicon only (spec: relationships/posy.md)
- Osric — volunteer-mouth + nervous honesty: **over-explanation
  run-ons** (breathless "and—" clauses, self-correcting mid-flow) or
  few-words clamps when out of depth — never clipped report-breaks;
  "lord" like "sir", never a decline; vs Harlan: post-duty
  thoroughness, not tender (spec: relationships/osric.md)

## Narration Discipline

- **Naming:** narration names registry in `story-bible/narration-names.md` —
  tag/card names never leak into narration.
- **Cadence:** panic-mutter litany — a run of consecutive quoted
  mutter-lines under pressure; ≤1 litany per chapter, arrival formula
  never verbatim.
- **Vocabulary ceiling:** plain simple words preferred (the reference
  register); technical/literary register banned from narration; test:
  would Rowan's mouth or a remnant-city neighbor's say it? If neither,
  narration doesn't.
- **Contractions:** free — consistent, casual, character-driven.
  A formally-speaking character is a *choice*, not a default.
- **Gentle-lexicon (2026-10-01, author-locked):** narration prefers soft
  word-choice where the meaning holds ("still/sleeping/quiet" over
  "dead" for the tower motif; "friend" over "pal"; "folded/caught"
  over "hit"). Warmth is lexical, not formal — expanded contractions
  are NOT gentler here. Load-bearing harsh beats stay ("the husk
  took"). Stock metaphors still fail (abstraction ban).
- **Anchor-before-detail (2026-10-01, author-locked):** first-mention
  description orders object → position → details; jargon gets a
  visual gloss on first touch. Unanchored detailing = flag.
- **Why-on-page (2026-10-01, author-locked):** any line that would
  make a reader ask "how/why is this so?" (surviving stores, intact
  rooms, strange objects, world rules) needs one plain answer at
  first touch. An obvious why left unspoken = flag; a full lecture
  = flag. One sentence discharges it.
- **Interior-naming:** REQUIRED (upgraded 2026-10-07 — the 2026-10-01
  waiver made naming legal; the author ruled it must also be OWED —
  interiority read vague without direct words): **≥4–5 plain named
  interior states for the POV per chapter + one at the turn + one at
  the close** — emotions ("he was afraid," "it hurt to watch"),
  decisions ("he decided not to spend aether until floor-1"), and
  concerns ("he was worried about the villagers' bowls"), body-paired
  at load-bearing beats, name-alone legal at quiet ones. Wit, mutters,
  and rhetorical chains carry *thinking* — they never substitute for
  the told interior. What stays banned (hard): aphorism-enders and
  stacked-metaphor constructions — "the difference between", "the
  shape/ghost/weight of", comparison-to-abstraction ("just like
  how…"). Purple lyricism = FAIL; plain naming = required.
- **Event density (hard):** something happens every paragraph — an
  event, a fact, a decision, a reaction. Pure-mood paragraphs = flag.
- **Explanation density:** ≥4 why/because scaffolds per chapter, ≥3 per
  1k words — plain telling of world-mechanics is encouraged; declared
  emotional *meaning* is a flag, not a scaffold.
- **Body density:** ≥12 visceral/body words per 1k words.

## Engine craft rules (universal — apply as-is, register-agnostic)

### Friction & voice rules (still armed — register-agnostic)

Every chapter plan and draft must satisfy these; checked at plan review
AND post-draft:

1. **Cost rule** — ≥1 real price per chapter: a failure, a wound, a
   surprise, a social cost, or a payoff that cost something to earn.
2. **Warmth rule** — ≥1 human beat per chapter; never 2+ consecutive
   cold chapters.
3. **Proactive rule** — ≥1 beat where the MC chooses or pursues, not
   only responds.
4. **Body-wins rule** — every other chapter minimum, a moment where
   body/emotion overrides analysis (fear, exertion, pain, grief, awe).
5. **Tension variety** — tension can't sit one band 3+ consecutive
   chapters; a spike (7+) lands every ~5.
6. **Scene-shape variance** — ≥1 scene per chapter breaks the dominant
   scene-template.
7. **Tic hygiene** — recurring constructions capped per chapter
   (tics.conf); any tic 3×+ in a draft = revision flag.
8. **Feeling-on-page** — if a chapter ends without the reader feeling
   something specific, it's a revision flag (naming allowed; the
   feeling still has to land).
9. **Build-wins land on people** — every milestone gets a human
   witness.
10. **Keep-it-moving (HARD)** — every paragraph carries an event, a
    fact, a decision, or a reaction. Pure-mood paragraphs = flag.
### Emotional craft rules

(Kept where register-agnostic; removals logged in the changelog.)

1. **Subtext in dialogue** — every dialogue beat has a surface exchange
   + an agenda underneath; characters talk past each other.
2. **NPC weather** — every named character enters a scene carrying
   their own state; they don't arrive blank to be used.
3. **Emotional dissonance** — shown face vs felt self; the gap is where
   character lives.
4. **Scene value shift** — every scene turns an emotional value;
   flat scenes get merged or cut.
5. **Emotional oscillation** — beats alternate valence inside scenes;
   monochrome stretches = flag.
6. **Visible want** — readers bond to wanting; the MC's want (a
   peaceful, happy life) must be on-page and active.
7. **Emotion is relational** — state shows in how characters treat
   each other (naming allowed for the POV head; edges still modulate
   warmth/distance on-page).
8. **Dialogue-expression congruence** — an emotionally loaded line's
   delivery beat agrees with its content.
9. **Psychic distance** — narration stays inside what the MC can see,
   hear, feel, know; no narrator's-knowledge drift.
10. **Skill descriptions** — a power's first display earns a fuller
    render; later displays compress to the signature.
11. **First-mention exposition** — a named thing gets its context on
    first touch, once.
12. **Edge-matched emotion** — type AND intensity must match the
    tracked edge; a +12 edge acting like +60 = flag.
13. **Skill fidelity** — on-page output matches current stage exactly.
14. **Agenda-driven presence** — every named character in a scene wants
    something in it; NPCs who only respond = flag.
15. **Emotional carryover** — a chapter's closing residue is the next
    chapter's opening weather.
16. **The world moves off-page** — characters/orgs don't freeze between
    scenes; arrivals carry fresh deltas.
17. **Callbacks** — the world remembers itself; `callbacks.md` rows are
    usable ammunition, not trivia.
18. **Theme textures the page** — every chapter touches ≥1 thematic
    thread through image/choice, never stated.
19. **Levity cadence** — ≥1 lighter beat per chapter; the panic-mutter
    register carries this naturally — the world's warmth is real.
20. **Money is real** — aether and coin tracked; prices and debts are
    canon.
21. **B-plots keep it multi-railed** — subplot rows advance on
    schedule.
22. **Chapter shapes vary** — `chapter-shapes.md` logs macro-forms; no
    skeleton runs 2× consecutively.
23. **Kingdom-ledger honesty** — growth shown must survive arithmetic:
    floors, yields, domain-boosts, and population math must agree with
    the numbers the bible carries. OP is fine; unearned is not.
### Life-glimpses (HARD RULE — unchanged)

Every 2–3 chapters carry a POV-switch scene — ≥3–4 paragraphs, a
complete moment in another character's head (their own weather, sourced
from their Personality Spec — never MC-adjacent surveillance). Format:
open fence `*** <Name>'s POV ***`, bare `***` closes; anonymous owners
take a role-name. First paragraph establishes location or person.
Rendered in the same plain register, but the voice must differ audibly —
their own attention-order, lexicon, cadence, per their `## Voice Spec`.
The word "glimpse" never on-page.
### Direction & progression (HARD RULES — unchanged)

- **Every chapter moves** — changes a tracked state between open and
  close. Routine rendered without stake-change = failed chapter.
- **Every phase has a direction** — whose striving the chapter carries
  is legible; nobody idles on-page. Lives in `direction-ledger.md`.
- **Kingdom progress is countable** — floors, population, yield, and
  level gains reconcile with `progression-log.md` + `org-board.md`.
### Chapter headers (convention)

`Chapter N — Title (arc.phase)` — kept; the tag feeds the pipeline
gate. On-page titles are plain and descriptive ("Rescued," "The
Tragic Battlefield" register).
### Action density (HARD RULE)

- Load-bearing actions render at sequence length: approach → contact →
  micro-beats (hands, feet, breath, weight, tools, terrain, timing) →
  cost → result. In this register that means **clean sequential
  event-chains** — arrow lands → cheek bleeds → panic → run → trip —
  the reader can replay it physically. ~3–4 paragraphs or a tight
  chain.
- Power-bearing actions surface the power's texture in the moment
  (what seed-craft *feels* like to cast, what the panel's arrival does
  to his attention).
- **Body-state chain (author-locked 2026-10-02):** the body never
  teleports. Every position change renders its transition — waking →
  sitting up → coming down to the floor → looking around → walking to
  the door → pushing → finding it locked. A reader must be able to
  place the body at every line; a paragraph that presumes a position
  never transitioned to is a fail ("crossed the floor" while last seen
  sitting = teleport). Same family as anchor-before-detail and
  reaction-before-perception: states precede actions, always.
- Compression is for transit/routine only — but even compressed transit
  names the transition ("he got up and went"), never skips it.

### Register-agnostic novel rules

- **Discover-first ordering (author-locked 2026-10-06):** a rule the
  world hasn't shown is met through doing — test, observe, feel the
  effect — and the panel confirms or prices it *after*. "The panel's
  small lines laid it out flat" is the banned shape; "the seedling
  swelled in seconds, then `[Tier 1 Active: T1 Growth Acceleration
  x20]`" is the legal one. And a mechanics beat carries its felt
  stake — the planting needs the thin wrists behind it.

## Author Directives (locked 2026-10-03 — ch.3 revision canon)

Every role (writer, planner, checkers) enforces these; violations = FLAG.
**These are the locked INSTANCES — the checkers audit the PATTERN
beneath each** (social-distance consistency, economic plausibility,
earned emotion, knowledge-limits, explanation proportionality,
reaction-rendering, legibility). A new situation not named here gets
the same hunt; new corrections append to this list as test cases.
Directives tagged **[core]** mirror the engine's Universal Author
Directives (AGENTS.md — every novel); untagged ones are novel-local.

1. **Worship target** — the village kneels to the GOD INSIDE the
   tower, not the tower; the boy at the door IS that god to them.
   Morra's "she" for the tower is her private/inner register only —
   never spoken to the lord or in company.
2. **[core] Deference is behavioral, not mood** — bowed heads; eyes down
   (never above his feet — Morra included); "lord"; apologies for
   disturbing him, for staring, for thin gifts. Nobody addresses him
   as an equal. Skepticism is whispered and shushed, never argued.
3. **The village's belief-model** — the god is a gentle nature god
   who eats fruit → offerings are ready food only (no processing).
4. **[core] Commoner-logic gate** — every detail must survive a poor,
   inland, uneducated village's reality: no fish, nothing needing a
   kitchen, no props the empty tower can't produce, gifts a
   starving village could plausibly give.
5. **[core] Rowan is one day old** — emotion must be earned by THIS life's
   experience, not the body's backstory. Hunger is physical; he
   doesn't grieve years he wasn't awake for.
6. **[core] Silence under pressure** — faced with worshippers/authority he
   goes quiet and calculates internally; no stammered explanations
   to strangers. He never gave a name; Morra never asked.
7. **MC isekai register (locked 2026-10-04 — ch.5 correction
   generalized)** — Rowan's interiority runs player-logic: game/
   modern-world framings (drop tables, unlock walls, builds,
   starter packs) are his metaphor-pool; his problem-solving invents
   from Earth, not the world's precedent. Discovery renders as
   THRILL first (candy before cost); solemnity about his own cheat
   = drift-flag. Narration stays clean of modern terms; his head
   keeps them. Public beats mask; private beats grin.
8. **[core] Frame fidelity — no narrator leakage (locked 2026-10-04 — ch.5 line-
   flags generalized)** — the prose stays inside the story's frame:
   (a) similes/terms in *narration* come from the world's pool, not
   the modern one ("police report", "nitrogen" = drift; his player-
   lens lives in marked interiority/dialogue only); (b) info lands
   where the SCENE needs it, not where the writer had it — a fact
   placed mid-sequence for convenience is a flag; (c) world-
   artifacts exist as objects, not delivery-devices — a book teaches
   the world's flora/systems broadly; it is not a prop for the
   scene's cargo; (d) no cryptic flourish — a margin-note or image a
   tired reader can't parse fails legibility; (e) repetition must
   ESCALATE — a stressed speaker may repeat, but the second beat
   adds detail, stakes, or a turn; an echo that merely restates
   ("no doctor / never been a doctor") fails — it burns the
   repetition budget without buying anything.
   **[Named hunt added 2026-10-09 — optimizer P4, scorer escape
   log]:** rule 7/8(a)'s "narration stays clean of modern terms"
   shipped escapes in BOTH scored chapters ("his genre-brain
   offered" — ch.1 L157-family and ch.2 L38, flagged by the scorer,
   never by the gate): the vocabulary ceiling bans ornate/literary
   words, not modern-idiom ones. The checker's `MODERN_VOCAB`
   narration-only audit now greps `genre|genre-brain` outside quoted
   spans and `[panel]` blocks — quoted mutters stay legal per the
   register rule. Checkers re-derive, don't trust the count.
   **[Same audit — corpus-delta]:** em-dash density is now compared
   to the measured corpus baseline (`EMDASH_CORPUS=0`), not only the
   ≤5/1k cap — ch-1 shipped 13 dashes/4.1k legally under cap while the
   corpus runs ~0. And the **connector fingerprint**: the corpus's
   pivot-family ("It turned out that / For some reason / Just then /
   the next moment", ~7 per 3.6k) flags advisory when a chapter ships
   zero — absence is register distance, not restraint.
7. **No spoken inventory-quirk (amended 2026-10-06, author ruling):
   counting-aloud TO HIMSELF stays legal** — the ceiling-litany and
   muttered price/count asides are his spec'd tell (relationships/
   rowan.md "counting-aloud — inventories spoken"); what the ban
   covers is counting AT people — no rattling numbers at a
   listener. Narration still prices what the mouth doesn't need to.
8. **[core] Miracles aren't bookkeeping** — the pulse was the core's
   dormant waking-power (a dead tower collects no aether); grace
   descends without arithmetic or ailment catalogs. **Skills ARE
   bookkeeping** — cost + power limit + clear description on-page.
9. **DMs have no cooldowns** — cooldowns are a mage constraint; a
   dungeon master's only gate is the pool.
10. **Bound-master affinity is standard** — every DM gets the core's
    element at top compatibility; NOT vessel-specific, and Rowan
    doesn't know the body is built.
11. **Element-leanings** — a master's tastes bend toward the core's
    element (plant → barefoot on grass; offered socks got an hour).
12. **Domain ground is grass** — he never steps on bare stone/sand
    inside the domain; planting needs real earth (interior grass
    grows over stone).
13. **[core] Children read like children** — glimpse POVs carry child
    emotions + child reactions (open mouth, heart-jump, grabbing a
    skirt), not adult narration in a small head.
14. **[core] Beats land on bodies** — every witnessed thing gets someone's
    rendered reaction (the kids' sincerity makes him smile).
15. **[core] Legibility over cleverness** — a clever line the reader has to
    decode is cut ("Alphabet, not words" → "No skill, no shape").
    Simple, literal, sincere.
16. **[core] Scene over summary — the montage trap (locked 2026-10-06 —
    ch.7 author notes)** — elapsed time renders as anchored scene or
    textured compression, never an activity checklist. Ch.7's three-day
    wait shipped as "The first day he re-read… He sorted… He hauled…" —
    item-per-line enumeration that drained ch.6's momentum. Compression
    keeps one running thread of texture (weather, body, place, the POV's
    weather inside it); a stretch that reads like a to-do list = flag.
17. **[core] Mechanics discover-first, panel confirms (locked
    2026-10-06)** — a rule the world hasn't shown arrives through doing
    (test → observe → feel); the panel line labels/prices it *after*
    (the whiteroot swells in seconds, THEN `[Floor 1 Active: T1 Growth
    Acceleration x20]` — never "the panel's small lines laid it out
    flat" teaching first). And every mechanics beat carries its felt
    stake — planted because of the villagers' thin wrists, the pool
    counted while he eats their bread; a mechanic toured without
    motive = flag.
    - **19a. Mechanism-knowledge is ledger-bound (locked 2026-10-07)**
      — `mechanics-ledger.md` is the authority: a mechanism-claim
      (how X works, what X costs, where X comes from) is legal only
      if it traces to (a) a VERIFIED/SUSPECTED ledger row with
      evidence, (b) the book-canon's public model, or (c) framed
      hypothesis/ignorance/anomaly. The panel displays *state*
      (labels, numbers, statuses — `x20` is a state) but never
      explains *cause* (why it accelerates — the clock-divergence
      stays undiscovered). Floors/functions are **built** (design +
      pour + time + comprehension — 4,800 buys the bare shell, not
      a finished floor), never purchased. Rowan asserting an
      undiscovered mechanism as fact = epistemic leakage = FLAG.
18. **[core] Rhythm matched to tension (locked 2026-10-06)** —
    staccato is spent on spikes ("The rot's in his leg." / "He poured."
    / "It was ugly."); waiting/thinking/routine runs legato — clauses
    joined (and/but/as/while), length varied. Three short sentences in
    a row inside a low-tension stretch = flag — combine two.
19. **[core] Antithesis budget ≤1/chapter (locked 2026-10-06)** —
    "not X but Y" contrasts, "Not A, not B" fragments ("Not offerings,
    not tithes"), "no <noun> verbing" litanies ("No light burning… no
    knees folding"), self-canceling images ("waking in a body already
    awake") — say what the thing IS. Ch.7 shipped ~5; a narrator who
    keeps negating reads as the author correcting himself, and it ages
    Rowan's voice up past 15.
20. **[core] Optimization vs humanity (locked 2026-10-06 — author
    notes, generalized engine-wide as directives 15–18)** — pool-
    counting, crop-yield, and floor-management stretches must carry
    a human counterweight: a mathematically-wrong choice for a
    humanly-right reason (the ~20 AE mend while hoarding for
    floor-1 — the canonical instance) or the math-vs-humanity
    conflict rendered. Rowan-as-KPI = flag.
21. **[core] The god-mask chafes (locked 2026-10-06)** — every
    lord-performance beat ("Tell them I'm not asleep," a decision
    handed down) pairs with an interiority mark of the scared
    kid/reincarnated-nursery-worker underneath. Consecutive unmarked
    god-acts calcify the mask = flag.
22. **[core] Macro collapses to micro (locked 2026-10-06)** —
    "the village," "the residents," the pool, 347 souls: collective
    stakes land only through a named face or visceral detail (Posy's
    empty bowl, the rot-smell in Dann's leg, Wenna's boiled rags).
    Emotion claimed for a metric = flag.
23. **[core] Progression carries weight (locked 2026-10-06)** —
    every ding/stat-grant/floor-unlock renders what the power costs
    or changes (senses sharpening past human, the tower rewriting
    him, numbers on a sore body) — pure-positive level-up = flag.
24. **[core] Direct interior tells (locked 2026-10-07 — author
    ruling: "all the emotions are vague or abstract, there is no
    clear tell of how he felt"; expanded same-day to decisions +
    concerns)** — the POV's interior states land in direct words:
    emotions ("he was afraid," "it hurt to watch," "relief went
    through him"), **decisions** ("he decided not to spend aether
    until floor-1"), and **concerns** ("he was worried about the
    villagers' bowls"). ≥4–5 plain named interior states per
    chapter + one at the turn + one at the close; body-paired at
    load-bearing beats, name-alone legal at quiet ones. Wit,
    mutters, and rhetorical chains carry *thinking* mechanics —
    they never substitute for the told interior. A chapter whose
    MC's feelings/decisions/concerns stay only implied = FAIL.
25. **[core] Nothing vague or cryptic (locked 2026-10-07 — author
    ruling: "i dont want that anywhere")** — reveals, exposition,
    withheld things, and scene content render CONCRETE: names,
    numbers, faces, facts. A withheld thing still tells the reader
    WHAT is being withheld (the category legibly — "she almost
    told him about the tower's old keepers"), never a cryptic
    gesture left to decode. Vague atmosphere, abstract summaries,
    mystery-for-mystery's-sake, and hint-dancing = FAIL. Pairs
    with #24 (felt-words) and #15 (cleverness).

## Social register & voice index (WORKED EXAMPLE — source novel's cast)

### Social register (author-locked 2026-10-03 — see checker-config "Author Directives")

- **Commoners to the god:** deferential, uneducated, awed. Short
  plain lines; "lord"; eyes down (never above his feet); apologies
  for disturbing/staring/thin gifts. Skepticism whispers, gets
  shushed. Nobody banters with the god.
- **The senior retainer (worked example):** same deference — bowed,
  never kneels, eyes stop at his
  feet; "she" for the tower is private-only, never spoken to him.
  Straight spine under the respect.
- **The MC to strangers:** silence + internal calculation; care-
  directives only when cornered ("They can stay"). Emotion earned
  by this life only — he's one day old.
- **Glimpse owners:** their own age and world — a six-year-old feels
  and reacts like six (mouth open, heart-jump, grabbed skirt), not
  like the narrator wearing a nametag.
- **System voice:** skills display as cost + power limit + clear
  description; DMs have no cooldowns. Miracles carry no arithmetic.
### Character Voice Profiles

Canonical source: `## Voice Spec` blocks in `relationships/<name>.md`
(syntax band, never-words, pressure-shift, signature moves, canonical
lines, closest-voice guard — built by voice-forge; derived from the
card's `## Personality Spec`). Index one-liners here as they lock:

- the MC: <pending voice-forge — genre-savvy everyman; panic-mutters +
  rhetorical-question chains; warm underneath a wary surface>

## Mechanical Gate

`work/tools/chapter-check.sh` — run on every draft before delivery; all
FAIL lines must be clean or explicitly justified in the compliance
report. Armed gates: dialogue-mark audit, present-tense anchors,
abstraction ban (aphorism/metaphor-stack — emotion-naming exempt),
fence parity, corruption family, vocab ceiling, header tag,
world-threads declaration, history-claims (.claims-ok),
action-compression (.beats-ok), loads-used, lookahead sweep, DOB gate,
calendar date-row, never-words, per-speaker quote stats + spec coverage,
rhetoric floor (≥3 question marks — the signature chains), word floor
(≥1,400 hard gate — the length band lives in style.md ~3,000–4,500), **register-drift audit** (em-dash ≤5/1k —
corpus baseline is zero — simile density, verdict-declarations,
withhold-flips, "which was" trails; conventions in style.md
"Line-level engine"), **scene-anchor audit** (every scene-open
paragraph anchors a concrete thing before evaluating — proxy for the
anchor-before-detail hard gate; also flags reaction-before-perception
opens), **body-state audit** (locomotion while tracked state is
seated/lying without a rendered transition — the body never
teleports), **phenomenon-gravity audit** (power-display beats lacking
scale/witness language — grandness starved), **devotion audit**
(kneel/worship beats lacking ritual + voice rendered — devotion
starved), **montage audit** (elapsed-time told as activity-enumeration —
ch.7's three-day checklist), **readout audit** (mechanics taught by
display/panel before the world showed them — discover-first ordering),
**staccato audit** (≥3 consecutive ≤8-word sentences in narration —
combine two in quiet stretches), **antithesis count** ("not X but Y"
family — cap 1/chapter, advisory; nitpicker owns the semantic hunt),
**corpus-delta advisories** (armed 2026-10-09 — em-dash density vs the
measured corpus baseline, not just the cap; `MODERN_VOCAB`
narration-only watchlist — quoted mutters exempt; corpus-connector
fingerprint floor — zero hits = advisory).

## Checker Load List

Checkers load in addition to their own procedures: this file,
`characters/habits-and-tells.md`, `narration-names.md`, `style.md`,
`established-facts.md`, `calendar.md` + `timeline.md`,
`mechanics-ledger.md` (mechanism-claims audit — rule 19a; an
undiscovered mechanism asserted as fact = epistemic leakage = FLAG),
`relationships/` (Voice Specs + unsaid edges for dialogue-check),
`characters/` `## Personality Spec` blocks (emotion/POV register),
`character-arcs.md` (register drift).

## Anchor (optional machinery — canon/craft/anchor-method.md)

- **Anchors:** `bible/anchor/manifest.md` — per-anchor id ·
  provenance · status (external|own|archive). No anchor dir → inert.
- **Fingerprint:** `bible/anchor/fingerprint.md` — derived rows
  (`anchor_check.py --derive`); the quantified layer.
- **Register card:** none shipped with this template — a novel may
  cite one; else fingerprint-only.
- **Echo class:** FAIL while any anchor `external`; FLAG once all
  `own`.
- **Conventions own markup** — anchors carry bands/densities, never
  quote-style/POV/tense.
