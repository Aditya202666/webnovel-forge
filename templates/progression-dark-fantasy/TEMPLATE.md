# Template: progression-dark-fantasy

**Fits:** progression fantasy, LitRPG-lite, dark/gritty urban fantasy,
first-person young MC, guild/courier/rank systems, found-family,
intrigue-over-combat plotting. Proven over 33 chapters + two audits.

## What you get

| File | Resolves | What it carries |
|------|----------|-----------------|
| `style.md` | template | All locked machinery: friction rules 1–10, emotion craft 1–32, glimpse law, direction rules, no-abstraction, vocabulary ceiling, action density, restraint layer (uninterpreted beats, motif budgets, synthesis caps) |
| `checker-config.md` | novel-local starter (copy + replace) | Markup conventions (`「」『』`), POV/register gates, voice-spec wiring, narration discipline, the mechanical-gate list |
| `checks.conf` | template (+ `checks.local.conf` deltas) | The armed mechanical gate — every audit tuned |
| `meta.md` | provenance only — the novel writes its own carrying `**Template:**` | Genre/tone/promise skeleton |

## How to adopt (by name — 2026-10-11 model)

1. Set `**Template:** progression-dark-fantasy` in the novel's `story-bible/meta.md`.
2. The register bundle resolves engine-side automatically:
   `style.md`, `checks.conf`, `tics.conf`, `_register-card.md` all
   load from this directory — do NOT copy them into the novel.
3. Copy `checker-config.md` → `story-bible/checker-config.md` and
   replace every `<placeholder>` — cast names, signature devices,
   register descriptions. It resolves novel-local by design.
4. Put novel-specific deltas in `story-bible/style.md` (pointer
   stub + `## Novel deltas` rows) and mechanical overrides in
   `work/tools/checks.local.conf` (`MAIN_POV`, `HEADER_TAG` arc map)
   / `tics.local.conf` — those layer ON TOP of this template.
5. `tics.conf` is empty by design — spec-register pack; the novel's
   tic list lives in `tics.local.conf` until the register earns a
   measured corpus.
6. If a novel's register output is off, flesh out THIS template —
   do not fork it.


## What the template deliberately does NOT carry

- Cast, world, plot — those are your novel's.
- The chapter-check.sh tuned script — `webnovel-forge/tools/`
  ships the canonical gate (template-resolving); bible-init copies
  it to `work/tools/`. Nothing per-template to install.
