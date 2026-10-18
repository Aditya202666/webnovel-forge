---
name: publish-prep
description: >
  Publish a serialized novel — two modes. LAUNCH mode (once per novel):
  runs the launch-ready gates and assembles the launch package (platform
  plan, day-1 burst, window calendar, AN templates, tags/warnings matrix).
  CHAPTER-PUBLISH mode (per chapter, post-gate): formats a gated chapter
  for its target platform — Royal Road, ScribbleHub, Wattpad, Tapas,
  Webnovel, AO3, or KU — with warnings, title options, author's notes,
  tags, and the publish-readiness gates.
  Use for "publish", "go live", "launch the novel", "format chapter",
  "upload chapter", "publish prep", "platform format", "release".
---

> **Reference library — MANDATORY loads (not advisory):**
> - `reference-library/marketing/serial-publishing.md` — launch
>   economics, reader economics, per-platform fact tables, both gate
>   sets. The doctrine; options generate FROM it.
> - `reference-library/marketing/blurb-craft.md` — packaging signals
>   for tags/AN/warnings.
> - `reference-library/marketing/title-craft.md` — chain coherence
>   when publishing under a locked package.

# Publish Prep — the launch + release skill

> **Novel root:** all `story-bible/`, `work/`, and `exports/` paths are
> relative to the active novel in `novels/<slug>/` (pointer:
> `webnovel-forge/.active-novel`).
> **Load (canonical):** `.devin/skills/_shared/load-index.md` §Trackers — its surface is `blurb.md` + `meta.md` + `exports/` (platform formatting; cards via `index/` when referenced).

## 0. Mode selection

- "launch" / "go live" / "start publishing" / "put it on RR" → **MODE A**
- "publish/format/upload chapter N" → **MODE B**
- Ambiguous → ask which.

## MODE A — LAUNCH (once per novel, re-run on re-launch)

### Inputs
- `story-bible/blurb.md` — packaging must be LOCKED (run blurb-forge
  first if not)
- `work/chapters/*.txt` — the backlog (wordcount is computed, not asked)
- Target platforms (ask: RR / SH / Webnovel / Tapas / Wattpad / AO3 /
  KU / multi)
- Update cadence the author can actually sustain

### Procedure

1. **Load the doctrine** (serial-publishing.md §1 launch economics +
   §4 launch gates).
2. **Run the launch-ready gates L1–L8**, each with named evidence:
   - **L1 backlog** — compute total words across gated chapters
     (≥40k / 60k serious; report the actual number)
   - **L2 packaging** — blurb.md status = LOCKED + batteries recorded
   - **L3 promise-cash** — do the first ~10 chapters deliver what the
     blurb sells? (packaging contract check)
   - **L4 ch1** — MC + hook + momentum inside chapter 1; no infodump
     prologue
   - **L5 tags** — intended tags vs content actually present in the
     first 20k words (the honesty rule)
   - **L6 swaps** — shout/review-swap partner plan exists
   - **L7 optional ads** — budget/creative if the author wants one
   - **L8 cadence** — post-window schedule the author can hold ≥6
     months (their stated cadence checked against doctrine — e.g.
     daily-during-window is a sprint, not a forever pace)
3. **Verdict:** `LAUNCH-READY` (all gates) or `NOT-READY` — named gaps
   + the fix + the cost of launching anyway.
4. **If ready, assemble `exports/launch-plan.md`:**
   - platform plan — primary + mirrors from the genre-fit table (§3;
     e.g. RR primary + SH mirror for progression; Webnovel free-mirror
     with contract-decline warning; Tapas only if romance-adjacent)
   - day-1 burst schedule — which chapters, ~1hr spacing, ~20k words
   - the window calendar — daily chapters through ~day 25–35, then
     the sustainable cadence
   - AN templates — launch note, milestone note, standing Patreon
     line (funnel section added when Patreon goes live)
   - tags + warnings matrix per platform (RR dashboard flags, SH
     genre flags, Wattpad CW lines, AO3 archive warnings)
   - the swaps checklist (shout targets by genre similarity, review
     swaps via the official template)
   - bonus/milestone economics — bounded debt caps for any
     favorite/follow/review bonus scheme (the burnout rule)
   - contract warnings — the "never sign blind" block for
     Webnovel/mill-app DM contracts
