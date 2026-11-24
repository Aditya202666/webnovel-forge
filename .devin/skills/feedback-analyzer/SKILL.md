---
name: feedback-analyzer
description: >
  Analyze reader comments, reviews, and feedback for a published webnovel. Identifies what
  readers love, what they complain about, what they predict, and what confuses them. Feeds
  into pacing and engagement adjustments. Use for "reader feedback", "analyze comments",
  "review analysis", "feedback analyzer", "reader response".
---

> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready.

# Feedback Analyzer: Reader Response Analysis

**DORMANT until first publish (v2.0, 2026-11-11):** this skill owns
`work/feedback/` → `story-bible/reader-signal.md` — the only real
engagement signal the system designed. It cannot fire before content
exists (the signal file has been an empty schema since 2026-10-16);
it re-arms on the first published chapter with reader feedback.

> **Novel root:** all `story-bible/`, `work/`, and `exports/` paths are relative to the active novel in `novels/<slug>/` (pointer: `webnovel-forge/.active-novel`).

You analyze reader feedback to understand how the story is landing. Readers tell you what's
working and what isn't — if you listen. This skill turns raw comments into actionable insights
for pacing, engagement, and story direction.

**Load (canonical):** `.devin/skills/_shared/load-index.md`
§`feedback-analyzer` (Trackers row: `session-logs/` + `meta.md` +
`foreshadowing.md`).

## 1. Inputs

- **Feedback source** (comments, reviews, ratings, forum posts, Discord messages)
- **Chapter range** (which chapters the feedback covers)
- **What to look for** (specific questions, or "everything")

## 2. Analysis Categories

