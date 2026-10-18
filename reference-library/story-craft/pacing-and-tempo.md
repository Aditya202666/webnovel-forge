# Pacing & Tempo — the rhythm rules the director enforces

> Tempo is measured in the **tempo log** (`story-bible/director-state.md`)
> — one row per shipped chapter: type, dominant register, word band,
> spikes paid, promises opened/progressed/paid. These rules read that
> log and fire flags. **Companion:** `narrative/serial-craft.md` §4+§7
> covers the same ground at chapter-zoom (the five-phase tempo curve,
> LitRPG cadence rules) — chapter-internal rhythm there, cross-chapter
> cadence here.

## The cadence laws

### Tension-release alternation
- Tension is a resource with fatigue: a reader braced too long stops
  bracing. **Every spike must be answered by metabolization** (cooldown,
  bond, or consolidation) within ~1–2 chapters.
- Reverse also holds: **more than 2 consecutive low-tension chapters
  = drift risk.** Webnovel readers churn on flat stretches — the third
  consecutive quiet chapter needs at minimum a *threat-shadow* beat
  (a reminder that pressure exists).

### Hook cadence
- **Every chapter ends on a pull** (see chapter-types.md §7). A chapter
  ending on pure rest twice in a row = flag.
- **Every ~3–5 chapters, a question must actually resolve** — serial
  fiction runs on deferred answers, but pure deferral with no payments
  reads as stalling. Check the promise board's oldest unpaid row.
- The strongest hooks alternate *kind*: threat-hook → question-hook →
  emotional-hook → decision-hook. Three cliffhanger-hooks in a row
  trains the reader to distrust them.

### Progression cadence (progression-fantasy-specific)
- Readers of the genre expect a **visible advancement beat every
  ~3–5 chapters** — level, skill, resource, capability, or a power's
  new dimension. A drought >5 chapters starves the genre dopamine;
  advancement every single chapter inflates it to noise.
- **Earn-before-spend:** an advancement lands better one chapter after
  its groundwork than same-chapter. The director flags "free gains"
  (advancement with no prior-chapter cost paid).
- Level-ups inside action read bigger than level-ups in safety.
  The genre's readers forgive a lot — never a power that costs nothing.

### Emotional register coverage
Track six registers; the last ~4 chapters should touch ≥3:
| register | example texture |
|---|---|
| wonder/awe | scale, first-seen beauty |
| warmth/bond | meal shared, trust spent |
| tension/dread | watched streets, the deadline |
| triumph/relief | the earned win, the breath after |
| humor/lightness | the joke that lands, absurdity |
| grief/loss/ache | what it cost, what's missing |

A 5+ chapter run that never leaves one register = monochrome flag —
recommend the starved register as a *modifier* on the next chapter
(`build+warmth`, `spike+humor`).

### Scene-level internal pacing
- Information chapters alternate exposition beats with action/texture
  beats — never 3+ consecutive paragraphs of explanation without a
  physical anchor (mechanical gate already caps some of this; the
  director watches *scene* level).
- Conversations past ~2 pages need a status shift or an interruption;
  the same room talking too long reads static even when content is rich.

## The signature flags (what to write in the brief)

| flag | fires when | brief language |
|---|---|---|
| **FLATLINE** | 3rd same-type chapter pending | "tempo law: the streak must break" |
| **NUMB** | 2+ spikes without metabolization | "the reader has been braced for N chapters — pay it off" |
| **DRIFT** | 3rd consecutive low-tension chapter | "shadow the pressure — a reminder beat minimum" |
| **STARVED** | register untouched 5+ chapters | "reader hunger: X register unfed" |
| **OVERDUE** | promise open >6 ch, no progress beat | "the reader is losing faith this pays" |
| **DROUGHT** | advancement gap >5 ch | "genre debt: no visible gain in N" |
| **SURGE** | advancement in 2+ consecutive ch | "gains are coming too fast to feel earned" |
| **DECAY** | bond character absent 4+ ch | "attachment decaying — touch or acknowledge" |
| **UNREINFORCED** | new character no 2nd appearance within ~4 ch of debut | "the debut is evaporating — re-touch or accept loss" |
| **CRY-WOLF** | 3+ consecutive hard-cliffhanger endings | "the edges have stopped landing — resolve one early" |
| **MILESTONE-FLAT** | a milestone chapter (round #/phase-end) spent flat | "the milestone is wasted real estate — re-slot the payoff" |
| **FORUM-DEAD** | >10 ch without a beat readers can argue about | "the book needs one arguable choice/price" |

## Platform/serial conventions (webnovel-specific)

| convention | the rule | why |
|------------|----------|-----|
| **first-3-chapters hook** | ch.1–3 must establish the core promise + one paid spectacle beat | reader's try-out window; comments/churn concentrate there |
| **every-chapter-value** | a chapter that delivers no novel thing (reveal, gain, turn, face, payoff) fails regardless of prose | serial readers pay per chapter — "setup-only" reads as a skip-chapter |
| **cliff discipline** | hard-cliff ≤ every other chapter; micro-pulls otherwise | 3+ consecutive hard cliffs = CRY-WOLF flag; readers stop trusting the edges |
| **release-cluster rhythm** | multi-chapter releases/drops must cluster a payoff — never a string of pure setup | batch readers punish consecutive flat installments hardest |
| **genre-promise tax** | LitRPG/progression: system-beat or advancement visible every ~3–5 ch; kingdom-builder: infrastructure/domain beat every ~4–6 ch; romance: bond-touch every ~3 ch | the tag is a contract; readers audit silently |
| **milestone gravity** | round numbers (ch.10/25/50/100, phase ends, arc ends) carry raised reader expectation — don't spend them on flat chapters | subscribers remember milestones; flat milestones = unsubscribe spikes |
| **title/chapter-thumbnail stakes** | if the platform shows chapter titles, the title is a promise — don't title-bait | baiting burns trust permanently |
| **forum-movable moments** | ~every ~10 ch should contain one beat readers can argue about (a choice, a price, a twist) | engagement compounds; a book nobody argues about dies quietly |

## The pace budget — the dial run forward (design-side grammar, author-ruled 2026-10-11; deepened 2026-10-11)

The scorer's SI-6 measures pace as a composite (motion / tempo /
pressure / mode / grain) — this is the **forward form of the same
grammar**: what a plan must supply to *hit* a dial. The counting
definitions are canonical in `design/scoring-instrument.md` SI-6;
the full doctrine — seven terms, per-zoom grammars, diagnosis
playbook, honest limits — lives in **`story-craft/pace-craft.md`**
(deep shelf; the planner's §P-4 and writer's §P-5 execute it).
Never re-derive a third grammar here; this table only inverts.