5. Re-run whenever the material changes (new chapters, retitle).

## MODE B — CHAPTER-PUBLISH (per chapter)

### Precondition (mandatory)
The chapter must be **gate-clean**: `work/chapters/ch-NNN/audit/TALLY.md`
exists with a SHIPS disposition. No TALLY → the chapter-gate owns it
first; publishing unverified text is a pipeline finding, not a choice.

### Inputs
- The chapter file + number; title (or generate 3: descriptive /
  evocative / callback to an earlier thread)
- Platform target + `story-bible/blurb.md` (tags + warning profile +
  packaging contract)
- Current funnel state (Patreon live? backlog depth? milestone in
  play? cadence day?)

### Procedure

1. **Load** serial-publishing.md §2 (AN craft + bonus economics) + §3
   (the target platform's fact table).
2. **Warnings scan** — graphic violence / sexual content / trauma /
   self-harm / substance / major-death; map to the platform's warning
   system (RR dashboard flags, SH genre flags, Wattpad inline CW,
   AO3 archive warnings).
3. **Format** — per the platform's mechanics:
   - **RR:** HTML-source mode; verify `***` scene-breaks + any table/
     panel blocks in preview; Clean Paste if paragraphs collapse; no
     mature content in the title.
   - **ScribbleHub:** no HTML mode — export a Docs-paste-friendly
     version; hotlink-only images; optionally attach a per-chapter
     poll.
   - **Wattpad:** plain text + b/i/u; `***` stays literal (the
     convention); CW lines inline; episode titles.
   - **Tapas:** split into 500–1,500-word episodes at scene breaks;
     never mid-scene.
   - **Webnovel:** 1,000–1,500-word chapters norm — flag if the
     chapter splits; post full chapters (teasers banned there too).
   - **AO3:** `<p>`-wrapped HTML; archive warnings + tags.
   - **KU/print exit:** route through the stub workflow (§3.8), not a
     chapter format.
4. **Chapter title** — 3 options (descriptive / evocative / callback);
   numbered+titled convention; keep clean. Author picks.
5. **Author's note** — assemble per doctrine:
   - post-chapter ≤3 lines: updated specific Patreon line (if live) +
     ONE chapter-specific engagement question (offer 2-3 candidate
     questions from the chapter's content) + ≤1 ask per the hierarchy
   - milestone note if a milestone fired (with the completed-✅ style)
   - recovery note if this is a missed-cadence recovery (≤40 words +
     hard resume date)
   - pre-chapter note only for schedule/status announcements
6. **Metadata** — platform tags (from blurb.md + this chapter's
   content), chapter blurb where supported, schedule stamp.
7. **Run the P1–P8 gates** with evidence — the verdict row goes into
   the checklist artifact. Any gate failure blocks upload.
8. **Output:**
   ```
   exports/ch-NNN/
     <platform>/formatted.md   — ready-to-paste chapter
     metadata.md               — title, tags, warnings, AN, schedule
     checklist.md              — the P1–P8 gate results with evidence
   ```
9. **Log it** — append a row to `exports/publish-log.md`:
   `| ch | platform | date | title | words | AN-type | gates |`

## Rules

- **Gate-clean or no upload.** The chapter-gate owns verification;
  this skill owns publication. Never publish pre-gate text.
- The doctrine is the floor — when platform facts change, the
  library file updates, not the chapter output.
- Options are author-picked (titles, AN questions, platform choices);
  gates are not optional.
- A missed cadence is a recovery-note event, never a silent skip.
- Contract DMs (Webnovel/mill apps) are spam-grade solicitations —
  surface them to the author with the §3.7 warnings, never treat
  them as endorsement.

## Chaining

- Chapter SHIPS → "format for upload?" → MODE B
- Novel ready to go live → "launch package?" → MODE A
- Retitle/reblurb after feedback → blurb-forge re-run, then re-run
  launch gates if live-posting
- Post-RS slowdown → story-health reads the analytics; AN/cadence
  advice updates here
- **Feedback loop (added 2026-10-16):** after chapters go live, the
  returning comments/reviews drop into `work/feedback/` (one file per
  batch); **feedback-analyzer** consumes them into
  `story-bible/reader-signal.md` — the external signal the director
  and planners load. A publish without the drop is the loop left
  open.
