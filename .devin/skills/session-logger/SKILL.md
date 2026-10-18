---
name: session-logger
description: >
  Log forge session data for the optimizer to analyze. Runs automatically after each forge
  session to record what options were presented, picked, rejected, and customized. Creates
  session logs in story-bible/session-logs/. Use for "log session", "session log", "forge log".
---

> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready.

# Session Logger: Forge Session Data Collection

> **Novel root:** all `story-bible/`, `work/`, and `exports/` paths are relative to the active novel in `novels/<slug>/` (pointer: `webnovel-forge/.active-novel`).
> **Load (canonical):** `.devin/skills/_shared/load-index.md` §`session-logger` (Trackers row: `session-logs/` — its log also gets an `index/session-logs.md` row).

You record what happened during a forge session so the optimizer can analyze it later. Without
session logs, the optimizer has no data to work with — it can't detect gaps, patterns, or
weak options.

## 1. When to Run

Run automatically after every forge session completes. Also run manually if the author says
"log that session" or if a session was interrupted and needs to be recorded retroactively.

## 2. What to Log

For each forge session, record:

### Session Metadata
- Session ID (auto-generated: `[forge-type]-[date]-[sequence]`)
- Date and time
- Forge type (character, location, power, scene, plot, dialogue, arc, world, name, chapter, bible)
- Genre selected
- Duration (estimate if not tracked)

### Dimension-Level Data
For every dimension the forge presented options for:

| Field | What to record |
|---|---|
| Dimension name | e.g., "temperament", "speech style", "emotional response — anger" |
| Options presented | How many, brief summary of each |
| Option picked | Which one (or "mixed" if the author combined) |
| Options rejected | Which ones (and why, if the author said) |
| Custom option | If the author typed their own (record what they typed) |
| Asked for more | If the author requested more options beyond the initial set |
| Deliberation time | If trackable — long deliberation may signal unclear options |
| Author feedback | Any comments the author made about the options |

### Chain Data
- Next step suggested by the forge
- Whether the author accepted, rejected, or chose something else
- If rejected, what they did instead

### Gap Data
- Any moment where the author asked for something the forge didn't offer
- Any moment where the author said "none of these work" or "these are too similar"
- Any moment where the author went outside the forge to create something manually
- Any custom option that signals a missing dimension

### Reference-Library Data (added 2026-10-15 — the consult receipt)
- Which `reference-library/` entries the session actually opened
  (files + sections — INDEX.md lookups alone don't count)
- Which decisions a consulted entry fed (or "stocked entry not used —
  why" when one existed for the class)
- `none stocked for <class>` is a documented answer, never a skip

### Outcome Data
- Whether the result was saved to the story bible
- Whether any bible conflicts were detected
- Whether the author seemed satisfied (picked as-is vs. modified vs. rejected all)

## 3. Log Format

Save to `story-bible/session-logs/[session-id].md`:

```markdown
# Forge Session Log

## Session: [ID]
- Date: [date]
- Forge type: [type]
- Genre: [genre]
- Duration: [estimate]

## Dimensions and Options

| Dimension | Options | Picked | Rejected | Custom? | Notes |
|-----------|---------|--------|----------|---------|-------|
| [name] | [N options: brief] | [pick] | [rejections] | [y/n: what] | [feedback] |
| ... | ... | ... | ... | ... | ... |

## Chain
- Suggested next: [suggestion]
- Author accepted: [y/n]
- If no, did instead: [description]

## Gaps Detected
- [Gap 1: description]
- [Gap 2: description]

## References consulted
- [library file + section → what it fed · or "none stocked for <class>"]

## Author Satisfaction Signals
- Options picked as-is: [N] / [total]
- Options modified: [N] / [total]
- Options rejected (all): [N] / [total]
- Custom options entered: [N] / [total]

## Outcome
- Saved to bible: [y/n]
- Bible conflicts: [y/n — details]
- Follow-up needed: [y/n — what]
```

## 4. Retroactive Logging

If the author asks to log a past session:
- Ask what they remember: what they created, what options they picked, what they rejected
- Fill in what you can; mark uncertain fields as `[uncertain]`
- Note in the log that it's retroactive and may be incomplete

## 5. Batch Logging

If the author ran multiple forge sessions without logging:
- Ask for a summary of each session
- Create one log per session
- Mark all as retroactive

## 6. Rules

- Log every session — even short ones. A session that only generated names is still data.
- Never skip logging because "nothing interesting happened." Boring sessions are data too.
- Always record rejections and custom options — these are the most valuable data for the optimizer.
- If the author gives feedback on options, record it verbatim — their words are more useful than your summary.
- If the author seems frustrated or satisfied, note it — emotional signals matter.
- Keep logs concise — the optimizer reads them, not humans. Use the table format.
- Never log sensitive information (personal details, real names, etc.) — only creative decisions.
