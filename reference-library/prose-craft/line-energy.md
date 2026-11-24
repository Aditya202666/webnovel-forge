# Line Energy — prose-mechanics bank (chapter-drafter + nitpicker)

Converts "good prose" into enforceable line-level rules. Every rule gets an
ID (`LE-n`) — nitpicker audit rows cite the ID in their `rule` column;
chapter-drafter drafts against the same numbers. Thresholds marked **TUNE**
are craft conventions grounded in the cited research, not measured laws —
a novel's `checker-config.md` may re-set them; the rule fires on whatever
threshold stands. **Stronger (added 2026-10-11):** every rule here —
TUNE-marked or not — is a DEFAULT the novel's `checker-config.md`/
`style.md` may waive or INVERT outright (a corpus flooring a connector
family, narrating on thought-verbs, or requiring named emotions turns
the matching row off, or flips it into a presence-check). Where a rule
and the novel's config disagree, the config wins.

**Theory base:** readability studies (American Press Institute
sentence-length/comprehension corpus, Flesch/Gunning-grade formulas);
text-comprehension literature (Haviland & Clark 1974 given-new;
Kintsch & van Dijk situation models; Gernsbacher structure-building;
Ariel Accessibility Theory); sentence-processing research (Gibson
Dependency Locality Theory; Frazier & Rayner eye-tracking; Christianson
et al. 2001 "good-enough" processing; Arnold et al. 2000 pronoun
resolution); embodied/simulation work (Speer, Reynolds, Swallow & Zacks
2009 fMRI; Hauk & Pulvermüller 2004 motor cortex); affect labeling
(Lieberman et al. 2007); craft canon where marked (Gardner *Art of
Fiction*; Burroway *Writing Fiction*; Provost; Le Guin; Leonard;
Field/Goldman screen canon).

**Ground truth for all of it:** "In good fiction, the reader never has to
go back over a sentence just to find out what it says" (Gardner). Every
rule below is a way a line forces a second read — or steals the read it
was owed.

---

## 1. THE COGNITIVE-LOAD LAW — sentence length vs. comprehension

The American Press Institute corpus (410 newspapers) found a near
one-to-one correlation between average sentence length and reader
comprehension:

| Avg sentence length | Reader comprehension |
|---------------------|----------------------|
| ≤ 8 words | ~100% |
| 14 words | ~90% |
| ~20 words | ~80% |
| 28 words | ~50% |
| 43+ words | < 10% |

The cliff is real and steep: comprehension roughly **halves between 14
and 28 words** and collapses past 40. Mass-market fiction sits at
Flesch grade ~6–8, which lands at a ~12–15-word average — that's the
register a tired reader on a phone actually parses.

