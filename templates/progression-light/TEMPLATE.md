# Template: progression-light

**Fits:** progression fantasy / LitRPG in a *light* register — warm-baseline
worlds, adventure-forward pacing, humor that's allowed to be funny,
hope-as-strategy. The machinery is identical to `progression-dark-fantasy`
(cost rules, glimpse law, markup, gates) — the difference is register:
warmth is the default, darkness earns its scene.

## What you get

| File | Resolves | What it carries |
|------|----------|-----------------|
| `style.md` | template | The full rule machinery — friction, emotion craft, glimpse law, restraint layer. Same skeleton as the dark template; tone notes adjusted |
| `checker-config.md` | novel-local starter (copy + replace) | Markup + gate wiring |
| `checks.conf` | template (+ `checks.local.conf` deltas) | Armed mechanical gate |
| `meta.md` | provenance only — the novel writes its own carrying `**Template:**` | Genre/tone/promise skeleton tuned to the light register |

## How to adopt (by name — 2026-10-11 model)

1. Set `**Template:** progression-light` in the novel's `story-bible/meta.md`.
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

Same as dark otherwise: the light/dark split lives in `meta.md` tone lines
and how hard the grim gates lean — the rules don't change, the register
does.
