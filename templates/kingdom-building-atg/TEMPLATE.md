# Template: kingdom-building-atg

**Tags:** kingdom-building, progression fantasy, LitRPG-lite,
Against-the-Gods register (ornate theatrical melodrama), OP-MC,
reincarnation-friendly, webnovel serial, warm-baseline

**Provenance:** The shipped `everyone-cultivates-blind-i-have-a-system`
configuration as of 2026-10-11 — after the author judged three corpus
experiments (RoP, PTO, ATG) and picked ATG as the final live style:
"this would be the final style for the novel — complete copy." The
register card was built through two full-corpus passes: a 7-chapter
manual deep-read plus a 4-agent sweep of all 40 chapters (~110
findings). style.md is genericized (MC-neutral); checker-config.md is
the STARTER copy — it resolves novel-local (it binds per-novel voice
fingerprints; the shipped Rowan rows remain as a worked example).

**What it carries:**

- **Against-the-Gods register, complete copy** — ornate theatrical
  melodrama: ~20-word mean sentences (periodic braids, concessive
  openings, participle tails), scene-paint-before-action protocol,
  dossier-dumps on named-character entry, bare interior-monologue
  paragraphs, didactic emotion (show-then-name), evaluative narrator
  with asides, mask-vs-heart contrast, reaction-beats, ellipsis
  trails + "……" speechless beats, question-volleys, emphasis-stacks,
  laughter typology, corpus connector family, chapter machinery
  (continuation-openers, five cliffhanger shapes, gaze-convergence
  pans, double-statement logic, structural recap), complexion/heart/
  tremble body-vocab, sensation-first power render.
  Corpus + thorough `_register-card.md` live at
  `webnovel-forge/against the gods/` — the card is included here.
- **Full craft layer** — emotional-craft rules, friction/voice rules,
  life-glimpses, direction/progression ledgers, kingdom-ledger
  honesty, discover-first mechanics (inherited shape from the shipped
  novel's files).
- **Mechanical gate presets** — checks.conf + tics.conf tuned to the
  corpus fingerprint (connector floor ≥3, exclamation ≥3/1k,
  question ≥2/1k, ellipsis ≥8/1k, dialogue ≥15%, mean-length ≥12w,
  em-dash ≤5/1k, no thought-marks, aphorism/antithesis caps,
  corpus-cite pool at `against the gods/`).

**Adopting this template:**

1. Set `**Template:** kingdom-building-atg` in the novel's
   `story-bible/meta.md`.
2. The register bundle resolves engine-side automatically:
   `style.md`, `checks.conf`, `tics.conf`, `_register-card.md` all
   load from this directory — do NOT copy them into the novel.
3. Copy `checker-config.md` → `story-bible/checker-config.md` and
   replace the character-voice sections (the shipped rows are a
   worked example).
4. Put novel-specific register deltas in `story-bible/style.md`
   (which becomes a pointer stub + delta rows only) and mechanical
   overrides in `work/tools/checks.local.conf` /
   `tics.local.conf` — those layer ON TOP of this template.
5. If a novel's register output is off, flesh out THIS template —
   do not fork it. The template is the single source of truth.
