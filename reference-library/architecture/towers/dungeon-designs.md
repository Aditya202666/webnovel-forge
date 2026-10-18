# Dungeon Design Patterns — how dungeons are built, run, and raided

Sources: dungeon-management games (Dungeon Keeper room system, dungeon-
core/sim builders), dungeon-crawl light novels (Lazy Dungeon Master and
the dungeon-core genre: DP economies, named monsters, floor bosses),
classic dungeon-crawl RPG design, and real subterranean structures
(catacombs, mines, tombs, crypts). Written as a design grammar: the room
taxonomy, the spawn ecology, the loot logic, the delver behavior — then
five complete templates ready to drop in.

The core insight: **a dungeon is a machine for sorting delvers.** It
takes in the greedy, tests them on rooms, pays out loot to the ones it
wants to keep coming, and kills the rest. Whether it's a natural cave
that *behaves* this way or a core that *designs* it, the grammar is the
same.

**Render-line (the entrance):** "a worked doorway in a hillside or
a broken tower-base — torch-scars over the lintel, air out of the
earth moving the dust outward, boot-worn steps going down, and
chalk-tallies scratched on the jamb where parties counted
themselves in and didn't all count themselves out."

---

## 1. The room taxonomy — what each room is *for*

Dungeon-design grammar splits rooms by *function*, not by furniture.
A room exists to do one of these jobs:

### The ecosystem rooms (the dungeon feeding itself)
- **Lair / den** — where the dungeon's creatures sleep and heal. A
  dungeon without lairs has no population; the lair is the respawn
  anchor. In Dungeon Keeper terms: Lairs keep creatures happy; too few
  and your own monsters riot. Lairs tell delvers *what lives here* —
  the smell, the bones, the bedding.
  **Render-line:** "a low chamber off the main run — bedding-piles
  of moss and torn cloth, gnawed bones in the corners, a musk you
  smell before you see it, small tracks crossing the dust toward
  the dark."
- **Hatchery / spawning pit** — where creatures are made or fed.
  Chickens in the game, monster-spawn in the LN. The dungeon's food
  chain has to live somewhere; a hatchery room is the dungeon's pantry
  and nursery, and the delvers who find it find *why the monsters keep
  coming*.
  **Render-line:** "a warm side-chamber stinking of feed —
  egg-clutches or penned livestock, shells and muck underfoot, air
  damp and over-warm; the room the dungeon's numbers come from."
- **Treasure room / hoard** — where the dungeon keeps its bait AND its
  own wealth. In the games, treasure rooms attract dragons and pay
  wages; in the fiction, the hoard is the dungeon's *budget* — the
  gold it hasn't spent yet on rooms and traps.
  **Render-line:** "a vault or dry gallery where torchlight lands
  on coin — slumped gold-heaps mixed with old arms and
  chest-silhouettes, dust settled over all but the fresh path worn
  to the door; bait the dungeon can afford to lose."
- **Workshop / trap-forge** — where the dungeon makes its defenses;
  traps are objects that get *built*, and a dungeon that can build
  them is a dungeon that can *adapt*.
  **Render-line:** "a workroom of half-built violence —
  bench-vices, springs and cordage, dart-heads in trays, a
  disassembled pit-lid leaning on the wall; sawdust and oil-smell,
  everything halfway to being a trap."
- **Guard post** — the room that watches a choke; not a fight, an
  *alarm*. The first room that knows the delvers are here.
  **Render-line:** "a slit-fronted chamber at the choke —
  arrow-slots or a peep over the passage, a bench, an alarm-bell or
  horn within arm's reach; the room that sees you before you see
  it."

### The kill rooms (the dungeon spending delvers)
- **Trap corridor** — the corridor is the trap; the room is the
  delivery system. Pits, darts, crushing walls, the choke that turns
  movement into damage. Best deployed where delvers *have* to pass —
  the corridor before the treasure, the hall before the stairs.
  **Render-line:** "a passage too straight and too clean —
  flagstones with seams, pin-hole rows in the walls at chest
  height, a ceiling-line that doesn't match, and something worth
  walking toward at the far end; the corridor is the weapon."
