# Org-Craft — the entity-development bank (how orgs get built, run, attacked, destroyed)

> The development layer for every organizational entity: sects,
> kingdoms, businesses, armies, cities, and orgs generally.
> Sibling shelves stock what these entities LOOK like
> (`organizations/`, `settlements/`, `power-systems/`) — this
> shelf is what they DO over time: the scale ladders, the organ
> systems, the warfare layer, the event yield. Schema per entry:
> preconditions · yield-class · beat-shape · failure modes ·
> exemplars. 6-agent research sweep synthesized 2026-10-11.

**The entity-as-generator rule** — an org the story owns is not
a backdrop, it's a standing event supply: its systems produce
chapters on their own (the audit, the promotion, the shortage,
the audit-that-finds-the-mole). A well-built entity is a PHASE-
THIN answer with an engine attached.

## The files

| file | domain | core question |
|---|---|---|
| `org-craft.md` | the shared engine + specialist orgs | what every org needs (organs, lifecycle, factions, security) + 10 specialist types |
| `sect-craft.md` | cultivation sects, martial schools, clans/families | how a sect gets founded, ranked, resourced, subverted, destroyed |
| `kingdom-craft.md` | polities: barony → kingdom → empire | how a state gets founded, legitimized, taxed, succeeded, fragmented |
| `business-craft.md` | commerce: stall → guild → consortium → trade empire | how a business runs + THE warfare layer (infiltration/sabotage/espionage/financial/legal/reputation) |
| `army-craft.md` | fighting forces: band → company → legion → national military | how a force gets raised, trained, supplied, held together, broken |
| `city-craft.md` | settlements: camp → village → town → city → capital | how a settlement grows, governs, feeds, factions, falls |

## The shared grammar — the org-development laws

### 1. The scale ladder is mandatory
Every entity type has a size-tiered mechanics table — the same
kind of org at different sizes is a DIFFERENT machine. A 20-
person sect runs on charisma and shared meals; a 10,000-person
sect runs on tiers, ledgers, and bureaucracy. Each tier's row
carries: systems-that-must-exist · resource flows · governance
possible · conflict-ceiling · event-yield. A planned org that
ignores the ladder (a 5-person sect acting like a great sect)
is a plan-gap.

### 2. The universal organs (every org needs them, some form)
| organ | function | failure if absent |
|---|---|---|
| legitimacy source | why it may exist (charter/founder/mandate/results) | nobody obeys |
| membership funnel | join → prove → advance | no members, or all-unchecked members |
| rank system | who may do what | anarchic or frozen |
| resource pipeline | where money/food/knowledge comes from | starvation |
| knowledge archive | how it remembers (pavilion/ledger/doctrine) | repeats its mistakes; forgets its rules |
| enforcement arm | how rules bite | rules are decoration |
| external relations | how it treats the outside | isolated or absorbed |

### 3. The lifecycle — founding → survival → growth → maturity →
decline/crisis → succession-or-collapse. The stage drives the
story: founding is scarcity grammar; growth is expansion +
threat grammar; maturity is politics grammar (factions, rot);
decline is choice grammar (reform/renewal/collapse/succession).

### 4. The subversion layer is never optional
Every entity is an attack surface. The six attack verbs —
**infiltrate** (people inside), **sabotage** (materials/processes
damaged), **espy** (information stolen), **subvert** (the org's
own rules/people turned against it), **defect** (members leave
or turn), **decapitate** (leadership attacked). Each domain file
localizes these per its anatomy; each has its counter-game
(vetting, audits, compartmentalization, loyalty binds).

### 5. The yield-classes (shared with the sibling banks)
`pulse` 1–2ch, 1–3 P-events · `burst` 2–6ch, 3–8 · `sustained`
6–20ch, 8–20 · `arc` 10–40ch · `structural` standing engine.
Pick types by yield to fit the gap — the event-ledger's
supplying-lane now includes `org-event`.

## Selection heuristics — which domain for which state

| story state | pick | why |
|---|---|---|
| MC needs a base/power-root | sect or business founding | the org IS the progression chassis |
| MC needs a territory/authority claim | kingdom/city | the state-builder register |
| story needs institutional stakes | kingdom/sect/army | legitimacy, succession, war |
| story needs daily-life texture | city/business | the substrate where everything lives |
| arc needs a siege/campaign | army + city/kingdom | the force-and-place pair |
| arc needs intrigue inside an org | any — the subversion layer | every file has a dedicated attack layer |
| arc needs a founding arc | any — the lifecycle's stage 1 | scarcity grammar, founder's-shadow seeds |
| long-run slow burn on an org | kingdom/business/city | these sustain 100+ch engines |

## The cross-file failure checksum (the checker's hunt-list)

instant-loyalty · ranks-that-mean-nothing · a ledger nobody
reads · knowledge archives that never leak · factions that never
form · succession that's never contested · enemies that never
try the subversion verbs · an org whose growth costs nothing ·
a destroyed org that leaves no ruin-plot.

## Wiring

- `story-director`: PHASE-THIN supply menu gains `org-event`
  lane — pick by yield-class + domain
- `arc-planner`/`phase-planner`: INDEX.md always at skeleton/
  span time; domain files resolve per committed type
- `chapter-planner`/`chapter-drafter`: conditional load when the
  plan/brief names an org type or org-event
- `chapter-gate`: checkers hunt the named failure modes
- `org-forge`/`city-planner`/`antagonist-forge`: the entity-
  cards' event supply + lifecycle stage live here
