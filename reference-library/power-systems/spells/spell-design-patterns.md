# Spell design patterns — cost, cast, visual, counter, scaling grammar

Source: MMO/RTS spell-system design docs (cast time, global cooldown,
channeling with interrupt thresholds, charge systems, cooldown groups,
silence effects, HP/MP cost fields), *Overlord* (tiered magic 1st–10th +
super-tier, metamagic modifiers, summon duration rules), *Mushoku Tensei*
(aria/chant length as a tier marker, chantless casting as genius-signal),
*KonoSuba* (Explosion as the one-spell build), cultivation secret-arts
(blood/lifespan costs), MOBA ultimate-slot conventions (League/Dota).

A spell is a **sentence**: *subject* (who pays), *verb* (what it does),
*object* (what it hits), *signature* (how it looks/sounds), and *price*
(what it costs in which currency). Design means picking one value per
slot — then making sure the *counter* exists on somebody else's card.

---

## Slot 1 — Cost types (what the caster pays)

| Cost type | Mechanic | What it buys you as a writer |
|---|---|---|
| Mana pool | flat MP per cast | the default; enables "out of mana" scenes, mana-management tension |
| Stamina | physical-energy spells | melee-hybrid abilities; panting, trembling arms as the tell |
| HP / blood | self-damage to cast | dark flavor, desperation moves, "pays in body" |
| Lifespan / years | burns future | forbidden magic's signature price; the receipt arrives later |
| Cooldown | can't recast for N sec/min/days | pacing control; "it's on cooldown" is a legal weakness |
| Charges | N stored uses, regen per t | ammo-feel; rationing drama (last charge scenes) |
| Sacrifice | consumes item/creature/summon | reagent spells; "feed it a corpse" necromancy |
| Preparation | must be pre-loaded (spell slots, scrolls, wards) | planning arcs; spells as inventory |
| Upkeep | drains N mana/sec while active | sustained fields, summons, barriers; the tap that empties the pool |
| Position/opportunity | only under condition (behind target, while falling, after parry) | situational skills that reward setup play |