- **Arena / ambush room** — a room sized for a fight: enough space to
  be surrounded, few enough exits to be trapped. The encounter room.
  **Render-line:** "a room sized to surround you — open floor,
  two doors that are also the only doors, ledges and alcoves at the
  edges holding shadow; bare of furniture, because the fight is the
  furniture."
- **Boss arena** — the biggest room, the climax shape: a pit, a throne,
  a dais, sight-lines for the reveal. The boss needs room to be
  *legible* — big enough to read the silhouette, small enough that the
  fight is a decision.
  **Render-line:** "the dungeon's largest room built like a stage —
  a pit or a dais at center, sight-lines kept clear for the reveal,
  pillars or drop-downs for cover, one great door in and a smaller,
  meaner way out."
- **Flooded / hazard zone** — terrain as enemy: water that hides depth,
  ice that breaks, the floor that is also a mouth. Terrain rooms are
  the dungeon's environmental attacks.
  **Render-line:** "a gallery where the floor turns to black water
  mid-stride — depth unreadable, ice or slime at the rim, walls
  weeping; the room is shallow until the middle, and the middle is
  the mouth."

### The shelter rooms (the dungeon's mercy — or bait)
- **Safe room / sanctuary** — a room that doesn't attack: no spawns,
  a water source, a place to rest. In the games this is where you
  recover; in the fiction it's where the dungeon *decides* to let you
  breathe — which is scarier than being chased, because it means the
  dungeon is *choosing*. The safe room is the dungeon's mercy and its
  most-copied trap (the room that's safe until it isn't).
  **Render-line:** "a door-barred chamber with water in it — a
  spring or clean trough, dry floor, old fire-scars from other
  parties' camps, no tracks in the dust but yours; the room that
  lets you breathe, which is what makes it frightening."
- **Shrine / altar** — the room that *costs* something: a prayer, a
  sacrifice, a buff. The dungeon's transaction — you pay, it gives.
  **Render-line:** "a niche made room-sized — a stone altar or
  statue under the dungeon's only ornament, candle-stubs and
  offering-scraps at its base, a worn patch of floor where others
  knelt; it takes before it gives."
- **Stair room / gate** — the floor transition; in a core-dungeon the
  stairs are the dungeon's valves — it controls who descends.
  **Render-line:** "a landing-chamber at the floor's end — a stair
  spiraling down out of torchlight, its door or arch the only
  opening, fresh scratches on the threshold where something barred
  it and unbarred it; the valve between levels."

### The heart rooms
- **Core room** — the dungeon's heart. If it has a core, it's here:
  protected, central or deepest, the thing everything defends. The
  LN rule: destroy the core and the whole dungeon dies — walls,
  spawns, all of it. One object, total stakes.
  **Render-line:** "the deepest or highest chamber, defended first
  and hardest — seamless self-mending walls, and at center on a
  plinth the core itself: one glowing stone the size of a skull,
  humming in your teeth; break it and the whole dungeon dies around
  you."
- **Control room** — in a built dungeon, where the master sits; in a
  grown one, where the will is. The room that watches the dungeon.
  **Render-line:** "a room facing the dungeon's heart — a
  command-dais or a bare chair set before the runes or sight-ports
  that watch every floor; wherever the will sits, it sits facing
  inward."

---

## 2. Floor-by-floor structure — how floors escalate

The floor is the dungeon's unit of *difficulty and promise*. Floors
ascend (tower) or descend (pit); the deeper = deadlier convention is
the genre's physics.

**Render-line (the stack in section):** "a lit, littered
mouth-tunnel sloping down through galleries that get rougher and
dimmer — torches giving out, traps getting cleverer, doors fewer —
until the shaft ends in one large, defended, wrong-lit chamber at
the bottom where the air itself leans."

