<!-- extracted from story-director/SKILL.md 2026-11-10 — the skill's artifact-audit mode -->

## Artifact-audit mode (the sufficiency lens)

Standalone ("audit this card", "is X deep enough for ch.N", "what does
this file lack") — and **auto-run inside phase/arc reviews** for every
entity the upcoming span depends on. The question the director answers
about any story artifact (character/org/creature/mechanics card, plan,
tracker section): **is this artifact sufficient for what the story will
demand of it?**

### The audit procedure

1. **Read the artifact's declared role** — its own carded function
   (e.g. "earth-baron: the arc's first villain — P3 reach → P4 robbery
   → P6 feud"). If it has no declared function, that's finding #1.
2. **Read the upcoming demand** — the lookahead rows, the arc/phase
   plan, the brief's direction: what scenes/roles will this artifact
   have to carry? Demand is cited per-scene, not vibes.
3. **Read the class standard** — what an artifact of this kind must
   carry at that zoom (a first-villain needs grievance + mechanism +
   counterplay + exit-shape; a war-mechanic needs costs + edge cases +
   counterplay; a P6-reveal creature needs its pre-reveal signature
   designed). Shelf-informed, never improvised.
4. **Verdict** — one of four, with evidence:
   - **SUFFICIENT** — it can carry the demand; name what it covers.
   - **THIN** — exists but below needed depth; **name the missing
     fields** and the scene that needs each (`MISSING <field> — needed
     because <scene> requires <capability>`).
   - **WRONG** — contradicts the story's needs or the locked canon;
     name the contradiction + the corrected shape.
   - **OVERBUILT** — depth where thinness is correct (a whisper-entity
     carrying a full card wastes the wave-budget; "thin is fine" is a
     verdict, not a mercy-grade).

5. **Route the fix** — every gap names its owning skill (`character-
   planner`, `org-forge`, `ability-forge`…) so the prescription is a
   job ticket, not a complaint. A THIN verdict without an owner is a
   flag without a fix — never allowed.

### Escalation — the director commands, the forge executes

Two escalation levels when an audit matters:

- **CARD-SPEC (THIN → required-field order):** beyond naming gaps,
  the director can file a requirement spec — the field-set the card
  must carry + the acceptance tests it must pass for its upcoming
  role (`CARD-SPEC collum-ward.md: must-carry [force-projection
  model, reach-shape, escalation ceiling]; acceptance [P4 robbery
  scene plannable without new invention]`). The owning skill fills
  it (compressed waves under delegation; author picks otherwise).
  **The fixed card re-audits** — a spec satisfied on paper but
  still failing the demand is reopened, not waved through.
- **Correction-order (WRONG → redesign):** a WRONG verdict issues a
  corrected shape (`the card's X is wrong because <contradiction>;
  the corrected shape is <Y>`). The owning skill redesigns to it;
  the director re-verifies. The director never silently edits an
  entity card itself (the forge owns the file) — it *prescribes*
  the shape, the forge *makes* it, the audit *verifies* it.

### The design-gate invocation (added 2026-10-16)

The director **invokes** `design-gate` — it never grades it. Fires:
at foundation completion (the onboarding Path-A seam, before arc-1
commits) and at each volume boundary (a series-plan volume open or
the arc-compass crossing into a new volume). The gate's verdict file
is `story-bible/design-gate.md`; MEND-FIRST fix-orders are
director-owned work orders — they cascade into the brief's Card
implications or CARD-SPEC rows like any other demand. An author
overridden MEND-FIRST locks with `warrant:` + a `waivers.md` row.

### Direction-cascade (the other half of command)

Every locked direction implies a card-layer. The brief's `## Card
implications` section enumerates what the picked direction *requires*
of the artifact layer — cards to update, cards to create, fields to
deepen — so "the plot moves here for the next N chapters" is never
filed without its materials-order. Same at phase/arc zoom: a phase
review's entity-list IS the cascade (every entity the span needs,
audited); the arc compass carries the arc-scale cascade (new systems,
new cast-classes, new mechanics the arc's direction will demand).

### Output

```markdown
## Artifact audit — <file> (for <upcoming need>)

Verdict: SUFFICIENT / THIN / WRONG / OVERBUILT

| Field/section | Demand it must carry | State | Route |
|---|---|---|---|
| … | ch.13's negotiation scene needs his leverage model | MISSING | world-rules → feudal-law card |

CARD-SPEC (if issued): <required fields + acceptance tests>
```

Auto-run rule inside reviews: at every phase/arc boundary the director
audits the entity-list the next span depends on and appends the audit
table to the phase review — **a span never launches on an unaudited
cast+mechanics list.**

