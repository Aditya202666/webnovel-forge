# anchor-method — a gold chapter as the register's reference

A "god chapter" (an author-picked exemplar) arms the register the way
the research proved exemplars work: **features, not phrases.** The
anchor teaches the hand its bands and densities; it never ships its
own sentences. Scope: narration voice + scene texture. Dialogue voices
stay with `## Voice Spec` blocks — an "anchor the dialogue" ask is a
re-scope, not a procedure here.

```
FEATURES, NOT PHRASES — THE ANCHOR TEACHES THE HAND, NEVER THE WORDS
```

## The layout (novel-local)

```
bible/anchor/
  manifest.md     ledger — one row per anchor: id · source file ·
                  provenance (work, translator, where-from) · status
                  (external | own | archive) · excerpt refs ·
                  fingerprint ref
  source/*.txt    raw reference text — the DRAFTER NEVER LOADS THESE;
                  the echo gate reads them; only excerpts reach a draft
  excerpts/<tag>.txt  ≤4 passages of 150–300w, tagged by purpose:
                  opening-voice · action-density · interiority-grain ·
                  texture — what a draft may actually see
  fingerprint.md  the QUANTIFIED layer — measured rows from
                  `anchor_check.py --derive`, cite-tagged [anchor:file]
```

The QUALITATIVE layer (named moves — scene-opening protocol, interiority
shape) is a register card, not a number: when the anchor's source has an
engine template pack (`templates/<name>/_register-card.md`), the
checker-config `## Anchor` section **cites it — never copies.** A novel
without a template card runs on fingerprint.md alone until its own
register card gets written.

## §1 Ingest — the author supplies, the machinery never fetches

The author drops `.txt` into `source/` and rows the manifest (id,
provenance, `status: external`). **No skill, tool, or agent fetches
reference text** — copyrighted sources stay behind the author's own
act of supply. Derive on an empty `source/` prints `PIN-ANCHOR` —
a gap row, never a guess.

## §2 Derive — measure, don't vibe

`tools/anchor_check.py --derive bible/anchor/` writes `fingerprint.md`:
sentence bands, paragraph grain, dialogue share, interiority density,
exclamation/question density, speechless beats, connector inventory.
Every row carries `[anchor:<file>]` — measured, not hand-filled. The
checker-config `## Anchor` slot fills FROM these rows.

## §3 Excerpts — what a draft may see

≤4 passages of 150–300w, author/agent-cut from `source/`, tagged by
what they teach (`opening-voice.txt`, `action-density.txt`, …). The
pick is a judgment call; the file swap is cheap. A new anchor's first
excerpt is its opening voice.

## §4 Consume — at draft time

`chapter-drafter` loads `fingerprint.md` (or the cited register card)
**plus ONE excerpt**, picked by the spec's dominant need — an action
chapter takes `action-density.txt`. The excerpt enters context under a
tagged fence: *register reference — match its features, never its
phrasing.* The whole `source/` file NEVER loads: context cost is real
and the echo pull scales with what the drafter sees.

## §5 The echo gate — the check this machinery exists for

`check.sh` `ECHO_ANCHOR_GATE=1` runs `anchor_check.py --echo` on every
draft: shared word-runs (≥`ECHO_ANCHOR_MIN`, default 7) vs ALL anchor
text emit `ECHO` rows. Class: **FAIL while any anchor is `external`** —
borrowed expression from imported text is the named failure mode — and
**FLAG once all anchors are `own`** (self-echo is a tic, not
plagiarism). The receipt records `anchor-echo: N hits, class`.
Publish-side: an exported chapter's echo rows vs external anchors must
be zero — the bar is stricter where the text leaves.

## §6 Refresh — the anchor is meant to retire

`external` anchors are scaffolding. When a shipped chapter out-grades
the anchor (prose-window verdict or author call): promote it to
`status: own`, grow the excerpt pool from it, move the imported source
to `archive`. Self-echo class drops to FLAG on the flip — with a cite.

## Removal + flip conditions

- **Removal:** a novel with `Template:` adopted and no `bible/anchor/`
  owes this machinery nothing — the pack's register card is the
  fingerprint. Anchors layer only where a source needs arming.
- **Flip to a skill:** "set/swap anchor" asks recurring per-arc, or the
  lifecycle growing past ~5 ops → re-scope to an `anchor-forge` skill.

## Boundaries

- **Conventions own markup.** Fingerprints carry bands/densities —
  never quote-style/POV/tense. A source whose markup differs from the
  novel's conventions contributes features only.
- **Cold contexts stay cold.** READ/VERIFY probes, plan-review, audits
  never load anchor material — reference context contaminates a
  freshness claim the same as a plan does.
- **Voice Specs own dialogue**; `checker-config.md` owns conventions;
  templates own adopted registers. This doc owns the pipeline.
