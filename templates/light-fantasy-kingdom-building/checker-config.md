# Checker Config — <novel title> (light fantasy kingdom-building)

> TEMPLATE — light-fantasy-kingdom-building. Replace `<...>`; the markup
> conventions below are what `work/tools/chapter-check.sh` measures —
> change them here, never in the script. Warm-baseline register: warmth
> beats are expected as defaults, not earned exceptions.

Conventions every checker loads before auditing a chapter. This file is the
canon the engine's generic skills reference — change rules here, not in skills.

## Markup

- **Dialogue:** `"…"` straight ASCII double quotes — REQUIRED for all
  spoken lines.
- **Interiority (direct thought/emphasis):** `'…'` CURLY single quotes
  (U+2018/U+2019). Straight `'` is reserved for apostrophes/possessives —
  never a thought-mark. Band 4–8 per chapter: every beat must reckon
  concretely; synthesis-type thoughts ≤1 and never stacked; the closing
  stretch carries ≤1 and the last line is never a synthesis.
- **Attribution:** natural prose — `"...," <Name> said, frowning.`
  Said-verbs + delivery beats; **no parenthetical `(Name)` tags
  anywhere.** Emotion travels through punctuation (`—` cuts, `…`
  hesitates) and the beat's body — never an emotion-label.
- **POV fences:** open `*** <Name>'s POV ***` (anonymous owners take a
  role-name, `*** the watcher's POV ***`); close bare `***`. Opens must
  equal closes.
- **Narration:** first-person present (`<MC>`). Past-tense narration
  anchors capped at ≤3; a `tense:memoir` marker documents a deliberate
  exception.
- **Panel displays:** `[ … ]` lines for System output — used sparingly;
  the System is a subtle tool, not a blaring HUD. (Delete for
  systems-free settings.)

## POV & Register

- **Primary POV:** `<MC>` — first person, `<register>` (define the
  register emotion-check enforces — e.g. genre-savvy: intelligent,
  self-aware, wry, warm underneath a wary surface; the wit is armor,
  not absence — a joke-everything chapter through real stakes = FAIL).
- **Glimpses (POV-switch scenes):** mandatory every 2–3 chapters, ≥3–4
  paragraphs, owner's own weather sourced from their Personality Spec —
  never MC-adjacent surveillance. "Meanwhile, <X> counted exits" ✓;
  "Meanwhile, <X> worried about <MC>" ✗. **Voice must differ audibly:**
  the owner's interiority shape per their `## Voice Spec` —
  MC-in-a-nametag = FAIL; `'…'` available but never owed.
- **Cast voltage:** NPC emotion reaches the reader through channels,
  not labels.
- **Age-registered emotion (hard gate):** every character emotes in the
  register their card pins (Born: + experience + goals + current state).
  Off-age or off-experience emotion = FAIL; muted supporting emotion =
  FLAG. (Mind-vs-body age gaps — reincarnation etc. — get their own
  pinned note here.)

## Voice Fingerprints

Canonical source: `## Voice Spec` blocks in `relationships/<name>.md`
(syntax band, grammar posture, vocabulary domain, never-words,
never-says, pressure-shift, signature moves, canonical lines,
interiority shape, closest-voice guard — built by voice-forge from the
card's `## Personality Spec`); falls back to
`characters/habits-and-tells.md` + card one-liners where no spec exists
yet. The checker's never-word gate greps each `Never-words:` list
against that speaker's attributed quotes (`"…," Name said` and
`Name said, "…"` both count) — a banned word in their own mouth = FAIL.
Reference fingerprints (two characters whose lines could swap = FLAG):

- `<Name>` — <one-line fingerprint; add as specs lock>

## Narration Discipline

- **Naming:** narration names registry in `story-bible/narration-names.md` —
  tag/card names never leak into narration.
- **Cadence:** `<signature-device>` — the recurring inner device (e.g.
  self-narration captions); cap ≤2/chapter; arrival formula never
  verbatim.
- **Vocabulary ceiling:** technical/literary register banned from
  narration; test: would `<MC>`'s mouth or a neighbor's say it? If
  neither, narration doesn't.
- **Contractions:** free — consistent, casual, character-driven.
  A formally-speaking character is a *choice*, not a default.
- **No-abstraction (hard):** zero named-emotion summaries, zero
  aphorism-enders, zero shape-of-a-feeling interiority; banned
  constructions: "the difference between", "the shape/ghost/weight of",
  comparison-to-abstraction ("just like how…").
- **Explanation density:** ≥6 why/because scaffolds per chapter, ≥3 per
  1k words — world-mechanics *why* stays mandatory; declared emotional
  *meaning* is a flag, not a scaffold.
- **Body density:** ≥12 visceral/body words per 1k words.
- **Kingdom-ledger:** shown growth (floors, yields, boosts, population)
  must reconcile with `progression-log.md` + `org-board.md`.

## Mechanical Gate

`work/tools/chapter-check.sh` — run on every draft before delivery; all
FAIL lines must be clean or explicitly justified in the compliance
report. Armed gates: dialogue-mark audit, tense anchors, interiority
floor, abstraction ban, fence parity, corruption family, vocab ceiling,
header tag, world-threads declaration, history-claims (.claims-ok),
action-compression (.beats-ok), loads-used, lookahead sweep, DOB gate,
calendar date-row, never-words, per-speaker quote stats + spec coverage.

## Checker Load List

Checkers load in addition to their own procedures: this file,
`characters/habits-and-tells.md`, `narration-names.md`, `style.md`,
`established-facts.md`, `calendar.md` + `timeline.md`,
`mechanics-ledger.md` (where the novel has a mechanics/system layer —
mechanism-claims audit against it per AGENTS.md rule 19; undiscovered
mechanics render as anomaly, never as fact),
`relationships/` (Voice Specs + unsaid edges for dialogue-check),
`characters/` `## Personality Spec` blocks (emotion/POV register),
`character-arcs.md` (register drift).

## Anchor (optional machinery — canon/craft/anchor-method.md)

- **Anchors:** `bible/anchor/manifest.md` — per-anchor id ·
  provenance · status (external|own|archive). No anchor dir → inert.
- **Fingerprint:** `bible/anchor/fingerprint.md` — derived rows
  (`anchor_check.py --derive`); the quantified layer.
- **Register card:** none shipped with this template — a novel may
  cite one; else fingerprint-only.
- **Echo class:** FAIL while any anchor `external`; FLAG once all
  `own`.
- **Conventions own markup** — anchors carry bands/densities, never
  quote-style/POV/tense.
