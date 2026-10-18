# Template: light-fantasy-kingdom-building

**Tags:** kingdom-building, progression fantasy, LitRPG-lite, light
register, army-building, base/city growth, reincarnation-friendly,
OP-MC-friendly, first-person, webnovel serial

**What it carries (beyond the shared machinery):**

- **ASCII markup** — dialogue `"…"`, interiority `'…'` (curly single;
  straight `'` is apostrophe-only), System/panel output `[…]`,
  speaker tags `(Name)`, POV fences `***`. Copy-paste-safe for
  webnovel platforms; no exotic brackets.
- **Contractions free** — the MC voice is modern/webnovel-fluent:
  wit, pop-literacy, gamer-grammar allowed in interiority. Narration
  stays clean of references readers wouldn't share.
- **Reincarnated-MC logic (hard rule)** — a reborn/transported MC's
  *thinking* is the modern world, not just his diction: game-logic
  frames his mechanics (drop tables, unlock walls, builds), and his
  problem-solving invents from Earth (engineering, economics,
  agriculture, hygiene) — not the world's own precedent. Discovery
  lands as THRILL first — candy before cost; a cheat found is a grin
  found. Native solemnity about the MC's own edge = register drift.
- **Kingdom-ledger honesty (hard rule)** — growth shown must survive
  arithmetic: floors, yields, domain boosts, population math must
  agree with the numbers the bible carries. OP is fine; unearned is not.
- **Build-wins-land-on-people** — infrastructure is content, but every
  build beat gets a human witness; milestones land as changed days,
  not changed stats.
- **Progression cadence** — an advancement, floor opened, build
  completed, or clever win every 3–5 chapters.
- **Subtle-System friendly** — panel displays supported but capped;
  suits "the System is a quiet tool" designs.
- **Warm baseline** — humor is expected, levity cadence is a rule;
  darkness must earn its scene.

**Derived from:** the shipped ECBIHAS build (2026-10) — distilled from
the rebooted ghost-who-owns-towers canon mid-flight. Status: proven
machinery (checker stack, forge chain), pre-flight register — tune
the fingerprints as the first chapters land.

## How to adopt (by name — 2026-10-11 model)

1. Set `**Template:** light-fantasy-kingdom-building` in the novel's `story-bible/meta.md`.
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
