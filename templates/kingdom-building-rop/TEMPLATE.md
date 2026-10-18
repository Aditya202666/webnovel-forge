# Template: kingdom-building-rop

**Tags:** kingdom-building, progression fantasy, LitRPG-lite,
Rise-of-Plants MTL register, OP-MC, reincarnation-friendly,
webnovel serial, warm-baseline

**Provenance:** The shipped `everyone-cultivates-blind-i-have-a-system`
configuration as it stood at ch-007 — style.md + checker-config.md +
checks.conf + tics.conf + meta.md, proven under 7 gated chapters
(ch-007: 93/100). Rebuilt 2026-10-11 with a *thorough* register card —
the first version of this template carried the config but a thin card.

**What it carries:**

- **Rise-of-Plants register, complete copy** — bouncy MTL
  plain-telling: ~13.3-word mean sentences (compound additive,
  comma splices), interiority as QUOTED thought-speech ("How did
  I cross over?") + talking-to-objects + "thought X in his heart"
  tags, first/third-person leakage as texture, deduction chains
  ("Thinking of this…" "finally figured it out"), NPC-lecture
  exposition in quotes, free head-hopping into antagonists,
  "had no choice but" hapless-MC signature, "with a firm face"
  manner tags, slapstick + self-talk-curse comedy, slow mundane
  procedural detail, connectors "However / Suddenly / Unexpectedly /
  For some reason / By the way / After all / As a result".
  Corpus + thorough `_register-card.md` live at
  `webnovel-forge/rise of plants/` — the card is included here.
- **Full craft layer** — 23 emotional-craft rules, 10 friction/voice
  rules, life-glimpses, direction/progression ledgers, kingdom-
  ledger honesty, discover-first mechanics.
- **Author-locked directives** — story-canon for THAT novel; strip
  or re-derive for a new book.
- **Known trap this pack documents:** register drift to aphorism-
  compression + metonymy-organ narration ("the lanes priced it").
  ch-007's score.md D2 block is the evidence.

**Use (adopt-by-name, 2026-10-11 model):**
1. Set `**Template:** kingdom-building-rop` in the novel's `story-bible/meta.md`.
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
