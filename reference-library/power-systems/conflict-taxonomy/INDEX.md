# Conflict Taxonomy — the event bank (what can happen, at what size)

> plot-moves.md stocks *scene-scale plays* (price-tag, peripeteia,
> second-bidder — moves a beat can make). This shelf stocks the
> **conflict types** — the chapter- and arc-scale objects those moves
> operate inside: a siege, an infiltration, a beast-tide, a coup, a
> plague, an expedition. When the director's PHASE-THIN verdict says
> "the phase owes K events," this is where WHICH events gets answered.
> 4-agent research sweep synthesized 2026-10-11.

Structure: this INDEX (the lookup + the grammars the engine enforces)
+ four domain files with per-type blocks — `warfare.md` ·
`covert-ops.md` · `fantasy-conflicts.md` · `nonviolent-conflicts.md`.
Every entry carries: **preconditions** (what must be on the board) ·
**event-yield** (chapters × P-events it supplies) · **beat-shape** ·
**pace profile** · **failure modes** · **exemplars**.

## The master rule — a conflict is a GENERATOR, not a beat

Never file "a war" or "a siege" as one P-event. Every conflict type
has a **yield-class** — the chapters × P-events it emits:

| yield-class | emits | types |
|---|---|---|
| **pulse** | 1–2 ch · 1–3 P | duel · face-slap cycle · tribulation · auction · stampede · sabotage strike · trial · interrogation |
| **burst** | 2–6 ch · 3–8 P | battle · skirmish/raid · heist · assassination arc · prison-break · trap-floor · storm/fire |
| **sustained** | 6–20 ch · 8–20 P | siege (all variants) · beast-tide · dungeon · ward-siege · embargo · plague · famine · under-siege politics · mole-hunt |
| **arc** | 10–40 ch | tournament · campaign · deep-cover · sect war · succession crisis · court intrigue · expedition · rebellion-organizing · exile |
| **structural** | volume+ / standing generator | war · crusade · god-war · rebellion · syndicate war · the network · journey-frame · institution-as-antagonist |

**Nesting rule:** higher classes contain lower. A campaign spawns
raids + battles + sieges; a siege spawns duels at the breach + under-
siege politics + a relief-march thread; a war spawns campaigns +
naval actions + home-front arcs. A tier-3+ conflict scheduled as a
single event = decompose it into a child event-chain with its own
pressure curve.

## The scale ladder (open warfare)

| tier | object | participants | duration | narrative cost |
|---|---|---|---|---|
| 1 | duel / brawl / attempt | 1–10 named | ½–1 ch | kills a named character |
| 2 | skirmish / ambush / raid | 10–100 | 1–3 ch | one redshirt, minor assets |
| 3 | battle / set-piece | 1k–50k | 2–6 ch | can kill majors, destroy an army, re-price the board |
| 4 | campaign / theater | armies + logistics | 10–30 ch | a season, supply lines, political capital |
| 5 | war | polities | multi-volume | becomes the setting, not an event |
| 6 | world war / crusade | alliance systems | series-spine | the world itself |

Escalation mechanics (up): accretion (a skirmish sucks in both
armies) · reprisal loop (each answer bigger) · alliance pull (treaty
obligations fire) · dignity trap (a defeat demands answer) ·
objective escalation (the raid reveals a target worth a campaign).
De-escalation: exhaustion · champion-resolution (the war delegates
to a duel — sparingly) · front-partition · frog-freeze (hot→cold:
the war continues as espionage and proxies — yield shifts from
battle-P to intrigue-P).

## The escalation ladders (how soft becomes hard)

Violence isn't a different conflict — it's what soft types become
when instruments are exhausted. Each step forecloses the previous
de-escalation path:

- **Economic:** guild competition → trade war → embargo → smuggling +
  famine → siege → open war (trigger: pain exceeds humiliation
  threshold for force)
- **Information:** rumor war → propaganda war → reputation war →
  purge-preparation → purge → civil war (trigger: the target wins
  the narrative, or denunciation becomes self-sustaining)
- **Political:** electoral contest → factional split → constitutional
  crisis → succession crisis → coup → civil war (trigger: the
  rules-referee loses credibility)
- **Social:** social war → clan schism → mobilization → riot →
  pogrom/revolution (trigger: the excluded have nothing left)
- **Religious:** doctrinal dispute → heresy accusation → inquisition
  → schism → crusade (engine: orthodoxy-enforcement manufactures
  martyrs, martyrs manufacture armies)
- **Survival:** hazard → local crisis → regional scarcity →
  migration → the displaced hit the next state's resources →
  political/economic conflict (disasters are the generators that
  feed all human ladders)

