# systems-fantasy — the genre canon for heavy LitRPG / progression fantasy

Canon for the forge's target lane: very detailed, systemic, world-rich,
character-rich fantasy RPG serials. Authored from the engine's own
depth (`power-system-forge` wave bodies + `reference-library/
power-systems/`), the market evidence logged in `skills design/
work/novel-genre/runs/01`, and Sanderson canon. Where sources are
thin, say so — authored-not-researched is the honest label.

## 1. The reader contract

The genre sells two promises at once:

- **numbers-go-up** — visible, earned, scheduled advancement. The
  reader came for the delta, not the plateau. An arc where the
  power-state doesn't move is an arc that broke the contract.
- **consistent-system** — the rules are load-bearing furniture.
  LitRPG readers are hostile auditors: they recompute costs, notice
  cooldowns, remember caps. A stat asserted wrong on-page is not a
  typo to them — it's a breach. This is why the genre is the most
  arithmetic-checkable surface in fiction, and why the ledger layer
  (`progression.md` · `mechanics.md` · `system.md`) exists at all.

Everything below serves those two promises — including the craft
canon (attention, easy-language, coherence) which serves every book.

## 2. The Sanderson layer, operationalized

- **S1 — solutions only draw on *understood* mechanics.** A fix that
  fires from a rule the reader never saw = a cheat. Track
  reader-facing clarity per mechanic: `understood / hinted / hidden`
  (system.md field). Mid-crisis, only `understood` rows may resolve.
- **S2 — limitations > powers.** Design order is law: limit → cost →
  then power. An ability without a named cost has no limits; a spec
  without limits generates no plot. The limits are where the story
  lives.
- **S3 — expand before you add.** A new power *axis* lands ~once an
  arc at most; inside an arc, deepen. Every new mechanic needs its
  plant cite or it lands `UNPLANTED-MECHANIC`.

## 3. Advancement economics

- **Sources and sinks must both exist.** A currency that only accrues
  is inflation wearing armor; a currency that only drains is a
  treadmill. The economy table in `system.md` names both.
- **Cadence is a schedule, not a vibe.** Visible steps land on a
  designed interval (phase slots owe advancement beats the way they
  owe loop-beats — `plans/phase-NN.md` rows). Numbers going up late
  is a pacing defect, not a choice.
- **Spend-or-hold tension is the asset.** The reader's question
  "bank it or burn it" is engagement machinery — keep at least one
  scarce resource where holding and spending both defensible.
- **The treadmill is the death state.** Opposition that just "gets
  stronger" flattens the delta's meaning — escalation needs an axis
  (cost, scale, intimacy, irreversibility), not a bigger number.
- **Exploits are designed, legal, discoverable.** The MC's edge is a
  rule-legal asymmetry planted early enough to be found on-page —
  never a power the system forgot to forbid (that's a cheat, not an
  edge).

## 4. Render discipline — the genre's own failure

Stat content on-page is a **parse-cost spend** inside the formula
card's budget, not an exception to it.

- **Block vs inline is a declared convention** per novel (pins in
  `style.md`/`checker-config.md`): status screens, system messages,
  and stat sheets render as **blocks** — boxed, short-line, one datum
  per line — never as sentences. Inline numbers are for derived
  values inside action ("three essence left").
- **A block is a beat.** Panels land on tagged beats in the spec
  (`Displays` rows), like texture — never as free-standing dumps.
  ≤1 block per scene unless the scene IS the system-window beat.
- **Blocks carry deltas, not state-dumps.** The reader wants what
  changed. A full sheet re-display every level is number-soup; the
  delta rows are the content, the rest is furniture shown once.
- **Density dial is the budget.** Rich register ≈ 13–18w average;
  blocks don't count toward sentence-length caps but DO count
  toward the scene's parse budget — a block + a dense paragraph is
  a double-spend.
- **The world-check still applies.** Panels are interface furniture;
  the scene still needs ground the reader can picture. A chapter of
  pure interface is a dashboard, not a scene.

