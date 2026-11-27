---
name: publish
description: >
  Prepares shipped chapters for publication — platform formatting
  (Royal Road-style markdown→HTML conventions, spoiler/code
  blocks for stat panels, chapter title conventions), export
  packaging (the chapters/ dir → exports/), and the launch
  package (blurb, tags, schedule notes — drawn from premise.md,
  not invented). Use for "publish this chapter", "prepare for
  Royal Road", "export the book", "format for posting". NOT for
  writing/editing chapters, marketing strategy beyond the
  exported package, or unpublishing.
---

# publish — the page is the product; don't break it in export

## The Iron Law

```
EXPORT VERBATIM — A FORMATTING PASS IS NOT AN EDIT PASS
```

The shipped chapter is canon; publish formats, never revises.
A typo caught at export is a finding reported to the author —
never silently fixed (the page's word is the contract; the
export is its courier).

## The run

1. **Source** — `chapters/ch-NNN.txt` (shipped only — a draft
   that skipped verify isn't exportable).
2. **Format pass** — platform conventions:
   - stat/system blocks → platform-native boxes (code/spoiler
     blocks per target — the `Displays` rows already pinned the
     on-page form; export preserves it inside the platform's
     furniture)
   - scene fences → `*** ` separators
   - dialogue/emphasis marks → platform-safe equivalents
   - title convention: `ch.N` + the spec's named title
3. **Package** — `exports/<platform>/ch-NNN.html|.md`; the launch
   package at first publish: `exports/launch.md` — blurb
   (`premise.md` §blurb verbatim), genre tags (from
   `contract.md`), schedule notes, the synopsis — cited from
   the bible, never invented.
4. **Receipt** — a row in `run-state.md` `## flags` (publish
   event) + the export's file list.

## Anti-rationalization

| You think | Reality |
|---|---|
| "It's just a format change" | Then it changes nothing a reader sees — if it does change a reader-visible thing, it's an edit and needs the author. |
| "The panel needs a tweak to render right" | The render convention is the chapter's; platform furniture around it is formatting — inside it is an edit. |
| "Nobody will check the blurb against premise" | The blurb is cited verbatim from premise.md — drift between them is a finding. |

## Red flags — stop and name it

- Draft not shipped → not exportable; route to the pipeline
- A panel/block that won't render → platform convention question
  to the author, not a prose edit
- Blurb/tags contradicting premise.md → the finding, not the fix

## Boundaries

- `chapter-drafter` owns the prose; `planner` owns the ledger
  rows; this skill owns the last mile to the platform.
- Marketing/scheduling strategy beyond the package's facts is
  the author's call.

## The close — plain language

Report in plain words: what exported, to which format/platform,
what the launch package carries, any findings surfaced. The
author should be able to post it without another pass.
