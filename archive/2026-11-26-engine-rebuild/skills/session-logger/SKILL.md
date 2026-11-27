---
name: session-logger
description: >
  Log forge session data — the narrative receipt for non-pipeline sessions
  (entity forges, design sessions, audits). Runs automatically after each
  forge session to record what ran, what was created, what was picked, and
  what's pending. Creates session logs in story-bible/session-logs/.
  Chapters log to work/chapters/ch-NNN/run-log.md instead — that's the
  pipeline receipt, owned by run-chapter + the run-log discipline.
  Use for "log session", "session log", "forge log".
---

> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready.

# Session Logger: Forge Session Receipts

> **Novel root:** all `story-bible/`, `work/`, and `exports/` paths are relative to the active novel in `novels/<slug>/` (pointer: `webnovel-forge/.active-novel`).
> **Load (canonical):** `.devin/skills/_shared/load-index.md` §`session-logger` (Trackers row: `session-logs/` — its log also gets an `index/session-logs.md` row).

You record what happened during a forge session so later sessions can see
what was built and what's still open. (Slimmed 2026-11-12: the
per-dimension option table died — zero consumers, and chapter runs emit
run-log rows, not session-logs. This file is the narrative receipt the
logs already drifted to, plus one structured summary row.)

## 1. When to Run

Run automatically after every non-chapter forge session completes —
entity forges, design sessions, audits, mend waves. Chapter runs do NOT
log here: their receipt is `work/chapters/ch-NNN/run-log.md` (transitions
+ phase-notes + asks-fired, owned by run-chapter/AGENTS.md). Also run
manually if the author says "log that session" or if a session was
interrupted and needs recording retroactively.

## 2. What to Log

### Session Metadata
- Session ID (`[date]-[short-name]`), date, forge type, genre (if relevant)
- Duration estimate if known

### The summary row (structured, one line)

`| ran | artifacts | picks | pending |`

- **ran** — the skills/modes that fired, in order
- **artifacts** — files created or materially changed (bible paths)
- **picks** — option counts (`N picked / M presented`), never a
  per-dimension table; name a pick only when it's load-bearing canon
- **pending** — named deadlines or unresolved rows

### Narrative (the body's real content)
- What ran, in order, with verdicts — the 11-02 readiness log is the
  specimen: numbered list of what each pass found/decided
- Author rulings and picks that change canon — named with their grounds
- Gaps detected — anything the forge couldn't cover; anything the author
  asked for that had no machinery
- References consulted — which `reference-library/` entries the session
  actually opened and what they fed (`none stocked for <class>` is a
  documented answer, never a skip)
- Still pending — every open item with its named deadline

## 3. Log Format

Save to `story-bible/session-logs/[session-id].md`:

```markdown
# Session Log — [date] ([what ran])

| ran | artifacts | picks | pending |
|-----|-----------|-------|---------|
| [skills] | [files] | [N/M] | [named rows] |

## What ran (in order)
1. **[pass/skill]** — [what it found/decided/filed]
2. ...

## Author rulings
- [ruling + grounds]

## Gaps detected
- [gap]

## References consulted
- [library file + section → what it fed · or "none stocked for <class>"]

## Still pending
- [item — deadline]
```

## 4. Retroactive Logging

If the author asks to log a past session:
- Ask what they remember: what ran, what was created, what was picked
- Fill in what you can; mark uncertain fields `[uncertain]`
- Note in the log that it's retroactive and may be incomplete

## 5. Batch Logging

If the author ran multiple forge sessions without logging:
- Ask for a summary of each session
- Create one log per session
- Mark all as retroactive

## 6. Rules

- Log every non-chapter session — even short ones. Boring sessions are data too.
- Always record rejections and custom picks — they're the most valuable data.
- If the author gives feedback, record it verbatim — their words outlive your summary.
- Keep logs concise — future sessions read them, not humans skimming.
- Never log sensitive information (personal details, real names) — only creative decisions.