**The golden substitution rule:** when the story needs violent
stakes but must stay non-violent — assassination → reputation
destruction · war → embargo (same map, same siege, no armies) ·
execution → exile/excommunication · battle → trial/election/auction
(a zero-sum contest tallied at a fixed hour).

## The asymmetry grammar (covert types differ structurally)

In open conflict the exchange-unit is force; in covert conflict it's
**knowledge-state** — every scene is a transaction on the
who-knows-what ledger. Five laws (covert-ops.md):
1. **Detection = death** — the real antagonist is exposure, not the
   opposing force. Consequence ladder: detection → pursuit →
   cover-burn → network compromise → attribution.
2. **Success = nobody knows** — perfect covert success is negative
   evidence; drama routes through dramatic irony or deliberate
   imperfection (something always goes a little wrong).
3. **Force = failure mode** — the moment weapons clear, the type
   changes (covert→open transition is itself a premium beat).
4. **Cross-scaling** — the same act nests at all three magnitudes:
   one sabotage is a chapter (a bridge falls), an arc-midpoint (why
   the siege succeeds), or a war's first domino (granary → winter →
   rebellion).
5. **Type-chaining** — covert types feed each other: espionage→
   blackmail/coup · infiltration→hosts sabotage/assassination ·
   heist-failure→prison-break · interrogation→rescue · underworld-war
   →covers assassinations · investigation→unwinds them all.

## The system-shape rule (the power system gates the types)

