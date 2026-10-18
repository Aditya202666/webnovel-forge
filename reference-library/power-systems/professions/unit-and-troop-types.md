# Unit and troop types — the base-builder's roster grammar

Source: *Overlord*/YGGDRASIL (POP monsters, mercenary summons, custom
NPCs on a level budget, the 5,000-goblin Horn of the Goblin General
army roster), *Age of Empires* series (counter triangles, hard vs. soft
counters, trash units, production buildings), *Total War* (formation
roles, morale/shock), dungeon-core LitRPG convention (spawner buildings,
per-hour mana upkeep, monster patterns/blueprints, respawn-on-death),
base-builder games (*They Are Billions*, *Clash of Clans*: supply caps,
training queues, garrison structures).

A troop roster is **a faction's character sheet**. It tells the reader
what the faction believes (cheap bodies vs. precious elites), what it
can afford (upkeep is economics wearing armor), and how it dies (every
roster has a missing slot that is also a vulnerability). The grammar:
eight battlefield slots × an economy of upkeep × a spawn mechanism —
then the roster *expresses* the faction so completely that seeing the
enemy's unit mix is reading its politics.

---

## The eight battlefield slots

Every roster fills some subset of these. A missing slot is a design
statement — the horde with no siege, the kingdom with no scouts.

| Slot | Role | Typical cost | Upkeep | Counters / dies to | Formation role |
|------|------|--------------|--------|--------------------|----------------|
| **Worker / production** | harvests, builds, repairs; the economy unit | cheapest; defenseless | food only | everything — dies if looked at | never fights; its survival IS the objective; raiders hunt these first |
| **Line infantry** | holds ground; the wall the army stands behind | cheap, spam-able | food + pay | ranged fire whittles it, cavalry shatters bad formations | front rank; shields up, spears out; wins by not breaking |
| **Ranged** | kills at distance; the damage dealers | medium | ammo supply is upkeep-in-disguise | cavalry charge, flanking, weather | rear ranks, walls, hills; needs a wall of infantry in front |
| **Cavalry / mobile** | speed, shock, pursuit; kills what's already losing | expensive (mount = second mouth) | mounts eat more than men; barding costs | spears/pikes planted, terrain, ranged volleys | flanks and reserve; the charge is a one-time ability |
| **Siege** | kills structures, not people | huge, slow, crewed | crew + transport + assembly time | anything fast reaching it; rain | arrives last, positioned first; forces the enemy to come out |
| **Support** | healers, engineers, sappers, scouts, musicians, priests, supply trains | medium, defenseless | salaries + specialty gear | targeted assassination; routed with the line | behind/inside the line; multiplies everyone else's numbers |
| **Elite** | wins the decisive fight; the named units | extreme; irreplaceable | prestige upkeep — armor, retainers, expectations | numbers, attrition, being needed in two places | the reserve; committed once, where the line is breaking |
| **Special / irregular** | assassins, spies, monsters, flyers, sappers, summoned oddities | unique | varies wildly | their counter is usually *known* — that's why they're special | off the map; wins the fight before/outside the battle |

**Render-line (the eight slots):** bent backs and baskets at the
rear (worker) · a shield-wall of drab levies, spears out (line) ·
the rear rank on the hill loosing volleys (ranged) · a bright wedge
of barded horse on the flank (cavalry) · timber towers taller than
the wall, ox-slow (siege) · the unarmored middle — banners, drums,
stretchers (support) · matched armor, closed faces, waiting in
reserve (elite) · and whatever shouldn't be there at all (special).

### The counter grammar (the rock-paper-scissors that isn't)

Two interlocking triangles, per the AoE convention:
- **Combat triangle**: spears/infantry > cavalry > archers > spears.
  (Cheap spears beat expensive horse because a braced point wall
  removes the charge — the genre's great equalizer and its great
  peasant-victory engine.)
- **Structure triangle**: siege > defenses > regular units > siege.
  (Towers kill soldiers, soldiers kill catapults, catapults kill
  towers.)

Then the two axes that keep it honest:
- **Hard counter** = bonus damage vs. a type (halberdier shredding
  cavalry). Legible, buildable, scoutable.
