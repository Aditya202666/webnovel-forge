# Forge-family skill audit — the scope-gap pattern

**Date:** 2026-11-09 · **Scope:** the six highest-traffic card-producing
skills (+4 skimmed) · **Defect class:** a producing skill verifies the
artifact *against itself* (internal consistency) but not against the
mechanical registries (name-collision, `Born:`, schema required-fields,
index-row landing) or external canon (mechanics-ledger, timeline,
narration-names) — or has no verification at all.

## Architecture recap (what verification exists on paper)

1. **In-skill battery/coherence pass at assembly** — internal
   consistency + design quality, in chat. Present in most skills (see
   tables).
2. **The director's creation audit** (`.devin/skills/story-director/
   SKILL.md` §The creation gate, ~line 1161) — flips `canon-pending` →
   LOCKED. Its checklist was: Blueprint Bar, Excellence Bar,
   fit-to-directive, battery recorded, `Waves run`, `Library refs`,
   index row. **No mechanical-registry rows** (no name-collision grep,
   no `Born:`-filled check, no template field-diff).
3. **`chapter-check.sh` `DOB_GATE`** (tools/chapter-check.sh:1592) —
   greps `story-bible/characters/*.md` for the string `Born:` — but only
   at *chapter-gate* time, i.e. a forged card's missing DOB detonates
   inside the *next unrelated chapter's* gate. Worse, it was
   string-presence only: the template placeholder `Born: [in-world
   year…]` **passed** the grep.
4. **`pipeline-integrity` H8** — checks a `**Battery:**` line *exists*
   on cards a chapter touches. Chapter-scoped; existence, not honesty;
   never fires at creation.

**Structural scope-gap found (the loop nobody closes):** every forge
writes `canon-pending` and *none* of the six hands the card to the
creation audit — the chaining sections offer unrelated next-steps
("next character's voice?", "plan a chapter?"). The audit fires "after
the forge locks" per story-director's auto-rule, but no skill invokes
it. A `canon-pending` card is fully consumable by chapters (index
shows the status; nothing blocks). Result: cards lock through waves,
are never audited, and the failure only surfaces downstream as a
chapter-gate FAIL on an artifact the chapter didn't create.

**Wave-boundedness (Q4 — global answer):** all skills are bounded —
every wave terminates on an author pick; battery-FAIL → re-wave is
author-mediated, not an auto-retry loop. Two "until the author says
enough" iterative waves exist (org-forge Wave 6 resources;
character-planner skill-kit sub-loop) — author-bounded by design, not
defects.

---

## 1. `.devin/skills/character-forge/SKILL.md` — WORST OFFENDER

Extracted 2026-11-09 in the god-file split — the split **dropped every
standard boilerplate block the sibling forges carry** and the file
ended at the card template with *no lock procedure at all*.

| Check | Verdict |
|---|---|
| (1) Any self-check post-lock? | **NONE.** File ended at the card template — no assemble, battery, lock, or write step |
| (2) Schema/required-fields mechanical check? | **NONE — and worse: no wave produces the required value.** Waves offer "Age range" but nothing derives `Born:`; the template carries the field, nothing fills or verifies it. Also missing from template-vs-mandate: no lock path stated anywhere (`story-bible/characters/<slug>.md` never named) |
| (3) Canon/registry check? | **NONE.** No name-collision step (the skill's own Wave 2 *mints names* — the canonical collision surface), no narration-names/glossary check, no mechanics-ledger, no index row step |
| (4) Unbounded waves? | Bounded — waves 1–4 + genre dims, author-picked |
| Load row in `_shared/load-index.md`? | **MISSING** — not in the §forges list, no row anywhere (drift bug vs the index's own amendment rule 4) |
| Standard headers (directive gate / image test / load pointer / index-row mandate)? | **ALL MISSING** — every sibling carries them |

**Fixes applied:**
- `SKILL.md:14-51` — restored the sibling header block (design doctrine,
  directive gate, reference library, image test, novel root, load
  canonical, index-row mandate).
- `SKILL.md:73-79` — Wave 2 name options now require a collision grep
  *before presentation*; Age range now pins an age with the `Born:` =
  calendar year − age derivation stated.
- `SKILL.md:330-372` — new **Assemble → Lock** section: in-chat
  assembly → §9 battery → mechanical lock-check (name-collision grep
  vs `index/characters.md`+`characters/`+`narration-names.md`+
  `glossary.md`; `Born:` *filled* not bracketed; template fields
  present; index row landed) → write path → registry seeds → handoff
  that **offers the creation audit first**.

---

## 2. `.devin/skills/voice-forge/SKILL.md` — strongest of the six

| Check | Verdict |
|---|---|
| (1) Self-check post-lock? | **YES, semantic** — cell-consistency gate (spec vs pinned tier×age matrix cell), register-map sanity, eye-dialect audit (`SKILL.md:158-168`). Real verification, vs the external voice-matrix — the only forge that checks against an outside artifact |
| (2) Schema/required-fields mechanical? | **NO** — "the block that lands" template (`SKILL.md:178-197`) defines ~15 required `- **field:**` rows but nothing diffs the written block against it; a spec missing `Never-words`, `Canonical lines` (≥5), or `Closest-voice guard` shipped clean |
| (3) Canon/registry check? | **PARTIAL-PASS** — Wave 0 loads shipped `work/chapters/*.txt` as evidence + closest-voice scan (collision-class, but voice not name). `Born:`-derived age-band is load-time; a card missing `Born:` degrades to the doubts-clause (soft catch). No name-collision need — it doesn't mint names |
| (4) Unbounded waves? | Bounded — waves 1–10, walk-on compression defined |
| Load receipt? | Load row exists (`load-index:517`); no `LOADED:`/`PRE-LOAD:` declaration required of the run — same gap family-wide |

**Fix applied:** `SKILL.md:169-177` — step 5 now greps the landed
block: every template field-row present+filled, ≥5 quoted canonical
lines in the novel's markup, `Never-words` = greppable tokens,
closest-voice guard names a member+separator. "A missing row is a
dropped wave — fix it, don't ship it."

---

## 3. `.devin/skills/ability-forge/SKILL.md`

| Check | Verdict |
|---|---|
| (1) Self-check post-lock? | **YES** — §3 Assemble & Confirm runs the design-requirements list + the ability battery (can't-do/counter/signature/headroom/first-law) + story-uses + risk. Internal-consistency class |
| (2) Schema/required-fields mechanical? | **NO — and the template itself was missing mandated fields.** §MANDATORY BANK SOURCING (`SKILL.md:318-322`) requires every `powers/abilities/*.md` card carry `**Bank source:**` + `**Bank rarity:**`; the `Discovery path:` field is mandated at `:102`. **None of the three were in the card template** — cards built from the template could never carry them; the promised "sync pass" to backfill is unnamed and unowned |
| (3) Canon/registry check? | **PARTIAL** — "check `powers/` first" at input (system-fit), cost-model conformity stated. But nothing verifies the *written card* against mechanics-ledger; no name-collision grep; index row mandated in header only |
| (4) Unbounded waves? | Bounded — wave orders 1–9 / 1–7 |

**Fixes applied:**
- `SKILL.md:232-238` — added `**Discovery path:**`, `**Bank source:**`,
  `**Bank rarity:**` to the card template.
- `SKILL.md:280-295` — **mechanical lock-check** added to §4:
  name-collision grep vs `index/powers.md`+`narration-names.md`+
  `glossary.md`; required-fields-filled (incl. the bank fields);
  index-row landed; **system-fit receipt** (cost/counterplay lines
  cite the locked-system rule they conform to).
- `SKILL.md:299` — §5 Handoff now offers the creation audit first.

---

## 4. `.devin/skills/org-forge/SKILL.md`

| Check | Verdict |
|---|---|
| (1) Self-check post-lock? | **YES — the best in-skill one** — "Assembly & Coherence Audit" (`SKILL.md:182-207`): strength↔resources, bases↔upkeep, power↔host-city, relations↔footprint, members↔hierarchy + designed-not-assembled battery. Internal-consistency done right |
| (2) Schema/required-fields mechanical? | **NO** — no field-diff on the written card |
| (3) Canon/registry check? | **PARTIAL** — "every named person/place/structure links to a real card" stated at `:204` but never operationalized (no link-resolution step); host-city link instructed but unverified; no name-collision grep; no narration-names |
| (4) Unbounded waves? | Bounded — Wave 6 is "until the author says enough" (author-bounded iterative, noted) |

**Fix applied:** `SKILL.md:209-227` — **mechanical lock-check** after
the lock line: name-collision grep (incl. insider name + abbreviations)
vs `index/organizations.md`+`narration-names.md`+`glossary.md`;
sub-entity links resolve to real files or lookahead rows; required
fields filled; index row landed; host-city back-link verified;
creation-audit offer.

---

## 5. `.devin/skills/location-forge/SKILL.md`

| Check | Verdict |
|---|---|
| (1) Self-check post-lock? | **NONE in-file** — the header doctrine names `place-design.md` §10 as "the assembly gate" and the card template carries a `**Battery:**` field, but **no step in the skill runs the battery** — the mandated gate existed only as a field waiting to be filled honestly. H8 checks the line exists, not that the battery ran |
| (2) Schema/required-fields mechanical? | **NO** — "no section is silently skipped" asserted in prose, never checked |
| (3) Canon/registry check? | **NONE** — Wave 8 "no orphan names" asserted, unverified; no collision grep; index row header-only |
| (4) Unbounded waves? | Bounded — waves 0–9 |

**Fix applied:** `SKILL.md:113-138` — new **Assemble → Lock** section:
§10 battery execution step → mechanical lock-check (name-collision
grep vs `index/locations.md`+`narration-names.md`+`glossary.md`;
who-holds-it names resolve; required fields + every `##` section
present; index row landed) → write path + parent-card/map links →
creation-audit offer.

---

## 6. `.devin/skills/backstory-forge/SKILL.md`

| Check | Verdict |
|---|---|
| (1) Self-check post-lock? | **YES, semantic** — the installation test (does the history produce the spec's machinery?), internal-tension check, spec-divergence handoff flag (`SKILL.md:100-115`) |
| (2) Schema/required-fields mechanical? | **NO** — landed-block fields never diffed |
| (3) Canon/registry check? | **PARTIAL** — Wave 0 loads card `Born:` + shipped evidence + era texture (canon-aware input, good). **But no era-math check:** key events are "pinned to an age" and nothing verifies `Born:`+age years sit inside timeline.md/calendar.md chronology — a wound-event dated after story-open ships silent. `index/backstories.md` row mandated in header, never stated in body |
| (4) Unbounded waves? | Bounded — waves 1–6 |

**Fix applied:** `SKILL.md:116-127` — new step 5 **mechanical
lock-check**: landed-block field diff + **era math** (each event's
`Born:`+age implied year checked against timeline/calendar chronology;
collisions surface in chat) + `index/backstories.md` row append.

---

## Skimmed — NOT audited (same pattern visible at a glance)

| Skill | Skim finding |
|---|---|
| `creature-forge` | Rich in-skill structure (batteries at A4/C4, Iconic Tests) and the family's **only** name-registry check — Part C inputs grep chapters+glossary for existing mentions (`:454`). **But Part B (individual specimens) escapes the whole system:** the B5 template (`:373-432`) has NO `canon-pending`/`Battery:`/`Waves run`/`Library refs` header, no index row, no audit path — and sentient individuals routed to `characters/` carry **no `Born:`** → guaranteed DOB_GATE fail at next chapter-check. *Proposed:* apply the standard card header + index row + `Born:` to the B5 template; extend the C1-mentions grep to Parts A/B |
| `item-forge` | Has §5.5 battery + §7 lock-order rule (delegated sub-forges block lock — good). Same gaps: no field-diff, no name-collision grep, no creation-audit handoff in chaining |
| `antagonist-forge` | Has §4.5 mandatory assemble+battery+lock and a Wave-0 roster-collision check (`:98` — pattern-collision, not name). Same gaps: no mechanical field/name checks, no audit handoff. Characters-type output → check whether its card lands `Born:`-able |
| `personality-forge` | Generativity hard-gate at lock (`:114` — the machine test) + completeness sweep — strongest lock of the skim set. Same gaps: landed-block field diff absent; no name/collision mechanics (writes into an existing card, so lower exposure) |

---

## Cross-cutting fixes applied

| Where | Fix |
|---|---|
| `.devin/skills/_shared/load-index.md:503` | §forges ALWAYS row now includes `narration-names.md` + `glossary.md` — the on-page name registries no forge loaded (a minted name colliding with a live term was invisible to the category index) |
| `.devin/skills/_shared/load-index.md:486-490, :525-529` | `character-forge` added to the forges list + its own additions row (`calendar.md` for the `Born:` math; `habits-and-tells`/`checker-config.md` seed targets) — the row was dropped in the god-file split (drift bug vs amendment rule 4) |
| `.devin/skills/story-director/SKILL.md:1186-1194` | Creation audit gains the **mechanical sweep** bullet: name+alias grep vs index/narration-names/glossary; `Born:` *filled* on `characters/` cards; template required-fields (incl. `Bank source:`/`Bank rarity:`/`Discovery path:`); power-cards' cost/counterplay resolve vs `mechanics-ledger.md` |
| `tools/chapter-check.sh:1592-1600` | `DOB_GATE` tightened: `grep -L "Born:"` → `grep -LiE "born:.*[0-9]"` — a template bracket or `Born: unknown/n/a` now FAILs (the placeholder passed before). Selftest: 37/37 pass; the `Born: ~Y.390, est.` fixture still passes (has digits) |

## Proposed — deferred (bigger than small-mechanical)

1. **No forge invokes the creation audit.** Applied at six skill tails
   as an *offer*; the durable fix is a pipeline rule — the lock step
   files the card **to** the audit queue (e.g. a `lookahead.md` row
   `owner: story-director`), or the forge's last step returns to the
   director automatically. That's a flow change — author call.
2. **`canon-pending` is consumable.** Index rows expose status but
   nothing blocks a chapter touching an unaudited card. A
   `chapter-check.sh` gate (`PENDING_GATE`: every card the chapter
   cites resolves to LOCKED or declared-pending-with-reason) would
   close it — new gate, needs the author.
3. **Forge load receipts.** Chapters declare `PRE-LOAD:`; forges
   declare nothing — `pipeline-integrity` can't audit a forge's load
   depth. Proposed: a `FORGE-LOAD:` line per run + a
   pipeline-integrity hunt-row. Needs spec work.
4. **Deterministic card-check tool.** All the lock-checks above are
   greps a script could own — `tools/card-check.sh <card>` (template
   fields present+filled, name-collision vs the three registries,
   `Born:` filled on character cards, index row exists, links
   resolve). One script > six duplicated checklists; proposed because
   it's a new artifact + conf wiring.
5. **`mechanics-ledger` contradiction pass at forge-time.** The audit
   now requires cost/counterplay lines resolve against the ledger; a
   real contradiction-hunt (new entity breaks a locked rule —
   knowledge-walls, tier ceilings) is a subagent class, not a grep.
   Documented as the remaining canon-class gap; belongs in the
   creation audit's hostile layer.
6. **creature-forge Part B template** — apply the standard
   canon-pending/Battery/Waves-run header + index row + `Born:` for
   sentient individuals (proposed; Part B was skimmed-not-audited).
