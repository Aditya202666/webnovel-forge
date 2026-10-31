---
name: dialogue-check
description: >
  Post-draft dialogue gate — every quoted beat must pass voice fingerprint,
  subtext presence, agenda collision, unsaid honored, knowledge limits, and
  delivery beats. Runs alongside consistency/emotion checks. Use for "check the
  dialogue", "do they sound right", "voice check", "flat dialogue".
---

> **Reference library:** check `reference-library/INDEX.md` for ideas and details
> before inventing anything — vague or concrete, planning or drafting.
> Stocked entries are copy-ready. **Primary basis: `language/voice-matrix.md`**
> (the axis model — every speaker sits in a class-tier × age-band cell; a line
> that breaks the cell = flag: T1 doesn't speak elaborated hypotheticals,
> a child doesn't subordinate past their band). Also: `language/idioms-slang`
> (class-marker ladders), `emotions/tells`, and every speaker's
> `## Voice Spec` block (the never-words are greppable hard rows).
> **Dialogue-mechanics basis (2026-10-09):** `narrative/people-craft.md` §5 —
> the subtext/oblique-answer/status-arrow/tag-economy rules and the
> on-the-nose / AYK-Bob / restating-volley failure modes are this checker's
> doctrine for items 2–4 below (cite PC-§5 in the rule column).

# Dialogue Check (mandatory — author-locked 2026-09-27)

## Execution contract (chapter-gate — author-locked 2026-10-04)

When run as part of a chapter audit, this checker executes as a
**hostile fresh-eyes subagent** spawned by `.devin/skills/chapter-gate/SKILL.md`:

- **Cold context** — no shared memory with the writer or other
  checkers; writer notes and prior PASSes are allegations, never
  evidence.
- **Findings file mandatory** — every issue, however small, lands in
  `work/chapters/ch-NNN/audit/dialogue.md` — schema:
  `id | line# | verbatim quote | rule | fix-direction` plus a
  `CHAPTER`/`BIBLE` tag per row. Nothing lives only in chat.
- **No flag-only findings** — every row carries a fix-direction; it
  resolves to `FIXED`, `KEEP` (deliberate + reason), or
  `FALSE-POSITIVE` (named evidence why the rule doesn't apply).
  "Minor" is not a disposition.
- **Recheck happens** — a different agent re-verifies each row after
  fixes and re-hunts the edited regions; the checker that filed a row
  never marks it fixed, and the fixer never marks it verified.
- **Independence** — never read another checker's audit file before
  filing yours; disagreement is signal.

Post-draft gate, run alongside consistency/emotion checks. A chapter's
conversations are where voice, subtext, and knowledge-limits collide.

**Load (canonical):** `.devin/skills/_shared/load-index.md`
§`dialogue-check` — the index row binds; cards + Voice Specs resolve
through `story-bible/index/` (`characters.md` + `relationships.md`).

Load first: `story-bible/checker-config.md` (markup + fingerprint sources),
`characters/habits-and-tells.md`, `relationships/<name>.md` for every pair
on-page, and `## Personality Spec` blocks in `characters/<name>.md` where
they exist (added 2026-09-30 — dialogue is personality under edge-pressure;
a character whose words fit their voice but betray their engine still
fails).

## Audit posture (author-locked 2026-10-02 — hostile verification)

You are not confirming a draft; you are trying to convict it. Read like
the grumpiest reviewer who gets paid per fault found:

- **Inherit nothing.** The writer's PASS claims, writer-runlog.md, compliance
  reports, and "already checked" lines are allegations, not evidence.
  Re-run the tool, re-count the thing, re-read the line yourself.
- **Assume ≥1 fault is hiding.** A clean read means you haven't looked
  hard enough — keep digging until you find it or can name exactly
  where you hunted.
- **Hunt what could be wrong,** never what looks right. For every
  claim, number, name, state, or convention: ask "how would this be
  broken if someone were sloppy?" and check that.
- **Borderline = FLAG.** "Probably fine" is a flag. Ambiguity resolves
  toward suspicion, not charity. Tiny faults count — report them; the
  author decides severity, the checker doesn't forgive.
- **Report the hunt,** not just the verdict — name what you tried to
  break and how. A PASS without a listed hunt is a PASS nobody proved.

## The audit — every dialogue beat must pass (marks per checker-config.md):

1. **Voice fingerprint** — does each speaker sound like *their* spec?
   Load the `## Voice Spec` blocks in relationships/<name>.md (full spec;
   falls back to habits-and-tells.md / checker-config.md one-liners where
   no spec exists yet). Test the measurable fields (added 2026-09-30):
   - **Never-words/never-says** — a banned word or utterance-kind in that
     speaker's own quotes = FLAG (checker greps never-words mechanically)
   - **Syntax band** — a clipped-fragments character delivering winding
     clauses (or vice versa) = FLAG
   - **Signature moves present** — when the beat calls for their move,
     does it fire?
   - **Pressure-shift honored** — under stress, does the voice mutate the
     way the spec says, not generically?
   - **Swap test** — hide the names: could a reader separate the speakers?
     The spec's closest-voice guard is the standard. Two characters whose
     lines could swap = FLAG.
2. **Subtext present (novel-scoped)** — the directness bar is the
   novel's checker-config: under a subtext register, every significant
   exchange carries a what-they-mean layer under what-they-say, and a
   scene where everyone says exactly what they think = flat dialogue
   (exceptions: crisis moments, children); a didactic register sets
   its own annotation rule instead.
3. **Agenda collision** — each speaker wants something from the exchange;
   the beat names whose want advances and whose stalls.
4. **Unsaid honored** — per-edge unsaid topics (relationships/<name>.md)
   are navigated *around*, not talked through.
5. **Knowledge limits** — nobody references what they haven't learned;
   nobody's dialogue leaks withheld reveals.
6. **Delivery beats** — dialogue wears the physical (hands, pause, the
   thing being done while talking); naked-volley limit is the
   checker-config's (default >3 exchanges where unpinned; a register
   running bare exchanges or speechless beats sets its own rule).
7. **Load-bearing lines** — every named character's key line tested:
   could only THIS character say it? Generic lines get personalized.
8. **Interiority convention (author-locked 2026-10-02)** — where the
   novel's register pins spoken interiority (thoughts carry the speech
   mark + a said-verb — the mutter register): interiority that lives
   only in narration where a muttered line would land it harder is
   register drift = FLAG. The interiority IS dialogue; it goes through
   this audit like any quote.
