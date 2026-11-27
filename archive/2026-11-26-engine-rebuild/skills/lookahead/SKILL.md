---
name: lookahead
description: >
  The far-horizon radar — maintains story-bible/lookahead.md: what later
  chapters/phases will need, what must be seeded now, open decisions with
  deadlines. Mandatory pre- and post-chapter. Use for "what's coming", "what do
  we need soon", "lookahead", "seed this for later".
---

> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready.

# Lookahead — the far-horizon radar
> **Load (canonical):** `.devin/skills/_shared/load-index.md` §`lookahead` (Trackers row: `lookahead.md`).

`story-bible/lookahead.md` is the novel's forward-looking tracker:
what later chapters/phases will need, what must be seeded NOW, open
decisions with deadlines, and chapter-range requirements.

A chapter that needs something not yet built is a gap this file was
supposed to catch — if it didn't, the file failed, and the skill's
job is to make failure impossible to miss.

## When to use it

- **Pre-chapter (mandatory):** read alongside chapter-pipeline and
  pending-ledger — the lookahead says what the NEXT chapters must
  seed, not just what this one owes.
- **Post-chapter (mandatory):** update it — statuses change
  (🟡 → ✅; 🔶 → locked/answered), deadlines get bumped or resolved,
  and **new rows get created** (see sync-time rule below).
- **Chapter-planner wave-0:** owed-beats load includes lookahead —
  what's approaching shapes what THIS chapter seeds.
- **Phase-planner (the handshake):** when a phase locks, its entity
  needs *generate* lookahead rows — this file is populated by phase
  docs, not hand-maintained from memory.
- **The director's cascade (the other writer — author-locked
  2026-10-16):** the story-director's `## Card implications`
  demands and phase-review materials manifest land as rows AT
  FILING TIME — the director prescribes the need, this file tracks
  it. A demand that lives only inside a brief has no deadline and
  no sweep: a dropped ball.

## Row schema

Every row carries:

```
| Entity/need | Type | Depth needed | Owner skill | Needed by (chapter) | Status | Notes |
```

- **Owner skill** (mandatory for buildables) — the forging skill that
  will build it (location-forge, ability-forge, org-forge...). A ❌
  row with no owner is a wish, not a plan.
- **Needed by** = the first chapter that will touch it — the row's
  *deadline*, not a suggestion.
- **Status:** ✅ exists/landed · 🟡 partial/thin · ❌ missing ·
  ⏳ in progress · 🔶 deferred (reason mandatory)

## The procedures

### Phase-start refresh (mandatory — consumes the just-locked phase doc)
1. Read the new phase's locked doc + the NEXT phase's outline +
   **the director's filed phase review + `materials-ledger.md`** —
   the review's entity audit IS the demand read; reconcile its
   rows, don't re-derive the scan from scratch (duplicate work and
   a drift source). Lookahead still runs **2 phases ahead**.
2. For every entity/lore/canon-lock the two phases need → write or
   update a row: type, depth, **owner skill**, **needed-by chapter**.
   Rows the review already audited open at its verdict's status
   (MISSING→❌ · THIN→🟡 · SUFFICIENT→✅) — the audit is the row's
   opening evidence, not a second opinion to re-run.
3. **Gap-scan:** any row still ❌/🟡 whose deadline is inside the
   current phase gets scheduled (owner + build chapter) or explicitly
   🔶-deferred with a reason. An unscheduled ❌ at phase-open = flag
   to the author, in the session log AND the health report.
4. Decision points raised NOW — never discovered at draft time.
5. **World-motion hard check (author-locked 2026-09-27):** verify the
   opening phase's doc carries `## World in Motion` with ≥2 non-MC
   threads, each with surface points. Zero/thin = **FAIL — the phase
   can't open** until its world moves (the inert-world rut class).
6. **Reader world-model deliveries (author-locked 2026-09-27):** the
   reader can't be blank 20 chapters deep — every phase must carry
   **worldbuilding-delivery rows**: what the reader LEARNS about the
   world this phase (a district walked, a tower's rank learned, how
   ranks/mints/professions work on-page) each with a delivery-chapter.
   The past-due sweep treats them like any row — a promised teaching-
   beat that never landed = FAIL at check-time. Downstream: the
   chapter's plan declares the delivery; consistency-check verifies the
   chapter actually rendered it.

### Post-chapter sync (mandatory)
5. Update statuses for rows this chapter touched.
6. **Past-due sweep:** any row whose needed-by chapter has passed
   while still ❌/🟡 = auto-flag — report in the chapter's writer-runlog.md
   (`lookahead: 1 past-due — <row>`) and escalate to the author.
7. **Row creation at sync:** a chapter that plants something it can't
   pay (a new name, an untested mechanism, an off-page promise) writes
   its own row — planted-but-unpayable needs enter the ledger here.

### Phase-end reconciliation (mandatory)
8. Every row gets a verdict: **used-as-planned / improvised /
   deferred / dropped / missed** — written into
   `## Reconciliation log` (expected vs actual + friction notes).
9. Friction feeds forge-optimizer + session log — this file is the
   input data for "what the forge needed that it didn't have."

## The discipline

- **✅ must be verifiable.** A row only closes when the landing can be
  checked — the card file exists, or a chapter summary shows it on-
  page. "I believe it's done" is not a status. **And since
  2026-10-09, "exists" means built under design doctrine:** every
  owner skill now loads its `reference-library/design/*` file and
  runs its designed-vs-assembled battery — a row whose card failed
  its battery is 🟡, not ✅, even if the file exists. **The battery
  verdict must be recorded on the card's `**Battery:**` line** — a
  card with no recorded verdict counts as battery-never-run = 🟡.
  *(Spec-forges exempt: personality-forge, voice-forge,
  relationship-forge, backstory-forge write specs inside character
  cards — they're verified by their own gates (generativity, cell
  gates), and the host character card carries the design battery.)*
- **POV/interlude roster** — any character slated for a cutaway or
  full interlude is flagged WITH a depth check: card + backstory at
  the required depth BEFORE the scene. A POV on a shallow card is a
  POV on air — caught at planning, not draft.
- **Overpreparedness doctrine (author-locked):** build one depth-tier
  deeper than the immediate need — a "low" need gets a med card.
  Overprepared > underprepared, always.
- **Flag, don't smudge:** uncertain/overlapping builds stay 🔶/TBD —
  surfaced, never hidden.
- **The file is a commitment device, not a wishlist.** If a row exists
  and its deadline passed silently, that's a process bug — say so in
  the log, don't quietly delete the row.
