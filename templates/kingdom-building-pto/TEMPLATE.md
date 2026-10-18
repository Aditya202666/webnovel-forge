# Template: kingdom-building-pto

**Tags:** kingdom-building, progression fantasy, LitRPG-lite,
Praise-the-Orc deadpan register, OP-MC, reincarnation-friendly,
webnovel serial, warm-baseline

**Provenance:** The shipped `everyone-cultivates-blind-i-have-a-system`
configuration as it stood under the 2026-10-11 PTO restyle —
style.md + checker-config.md + checks.conf + tics.conf + meta.md
copied verbatim the same day the novel switched registers again to
Against the Gods. Live one day; replaced, not disproven.

**What it carries:**

- **Praise-the-Orc register, complete copy** — deadpan flat:
  ~7.5-word mean sentences (p99 ≈ 23), 1–2-sentence paragraphs,
  ~23% dialogue, flat named emotions stated once, free-indirect +
  rhetorical-question interiority, `'…'` remembered-voice, `……`
  silence-beats, "However / At that moment / Suddenly / Therefore /
  In fact / By the way" connectors, competence un-hyped, humor dry
  and situational. Corpus + thorough `_register-card.md` live at
  `webnovel-forge/praise the orc/` — the card is included here.
- **Book-level disposition copied too** — asymmetric compression
  (routine in one line, peaks expanded), dialogue-dominant scenes,
  functional description (one trait + one plain comparison),
  sincerity played straight, themes said out loud, other heads own
  `***` sections, exposition in flat blocks, bulletin-chatter,
  media-mosaic forms.
- **Full craft layer** — 23 emotional-craft rules, 10 friction/voice
  rules, life-glimpses, direction/progression ledgers, kingdom-
  ledger honesty, discover-first mechanics.
- **Named hunts** — BRAID-DENSITY (>2 finite verbs in narration),
  METONYMY-ORGAN subjects, EPIGRAM-POLISH (flat verdict legal,
  quotable verdict banned), ASYMMETRY-INVERSION, DESCRIPTION-
  PAINTING, IRONY-RESCUE.
- **Known trap:** the register is so quiet that author-fingers
  drift toward epigram — that's the drift family these hunts
  police.

**Use (adopt-by-name, 2026-10-11 model):**
1. Set `**Template:** kingdom-building-pto` in the novel's `story-bible/meta.md`.
2. The register bundle resolves engine-side automatically:
   `style.md`, `checks.conf`, `tics.conf`, `_register-card.md` all
   load from this directory — do NOT copy them into the novel.
3. Copy `checker-config.md` → `story-bible/checker-config.md` and
   replace the worked-example content (voice fingerprints,
   Author Directives) — those sections are ONE NOVEL'S CANON kept
   as a format example; strip or re-derive.
4. Put novel-specific register deltas in `story-bible/style.md`
   (which becomes a pointer stub + delta rows only) and mechanical
   overrides in `work/tools/checks.local.conf` /
   `tics.local.conf` — those layer ON TOP of this template.
5. If a novel's register output is off, flesh out THIS template —
   do not fork it. The template is the single source of truth.
Read the card FIRST — it's the fingerprint the config enforces.