Working-memory basis: humans hold ~4±1 chunks online (Cowan 2001;
Miller's 7±2 is the old bound). A sentence that makes the reader hold
more open dependencies than that gets re-read or skimmed. Fiction can't
afford either.

**LE-1** — IF a sentence runs >40 words → flag: split. No exceptions
below chapter-final lyric peaks. (TUNE — a braided register's p99 may
legitimately sit higher; the flag threshold is the corpus's, not 40.)
**LE-2** — IF a sentence runs >30 words inside an action/panic/dialogue
beat → flag: split at the first conjunction or clause seam. (TUNE —
registers that braid reactions inside action set their own band.)
**LE-3** — IF a paragraph's mean sentence length exceeds ~20 words →
flag: over-budget for mass-market register (TUNE per style.md).
**LE-4** — IF subject and main verb are separated by >~6 words of
interposed material → flag: buried subject. Integration cost grows with
distance between dependents (Gibson DLT 1998/2000). "Kessa, who had
waited all morning in the cold queue behind the tanners, finally saw
the clerk" → "Kessa finally saw the clerk. She'd waited all morning in
the cold queue behind the tanners."
**LE-5** — IF nesting depth ≥3 (a clause inside a clause inside a
clause, center-embedded) → flag. Corpus work (Karlsson) finds natural
texts almost never exceed depth 2; readers reliably fail at depth 3.

---

## 2. GIVEN → NEW — the ordering contract

Haviland & Clark (1974) demonstrated the comprehension pipeline: the
reader matches a sentence's **given** information to memory first, then
attaches the **new** information to it. Comprehension time drops measurably
when given precedes new; it spikes when new arrives first and the reader
must hold unanchored material while searching for where to hang it.

**The contract:** each sentence opens on something already active (the
previous sentence's ending, the scene anchor, the POV's body) and closes
on the new thing. The last position is also the stress position — what
lands last lands hardest (end-weight/recency, craft canon consistent
with serial-position effects).

**LE-6** — IF a sentence opens on a brand-new entity AND closes on old
information → flag: inverted. Rewrite end-loaded: "In the gap between
the stalls — the gap she'd noted yesterday — someone had dropped a
purse" beats "A purse had been dropped in the gap between the stalls,
which she'd noted yesterday."
**LE-7** — IF a sentence's subject wasn't mentioned or implied in the
prior ~2 sentences AND isn't the established scene anchor → flag:
cold-open subject. Introduce it first, or lead with the known element.
**LE-8** — Pronoun-first is legal *because* pronouns are given-markers:
"She turned. In among the rocks, two snakes were fighting" honors the
contract (she = active; snakes = new, end-placed). Don't "fix" these.

---

## 3. REFERENTS — pronouns, spacing, and the re-remind interval

Pronoun resolution is a competition: every accessible same-type referent
is a candidate (Arnold et al. 2000, eye-tracking; Gernsbacher's
first-mention advantage makes the most recent/topical candidate win).
Ambiguous pronouns carry a measurable processing penalty under deep
reading (Stewart, Holler & Kidd 2007; Badecker & Straub 1994) — and a
tired reader resolves the ambiguity *wrong*, silently, and keeps going.

Ariel's Accessibility Theory gives the spacing law: **referring
expression fullness must match antecedent accessibility**. Accessibility
decays with distance, competitor count, and scene/event boundaries —
so the farther back the last mention, the fuller the form required:
pronoun for hot referents, name/role-noun for warm, name + attribute
for cold. Situation-model research (Zwaan & Radvansky event-indexing)
shows entities drop out of active focus at event/scene boundaries — a
prop absent for a scene is *cold* even if only a page has passed.

| Referent state | Last mention | Competitors active | Correct form |
|----------------|--------------|--------------------|--------------|
| hot | same or prior sentence | 0–1 | pronoun |
| warm | ≤ ~3 sentences, same paragraph | 0 | pronoun or short name |
| cooling | > ~3 sentences OR paragraph break | any same-gender | name/role-noun |
| cold | ≥ scene break OR ~1+ page | any | name + one attribute ("the cart with the bent wheel") |

**LE-9** — IF two same-gender animate referents are active in the last
~3 sentences AND a "he/she/they" could resolve to either → flag: pronoun
collision. Fix by naming one at each hand-off, not by deleting pronouns.
**LE-10** — IF a pronoun's antecedent is ≥3 sentences back AND any
competitor has been mentioned since → flag: stale pronoun. Upgrade to
the noun.
**LE-11** — IF "it/this/that" lacks a same-or-prior-sentence noun
antecedent → flag: floating demonstrative.
**LE-12** — IF a named prop/minor character re-enters after ≥1 scene (or
~1 page) of absence under a bare pronoun or bare role-noun → flag:
cold referent. Re-anchor = name + one physical attribute, once.
**LE-13** — IF a collective ("they," "the two of them") splits and a
member next appears under a singular pronoun → flag: who split off?

---

## 4. RHYTHM & ENERGY — length variance as a device

Uniform sentence length produces flat reading — Provost's canonical demo
("This sentence has five words. Here are five more words…") is craft
canon, and the mechanism is real: predictable prosody habituates
attention, variance re-arrests it. Clause positions have different jobs:
fronted subordinate material spends working memory (delays the subject —
DLT cost), while trailing modifiers attach *after* the parse has closed
and cost little. Sentence endings are the power slot.

**The honest caveat (state it in audit notes):** shape-matching — short
sentences for violence, long for calm — is a **craft convention, not a
comprehension law**. Comprehension research doesn't prove short
sentences feel fast; the effect runs on prosodic entrainment and
reader-conditioned expectation. It's enforced because readers register
it, not because brains require it. TUNE per style.md.

| Mode | Sentence profile | Modifier profile |
|------|------------------|------------------|
| violence/panic/pursuit | modal <10 words; fragments legal; spikes cut mid-flow | trailing only; zero fronted chains |
| tension rising | alternating short/medium; no two same-length adjacent | ≤1 fronted per paragraph |
| calm/sprawl/awe | long lines allowed to ~35w; periodic (end-loaded) builds | fronted periodics allowed at paragraph-heads |
| recovery/aftermath | medium settling to short | trailing; unresolved-feeling fragments OK at close |

**LE-14** — IF ≥4 consecutive sentences fall in the same ~5-word band
(e.g., all 9–14 words) → flag: flat rhythm. Vary by splitting or merging.
**LE-15** — IF a violence/panic paragraph contains zero sentences <10
words → flag: shape-mismatch (convention; waive if deliberate lyrical
counterpoint is marked in plan).
**LE-16** — IF ≥2 fronted subordinate clauses stack before the main
subject ("While X, because Y, he…") → flag: open-clause burn — each
unclosed clause holds a working-memory slot. Max 1 fronted unit.
**LE-17** — IF a participle opener ("-ing,") implies physically
impossible simultaneity ("Drawing his sword, he sprinted across the
field") → flag: sequence violation. Participles read as concurrent.
**LE-18** — IF ≥3 sentences in a paragraph open with the same word or
same construction → flag: assembly-line rhythm (unless marked anaphora
that escalates — see LE-38).

---

## 5. LEGIBILITY — hard rows

These are flag-on-sight rows; each cites its mechanism.

**LE-19 — comma splice / run-on.** IF two independent clauses join on a
bare comma (or nothing) outside dialogue/marked asyndeton → flag.
Cost: the parser attaches clause 2 as a modifier of clause 1, then must
reparse — garden-path machinery (Christianson et al. 2001) shows the
first parse lingers even after repair. Dialogue exempt (speech splices
naturally); three-beat asyndeton exempt when rhythm-marked.
**LE-20 — garden-path bait.** IF a noun is followed by a verb that can
read as adjective/noun ("the horse raced…," "soldiers warned about…")
without disambiguating punctuation, OR "While/As/After X, Y" lets X
attach as Y's object → flag. Readers keep the wrong parse even after
correcting ("good-enough" processing) — the sentence stays misread.
Fix = comma at the seam or restructure, never trust the reader.
**LE-21 — ambiguity cost.** IF a modifier can attach to two heads
("he told the guard with the scar") or a "which/that" has two candidate
antecedents → flag. Pick one reading on-page; the reader will pick the
other.
**LE-22 — in late, out early (scene level).** IF a scene opens on
arrival/greeting/logistics before its first conflict-beat → flag: enter
mid-action (Field/Goldman canon). Grounding: readers chunk narrative at
event boundaries and remember mid-event states best (event segmentation,
Zacks/Speer); causal-connective tissue is what situation models keep —
travel-and-hello material is pruned as filler. Exit before resolution
leaves the loop open (curiosity-gap convention — mark KEEP only for
deliberate breathers at act boundaries).
**LE-23 — concrete before abstract.** IF an abstract noun precedes its
concrete evidence ("Her despair was total — her hands wouldn't stop
shaking") → flag: reorder. Dual-coding (Paivio): concrete material is
processed faster and retained better; the situation model needs the
entity grounded before evaluation attaches. "Her hands wouldn't stop
shaking. Despair, then — total." Lands harder *and* parses cheaper.
**LE-24 — the 3-adjective pile.** IF ≥3 adjectives stack on one noun →
flag. IF adjective order violates opinion→size→age→shape→color→origin→
material→purpose → flag ("red big wagon" reads broken to natives).
Ordering research (Scontras et al.; Danks & Glucksberg tradition): the
chain runs subjective→objective toward the noun; violations trigger a
parse hitch. Cap routine nouns at ≤2 modifiers; the third adjective is
almost always the one the sentence can afford to lose.
**LE-25 — pronoun ceiling.** IF pronouns outnumber named referents >~3:1
in a multi-actor paragraph → flag: density ceiling. Cheap fix is the
occasional proper-noun reset — proper nouns re-access fully (Ariel: full
forms are the re-entry tool, not just for cold referents).
**LE-26 — same-page echo.** IF a low-frequency/distinctive word repeats
within ~1 page (~250–300 words, TUNE) AND isn't a marked motif → flag.
Eye-tracking (Rayner reviews): rare words pull longer fixations —
repeating one doubles the attention it draws; readers register the echo
as carelessness. Function words, "said," names, and ordinary verbs exempt.
**LE-27 — the re-remind interval.** IF a minor name/prop returns after
≥1 scene of silence AND the only recovery cue is context → flag: give
the one-attribute anchor (see LE-12). The reader's copy of that entity
was evicted at the last event boundary; "Rekka" alone won't retrieve
"the limping fence from the docks" a scene later.

---

## 6. SHOW vs. TELL — the honest version

Two real mechanisms, two different goods — this bank treats both as
legal modes with a selection rule, not a hierarchy.

- **Embodied simulation (show):** sensory + action description recruits
  the reader's own sensorimotor machinery — reading action verbs fires
  motor cortex (Hauk & Pulvermüller 2004); readers run live simulations
  of story events, updated as the situation changes (Speer et al. 2009
  fMRI). Cost: slower, more words. Gain: the reader *feels* it — the
  emotion lands as experience, not datum.
- **Affect labeling (tell):** naming an emotion gives a categorical,
  fast, low-effort comprehension. Lieberman et al. 2007 showed labels
  are a regulatory act in the labeler — for the *reader*, a label is a
  cheap, unambiguous datum: clarity + speed, zero simulation cost.
  Register-compatible: prose under an author mandate for direct
  emotion-naming uses the mode deliberately, not as failure.

**The derived rule — LE-28:**

| Beat type | Mode | Why |
|-----------|------|-----|
| transition, travel, recap, low-stakes beat | NAME | speed; don't spend simulation budget on tissue |
| register-mandated clarity (novel style.md commands naming) | NAME | the mode is the contract |
| wound, turn, climax, first-time feeling, pay-off beat | EMBODY | the beat must land on the body, not the ledger |
| beat the reader must recognize but not feel | NAME + move on | labels transmit, bodies cost |
| emotion the POV can't/shouldn't articulate | EMBODY only | a label the character lacks the word for breaks frame |

**LE-29 — the contradiction clause (hard flag).** IF a named emotion AND
rendered body-evidence disagree ("Grief hollowed her. She shrugged and
poured another cup") → flag: body wins in the reader's model; the label
now reads wrong. Fix = reconcile, cut the label, or mark the mismatch as
deliberate self-deception *in the line itself* ("she called it grief —
her hands said otherwise").
**LE-30 — label + consonant body.** Naming then showing the same emotion
("He was furious. His jaw worked") is legal once per beat — the label is
the register, the body is the landing. A second label for the same beat →
flag: redundant spend.

---

## 7. FILTER VERBS — the perceiver between reader and event

Gardner (*Art of Fiction*, p. 98): the amateur's error is "the failure
to run straight at the image… the needless filtering of the image
through some observing consciousness." His pair: "Turning, she noticed
two snakes fighting" → "She turned. In among the rocks, two snakes were
fighting." Burroway names it *filtering*: the reader watches the
character watch, instead of watching.

Mechanism: in an established limited POV, narration already *is* the
perceiver's channel. "He saw the guard" spends a clause re-asserting the
channel before delivering the content — one extra processing hop per
filter, plus psychic distance: the event arrives reported, not present.
(The dial-level question — *which* distance this paragraph should sit at
— lives in `narrative/pov-and-distance.md`; this section owns the
sentence-level cost once the dial is already at close range.)

| Filtered | Direct | Note |
|----------|--------|------|
| He saw the guard spit. | The guard spat. | default fix |
| She heard the gate creak open. | The gate creaked open. | sound lands first |
| He felt a cold knot in his gut. | A cold knot tightened in his gut. | sensation stays on the body |
| She noticed mud on his boots. | Mud caked his boots — fresh, still wet. | keep the discovery detail, drop the noticing |
| He realized he was lost. | He was lost. | — but see KEEP conditions |
| She watched him cross the room. | He crossed the room. | unless her watching is the beat |

**LE-31** — IF a perception filter (saw/heard/felt/noticed/watched/
listened/seemed/realized/knew/thought/wondered) precedes already-
perceivable content → flag: strip to the event.
**KEEP conditions (cite one when keeping):** (a) the act of perceiving
IS the beat — failed/sought perception ("he listened: nothing"), a
volitional scan, attention shifting targets; (b) cognition-markers where
the realization is the event ("he realized he'd been betrayed" — the
dawning is the content, though "he'd been betrayed" in free indirect
often lands harder — flag for author choice); (c) modality contrast —
what he *felt* vs. what was; (d) the POV's unreliability is in play;
(e) **register override** — the novel's checker-config narrates on
filter/thought-verbs (a braided-monologue or told-interior register);
where armed, this row is off.

---

## 8. THE CHECKLIST — greppable if/then rows

One line each; cite as `LE-C#`. All thresholds TUNE per checker-config.

- **LE-C1** IF sentence >40 words → flag: split.
- **LE-C2** IF sentence >30 words in action/panic/dialogue beat → flag.
- **LE-C3** IF paragraph mean >~20 words/sentence → flag: over register budget.
- **LE-C4** IF >6 words between subject and main verb → flag: buried subject.
- **LE-C5** IF clause-nesting depth ≥3 → flag: embedding wall.
- **LE-C6** IF sentence opens new-info / closes old-info → flag: inverted.
- **LE-C7** IF subject unmentioned in prior ~2 sentences and not scene anchor → flag: cold subject.
- **LE-C8** IF two "he" (or "she"/"they") pronouns share a sentence with two same-gender referents live → flag: collision.
- **LE-C9** IF pronoun antecedent ≥3 sentences back + competitor mentioned since → flag: stale.
- **LE-C10** IF "it/this/that" lacks a noun antecedent in the prior sentence → flag: floating.
- **LE-C11** IF bare comma joins two independent clauses outside dialogue → flag: splice.
- **LE-C12** IF noun + participle invites a false first parse ("the dog chased…fell") → flag: garden-path.
- **LE-C13** IF modifier has two legal attachment heads → flag: ambiguous attach.
- **LE-C14** IF scene opens on arrival/greeting/travel before first tension-beat → flag: in late.
- **LE-C15** IF abstract noun precedes its concrete evidence in the beat → flag: reorder.
- **LE-C16** IF ≥3 adjectives on one noun, or adjective order violates opinion→size→age→shape→color→origin→material→purpose → flag.
- **LE-C17** IF prop/name re-enters after ≥1 scene absent under bare pronoun → flag: re-anchor (name + attribute).
- **LE-C18** IF distinctive word repeats within ~1 page, unmarked motif → flag: echo.
- **LE-C19** IF ≥4 consecutive sentences in the same ~5-word band → flag: flat.
- **LE-C20** IF ≥2 fronted subordinate units before the main subject → flag: open-clause burn.
- **LE-C21** IF "-ing" opener implies impossible simultaneity → flag: fake concurrent.
- **LE-C22** IF ≥3 same-word/same-construction sentence openings in a paragraph → flag: assembly line.
- **LE-C23** IF filter verb fronts perceivable content and perception isn't the beat → flag: filter.
- **LE-C24** IF named emotion contradicts rendered body-evidence → flag: hard.
- **LE-C25** IF second emotion-label lands on an already-labeled beat → flag: redundant.

---

## 9. ANTI-PATTERNS — named failure shapes

**LE-32 — thesaurus-stacking.** IF two near-synonyms coordinate for the
same referent with no distinction drawn ("the dark and dim cellar") →
flag. Each synonym must earn a difference; if the difference exists,
split it into its own clause. Adjective escalation (good → splendid →
transcendent) across a paragraph = same flag, comparative edition.
**LE-33 — metaphor-stacking.** IF ≥2 figurative comparisons crowd one
sentence, or two images collide within ~2 sentences ("the road was a
snake of dust that flew open like a door") → flag: the second image
overwrites the first mid-simulation; readers hold one picture at a time.
Also hunts sustained density >~1 metaphor per 3 sentences (TUNE per
style budget).
**LE-34 — every-sentence-parallel.** IF a paragraph's sentences share
skeleton (all SV, all participle-openers, all question-answer) → flag:
the rhetorical figure became the default mode. Parallelism is a spice;
three identical skeletons is a conveyor belt. (Distinct from LE-C22's
word-level echo — this is structure.)
**LE-35 — purple-per-word-budget.** IF a routine beat's ornament spend
(adjectives + adverbs + figurative units) exceeds ~30% of its content
words → flag. A sentence has an info payload; when decoration outweighs
cargo the line is performing, not telling. Peak beats may exceed —
routine beats may not.
**LE-36 — "suddenly" inflation.** IF "suddenly" appears >1 per ~3,000
words (>1 per chapter, TUNE) → flag. Leonard's rule stands because the
adverb *announces* surprise instead of producing it — surprise is
structural (the event arrives unannounced); "suddenly" is a spoiler for
a shock that hasn't happened yet. **Invertible:** a corpus that floors
a connector family ("Suddenly,"/"However," at a per-1k rate) waives
this row — the fingerprint hunt then flags the family's *absence*.
Same family: "just," "very,"
"almost," "started to" as filler intensifiers → flag at density.
**LE-37 — aphorism-ender.** IF a beat/scene/chapter closes on a
summarizing aphorism or shape-of-a-feeling abstraction instead of the
concrete state → flag (author-locked pattern in engine directives).
(Novel-scoped — a register pinning verdict/didactic closes follows
the config's ending rule instead.)
**LE-38 — echo without escalation.** IF a deliberate repetition
(anaphora, motif word, structural echo) adds no new detail/stakes/turn
on its second occurrence → flag: repetition must escalate or it's spend,
not pattern (engine directive 9d).

---

## 10. QUICK TABLE — the numbers checkers cite

| Parameter | Default | Anchor |
|-----------|---------|--------|
| hard sentence ceiling | 40 words | API comprehension cliff (<10% at 43w) |
| action-beat ceiling | ~30 words | API + convention |
| paragraph mean target | ~14–20 words | API 90%@14w; Flesch grade 6–8 |
| subject↔verb gap | ≤~6 words | Gibson DLT |
| nesting depth ceiling | 2 (3 = flag) | Karlsson corpus; center-embedding psych |
| fronted-clause cap | 1 | DLT open-dependency cost |
| pronoun hot-radius | same/prior sentence | Gernsbacher first-mention; Arnold et al. |
| pronoun stale-radius | ~3 sentences + competitor | Ariel accessibility decay |
| cold-referent re-anchor | ≥1 scene OR ~1 page | Zwaan/Radvansky event boundaries |
| adjective cap | 2 (3 = flag) | adjective-order research + budget |
| echo radius | ~1 page / ~300 words | Rayner low-frequency fixation cost |
| rhythm band | ≥4 same-band sentences = flag | Provost; prosodic habituation |
| metaphor budget | ~1 per 3 sentences | TUNE; simulation interference |
| "suddenly" budget | 1 per ~3,000 words | Leonard; convention |
| ornament budget | ≤30% of routine-beat content words | TUNE; convention |

**Caveat row (print it when citing):** API percentages are average-sentence
correlations from newspaper corpora, not per-sentence guarantees — a single
well-built 40-word periodic sentence can read clean. The rules flag the
*statistical* failure shape; KEEP-with-reason is the disposition for the
exception that proves it.