## 5. The failure taxonomy (the detectors' class list)

| class | the fault | detected by |
|---|---|---|
| `STAT-MISMATCH` | on-page stat/value contradicts `progression.md` | mechanics_check + VERIFY |
| `COST-MISMATCH` | a use spends ≠ `system.md`/`mechanics.md` cost | mechanics_check + VERIFY |
| `RULE-MISMATCH` | a stated rule contradicts the rulebook | mechanics_check + VERIFY |
| `UNPLANTED-MECHANIC` | new mechanic asserted on-page, no plant cite | VERIFY + planner NEW-CANON |
| `MOVED-WITHOUT-ROW` | a metric changed with no ledger delta | progress_check at sync |
| number-soup | blocks/numbers over the parse budget (§4) | counts.py + READ felt scan |
| unearned unlock | capability used pre-demonstration (S1) | VERIFY (reader-facing clarity) |
| economy break | a spend/accrue that breaks sources-sinks | mechanics_check + VERIFY |
| treadmill | escalation by bigger number only | architect escalation gate |
| infodump wall | exposition block over the texture budget | READ felt scan |

## 6. The world-rich layer (the "very detailed" promise)

The genre's detail isn't decoration — it's what the system does to
*living*. These are the mandatory canon rows (from the forge's own
wave bodies — they earned their keep):

- **The capability-leak law** — nobody walks around a puddle they can
  jump. Level shows in a thousand small choices: the route taken,
  the load carried, the cold ignored. Scenes where power exists but
  doesn't leak = the world's cheapest tell.
- **Status-display grammar** — who steps aside, who's believed, who
  pours first. Worlds read power without numbers; the grammar differs
  by tier, city, class.
- **Mimicry + folk-transmission** — children's games are how forms
  spread AND corrupt; the tale kids imitate ≠ the mechanic it grew
  from (rumour-geography: village vs market-town vs capital folk-
  models distort with distance, literacy, interest).
- **The band-economy** — what each level earns, spends, is priced
  at: upkeep tables, the price of a rite, a training, a loyalty.
- **The desire-market** — what makes a partner a catch at each
  level: power as dowry, physique, provision-capacity, lineage.

## 7. Subgenre rows (the umbrella)

| row | conventions | machinery delta |
|---|---|---|
| LitRPG / interface | panels, notifications, classes, stats-as-UI | blocks render convention mandatory; `system.md` UI section |
| progression fantasy | advancement-as-promise, no panels required | blocks optional; cadence rows still bind |
| cultivation / xianxia | realms, dao, insights, alchemy, sect politics | realm-tier taxonomy rows; alchemy/recipe specs |
| kingdom-builder | settlement-as-character, tech-tree, army ops | place/settlement DAGs + org-tracker weight up |
| dungeon-core | the dungeon IS a person | powered-structure specs; spawner mechanics |
| system-apocalypse | world gains a system mid-story | the system is *new* on-page — discovery paths everywhere |

Subgenre is a per-novel author pick inside the umbrella; the
machinery deltas are config rows, not architecture forks.

## 8. The comp shelf (the differentiation referent)

Read-count leaders on the genre's home shelf (measured RR data,
novel-genre run-01): *Beware of Chicken* (cultivation, 28.8M),
*Mother of Learning* (hard-magic consistency exemplar), *Defiance
of the Fall*, *He Who Fights With Monsters*, *Cradle* (progression
canon), *The Wandering Inn* (~10M+ words — the only genre that
actually produces 500–1000-ch books; straddles LitRPG-adjacent).
Differentiation claims in `premise.md` must name what this book
promises that the shelf doesn't — "like X but" is a starting row,
not a differentiator.

## 9. The boundary

This canon governs the SYSTEMS layer — what the engine owes the
genre. Prose-level genre quality (does the chapter *feel* like a
great LitRPG chapter) is the probe's + author's domain, not
checkable here — say so. The subgenre row is an author pick; the
machinery treats every row as one umbrella.