- **Soft counter** = no bonus, just kiting — archers beat armored
  infantry by refusing to be caught. Soft counters reward the better
  commander, which makes them the novelist's friend: a soft-counter
  win is a tactics scene, a hard-counter win is a shopping trip.
- **Morale** is the hidden stat: units rout before they die. Shock
  troops (cavalry charge, monsters, fire) attack morale, not HP — a
  broken line of veterans loses to a standing line of levies.
- **Anti-air** is the vertical axis: flyers invalidate walls and
  formations until you buy the counter (ballistae, archers, own
  flyers). The first flyer in a world without anti-air is a one-unit
  war crime.

---

## Upkeep — the economy wearing armor

**Render-line (upkeep on the march):** the supply column — grain
wagons, fodder sacks, the paymaster's chained chest, quiver-bundles
by the hundred; the army eats before it fights.

Armies in these systems are **subscription services**. Standard upkeep
currencies to mix:

- **Food** — every unit eats; cavalry eats double; siege crews eat and
  also need their engine maintained. Starving armies don't lose fights,
  they stop existing.
- **Pay** — mercenaries and professionals; unpaid units desert or
  worse, *stay* and change the battle's odds at the worst moment.
- **Mana / energy** — summons, golems, undead: per-unit hourly upkeep
  off the caster/core. The standard dungeon-core ledger:
  `Influence: N mana/hr + Monsters: N mana/hr` — units are line items
  in a maintenance budget, and the drama is watching the income line
  lose to the upkeep line.
- **Population cap** — houses/space/capacity; the roster is bounded by
  infrastructure, so *building* is recruiting.
- **Ammo & supply** — ranged units carry their defeat in the quiver;
  supply trains are a target, not a backdrop.

**Upkeep failure consequences** (pick per system): units despawn, starve
in place, go feral (summons revert to hostile wild monsters — the best
option), mutiny, or cannibalize the roster (undead don't starve; they
just stop obeying).

---

## Building-spawns-units mechanics

The production grammar. Four proven models — mix freely:

| Model | Mechanic | Cost | Drama |
|-------|----------|------|-------|
| **POP / auto-respawn** | fixed garrison respawns free on a timer; kill it and it comes back | zero per unit; hard-capped roster | the garrison that can't die — siege scenes become timers; "respawn wave in 6 hours" is a countdown clock |
| **Mercenary / summoned** | one-time payment per unit, arrives instantly | gold or mana lump sum | armies bought in an afternoon; the treasury-to-battlefield pipeline; bankrupt the lord, disband his army |
| **Custom / crafted** | units built from a **level budget** — distribute N total levels across your roster (YGGDRASIL convention: base grade sets the cap, e.g. 700 levels minimum base / 2750 for a conquered dungeon / 3000 for the nine world-tier bases) | the budget itself; expansions are precious | allocating the cap IS strategy: one 100-level guardian or ten 10-level ones; the Kingdom-of-Cats problem — spend your cap on aesthetics and defend nothing |
| **Spawner building** | a structure (den, barracks, brood-pit, monster lair) passively produces units up to a cap, each unit adding upkeep | building cost + per-unit/hour upkeep | spawners are targets — kill the den and the swarm stops; a spawner you can't feed is a liability producing mouths |

**Render-line (the four models):** a garrison shimmering back into
existence on its respawn timer / a hired column arriving by
lump-sum, contracts still wet / custom guardians ranked by level
like chessmen poured from one budget / a brood-pit steaming at the
compound's edge, dripping new units by the hour.

**Supporting mechanics** (all copy-ready):
- **Training/production queue** — units take time in the building; the
  queue is the strategic tempo. Interrupting a 3-day elite's training
  is sabotage. · **Render-line:** the barracks yard — recruits drilling
  in lines, a chalk-board of completion dates; the third day's slot
  someone's war is waiting on.
- **Cooldowns** — big summons and elite spawns tick on a timer
  (weekly boss respawn, one-use horns, ritual cooldowns). "The summon
  is on cooldown" paces a war like a mage's spells. · **Render-line:**
  the war-horn at the lord's belt that can only sound once a week —
  and everyone on the field knows when it last sounded.
