---
name: chapter-summarizer
description: >
  Generate concise chapter summaries for long-range context. Reads a chapter and produces a
  3-5 sentence summary covering plot, reveals, emotional arc, setups, and cliffhanger. Saves
  to story-bible/chapter-summaries/. Use for "summarize chapter", "chapter summary",
  "summarize", "chapter recap".
---

> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready.

# Chapter Summarizer: Long-Range Context

> **Novel root:** all `story-bible/`, `work/`, and `exports/` paths are relative to the active novel in `novels/<slug>/` (pointer: `webnovel-forge/.active-novel`).

You generate the 3-5 sentence summaries that the AI reads for long-range context instead of
full chapters. These summaries are how the forge remembers what happened 200 chapters ago.
Without them, the AI loses track of the story.

**Load (canonical):** `.devin/skills/_shared/load-index.md`
§`chapter-summarizer` (Trackers row: `chapter-summaries/` +
`pending-ledger.md` + `chapter-pipeline.md`).

## 1. Inputs

- **Chapter file** (path to the chapter draft or published chapter)
- **Chapter number**
- **POV character** (for context)
- **Whether to update existing summary** (if the chapter was revised)

## 2. Summary Format

Each summary should be 3-5 sentences covering:

1. **What happened** (the plot — the key events)
2. **What was revealed** (new information the reader learned)
3. **What the emotional arc was** (the emotional journey — opening emotion → turn → closing emotion)
4. **What was set up** (foreshadowing planted — log in the ledger)
5. **What the cliffhanger was** (the hook that carries to the next chapter)

### Example

```markdown
# Chapter 47 Summary

Veyra learns the protagonist survived the ambush she orchestrated and is forced to report
her failure to Lord Marsh, who gives her a new deadline: kill him within three days or lose
her family's name forever. The chapter reveals that Marsh knew about her mother's death all
along — information Veyra wasn't supposed to have. Her emotional arc moves from frustration
to self-doubt to a cold resolve as she decides to defect, ending with her packing a bag and
leaving a letter for the protagonist. Sets up the confrontation between Veyra and Marsh
(payoff target: Ch.52) and plants the letter as a reveal device (payoff target: Ch.49).
Cliffhanger: Veyra stands at the protagonist's door, hand raised to knock.
```

## 3. Process

**Step 1: Read the chapter**
- Read the full chapter text
- Identify the key events, reveals, emotional beats, setups, and cliffhanger

**Step 2: Extract the summary**
- Write 3-5 sentences covering all five elements
- Be specific — "Veyra learns the protagonist survived" not "things happen"
- Include character names, not just "the protagonist" — future context needs specifics

**Step 3: Tracking documents — verify, don't re-write (fixed 2026-10-09)**

The post-chapter sync (forge output rule 12) owns every tracker
update — the summarizer does NOT write timeline/foreshadowing/
reveal-plan/emotional-map itself; double-writes produce silent
divergence. Instead:

- Confirm the chapter's SYNC STAMP exists in `ch-NNN/writer-runlog.md` —
  a missing stamp means the sync never ran; escalate, don't
  duplicate its job.
- Flag any new bible entries needed (new characters, locations,
  terms) — flagging is the summarizer's job; writing trackers is
  the sync's.
- **Exception — batch/import mode:** where no sync ran (importing
  existing chapters), the summarizer DOES write the rows itself.

**Step 4: Save**
- Save to `story-bible/chapter-summaries/ch-[N].md`

## 4. Batch Mode

For multiple chapters (e.g., importing an existing novel):
- Process chapters in order
- After each summary, update the tracking documents
- After all chapters, generate a **story-so-far summary** — a 1-paragraph overview of the entire
  story up to the current chapter (for even longer-range context)

## 5. Story-So-Far Summary

After batch processing, generate:

```markdown
# Story So Far (as of Chapter [N])

[1 paragraph covering: who the protagonist is, what they want, what's happened so far,
where they are now, what the current conflict is, and what the reader is waiting for]

## Key Open Threads
- [Thread 1] — planted Ch.X, status: [pending/overdue]
- [Thread 2] — planted Ch.X, status: [pending/overdue]

## Current Emotional State
- Reader's last emotion: [from latest chapter]
- Tension level: [1-10]
- What the reader is waiting for: [the question driving them forward]
```

## 6. Rules

- Always include all five elements — a summary that only covers plot is incomplete
- Always use character names, not roles — "Veyra" not "the rival" (future context needs specifics)
- Always update the tracking documents — the summary is only half the job
- Always flag new bible entries needed — if a new character/location/term appears, it needs an entry
- Keep summaries concise — 3-5 sentences, not paragraphs. The point is compression.
- If the chapter was revised, update the summary — don't leave stale summaries in the bible

## Pending-ledger integration (mandatory)
- Read `story-bible/pending-ledger.md` alongside chapter-pipeline when
  loading a chapter's owed items; mark paid/opened items in post-
  chapter sync. Refiner/consistency-check: verify the draft addressed
  its ledger rows or consciously deferred them.