**The floor stack (a reusable skeleton):**
- **Floor 1 — the mouth:** the tutorial. Weak creatures, obvious
  exits, the dungeon *showing its shape* — a lair you can clear, a
  trap you can see, a treasure that teaches the reward loop. Floor 1
  exists to teach the delver what this dungeon *is*.
- **Floors 2–4 — the body:** real encounters, real traps, the first
  floor-specific monster (a floor's "theme" — water floor, crypt floor,
  fungus floor). The dungeon's *ecology* becomes readable here.
- **Mid-floor — the gate:** a boss or a lock — the floor that
  separates "anyone can come this far" from "prepared parties only."
  In games: the checkpoint. In fiction: the floor where the dungeon
  starts *trying*.
- **Lower floors — the deep:** elite creatures, layered traps,
  dwindling safe rooms, the dungeon's true shape. The air changes;
  the dungeon's pressure is a presence.
- **Bottom — the core:** the boss arena + core room; the dungeon's
  whole logic in one room.

**Floor transitions:** stairs are the dungeon's choke and its mercy —
a stair is a rest, a decision point, a way out. Dungeons that control
stairs control retreat; the genre's nastiest dungeons *move* the
stairs.

---

## 3. Spawn & ecology logic — where the monsters come from

A dungeon that just *has* monsters is a backdrop; a dungeon that
*produces* them is a system. The reusable rules:

**Render-line:** "a spawn-circle cut into the floor and glowing
from below like banked coals; the air above it thickens and a shape
stands up out of the light — a goblin's worth of budget, blinking —
while in the lair-chambers off the corridor the existing population
sleeps in shifts."

- **Spawns are budgeted.** In dungeon-core LNs the dungeon spends
  points (DP) to summon creatures — a goblin costs 20 DP, a boss
  costs thousands. The dungeon is an economy: every monster is a
  purchase, every death a sunk cost. *The dungeon that overspends on
  floor 1 has nothing left for the core room.*
- **Named monsters are investments.** Naming a summoned creature
  makes it a lieutenant — it works harder, remembers, and costs ~10×
  its value to respawn when killed. The dungeon's elite are *assets*,
  and killing them is a wound the dungeon has to *pay* to heal.
- **Spawns have upkeep.** Creatures need lairs (sleep), hatcheries
  (food), treasure rooms (pay). A dungeon's population is capped by
  its *infrastructure* — this is why delvers raid the lair, not just
  the boss.
- **Respawn vs. repopulation.** Game-dungeons respawn on a timer;
  natural dungeons repopulate by ecology — clear the goblins and the
  kobolds move in, clear the kobolds and something worse claims the
  territory. *A cleared dungeon is a vacancy, not a victory.*
- **The dungeon feeds on intruders.** Lazy Dungeon Master's rule: a
  dungeon earns DP per intruder's strength — doubled if they're
  trapped, tripled if they're jailed. The dungeon *profits* from
  being raided, which is why the smart ones don't kill everyone —
  they farm them. A dungeon that lets a delver escape alive is a
  dungeon that just earned from a losing run and gets to do it again.
- **Ecology is readable.** The experienced delver reads a dungeon like
  a tracker reads a forest — the scat, the bones, the lair-smells,
  the *absence* of creatures (a floor with no monsters is either
  cleared or waiting). See the wilderness file: alarm networks apply
  underground — a silent floor is a watching floor.

---

## 4. Difficulty scaling — how the dungeon decides who dies

The dungeon's job is to sort delvers into "loot-worthy" and "corpse."
Scaling mechanisms:

- **Depth = difficulty.** The simplest and most universal: deeper is
  harder, period. The delver self-selects by how deep they dare.
- **Threat-matching.** Smarter dungeons scale to the party — a core
  that reads intruders and counters them; the dungeon that summons
  *counters*, not just monsters.
- **The gate mechanic.** A floor that must be cleared to proceed —
  a boss, a key, a puzzle — so the dungeon can be sure that whoever
  reaches the core *earned* it. The gate is the dungeon's quality
  control.