- **Patterns/blueprints** — you can only spawn what you've recorded:
  killing a new monster type can *unlock* it as a spawnable pattern;
  designing your own costs research. Roster-building as crafting.
  · **Render-line:** a pattern-book of pressed monster-sketches; the
  new kill's silhouette being inked in — a corpse as a blueprint.
- **Garrison assignment** — units bound to a structure defend it but
  can't leave; the garrison cap vs. field-army tradeoff. ·
  **Render-line:** soldiers who stand at one gate forever — spears
  grounded, watch-fires lit; a wall of defenders the field army
  can't borrow.
- **Rally point** — where spawned units gather; a raided rally point
  is fresh units dying as they materialize. · **Render-line:** a
  marked muster-field shimmering with arrivals — fresh units
  materializing into a raider's ambush before their eyes adjust.
- **Rank-up inside the roster** — survivors of fights gain veterancy
  stripes ( AoE/Total War convention: chevron'd units fight noticeably
  better) — veterans are an *asset class*, which makes their loss a
  grief, not a number. · **Render-line:** chevrons painted on shield-
  edges — one stripe per survived battle; the three-chevron company
  holding where fresh units fold.

---

## Roster as faction identity — read the army, read the culture

- **Cheap bodies + no upkeep** = the horde that treats soldiers as
  weather. Loyalty is dominance, not pay. · **Render-line:** a brown
  flood of ragged bodies — no matched kit, no banners, numbers that
  make walls irrelevant.
- **Few units, enormous cost each** = the knightly kingdom where each
  soldier is a fortune in armor and a life's training — unbeatable in
  the field, unrecoverable in a war of attrition. · **Render-line:**
  a hundred caparisoned knights in heraldry — each helmet a fortune,
  each loss an estate.
- **No worker units** = a faction that doesn't build — raider economy;
  its "production" is taking yours. · **Render-line:** a war-band
  with no wagons of its own — it arrives riding what it stole,
  carrying nothing it made.
- **All support, no line** = a nation that wins wars with supply and
  engineering before the battle — or a necromancer whose line infantry
  is *recruited from the enemy's dead*. · **Render-line:** an army
  of engineers and clerks — pontoon bridges going up before the
  enemy arrives, the war won on the supply map.
- **One special slot dominating** = a faction built around a gimmick —
  every battle is the gimmick working or the gimmick found out.
  · **Render-line:** one odd shape in every enemy report — the
  thing their whole army is built around, drawn in the margin of
  every scout's sketch.

---

## Roster 1 — The Knightly Kingdom (heavy, proud, expensive)

Identity: **every soldier is an investment**. Wins field battles;
loses sieges of attrition; dies when peasants learn the spear wall.

| Unit | Slot | Cost/upkeep | Strengths | Dies to |
|------|------|-------------|-----------|---------|
| Levy spearmen | line | free-ish (corvée duty); fed from the lord's stores | numbers; braced, they stop cavalry cold | rout easily; arrows; being asked to advance |
| Men-at-arms | line (professional) | wages + mail | hold a shield wall all day; don't break | costs; attrition; mud |
| Longbowmen / crossbowmen | ranged | wages + arrows by the cartload | delete knights at range (the kingdom's own nightmare, fielded) | cavalry, rain (bowstrings), melee contact |
| Mounted knights | cavalry + elite fused | a knight = horse + armor + squire + years; the army's fortune | the charge — morale weapon; wins decisive moments | pike walls, boggy ground, volleys, cost-per-loss math |
| Siege train | siege | built on site; sappers + carpenters | takes walls nobody can storm | sorties burning the engines; the castle simply outlasting supplies |
| Priests, surgeons, sappers, scouts, wagon train | support | salaries | keep the host marching; siege engineers are the real siege | targeted; always first dead in a rout |
| Order knights / royal guard | elite | oath-bound; prestige upkeep | the unbreakable reserve; the king's argument | being needed everywhere; politics |
| Spymaster's agents / outriders | special | gold and secrets | win wars in taverns before fields | exposure; their own paymaster |

**Render-line (the roster):** drab levy-spearmen under the lord's
banner; grey-mailed men-at-arms in the shield line; crossbowmen in
buff jacks on the ridge; the knights a blaze of heraldry on barded
destriers; raw-timber siege frames creaking behind; robed priests
and surgeons at the wagons; the royal guard in matched white-and-
gilt, still uncommitted.
· **Signature visual:** the charge — a hundred fortunes in armor
hitting as one hammer.

**Drama hooks**: the levy harvest (peasants taken at planting season —
the army vs. the harvest), the knight's ransom economy (you capture
knights, not kill them — battlefield mercy as financial planning), the
order that answers to God not crown.