9. **Set-piece response (author-locked 2026-10-02 — novel-scoped)** —
   where the novel's directives pin a response-protocol for awe/
   devotion/vow beats (e.g. a worship canon in one novel's config), the response
   must render in the pinned form (a song rising door by door, words
   prayed, a name cried), not summarized. Crowd-scale response may
   render as mass action + sound; individual praise lines pass the
   voice audit like any quote. Where no protocol is pinned, this row
   is off.
10. **Social-distance + register audit (author-locked 2026-10-03 —
   pattern-level, works for any scene)** — for every on-page pair,
   test two axes:
   - **Distance:** does each speaker's *manner* match their actual
     relation to the POV/others? Worshippers defer; equals banter;
     superiors condescend; enemies press. Deference renders
     behaviorally (bows, lowered eyes, titles, apologies), never as
     a mood-summary — and nobody speaks above their station unless
     the scene *means* it (audacity is a deliberate beat, marked).
   - **Register:** does each speaker sound like their class,
     education, and age? An uneducated commoner doesn't produce
     polished clauses; a child doesn't produce adult analysis;
     a foreign envoy doesn't produce village idiom.
   The novel's Author Directives supply the *test cases* (e.g.,
   here: "lord", eyes never above feet, whispers-shushed, child
   glimpses, silence-under-pressure, no counting-quirks) — the
   *audit* is the two axes themselves; a new social pair arriving
   mid-novel gets the same hunt whether or not a directive names it.

## Report
```
DIALOGUE CHECK — ch.NN
- Voice: PASS/FLAG (<who's off-register>)
- Subtext: PASS/FLAG (<the beat that says what it means>)
- Agendas: PASS/FLAG (<who wanted nothing>)
- Unsaid/knowledge: PASS/FLAG (<the leak or the honored silence>)
- Time-consistency: PASS/FLAG (references to years/ages/when-things-happened
  agree with calendar.md + card `Born:` — dialogue can't misdate a life)
- Delivery: PASS/FLAG (<naked runs>)
- Load-bearing: PASS/FLAG (<generic lines>)
- Social-register: PASS/FLAG (<who behaved above/below their relation>)
```