- **Resource attrition.** The real killer is rarely the boss — it's
  torches, food, healing, morale, and the knowledge that the way out
  is longer than the way in. A dungeon that can seal its entrance
  has already won; the delver's countdown is *supplies*, not HP.
- **Information asymmetry.** The dungeon knows the delvers (it watched
  them come in); the delvers don't know the dungeon. Every floor is a
  surprise the dungeon has already seen.
- **The mercy dial.** Core-dungeons can *choose* not to kill — to
  wound, to capture, to let escape. The scariest dungeon is the one
  that could have killed you and didn't, because it was farming.

---

## 5. Loot structure — why the treasure is there

Loot is not decoration; it's the dungeon's *business model*.

**Render-line:** "the hoard under a glaze of dust — coin-heaps
slumped against iron-bound chests, a sword-hilt sticking out of the
pile, one path worn through the dust to the door; and among the
real gold, one chest whose hinges are on the wrong side."

- **Bait economy.** The dungeon plants treasure to keep delvers
  coming — a treasure room you found once is a reason to return, and
  a dungeon that can *restock* it farms delvers forever. The best
  dungeon loot is a loss-leader.
- **The hoard is the budget.** A dungeon's treasure room is its
  unspent wealth — the gold it hasn't converted into monsters yet.
  Steal the hoard and you rob the dungeon of its next floor.
- **Reward curve.** Floor 1 gives copper and junk — enough to teach
  the loop; the deep floors give the good stuff — the artifact, the
  boss-drop, the thing the party came for. The loot curve *is* the
  difficulty curve: the deeper you go, the better it gets, and the
  more the dungeon wants you dead for taking it.
- **Cursed/trapped loot.** The treasure that is also the trap — the
  mimic, the warded chest, the loot that costs more than it's worth
  to carry out. The dungeon's finest trick is making the reward
  itself the weapon.
- **Named drops.** In core-dungeons, killing a named lieutenant drops
  its hoard — a named monster is a walking treasure room, which is
  why delvers hunt the elites and why the dungeon protects them.
- **The core is the prize.** The ultimate loot is the dungeon itself —
  a captured core is a dungeon of your own. Delvers who go deep
  aren't raiding; they're *acquiring*.

---

## 6. Delver behavior — what the prey actually does

A dungeon designed for delvers must model them. The reusable
behaviors:

**Render-line:** "four figures in lamp-light at a corridor's end —
shield-front crouched low, staff-light held high behind, a thin one
at the wall reading its seams, the last walking backward watching
the dark they came from; rope, chalk-marks, and a door they haven't
opened yet."

- **The loop:** delve → fight → loot → retreat → recover → return.
  The dungeon's calendar is the delvers' rhythm; a dungeon that
  knows when the parties come can be ready for them.
- **Delvers map.** The party that survives brings back the map —
  which is why dungeons that can *shift* their layout (moving walls,
  relocated stairs) punish returning parties. A dungeon that
  remembers you is worse than a dungeon that kills you.
- **Delvers are the dungeon's information.** A raided dungeon learns —
  which traps were spotted, which corridors avoided, which floors
  mapped. The dungeon that *watches* its raiders upgrades against the
  next party.
- **Party composition as puzzle-key.** Tank, healer, DPS, scout —
  the party is a toolset; the dungeon's counter is to break the
  toolset (separate the healer, drain the scout's light, bait the
  tank). The dungeon doesn't fight the party; it *unthreads* it.
- **The retreat problem.** Delvers don't fight to the death — they
  fight until the math says leave. A dungeon that can seal the exit
  or collapse the way back converts a profitable delve into a wipe;
  this is the dungeon's most expensive and most decisive move.
- **Greed is the hook.** Delvers stay too long for one more room,
  one more chest, one more floor. The dungeon's best trap is a
  corridor that looks like it ends in treasure — because it does,
  and the corridor is the cost.

---

## 7. Complete dungeon templates

### Template A — the natural cave dungeon (ecology, not design)