A conflict type is only schedulable if the system supports it —
check BEFORE prescribing (the engine's hard gate):

| system shape | enables | forbids / deforms |
|---|---|---|
| low-magic (rare/soft/costly) | ritual races, curse wars, divine punishment, prophecy, monster hunts | mage-artillery, ward-siege, massed battle-magic — no throughput; duels short, armies mundane |
| high-throughput hard magic | duel protocols, massed battle-magic, ward-siege, ranked ladders | nothing stays mysterious; every ritual is an engineering problem |
| cultivation/realm-ladder | tribulation, sect war, resource grabs, beast-tides, face-slap economy | everything becomes a realm-check — import cross-realm mechanics (formations, artifacts, terrain, poison) or all conflict collapses to power-comparison |
| LitRPG/system-governed | dungeons, towers, gates, ranked everything, wave events | prophecy becomes literal quest-text; ritual mystery dies (the system can stat anything) |
| summoning/binding-centric | summon-troops, living dungeons, vault-sealing, monster-as-character | independent duels recede; war = war of contracts |
| divine/belief-economy | god-war via proxies, pantheon politics, divine punishment, chosen hunts | direct mortal-vs-divine at parity — gods must fight through agents or the economy collapses |
| soft/wonderful | prophecy, fate-breaking, divine wrath, the sublime | rules-dependent types — duels resolve by theme not technique |

**Two corollaries:** (a) the system's scarce resource sets conflict
frequency — power that regens fast allows duel-ladders; power that
costs lifespan makes every fight a tragedy → fewer, heavier events;
(b) **counterplay must exist before the type is scheduled** — no
ward-siege without sap/disruption mechanics, no beast-tide without
a wave-breaking rule, no tournament before matchmaking rules are
written in plain language.

## Master type-table (the lookup — detail in the domain files)

**WARFARE** (`warfare.md`): duel · brawl · assassination-attempt ·
skirmish · ambush · raid · field battle · ambush-defense · rearguard/
last-stand · pursuit · breakthrough · encirclement · siege (assault /
starvation / relief / inner-city / under-siege politics / keep-
defense / wall-assault / sapper-war / betrayal-gate) · naval (fleet /
blockade / amphibious / privateer / boarding) · aerial (fighter duel /
dragon combat / bomber raid / airship / scouting) · guerrilla /
insurgency / occupation-resistance / sabotage-campaign · civil war /
race war / species war / religious war · attrition / maneuver / total
war · rebellion / invasion / defensive war · proxy war / cold war /
border-skirmish.

**COVERT** (`covert-ops.md`): infiltration (deep-cover / smash-and-
grab / disguise-pass / insider-enabled) · espionage (intel-gathering /
mole-hunt / double-agent / network) · sabotage (infrastructure /
equipment / disinformation / scorched-earth) · assassination
(contract / political / foiled / mirror-match) · heist (vs con-game
vs theft) · rescue/extraction (prison-break / hostage / escort-out) ·
smuggling · courier/escort · investigation/detective (murder-mystery /
conspiracy / forensic) · rebellion-organizing · coup/palace intrigue ·
interrogation · blackmail/power-brokerage · underworld war.

**FANTASY** (`fantasy-conflicts.md`): spell duel · wizard-duel
protocol · massed battle-magic · ritual warfare · combined-arms war ·
ward-siege · summoned troops · curse warfare · artifact-hunt · beast
wave · monster hunt · stampede · monster-as-character · dungeon crawl
· tower climb · ruin exploration · vault-sealing · trap/guardian ·
living dungeon · tournament · ranked ladder · cultivation contests ·
trials/exams · sect wager · tribulation · sect war · resource grab ·
face-slap economy · realm-invasion · god-vs-god · divine punishment ·
mortal-vs-divine · pantheon politics · planar invasion · chosen-one
hunt · prophecy-vs-subversion · fate-breaking.

**NON-VIOLENT** (`nonviolent-conflicts.md`): succession crisis ·
palace coup · election contest · diplomatic crisis · treaty · purge ·
exile · hostage/ward · factional split · riot · propaganda · trade
war · embargo · bankruptcy · guild competition · resource monopoly ·
debt-bondage · auction · labor strike · fair trial · show trial ·
inquisition · lawfare · judicial duel · appeal/mercy · schism ·
heresy trial · crusade-mobilization · faith-vs-faith · secular-vs-
theocratic · caste/class war · race/species conflict · assimilation ·
migration/refugee · dynastic struggle · famine · plague · storm ·
flood · earthquake · fire · blizzard · drought · poison · hazard-
terrain · shipwreck · survival-trek · starvation-besiege · mapping ·
first-contact · frontier settlement · lost-world · deep-descent ·
surveying · trailblazing · journey-frame · guild politics · academy
rivalry · bureaucracy-war · order-succession · reform-vs-conservative
· institution-as-antagonist · rumor war · truth-vs-lie · intel
blackmail · reputation war · narrative war · court intrigue ·
marriage politics · divorce-as-war · family succession · social war ·
courtship war.

## Selection heuristics — right event for the story state

| story state | RIGHT | WRONG | why |
|---|---|---|---|
| low pressure / needs texture | guild politics, academy rivalry, courtship, surveying | plague, succession, purge | small stakes need legible rules + low lethality |
| mid / needs direction | trade war, expedition, factional split, heresy trial | another duel, another ball | need a GENERATOR not serial set-pieces |
| high / approaching climax | coup, starvation-siege, show trial, the negotiation | new side-arc | resolve through existing threads — new boards = stalling |
| post-climax | treaty, rebuild, succession settlement, rehabilitation | fresh same-intensity escalation | aftermath IS the payoff |
| MC overpowered physically | lawfare, social war, blackmail, debt-bondage | any power-solvable contest | soft types make strength irrelevant — the power-creep antidote |
| MC weak/young | survival-trek, apprenticeship, ward/hostage | conducting a coup, leading a faction | conflict types where learning = victory |
| ensemble cast | disaster, siege, expedition, family succession | solo trial, intimate romance | disaster/siege distribute agency by design |
| needs a clock (pace flagging) | embargo countdown, appeal deadline, plague exponential, blizzard window, election date | open-ended exploration | legible countdowns — add the date, pace fixes itself |
| breather without dead air | journey-legs, survey legs, festival courtship | full time-skip | low-intensity generators |

## The event-ledger format (how a type files into a phase budget)

When the director's event ledger assigns an event, it files:
`type (from this taxonomy) · yield-class (pulse/burst/sustained/arc/
structural) · expected P-event count (from the type's row) ·
preconditions check (what's on the board vs what's missing →
delegate to the owning forge) · system-shape pass (the novel's
system enables it) · the phase-slot it lands in`.

A PHASE-THIN supply-gaps are filled FROM THIS TABLE — pick by
yield-class to fit the gap (a 2-chapter gap takes a burst; a
6-chapter gap takes a sustained), then check system-shape +
preconditions, then name the beat.

## Cross-file failure checksum (the checker's hunt-list)

plan-too-smooth · twist-that-cheapens (withheld plan breaks fair-
play) · stakes-vagueness (prize/secret with no shown consequence) ·
magic-with-no-cost (detection/tradecraft that never fails) ·
consequence-free competence · nameless-armies (no named POV per
tier present) · logistics-boring (convert logistics to threats,
never lectures) · plan-survives-contact (every plan breaks by mid-
engagement) · static-siege (no failing-systems tracker, no double
clock) · air-power-solves-everything (flyers need a counter on the
board) · endless-war-no-meter (≥2 depletion meters tracked) ·
wave-monotony · tournament-monotony (skip middle matches; every
match must move a scoreboard) · floor-sameness · loot-pinata ·
god-nerfed-to-punchable · prophecy-as-spoiler · institution-villain-
reduction · refugees-as-mass · rumor-instant · boring-politics
(scheming must produce events).