## Roster 2 — The Monster Horde (cheap, hungry, bred)

Identity: **soldiers are weather**. No pay, no grief — upkeep is
*feeding them*, and feeding them is the war's purpose and its limit.

| Unit | Slot | Cost/upkeep | Strengths | Dies to |
|------|------|-------------|-----------|---------|
| Goblin rabble | line/trash | nearly free; bred in pits; eat anything | numbers that make walls irrelevant | discipline — they swarm, they don't fight; rout and eat each other |
| Orc heavy infantry | line | meat, and lots of it | hit like cavalry on foot; don't feel fear the human way | outranged, outlasted; meat bill |
| Wolf-riders / beast cavalry | cavalry | the wolves eat too | flank, raid, run down routers | spears; their own hunger (a hungry wolf-rider is two enemies) |
| Harpy/winged swarms | special (air) | free-range | no walls exist; terror weapon | the first ballista; storms |
| Ogres/trolls | siege-equivalent | eat like siege engines | living battering rams; siege that walks | fire, their own stupidity, concentrated elites |
| Shamans | support | status, not wages — shamans are nobility here | buffs, blood-magic, the horde's only artillery | assassination; doctrine gaps (a dead shaman unravels a front) |
| Alpha beast / warlord's personal monsters | elite | dominance, not upkeep | terror + decapitation immunity (the warlord IS the morale) | kill the alpha and the horde *is* the battle's loot — it fragments and eats itself |
| Spawn-pits / dens | production | territory + meat | constant replacement; kill a den to stop a front | they're the supply line — vulnerable, fixed, hungry |

**Render-line (the roster):** a screeching tide of small green bodies
in rags and looted iron; hulking orcs in patchwork plate; wolf-
riders loping the flanks; harpies overhead like a bad sky; ogres
walking siege in their own skins; bone-rattled shamans behind; the
warlord's monsters where the eye goes.
· **Signature visual:** the swarm eating its own dead between waves.

**Drama hooks**: the horde as a food pyramid (each rank eats the
rations of the rank below — rebellion is a dinner dispute), dominance
as command structure (kill the warlord, the horde holds an election
mid-battle), horde units as *recruitable* — the goblin that surrenders
becomes the strangest loyal unit in someone else's roster.

## Roster 3 — The Undead Legion (no morale, no pay, all upkeep is mana)

Identity: **the economy inverted** — units cost nothing to keep and
everything to make; every enemy corpse is recruitment. Wins wars of
attrition by definition. The roster's terror is that losing costs it
nothing and winning costs the enemy a recruiting pool.

| Unit | Slot | Cost/upkeep | Strengths | Dies to |
|------|------|-------------|-----------|---------|
| Skeleton soldiers | line | mana trickle or none; raised free from corpses | no morale, no sleep, no fear; perfect formation discipline forever | holy magic, blunt weapons (bones shatter), the caster's mana budget |
| Zombies/ghouls | line/fast-flank | corpse + upkeep | zombies hold ground by being unkillable-fast-enough; ghouls are the fast units that chase routers | fire; their smell is a logistical giveaway |
| Skeleton archers | ranged | upkeep | never flinch, never rout, shoot in darkness | melee contact — brittle |
| Wraiths/spirits | special (incorporeal) | higher upkeep or bound instead | walls and armor are gossip to them | magic, silver, priests — the counter is *knowledge*, not steel |
| Bone constructs / corpse-golems | siege | expensive assembly; big mana | siege engines that are also monsters; ramparts that walk | dispel; holy ground; the slowest thing on any field |
| Necromancers / liches | support + production fused | the army's brain; each one is both a priest and a barracks | raise replacements *mid-battle* from the field's dead — the only faction whose support unit manufactures line units | assassination — kill the necromancer and his whole section drops like cut marionettes |
| Death knights / vampire captains | elite | autonomy cost — these *think*, which means they can disagree | commander-grade units; terror aura | turning — the undead elite is the only unit that can defect |
| Corpse carts / ossuaries | production | — | field respawn; the necromancer's supply train IS reinforcements | burn the carts and the war becomes finite |