**What it is:** a cave system that *became* a dungeon — no core, no
master, just ecology. The reusable point: a dungeon doesn't need a
villain to be a machine.

**Render-line:** "a sinkhole in scrubby hillside swallowing
daylight — a limestone gallery terracing down through bat-dusk into
running-water dark, side-vents breathing cold, pools holding
bone-glints, and at the bottom a river-chamber no sun has ever
reached."

**Shape:** a river-cut limestone system — sinkhole mouth, a main
gallery that descends in terraces, side-vents and chimneys, a flooded
lower level, a deep chamber that's the "bottom." 4–6 effective floors
by terrace.

**Room map:**
- **Mouth/entrance:** the daylight zone — a sinkhole or cliff-mouth;
  bat-guano floor, the first lair (cave crickets, bats, the
  opportunists that live on the edge).
- **Upper terraces (floors 1–2):** goblin/kobold warrens — creatures
  that claimed the upper cave; lairs in side-alcoves, trap-corridors
  where the floor is false or the ceiling is weak, a flooded gallery
  that's a natural hazard-room.
- **Mid-cave (floors 3–4):** the real predators — a cave-lair apex
  (a wyrm, a colony of something worse); the treasure that washed
  down or was dragged here — bones and old coins in the pools.
- **The deep chamber (bottom):** the spring or the underground river —
  the water source that feeds everything; the "core" is the ecology
  itself — kill the apex and the cave repopulates with what comes next.

**Ecology:** it runs itself — creatures move in, get eaten or hold a
territory, the hierarchy settles. Clearing it creates a vacancy that
something else claims. The dungeon's "budget" is the food chain:
the surface feeds the mouth, the mouth feeds the deep.

**Loot:** washed-down and dragged-in — a flood washes surface goods
into the pools; predators accumulate kills. The treasure is *earned
by the cave's history*, not placed.

**Delver behavior it exploits:** the false promise of the dry upper
caves; the flooded level that drowns the torch-lit; the climb that
eats rope and time.

**Hooks:** the cave that repopulated with something worse after it
was cleared; the flood that changed the dungeon mid-delve; the
delvers who mapped it — and the map that's a season out of date.

---

### Template B — the ruined-fort dungeon (built, then grown)

**What it is:** a fort, keep, or citadel that fell and was colonized —
the shell is architecture, the dungeon is what moved into it. The
most fiction-friendly dungeon: history you can read.

**Render-line:** "a dead castle still standing — gate-arch choked
with its own fallen masonry, a bailey of rubble grown over with
occupiers' lean-tos and one fire-pit, the keep's windows shuttered
by hands that didn't build them; from the road a ruin, from inside
a trap — the fort's defenses now aimed inward."

**Shape:** the fort's own plan — gatehouse, bailey, keep, cellars,
well — colonized downward. The walls still stand; the interior is
the dungeon.

**Room map:**
- **Gatehouse:** the choke — a collapsed or held gate; the first
  fight happens in the murder-holes of a building that was built to
  be one.
- **Bailey:** the open ground — now a warren; rubble, huts of the
  occupiers, the gallows or the fire-pit. Delvers cross open ground
  under the wall-walks.
- **Keep (upper):** the lair-floors — the hall is a nest, the solar a
  den; the keep's cross-wall still divides it into two problems.
- **Keep (cellar):** the deep — the well, the crypt, the dungeon-pit
  that became the boss-lair; the fort's own foundations are the
  dungeon's bottom.
- **The walls themselves:** the dungeon's edge — wall-walks and towers
  are the occupiers' high ground; the fort's defenses now point
  *inward*.

**Ecology:** the ruin was claimed by whoever could hold it — a bandit
band, a monster tribe, a cult. The architecture *is* the dungeon's
design: every murder-hole, stair, and murder-sight was built for
this, just not by the current owners.

**Loot:** the fort's own stores — the armory, the treasury, the
lord's hoard that never left; plus what the occupiers dragged in.
The ruin's treasure is its *fall* — a fort that fell fast has its
vault intact.

