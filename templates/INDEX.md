# Templates — engine-level register packs

Pre-built proven configurations — **shared, engine-owned, resolved
by reference** (author-ruled 2026-10-11). A novel adopts a template by
name; it does NOT copy it. If a novel's register output is off, the
template is what gets fleshed out — never a per-novel fork.

**Resolution model:** a novel's `story-bible/meta.md` carries a
`**Template:** <name>` row. When set, the style bundle resolves from
`webnovel-forge/templates/<name>/`:

| file | resolves from | why |
|------|---------------|-----|
| `style.md` | template | the register spec is shared |
| `work/tools/checks.conf` | template | mechanical gate config is shared |
| `work/tools/tics.conf` | template | tic rules are shared |
| `_register-card.md` | template (+ corpus dir at `webnovel-forge/<corpus>/`, cited in the card) | corpus spec is shared |
| `checker-config.md` | **novel-local** | binds per-novel voice fingerprints |
| `work/tools/checks.local.conf` / `tics.local.conf` | novel-local | novel deltas layer ON TOP of the base |

The novel's own `story-bible/style.md` becomes a pointer stub +
novel-delta rows only. Novels without a `Template:` row keep working —
the checker falls back to local `checks.conf`/`tics.conf` (legacy mode).

**Pointer-stub skeleton** (what an adopting novel's `story-bible/style.md`
should look like — keep it this thin):

```markdown
# style.md — pointer stub (template-resolved register)

The canonical style spec for this novel lives at
`../../webnovel-forge/templates/<name>/style.md` — load THAT file
for every style/register question. Corpus:
`../../webnovel-forge/<corpus dir>/`.
If the register output is off, flesh out THE TEMPLATE — not this file.

## Novel deltas
- <only what the template genericized away — MC name bindings,
  POV-owner notes, novel-specific texture>
```

`loads-used` rows declare template files as
`../../webnovel-forge/templates/<name>/<file>` (novel-root-relative).

**Spec-register vs corpus-register:** `kingdom-building-{atg,rop,pto}/`
are measured-corpus templates — `_register-card.md` names a real
corpus dir at engine root and the register-fidelity rule sits drafts
beside it. `progression-dark-fantasy/`, `progression-light/`,
`light-fantasy-kingdom-building/` are SPEC-register templates — their
`_register-card.md` documents "no corpus" and their `tics.conf` is
empty by design (the register is the style.md spec; the novel's tic
list lives in `tics.local.conf`). Both adopt by name identically.

| Template | Tags | Notes |
|----------|------|-------|
| `progression-dark-fantasy/` | progression fantasy, litRPG-lite, dark/gritty, first-person young MC, guild/rank systems, found-family | Distilled from a 33-chapter battle-hardened canon — all hard rules + restraint layer + voice/personality-spec wiring intact |
| `progression-light/` | progression fantasy, LitRPG-lite, light/adventure register, warm-baseline, found-family, humor | Same machinery as dark — warmth is the default register, darkness earns its scene. CJK markup (`「」`/`『』`) |
| `light-fantasy-kingdom-building/` | kingdom-building, progression fantasy, LitRPG-lite, light register, army-building, base/city growth, reincarnation-friendly, OP-MC | ASCII markup (`""` dialogue / `''` curly thoughts / `[…]` panels), contractions free, kingdom-ledger honesty + build-wins-land-on-people rules. Derived from the shipped ECBIHAS build — machinery proven, register pre-flight |
| `kingdom-building-rop/` | kingdom-building, progression fantasy, LitRPG-lite, Rise-of-Plants MTL register, OP-MC, reincarnation-friendly | The shipped ECBIHAS config preserved 2026-10-11 — rebuilt with the thorough deep-read `_register-card.md` (quoted thought-speech, NPC lectures, head-hopping, "had no choice but") — proven under 7 gated chapters |
| `kingdom-building-pto/` | kingdom-building, progression fantasy, LitRPG-lite, Praise-the-Orc deadpan register, OP-MC, reincarnation-friendly | The shipped ECBIHAS config preserved 2026-10-11 (pre-ATG-switch): PTO-complete-copy style + checker-config + checks.conf + tics.conf + thorough `_register-card.md` (asymmetric compression, sincerity, `……` channel, media-mosaic) |
| `kingdom-building-atg/` | kingdom-building, progression fantasy, LitRPG-lite, Against-the-Gods ornate theatrical register, OP-MC, reincarnation-friendly | The shipped ECBIHAS config as of 2026-10-11 — the author's FINAL pick after 3 corpus experiments: ATG-complete-copy style + checker-config starter + checks.conf + tics.conf + the 3,200-word `_register-card.md` (scene-paint protocol, dossier-dumps, chapter machinery, dialogue micro-texture). The live novel resolves from this dir |

## Adding a template

1. `templates/<name>/` with TEMPLATE.md (tags + what it carries) +
   the bundle files: style.md (MC-genericized), checks.conf,
   tics.conf, `_register-card.md`, checker-config.md (starter —
   novel-local file), meta.md (provenance).
2. Register it in the table above.
3. A template earns its place by surviving a shipped novel — don't
   template something that was never tested on-page.
4. Adopting novels set `**Template:** <name>` in meta.md and keep
   only deltas (`checks.local.conf`, `tics.local.conf`, pointer-stub
   style.md, full checker-config.md).