**The plan-side classes (same atoms the scorer counts):**
- **`[P]` priced event** — the beat's result re-prices: a spend, a
  growth, a decision executed, a verdict rendered, a cost landed.
- **`[P+]` irreversible** — a P-event that can't be undone (a no
  honored, a secret out, a domain first). Weight 2 — and **every
  chapter carries ≥1**: "nothing happened" means nothing CHANGED.
  A plan with no `[P+]` merges or cuts (pace-craft P-2 MOTION).
- **`[T]` texture** — interiority, description, rest, procession,
  talk that doesn't re-price. A `[T]` carrying a **live pull**
  (open question / clock / friction / withheld info) is not slow —
  the pull is declared per T-beat or it's a dead zone at plan price.

| target dial | P-events per 1k | T-share | story-hrs per 1k | pressure | at ~4,000w that means |
|---|---|---|---|---|---|
| 1–3 fast | ≥5 | ≤30% | <1 | ≥2 pulls/1k | ~20+ P-events · sequels compressed to beats |
| 4–6 webnovel | ~2–5 | ~30–55% | ~1–4 | ~1–2 pulls/1k | ~8–20 P-events · events + breathing room |
| 7–9 slow burn | <2 | >55% | >4 | ≥1 pull/1k — the pulls carry it | ~<8 P-events · texture carries — legal only if the contract allows |
| 10 slice-of-life | ~0–1 | >70% | static | micro-tension floor only | texture IS the point |

**Budget form (what the plan declares — pace-craft §P-4):**
`PACE: dial N · band <verbatim>@date · P ~X (≈X/1k at ~Yw, ≥1 [P+])
· T-share ~Z% · elapsed ~H hrs · pressure ~P pulls/1k · hook-type
<rotated> · dead-band cap 400w`
Estimated density = declared P-events ÷ planned words × 1000 — plan a
~20% margin (drafts discover micro-deltas the plan can't see).

**The material check — does the owed material feed the dial?**
Each owed beat the brief supplies (E2 due threads, promise-board
payments, E6 progression beats, E8 growth beats, E9 material, and
**drought-owed payouts** below) ≈ 1–2 P-events. Compare supply to the
budget's need:
- **PACE-THIN** — supply < need: the dial wants more events than the
  material has. Three legal fixes — (a) lower the dial into a legal
  texture-band, (b) pull a thread forward to supply events,
  (c) split the chapter (N.1/N.2). A thin chapter at a fat dial is
  how treadmill chapters get born.
- **PACE-STUFFED** — supply > ~2× need: cramming; defer material or
  split. An event-crammed chapter spends payoffs faster than the
  reader banks them.

**The payout-drought ledger (added 2026-10-11 — pace-craft P-2):**
chapters pay in declared currencies — power / plot / relationship /
world / competence. Track chapters-since-last-payout per currency
beside the tempo log; caps (genre-weighted): power ≤8 · plot ≤2 ·
relation ≤3 · world ≤4 · competence ≤4. A currency past cap = an
owed P-event — it counts as supply AND demand for the next chapter.
**What counts as a relation payout** (added 2026-10-11): a beat
that re-prices an edge — ask-rights, price-of-next-interaction,
or exposure delta — per `relationships/relationship-taxonomy/
INDEX.md`'s relation-currency law (plot P ≠ relation P; two names
in a scene is not a relation payout). The drought fix names the
edge-event type, not "more interaction."

## Reading the tempo log

The director always works from the log, never from memory. Rows
carry the scorer's pinned dial + evidence mix (added 2026-10-11) —
and the **Rx column** (added 2026-10-11): the dial the director
*prescribed* for that chapter, so prescribed-vs-delivered shows at
a glance across the whole run (the prescription audit's raw view):

```
| ch | type(+modifier) | register | Rx | dial | mix (P/1k · tex% · hrs/1k) | words | paid | opened |
| 5 | study-day/build | wonder | 5 | 5 | 5.6 · 40% · 3 | ~4.2k | seed-mechanics | Dann's wound, envoy |
| 6 | descent+dread | tension+warmth | 6 | 6 | 4.1 · 52% · 5 | ~4.5k | Dann heal; Vern doorway | Posy's stone, "the count" |
| 7 | bridge+bond | warmth→resolve | 4 | — | — | ~4.9k | Life-sense, Morra map | near-miss, count's-law, Cole pitch |
```

Then: what does the NEXT chapter owe the rhythm? That answer is half
the best-direction case — the other half is thread pressure
(pending-ledger + promise board + lookahead).