**Delver behavior it exploits:** the assumption that it's "just" a
ruin; the walls that funnel you; the cellar that isn't on any map
because the fort's fall predates the maps.

**Hooks:** the keep's cross-wall as the dungeon's second line — the
fight that has to happen twice; the well that's the only water and
it's in the boss's room; the fort's original garrison's bones — and
what they were holding when it fell.

---

### Template C — the puzzle tomb (designed to be solved)

**What it is:** a tomb, vault, or sealed structure built *as* a
puzzle — the dungeon's point isn't ecology, it's a test. The dungeon
as lock.

**Render-line:** "a lintel-carved stone door in a hillside or
vault-face — warning-script over the jamb, and behind it a corridor
of mechanism-rooms (lever-gates, weight-floors, a door that wants a
word), ending in a burial chamber where a sarcophagus waits on a
dais in light nobody lit."

**Shape:** a designed interior — a sequence of chambers that must be
passed in order; the architecture is the mechanism.

**Room map:**
- **Antechamber:** the door and the warning — the tomb's statement
  of intent; often the first trap or the first riddle.
- **The sequence rooms:** 3–7 chambers, each a lock — a lever room, a
  weight-puzzle, a riddle-gate, a room that must be crossed in a
  pattern; each solved opens the next.
- **The decoy/bait rooms:** the treasure that isn't the tomb's real
  heart — a false vault, a guardian's hoard; the tomb's misdirection.
- **The guard:** the tomb's keeper — a construct, a bound guardian, an
  undead that wakes on the violation of sequence.
- **The burial chamber:** the heart — the sarcophagus, the real hoard,
  the thing the tomb was built to hold; the final lock is the room
  itself.

**Ecology:** none — or rather, the ecology is *maintenance*: a sealed
tomb has no food chain; its guardians are constructs, undead, or
wards that don't eat. A puzzle tomb's population is its *design*, not
its biology.

**Loot:** the tomb's own treasure — buried wealth, the grave-goods,
the thing interred with the dead; the loot is *earned by solving*,
and the tomb's cruelty is that solving is also *opening* — the loot
is the lock's reward and its consequence.

**Delver behavior it exploits:** the assumption that the solution is
the point — that the tomb *wants* to be solved (some do; that's
worse); the solver who reads the puzzle and misses that the tomb
reads *them*; the party that solves the lock and can't handle what's
behind it.

**Hooks:** the tomb that resets — solve it wrong and it re-locks with
you inside; the decoy hoard that emptied the real one onto the wrong
heads; the puzzle that's a *prayer* — solving it correctly is also
performing the rite.

---

### Template D — the living/growing dungeon (the core-dungeon proper)

**What it is:** a dungeon that is *alive* — a core that grows, learns,
spends, and remembers. The dungeon-core genre made literal. The
dungeon as character.

**Render-line:** "worked-stone rooms too clean for a cave — floors
that smell of different tenants, a stair that isn't where last
week's party mapped it, wall-seams still bright where the dungeon
grew overnight; and deepest, a seamless chamber holding one
skull-sized glow the whole building leans toward."

**Shape:** whatever the core chooses — it *builds* its floors, shifts
its walls, relocates its stairs. The shape is the strategy: a core
that's been raided redesigns.

