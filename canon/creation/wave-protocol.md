# The Wave Protocol — elicitation stays open (author-locked 2026-11-26)

> Every wave-running skill binds to this file — entity-forge,
> system-forge, premise-forge, every spec chain in `forge-specs/`,
> and chapter-planner's decision-table. Skills cite, never
> re-derive — a rule duplicated into a skill body is a drift bug.

## The rule

**A wave or design discussion ends when the author closes it —
never when the agent judges it has enough.** "Enough" is explicit
only: "enough" · "next" / "move on" · "lock" / "approve" /
"skip" · the marked set confirmed. Anything short of that —
silence, a terse pick, a bare click — keeps the wave open and
owes follow-up probes.

The depth is the product. A click-only pick transfers the
author's authority to whoever wrote the options; the wave's job
is to extract what the AUTHOR sees. Options are the springboard,
not the ceiling.

## What every wave owes

1. **Descriptive options** — 3–5 per wave (open sweeps ~4 per
   batch, multi-select), each reading as evocation not a label —
   options that sound like prose, not a menu — plus the marked
   recommendation with one line of why. Fresh options each wave;
   never re-skin the same four.
2. **The author's own material, asked every wave** — "what do you
   see here? what would you add or change?" Author-supplied
   detail lands verbatim and shapes every later wave; detail
   accumulates round over round.
3. **Probes before advancing** — after a pick, the wave owes its
   consequence probes ("what does that look like on the ground?
   who loses? what breaks?") until the author closes that axis.
   A wave that collected no author input beyond a click is a
   **shallow wave** — it failed its purpose; advancing past it
   is how depth dies quietly.
4. **Open sweeps close on "enough" only** — inventory-style
   batches (world-setting's element inventory) run until the
   author calls the set full; the agent never declares it full
   for them.
5. **Chains end on the author** — after the last required wave,
   the skill offers once: "anything else to pin before lock?"
   The author's answer rules; an unanswered chain is open, not
   done.

## The brainstorm rule (book-start design)

During book-start design — the premise contract, the
world-setting chain, the trajectory maps (book/arc/phase) — the
session is a **discussion**, not a form. A pick the author makes
(or an idea the author offers) is **provisional**: it opens the
point, it does not close it. The wave keeps interrogating the
pick — what it implies, what it costs, what it contradicts,
what it rules out, what the sharper version of it is — and
offers fresh options on the point's own axes until the author
ratifies the point ("that's settled", "lock this in") or closes
the axis outright. A pick treated as done on arrival is the
generator quietly winning — the author's idea gets the same
hostile-friendly examination as any option on the table.

## The meta sweep — outside signal in brainstorm waves

During book-start brainstorm, each wave owes a **signal pass**
before its options land:

1. **Web check, where the tool exists** — one focused query per
   axis (platform/genre meta, comparable titles, reader-
   expectation shifts, factual grounding for an exotic element),
   not a research project; the wave names what it checked and
   what's stale by nature. No web access → the wave names that
   and proceeds from `reference-library/` alone.
2. **The suggestion shape** — a suggestion enters the wave only
   in full meta form: **what works** (the pattern, cited —
   `reference-library/marketing/` · `story-craft/` · the live
   check) · **how** (the mechanism — hook economics, promise
   cadence, retention scheduling, the escalation floor) ·
   **why** (the reader psychology or platform economics that
   pay it). A suggestion with no how/why is a vibe; vibes
   don't enter the wave.
3. **Signal is input, never the pick** — meta informs the
   author's ruling, it doesn't make it. A trend the author
   adopts gets the same provisional-pick interrogation as any
   option — "the genre does it" is evidence to weigh, not a
   probe-skip.

## The design log — `work/design-log.md`

Chat is not a store. During book-start design, **every ratified
point lands in `work/design-log.md` at ratification time** — in
discussion-depth, so the assembly step compiles from the file,
never from memory:

```
## <date> · <point> — RATIFIED
**Lands:** <the decision, one line>
**Weighed:** <the options discussed, one line each>
**Rejected:** <what was passed on + why — rejects carry the
               reasoning the next session would otherwise lose>
**Texture:** <the authored depth — names, images, numbers,
              rules, caveats the author gave mid-discussion>
**Open threads:** <what this leaves unresolved / delegates>
**Tag:** [input|picked|assumed]   **Feeds:** <the doc(s) this
              row compiles into — premise.md / world card /
              plans/book.md …>
```

At each lock (premise.md, `bible/world/overview.md`,
`plans/book.md`…), the assembler reads the log: **every
RATIFIED row lands in the doc or is listed `dropped: <reason>`**
— a row that vanished silently is the design version of the
drift class. The log opens at novel-init; pre-tree ideation
that turns serious gets transcribed as its first entries. Any
open design session (a mid-novel re-forge, a system rebuild)
may keep using the same file — append, never rewrite.

## Close signals (explicit only)

"enough" · "next" / "move on" · "lock" / "approve" · "skip" ·
a confirmed pick-set. An explicit close is sovereign and instant
— honored without nagging, re-asking, or a guilt-trip line.

## Not waves

- **Evidence waves derive, don't option** — no discussion owed.
- **The four pipeline asks** stay yes/no — handoffs, not
  elicitation; each ask states its cost inline.
- **Escalations** (NEEDS AUTHOR RULING, plan-gaps, gate
  verdicts) are decisions — they get their own ruling/advisory,
  not wave protocol.

## Scope

- **Bible/entity creation** — every `forge-specs/` chain, run
  through entity-forge / system-forge / premise-forge.
- **Book-start brainstorm** — premise-forge's contract, the
  world-setting chain, architect's book/arc trajectory maps:
  the brainstorm rule (picks provisional) + `work/design-log.md`
  (ratified points persisted in depth) + the meta sweep
  (outside signal; suggestions in what/how/why form).
- **Chapter design** — chapter-planner's decision-table: the
  table opens the discussion; rows unbundle and flagged rows get
  their probes until the author calls the spec locked.
- **Span design** — architect's book/arc/phase maps, same rule.

## Enforcement + removal

- Always-on: `AGENTS.md` gates carry the row; wave-running
  skills cite this file.
- Mechanical half: `tools/selftest/run.sh` asserts this file,
  the AGENTS row, and the world-setting inventory wave exist —
  silent removal fails the engine's own verification.
- Waivable per step discipline (the author waives it in chat);
  a standing "keep it lean" preference in a novel's `meta.md`
  narrows probing for that novel only. Engine-wide removal =
  delete this file + the AGENTS row + the fixture, as one act.
- The meta sweep removes by the same act: its section here +
  its AGENTS row + its selftest asserts go together — a wave
  that can't name its signal source is a wave running on
  generator taste.