**Render-line (the roster):** ranked skeletons in dead men's harness,
jaws slack, shields locked — no faces, no flags; ghouls loping the
flank; archers drawing on a silent order; wraiths drifting through
the wall-line; a corpse-golem of fused bodies hauling a ram; the
necromancers in the rear with their hands up like conductors.
· **Signature visual:** a line that loses four hundred by dusk and
stands larger at dawn.

**Drama hooks**: the attrition arithmetic on-page ("we killed four
hundred; their line was larger at dawn"), the corpse logistics (a
battlefield is a warehouse to them — armies must burn their own dead),
holy ground as terrain, the elite's free will (a death knight who
remembers his oaths is a one-man faction).

## Bonus roster — The Summoned Army-in-a-Box (Overlord's Goblin Army convention)

Proof that a single roster line can carry a war: one magic item, one
activation, **5,000 goblins with a full combined-arms structure** —
this is a real roster from the source and the best single template for
"army arrives as one event":

- **Heavy infantry corps** — hoplites in full gear: the anvil.
  · **Render-line:** ranked goblins in bronze plate, spear-hedge
  forward, shields locked edge to edge.
- **Longbow archers** — organized volleys, not skirmish fire.
  · **Render-line:** green archers in ranked files loosing arrows
  in one darkening arc.
- **Beast riders** — cavalry screen and pursuit. · **Render-line:**
  goblins low on wolf-back, streaming wide on the flanks.
- **Paladins on white wolves** — heavy cavalry with a holy smell that
  terrifies other monsters. · **Render-line:** armored goblins on
  white wolves, lances couched, a faint clean aura the enemy's
  beasts shy from.
- **Magic support squad + magic artillery squad** — two *different*
  caster corps: buffs vs. bombardment — steal that split.
  · **Render-line:** two robed squads behind the line — one's hands
  glowing over friendly shields, the other's raining small working
  fire.
- **Medic corps + musician corps** — morale and recovery as *military
  units*, not background. · **Render-line:** drummers keeping the
  horde's step; stretcher-pairs pulling wounded goblins off the line.
- **Assassination squad** — the goblins nobody sees until officers die.
  · **Render-line:** grey-clad goblins gone from the roster — and
  the enemy's officers dying in their tents.
- **Red-cap honor guard (13)** — the elite, sized like bodyguards.
  · **Render-line:** thirteen goblins in crimson caps and blackened
  plate, standing where a king would stand.
- **Strategist** — a commander unit dressed like a legendary advisor;
  the army thinks, which is what makes 5,000 goblins an *army* and not
  a swarm. · **Render-line:** one calm goblin in advisor's robes at
  a map-table, horns of signals all around — the swarm's visible
  brain.

The lesson: **support corps are what make a horde legible as an
army**. Add medics, musicians, and a strategist to any roster and it
reads as civilization wearing monster skin.

---

## Quick-mix table — assemble a roster in one pass

Pick one per row, then decide what the gaps say:

| Axis | Options |
|------|---------|
| Core economy | pay / food / mana / dominance / faith |
| Spawn model | POP respawn / mercenary lump-sum / level-budget custom / spawner building |
| Signature slot | line (the wall faction) / ranged (the kite faction) / cavalry (the charge faction) / special (the gimmick faction) |
| Missing slot | the designed weakness — no siege, no scouts, no support |
| Veteran rule | chevrons survive / veterans become officers / veterans defect with their experience |
| Upkeep failure | despawn / starve / feral / mutiny / stop obeying |

Drama lives wherever the table leaks: the upkeep line outpacing income,
the elite slot committed too early, the missing slot discovered
mid-siege, the spawn building burning while its queue holds tomorrow's
army.