**Room map (the core's build-order):**
- **Core room:** the heart — deepest or highest, defended absolutely;
  the kill-switch.
- **Spawn floors:** budgeted populations — each floor a theme and a
  price; the core's standing army.
- **Production floors:** the hatchery, the workshop, the treasure
  room — the dungeon's economy made architecture.
- **Defense floors:** trap-corridors, arenas, the boss-floor before
  the core — the core's quality control.
- **The mouth:** the entrance the core *designed* — a lure, a funnel,
  a first impression; the core chooses what its dungeon looks like
  from the outside.

**Ecology (the DP economy):** the core spends points to build rooms,
summon creatures, set traps; it earns from ambient mana and from
intruders — and the rates make the dungeon *want* to be raided
(Lazy Dungeon Master: an intruder's worth doubles if trapped,
triples if jailed — the dungeon profits most from *not killing*).
The core is a farmer of adventurers.

**Scaling:** the core reads its delvers and counters them — it
summons the counter, not the mob; it *learns* the party that keeps
coming. A living dungeon that loses floor 1 doesn't grieve — it
*redesigns* floor 1.

**Loot:** planted deliberately — the core stocks treasure to keep
delvers coming; the hoard is a business expense. Killing the core
wins the whole dungeon — the ultimate acquisition.

**Delver behavior it exploits:** the delvers' own predictability —
the party that maps it gets punished by a dungeon that moves; the
party that farms a floor starves the dungeon that needs them to go
deeper; the core that *lets you win* because a winning party tells
others and the dungeon eats the crowd.

**Hooks:** the core that negotiates — a dungeon that can be bargained
with is a dungeon that wants something; the named lieutenant who
*chose* to serve; the dungeon that grew around something it can't
digest; the core that is a prisoner — a dungeon built by someone
else's will, keeping a core that wants out.

---

### Template E — the drowned/flooded dungeon (terrain as the boss)

**What it is:** a mine, cistern, sunken temple, or drowned quarter —
a dungeon where the *water* is the mechanic. The reusable point:
terrain that changes the rules.

**Render-line:** "a shaft-mouth dropping into black water — a
ladder down to a drowned landing, galleries linked by flooded runs
you swim in the dark, air-pockets marked by old soot-scars on the
ceiling, and below breath-range the deep rooms holding everything
that ever sank."

**Shape:** vertical shafts and horizontal galleries, flooded at
depth; the waterline is the dungeon's floor-plan — above it air and
light, below it breath and dark.

**Room map:**
- **The head:** the entry shaft or the flooded gate — the descent
  begins where the water starts.
- **Air-pocket galleries:** the usable floors — galleries above the
  waterline, connected by flooded passages; delvers move from pocket
  to pocket, breath by breath.
- **The flooded runs:** the transitions — passages you swim, in the
  dark, without light, without sound, without knowing the length;
  the dungeon's truest choke is a flooded corridor.
- **The deep galleries:** the drowned floors — fully flooded, only
  reachable by the prepared; the deepest loot is where no air goes.
- **The sump/bottom:** the drain — where everything settles; the
  dungeon's floor is where the water gave up.

**Ecology:** the water owns it — drowned undead, cave-fish predators,
the things that don't breathe; the air-pockets are the delvers'
territory and the water is the dungeon's.

**Loot:** the sunken — everything that sank; the deep galleries hold
what the flood took; the loot curve is a *depth* curve — the best
treasure is where the breath runs out.

**Delver behavior it exploits:** light doesn't carry underwater;
sound lies; breath is the countdown; the way back is a swim you
didn't plan.

**Hooks:** the air-pocket that's a lure; the flooded corridor that's
longer than it looks; the treasure in the deep gallery that cost the
last party their priest; the water that's *rising*.

---

## The dungeon grammar in one table

| Room | Job | Reads as | Costs the delver |
|---|---|---|---|
| Lair | House the monsters | den, bones, smell | the fight you chose |
| Hatchery | Make the monsters | nursery, pantry | the respawn source |
| Trap corridor | Kill movement | false floor, darts | the corridor itself |
| Treasure room | Store bait/budget | the hoard | greed, the trap in it |
| Boss arena | The climax fight | pit, dais, throne | the gate to deeper |
| Safe room | Mercy or bait | rest, water | the trust you gave |
| Stair room | The valve | descent, retreat | the way in and out |
| Core room | The heart | the kill-switch | everything |

**The one rule:** a dungeon is a *budget that fights back* — rooms
cost, monsters cost, traps cost, and the dungeon pays for all of it
out of what it kills or farms. Give the reader *one economy* (DP,
ecology, attrition) and the dungeon becomes a system, not a backdrop.
