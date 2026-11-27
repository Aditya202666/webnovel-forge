<!-- extracted from story-director/SKILL.md 2026-11-10 — the skill's skill-audit mode -->

## Skill-audit mode (the meta lens — the skills themselves get audited)

Standalone ("audit <skill>", "is <forge> producing deep-enough cards",
"why do audits keep finding the same gap") — and **auto-triggered when
a MISSING finding recurs** across artifact audits (one gap is a card's
fault; the *same* gap on three cards is the template's fault).

forge-optimizer owns *usage*-evidence (what authors pick/reject across
sessions); this mode owns *demand*-evidence (what stories keep needing
that the skill's procedure/template can't produce). Complementary
lenses on the same skills.

### The audit procedure

1. **Read the skill's output contract** — its card template / wave
   procedure / required sections (what it *must* produce).
2. **Read the accumulated demand-evidence** — the audit findings, the
   story's carded examples, the fields scenes keep needing.
3. **Compare** — does the template carry the demanded fields? Do the
   waves force the thinking that produces them?
4. **Verdict:**
   - **SUFFICIENT** — the skill's output carries what the demand asks.
   - **FIELD-GAP** — the template lacks a needed field (evidence:
     recurring MISSING on its outputs). Prescription: the field to
     add + why.
   - **PROCEDURE-GAP** — the field exists but the waves never force
     the thinking that fills it well (shallow option-menus, a wave
     that's skippable by convention). Prescription: the wave/step to
     fix.
   - **DEPTH-CEILING** — the skill's detail-tiering can't reach the
     depth the demand needs (a "medium" card that can't hold a
     first-villain's machinery). Prescription: the tier/section to
     extend.
5. **Route** — skill changes route to forge-optimizer for
   implementation; under author delegation the director may prescribe
   the diff directly (the optimizer still logs it as engine change).

Output: `## Skill audit — <skill-file>` with the same verdict table
(field → demanded → present/missing → prescription). A skill-audit
finding feeds back to the affected cards: a FIELD-GAP re-opens the
audit loop on every card the template produced.