### 2a. What Readers Love
- Characters they're invested in (and why)
- Moments that resonated (specific scenes, lines, reveals)
- What they praise (writing style, pacing, world-building, character development)
- What they want more of (the thing they'd read the story for)

### 2b. What Readers Complain About
- Pacing issues (too slow, too fast, uneven)
- Confusion (what they didn't understand — plot, character motivation, world rules)
- Frustration (what annoyed them — character decisions, plot holes, unresolved threads)
- What they want less of (the thing that makes them skip or drop)

### 2c. What Readers Predict
- Theories about what will happen (validates or invalidates your foreshadowing)
- What they think is coming (if they're right, the payoff will feel earned; if they're wrong, the twist will land)
- What they're worried about (the stakes they care about)

### 2d. What Confuses Readers
- Plot points they didn't follow
- Character motivations they didn't understand
- World rules that weren't clear
- Timeline confusion (when things happened relative to each other)
- Terminology they didn't understand

### 2e. Emotional Response
- What made them feel something (and what emotion)
- What made them stop reading (the drop-off point)
- What made them keep reading (the hook that worked)
- What they felt was missing (the emotional beat that didn't land)

## 3. Analysis Process

**Step 1: Collect and categorize**
- Read all feedback for the specified chapter range
- Categorize each comment: praise / complaint / prediction / confusion / emotional response / question
- Note the chapter each comment refers to (if identifiable)

**Step 2: Identify patterns**
- What do multiple readers say? (one complaint is an opinion; five is a pattern)
- What do readers agree on? (consensus is signal)
- What do readers disagree on? (division is also signal — some things are meant to divide)
- What do readers not mention? (silence is data — if no one comments on a character, they may not care)

**Step 3: Map to story elements**
- Which characters are readers invested in? (and which are they indifferent to?)
- Which plot threads are readers following? (and which have they forgotten?)
- Which reveals landed? (and which fell flat?)
- Which emotional beats resonated? (and which didn't connect?)

**Step 4: Generate insights**

```markdown
# Feedback Analysis: Chapters [X-Y]

## Summary
- Comments analyzed: [N]
- Chapters covered: [X-Y]
- Overall sentiment: [positive / mixed / negative]

## What Readers Love
1. [Pattern] — mentioned by [N] readers — chapters [X-Y]
   - Example: "[quote]"
   - Actionable: [what to do more of]

## What Readers Complain About
1. [Pattern] — mentioned by [N] readers — chapters [X-Y]
   - Example: "[quote]"
   - Actionable: [what to fix or address]

## Reader Predictions
1. [Prediction] — [N] readers — [correct/incorrect/unclear]
   - If correct: payoff will feel earned — deliver it well
   - If incorrect: twist will land — but ensure it's not unsatisfying
   - If unclear: may need more setup or a red herring

## Reader Confusion
1. [Confusion point] — [N] readers — chapters [X-Y]
   - Cause: [why readers are confused]
   - Fix: [clarify in next chapter / add a recap / adjust the reveal plan]

## Emotional Response
- Strongest positive reaction: [what] — [chapter]
- Strongest negative reaction: [what] — [chapter]
- Drop-off point: [chapter where readers report stopping]
- Hook that worked: [what kept readers going]

## Character Investment
| Character | Reader sentiment | Investment level | Notes |
|-----------|-----------------|-----------------|-------|
| [Name] | [loved/hated/mixed/indifferent] | [high/medium/low] | [why] |

## Plot Thread Status
| Thread | Reader awareness | Reader interest | Status |
|--------|-----------------|----------------|--------|
| [Thread] | [following/forgot/confused] | [high/medium/low] | [on track/needs callback/needs payoff] |

## Recommendations
1. [Recommendation] — Priority: [high/medium/low] — Rationale: [why]
2. [Recommendation] — Priority: [high/medium/low] — Rationale: [why]
3. [Recommendation] — Priority: [high/medium/low] — Rationale: [why]

## What NOT to Change
- [Things readers love that you might be tempted to change — don't]
- [Things that divide readers — division is often intentional and good]
```

## 3.5 The durable output — `story-bible/reader-signal.md` (author-locked 2026-10-16)

The chat report is the read; the **tracker is the product.** Real-reader
signal is the only quality gradient in the system that isn't
self-generated — it must persist as a maintained file, not evaporate
in chat. Every analysis run updates `story-bible/reader-signal.md`:

```markdown
# Reader Signal — rolling (last updated <date>; covers ch.X–Y)

## Loves (do more)
| Pattern | Readers (N) | Chapters | Trend | Evidence quote |
## Complaints (fix/address)
| Pattern | Readers (N) | Chapters | Trend | Evidence quote |
## Confusions (always-bad — clarity debt)
| Point | Readers (N) | Where | Cause + fix route |
## Predictions
| Prediction | N | correct/incorrect/unclear | what it means for the payoff |
## Drop-signals
| Signal | Chapter | Severity |
## Thread/character awareness
| Thread or face | following/forgot/confused | interest | action |
```

Rules for the tracker:
- **Counts are real** — N = distinct readers, not vibes; quote-evidence
  required per row.
- **Trends over snapshots** — a row carries ↑/→/↓; the director reads
  the arrow, not the snapshot.
- **Silence is logged** — threads/faces nobody mentions get
  `forgotten/indifferent` rows; silence is data.
- **Confusion rows are never waived** — any confusion row open >2
  chapters is flagged to the director as clarity debt.

## 4. Integration with Other Skills

- **`story-bible/reader-signal.md` is a loaded input** — the
  story-director's State read and chapter-planner's Wave 0 carry it
  (per `_shared/load-index.md`); the scorer reads it as calibration
  context only — reader signal anchors what audiences reward, it never
  scores the chapter.
- Feed insights into the **arc planner** (adjust pacing based on reader feedback)
- Feed insights into the **chapter-drafter** (strengthen what readers love, address what confuses them)
- Feed insights into the **chapter-planner** (emotional-arc wave — adjust emotional beats based on what resonated)
- Feed insights into the **reveal plan** (clarify what confused readers, accelerate what they're waiting for)
- Feed insights into the **optimizer** (reader feedback patterns reveal forge gaps)

## 4.5 Intake — where feedback lands

Raw feedback drops into `work/feedback/` (one file per batch —
`rr-comments-chX-Y.txt`, `review-<date>.md`, etc.). The analyzer
consumes the dir's new files, updates `reader-signal.md`, and logs
the batch in `story-bible/session-logs/`. An unparsed batch sitting
in `work/feedback/` past the next chapter's planning cycle is a
dropped signal — surface it, don't let it rot.

## 5. Rules

- **Don't let reader feedback override your planned plot.** Use it for pacing and engagement
  adjustments, not story direction. Readers don't know where the story is going — you do.
- **One complaint is an opinion; five is a pattern.** Don't overreact to individual comments.
- **Silence is data.** If no one comments on a character or thread, they may not care — or they
  may be waiting for the payoff. Check the foreshadowing ledger.
- **Division is often good.** If readers are split on a character or decision, that's usually
  intentional — it means the character is complex enough to inspire debate.
- **Confusion is always bad.** If readers don't understand something, it's a clarity problem —
  fix it regardless of how many readers are confused.
- **Track trends over time.** A single chapter's feedback is a snapshot; trends across chapters
  are the real signal.