Rules of thumb: **one primary cost + one hidden cost** reads deepest
(mana + cooldown; blood + tomorrow's fever). A spell with no cost is a
trap the story has to punish. Scaling cost with effect — "pour more mana
in" — is the standard Overlord/Death Mage convention and lets one spell
serve weak and godly casters.
- **Render-line:** the price made visible — the caster paling mid-cast, coins of light leaving the hand, breath gone ragged


## Slot 2 — Cast modes (how it comes out)

| Mode | Mechanic | On-page read |
|---|---|---|
| Instant | trigger → effect | speed-merit; the reflex spell every combatant wants |
| Chant / aria | spoken formula; longer = stronger | the genre's rhyme economy — 3-syllable vs 30-syllable arias mark caster tier; *skipping* the aria (chantless casting) is the universal genius-signal |
| Ritual | circle, components, time, often multiple casters | plot-scale magic; interruptible = siege target |
| Channel / sustained | hold to maintain; interruptible | the beam, the barrier, the summoning gate; taking damage breaks it (damage-threshold interrupts are standard) |
| Cast time | fixed seconds of stillness | MMO-standard: caster rooted, cast bar visible, 0–3s window where a hit cancels |
| Triggered / conditional | pre-set, fires on condition | wards, contingencies, dead-man's-switch spells |
| Proxy | cast via scroll/wand/ally | decouples power from caster; lets the weak fire big magic |

The **cast-time/counter window** is the core combat beat: every spell
declares a moment where the caster is defenseless. Writing fight scenes =
managing those windows.
- **Render-line:** the casting shown on the body — a thrust gesture, a raised staff, a knelt channel, the chant's audible length marking the spell's size


## Slot 3 — Signature visuals (how readers recognize it)

A spell earns its name when the reader can see it before it's called.
- **Element → color canon**: fire = orange-red; ice/frost = pale cyan;
  lightning = violet-white (or gold); earth = brown-green; holy = gold or
  white-gold; death/necro = black edged in green or violet; space = silver
  or prismatic shimmer; water = deep blue; wind = pale green-white.
  Breaking canon deliberately (blue fire = hotter; black light = void)
  is a power flex.
- **Sound bank**: fire roars and crackles; ice snaps and sings like glass;
  lightning cracks-then-booms; holy hums like a choir's held note; death
  whispers or *absorbs* sound (the silent spell is scarier); earth grinds.
- **The caster's tell**: every signature spell needs a recognizable
  *pre-flight* — eyes flicker, rings glow, temperature drops, birds go
  quiet, hair lifts. The tell is what enemies learn to dodge and what
  allies learn to position around.
- **Aftermath signature**: what the spell leaves — glassed ground, frost
  bloom, ozone stink, drifting ash, silence that outlasts the boom.
- **Render-line:** the spell recognized before it's named — element-true color, the caster's pre-flight tell, the aftermath signature left on the ground


## Slot 4 — Counters and counterplay (every spell needs one)

Standard counter vocabulary:
- **Interrupt**: damage during cast/channel cancels (MMO-standard; the
  melee-vs-mage engine).
- **Silence**: blocks spellcasting for duration; the caster-killer debuff.
- **Dispel / purge**: strips buffs, kills summons (priests countering
  summoned armies is canonical).
- **Mana burn / drain**: turns the enemy's pool against them; each attack
  also burns mana (WC3 Spell Breaker model — mana burned = damage dealt).
- **Anti-magic zone / nullification**: area where spells die; the
  fortress-equalizer.
- **Element opposition**: water-douses-fire, light-vs-dark; the cheap
  counter — use it for texture, not plot solutions.
- **Steal/subvert**: reflect, redirect, *take the summon* (Control Magic
  model: pay ~half the target's HP in mana to steal it — expensive enough
  to stay fair).
- **Out-last it**: cooldowns and charges mean dodging the window *is* the
  counter — the enemy spent their one big cast.
- **Render-line:** the counter made visible — the cast-bar cut short, the summon unwoven, the spell dying inside a null-zone


## Slot 5 — Scaling patterns (how the same spell grows)

- **Tier × attribute**: damage = spell tier × INT (or equivalent); numbers
  inflate cleanly.
- **Variable injection**: one spell, pay what you dare — 10 mana lights a
  candle, 10,000 glass the field (Death Mage's Mana Bullet model).
- **Chant-length throttle**: same spell, longer aria = bigger yield;
  chantless casters trade power for speed.
- **Mastery milestones**: Lv.1 = one bolt; Lv.5 = three bolts or curved
  trajectory; Lv.10 = evolves into a named spell (see skill-taxonomies).
- **Metamagic modifiers** (Overlord-style): Maximize (full damage at ×cost),
  Widen (area↑), Extend/Triple/Delayed/Silent — bolt-on prefixes that make
  one base spell a whole kit.
- **Render-line:** growth made visible — one bolt becoming three, the aria shortening as mastery grows, the same spell larger at higher tier


## Slot 6 — Combo / fusion patterns

- **Sequential**: spell B empowered on targets hit by spell A
  (wet → conduct; oil → ignite). The party synergies: tank's taunt +
  AoE drop; controller's root + artillery.
- **Element fusion**: two casters combine → new element (fire+wind =
  scorch; water+lightning = storm). Signals coordinated opponents.
- **Same-caster fusion**: two skills merge into one (skill-fusion lineage
  — "Quick Learner + Fighting Experience → Innate Violence"). Costs both
  parents; births a named child.
- **Terrain combo**: spell + environment (Fireball in a flour mill;
  lightning in rain; earth-magic on a mountainside). The smart-caster
  discount.
- **Render-line:** the fusion made visible — two parents' elements braiding into a third thing, the wet target conducting the bolt


## Slot 7 — Forbidden / ultimate slots

The genre's agreed contract: **the biggest thing has the biggest lock.**
- **Super-tier / once-per-day**: Overlord's super-tier magic — cast once
  per day, unstoppable while casting, kingdom-erasing scale. The timer
  IS the plot device.
- **Blood/lifespan secret arts**: burn 10 years for 10 seconds of
  godhood; the taboo that marks desperate or doomed casters.
- **Single-use relics**: scroll/item-bound ultimates — power as inventory.
- **Forbidden by law, not mechanics**: spells that exist but mark the
  caster (necromancy, soul-magic, curses) — the cost is social/political.
- **Ultimate slot limits**: "one ultimate per caster" — signature-spell
  economies where the spell *is* the identity (KonoSuba's Explosion).
- **Render-line:** the forbidden price made visible — years leaving the face, a once-per-day window, the whole battlefield hearing the chant


---

## Standard spell card format

```
NAME        — school/element tag
Tier        — power grade on your ladder (e.g. 1st-tier, Epic, Heaven-rank)
Cost        — primary + secondary (mana, cooldown, charge, HP)
Cast        — mode + time (instant / 2s cast / 12-syllable chant / ritual)
Effect      — what it does, mechanically, in one breath
Signature   — look + sound + smell; the tell
Counter     — how it gets beaten, interrupted, or outlasted
Scaling     — what growth adds (more bolts, bigger radius, chant-skip)
Hook        — story use: when it shines, what it costs socially
```

## 15 copy-ready spell cards

### 1. Cinder Lance
- School: fire / projectile. Tier: 2nd-tier combat spell.
- Cost: 40 mana; 6s cooldown.
- Cast: 1.2s cast, one-handed thrust gesture.
- Effect: a compressed lance of white-core flame; pierces one target,
  carries on through to the second at half power.
- Signature: air ripples along the flight path; smells of scorched hair;
  ember-motes trail for a breath after.
- **Render-line:** a white-core lance of flame thrust from one hand — air rippling along the flight path, ember-motes trailing
- Counter: water-screen spells slake it to a spark; side-step beats it —
  it can't turn.
- Scaling: Lv.5 fires three in a spread; Lv.10 awakens to `Ashfall Lance`
  (leaves burning zones).
- Hook: the bread-and-butter duelist spell — shows a caster's refinement
  in the *thinness* of the lance.

### 2. Fathom's Grasp
- School: water / control. Tier: 3rd-tier.
- Cost: 90 mana + 10/sec upkeep while held.
- Cast: 4-syllable chant, both hands.
- Effect: water in a 5m radius animates into gripping arms; targets must
  overpower or spend a counter-spell to break.
- Signature: the smell of cold wells; silence — the arms make no splash.
- **Render-line:** the water itself standing up into gripping arms — silent, cold, closing on what stands in the radius
- Counter: no standing water = no spell; freeze the arms to shatter them.
- Scaling: radius and arm-count scale with injection; at Lv.8 the arms
  drag targets *under*.
- Hook: terrain-dependent — useless in a desert, terrifying on a riverbank.

### 3. Bell-Toll Ward
- School: holy / defense. Tier: 3rd-tier.
- Cost: 120 mana; 30s cooldown.
- Cast: 3s channel, kneeling.
- Effect: dome of ringing gold light; blocks physical and minor magic for
  10s or until it takes X damage.
- Signature: a single great bell-tone on cast; ward hums while held.
- **Render-line:** a dome of ringing gold light rising around the kneeling caster — one great bell-tone on cast, a hum while it holds
- Counter: siege-scale hits break it in one; dispel ends the hum early;
  channeling caster is helpless — interrupt is the real counter.
- Scaling: duration and hardness scale; Lv.10 resonates — reflects a
  fraction back.
- Hook: the priestly "hold the line" spell; the kneel is a character beat.

### 4. Grave Toll
- School: death / debuff. Tier: 4th-tier.
- Cost: 60 mana + the caster's own heartbeat skips once per cast.
- Cast: whispered name + pointed finger (instant once named).
- Effect: target's Stamina drains steadily for 30s; wounds reopen at
  the toll of each unseen bell.
- Signature: victims hear a bell nobody else does; caster's lips move
  without sound.
- **Render-line:** the caster's lips moving without sound — the victim alone hearing a bell nobody else does, stamina draining at each toll
- Counter: holy cleansing, killing the caster ends it; Silence prevents
  the whisper.
- Scaling: each level adds a toll per second or extends duration.
- Hook: assassination magic — no light, no blast; the target just tires.

### 5. Storm Shepherd
- School: lightning / terrain. Tier: 5th-tier.
- Cost: 200 mana; 1-charge per hour.
- Cast: 10-syllable aria, staff raised.
- Effect: calls a bolt storm onto a marked zone for 12s; bolts seek
  metal and flesh alike.
- Signature: hair lifts beforehand; ozone stench; thunder follows light
  by a heartbeat — veterans dodge on the flash.
- **Render-line:** hair lifting beforehand, ozone stench, then bolts hammering the marked zone — thunder arriving a heartbeat after the light
- Counter: grounding rods/earth-mages drain the charge; leave metal and
  go low.
- Scaling: bolt count per second scales; chant-skip halves bolt count.
- Hook: area denial that punishes armor — knights are antennas.

### 6. Velvet Silence
- School: sound/mental / control. Tier: 2nd-tier utility.
- Cost: 50 mana; 20s cooldown.
- Cast: instant, finger to lips.
- Effect: 3m sphere of absolute silence for 15s — spells inside can't
  be chanted; alarms can't ring.
- Signature: sound *drops out* — the most unsettling effect is absence.
- **Render-line:** sound dropping out — a sphere where spells can't be chanted and alarms can't ring, absence itself the visible effect
- Counter: step out of the sphere; it also silences the caster's allies.
- Scaling: radius/duration; Lv.6 moves with the caster.
- Hook: the assassin's and the cheat's favorite — locks casters.

### 7. Ember Trail
- School: fire / movement. Tier: 1st-tier.
- Cost: 15 mana per blink-step.
- Cast: instant, on-move.
- Effect: a 4m dash leaving a fire-line that burns for 5s.
- Signature: streak of embers; the caster arrives slightly smoking.
- **Render-line:** a streak of embers — the caster arriving slightly smoking, a burning line left burning where they ran
- Counter: predictable landing points; the fire-line reveals the path.
- Scaling: distance per step; Lv.7 chains two steps per cast.
- Hook: mobility that doubles as zone-denial; cocky casters spam it into
  exhausted-mana deaths.

### 8. Chain-Marrow Exchange
- School: life / sacrifice heal. Tier: 3rd-tier.
- Cost: HP, not mana — transfers the caster's health to the target
  2:1 (pay 20 to heal 10).
- Cast: touch + 2s contact.
- Effect: closes wounds on another; can't self-heal.
- Signature: wounds knit with red-thread light; caster pales visibly.
- **Render-line:** red-thread light knitting the other's wounds while the caster visibly pales — health crossing bodies two-for-one
- Counter: interrupt the contact; poison on the caster poisons the heal.
- Scaling: ratio improves with mastery (1.5:1 at Lv.5).
- Hook: healers who pay in body — the scene writes itself when the medic
  is already wounded.

### 9. Rite of the Iron Gate (ritual)
- School: earth / fortification. Tier: 6th-tier ritual.
- Cost: 500 mana split across 3+ casters; salt, iron filings, an hour.
- Cast: ritual circle; all participants channel, interruptible.
- Effect: raises a wall of compacted stone-iron 20m long, siege-grade.
- Signature: ground groans for minutes before it erupts; dust-line rolls
  ahead of the rise.
- **Render-line:** the ground groaning for minutes, a dust-line rolling ahead — then twenty meters of compacted stone-iron erupting into a wall
- Counter: kill one caster — the circle collapses and the backlash stones
  the rest; sappers undermine it after.
- Scaling: more casters = longer/taller wall.
- Hook: army-scale magic; the enemy's job is to interrupt the choir.

### 10. Widow's Tithe
- School: death / summon. Tier: 4th-tier.
- Cost: a fresh corpse + 80 mana; the corpse is consumed.
- Cast: 5s channel over the body.
- Effect: animates the corpse as a bound revenant for 1 hour — retains
  the body's physical skills, none of its magic.
- Signature: the corpse stands *wrong* — joint-angles off by a degree;
  grave-dust smell.
- **Render-line:** the corpse standing wrong — joint-angles off by a degree, grave-dust smell, a bound revenant risen
- Counter: holy damage, dispel on the binding thread, decapitation.
- Scaling: duration and control-finesse scale; Lv.9 splits control to
  two bodies.
- Hook: the LN-standard necromancer workhorse — "every corpse is a
  recruit."

### 11. Counterweight
- School: force / counter-magic. Tier: 4th-tier.
- Cost: mana equal to the spell it eats; 45s cooldown.
- Cast: reflex-cast inside the enemy's cast window.
- Effect: seizes an incoming spell and adds its force to your next cast.
- Signature: the enemy's spell *stops mid-air*, inverts color, returns.
- **Render-line:** the incoming spell stopping mid-air, inverting color, returning — the enemy's own force added to the next cast
- Counter: bait it with a weak spell, then cast the real one during its
  cooldown; physical attacks ignore it entirely.
- Scaling: can eat higher tiers with mastery.
- Hook: duel-turning spell; veteran enemies fake casts to burn it.

### 12. Lantern of Held Breath
- School: air / stealth. Tier: 2nd-tier.
- Cost: 30 mana + 5/sec upkeep.
- Cast: held breath for the duration — talk and it drops.
- Effect: muffles the party's sound, scent, and scry-signature.
- Signature: sounds go cotton-dull; the party's lantern-flames burn
  unnaturally still.
- **Render-line:** sound going cotton-dull, lantern-flames burning unnaturally still — the party muffled while the caster holds breath
- Counter: the caster can't speak commands; physical contact breaks it;
  dogs track by body-heat anyway.
- Scaling: covers more allies at higher level.
- Hook: infiltration spells make quiet scenes *tense* — every sneeze is
  a failed save.

### 13. Heavens-Fall Stake
- School: earth / siege. Tier: 7th-tier.
- Cost: 400 mana; 24h cooldown.
- Cast: 30s chant — the whole battlefield hears it coming.
- Effect: a pillar of dense stone drops from altitude onto a marked
  point; fortress-breach scale.
- Signature: a second shadow grows on the target before it lands.
- **Render-line:** a second shadow growing on the target — then a pillar of dense stone dropping out of the sky onto the mark
- Counter: the chant is a public countdown — kill the caster, dispel
  the mark, or just *leave*; it can't hit moving targets.
- Scaling: pillar mass scales; chant-skip halves it to house-breach.
- Hook: the "why we fear mages" spell — and the reason casters die first.

### 14. Debt of the Ninth Year (forbidden)
- School: time/soul — forbidden. Tier: super-tier equivalent.
- Cost: nine years of the caster's remaining lifespan; once per life.
- Cast: recites the names of everyone the caster has outlived.
- Effect: for nine seconds the caster acts outside the flow — nine moves
  in the world's single breath.
- Signature: color drains from the world; witnesses remember nine
  overlapping afterimages.
- **Render-line:** color draining out of the world, nine overlapping afterimages — nine moves inside the world's single breath
- Counter: none mid-effect — the counter is *that it exists once*, and
  the caster is visibly older after.
- Scaling: doesn't scale — forbidden spells trade growth for legend.
- Hook: the endgame card; use it and the story must pay the receipt.

### 15. Embersworn Oath (fusion)
- School: fire + holy / combo. Tier: party-combo.
- Cost: both casters pay full; both must finish their chants within one
  breath of each other.
- Cast: paired aria — fire-priest and paladin interleave lines.
- Effect: sanctified flame that burns the marked foe and *heals allies
  it passes* — one wave, two effects.
- Signature: gold-edged fire; the smell of incense under the smoke.
- **Render-line:** gold-edged fire arcing between the paired chanters — sanctified flame that burns the foe and heals the allies it passes
- Counter: break the pairing — silence either voice and the fusion dies;
  the enemy's play is to force them apart.
- Scaling: sync improves with the pair's shared practice — a *relationship*
  stat in disguise.
- Hook: fusions telegraph bonds; two strangers can't pull it off, which
  is exactly why it works as a friendship milestone.

---

## Craft rules across traditions
- **A spell is never just damage.** Give every card a signature (sense),
  a cost (receipt), and a counter (door for the enemy). Three-line spells
  read like weapons; one-line spells read like filler.
- **Tier visibility**: whether you grade spells by number (1st–10th),
  rarity (Common→Mythic), or school-rank (Beginner→God), pick one axis and
  never mix two on the same card.
- **Cooldowns pace scenes**: long-cooldown spells create chapters that
  *wait*; the enemy's play is to bait them out.
- **The aria economy**: chant length = power is a free throttle — a caster
  mid-chant is a hostage situation. Chantless casting is the most
  legible prodigy signal in the genre; spend it on exactly one character.
- **Failures are content**: miscast, interrupted, reflected — a spell that
  never fails is a spell the reader stops watching.
