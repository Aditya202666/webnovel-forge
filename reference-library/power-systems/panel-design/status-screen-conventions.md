# Status screens & System text — LitRPG/progression panel conventions

Source: Royal Road convention survey (the "blue box" = RR's default
1x1 table formatting; readers treat it as a genre shibboleth), *The Death
Mage Who Doesn't Want a Fourth Time* (plain-text vertical list with
(NEW!)/(LEVEL UP!) tags and 【System brackets】), *Everybody Loves Large
Chests* (dense boxed sheets), *Dungeon Crawler Carl* (sarcastic-System
announcement voice), *Defiance of the Fall*/*Primal Hunter* (title/quest
notification blocks), KU-published LitRPG cleanup conventions.

The core decision every LitRPG makes once and then lives with: **boxes,
brackets, or plain text.** All three appear below with complete
copy-ready examples.

---

## The three display registers

### A. The blue box (Royal Road / table format)
On RR it's literally a table cell shaded blue — the genre's visual
signature. In a manuscript/markdown file, render it as a table or a
fenced block the author later converts. Conventions:
- Title header row, then label:value rows, one datum per line.
- Read top→bottom: identity → resources → stats → skills.
- Readers *expect* it — RR commenters complain when a LitRPG drops its
  boxes. Some authors put full sheets at chapter end so skimmers and
  audiobook listeners can skip.
- **Render-line (the object):** a translucent blue-bordered panel
  hanging at eye height — a header bar, label:value rows in pale
  system-type, divider rules, edges bleeding faint light onto
  whatever's behind it.

### B. Plain-text vertical list (Death Mage / webnovel-native format)
Indented or margin-flush lines, `Label: Value` per line, no box at all.
Conventions:
- Sections in fixed order: Name / Race / Age / Title / Job / Level /
  Job history / attributes / Passive skills / Active skills /
  Unique skills / Curses.
- **Tags do the delta-marking:** `(NEW!)` for first appearance,
  `(LEVEL UP!)` since last shown, `(Awakened from X)` for evolutions,
  `~~strikethrough~~（REMOVED!）` for lost titles — the reader diffs the
  sheet against last time, which is half the fun.
- Titles accumulate as a comma-list that becomes a joke engine —
  Death Mage's MC collects absurd titles ("Lady Killer," "Person
  Launcher," "~~One who is loved by Alda~~ (REMOVED!)").
- **Render-line (the object):** no box at all — a vertical list
  hanging in the mind's eye like a ledger page; Name/Race/Age/Title
  at the top, then columns of stats; the delta-tags ((NEW!),
  (LEVEL UP!)) read as pinned margin-notes on a clean sheet.

### C. Bracketed inline (notification style)
System speech in 【】or []: `【You have acquired the skill: Cooking】`.
Conventions:
- Bracket type = channel. 【】for System voice, 【X】wrapping skill names
  inside prose ("he activated 【Surpass Limits】"), [] for Western-style
  notifications, <> sometimes for chat.
- Acquisition announcements are the genre's dopamine unit — see formats
  below.
- Cheapest option; the only one that survives audiobook conversion
  intact.
- **Render-line (the object):** a single bracketed line surfacing
  mid-thought like a caption — 【You have acquired the skill:
  Cooking】 — one line high, at the edge of vision, gone as soon
  as read.

---

## Acquisition / announcement formats (the ping family)

The genre's most-repeated sentence shapes, in rough order of formality:

```
[You have acquired the skill: Mana Control — Level 1]
【The levels of the Strengthen Followers and Golem Transmutation
  skills have increased!】
You have learned a new skill! [Lesser Healing Lv. 1]
Ding! Congratulations, you have reached Level 12. Stat points
  available: 5.
New Achievement! — You've survived your first dungeon. Barely.
  Reward: 1 silver, our condolences.
QUEST COMPLETE: The Rat Catcher — Reward: 40 XP, Copper-tier
  Guild Credit
```
- **Render-line (the object):** the ping — a one-line announcement
  arriving at a breath-point, bracketed or bare; sometimes a chime
  the prose renders as 'Ding!'; the notification equivalent of a
  coin dropped on a counter.

Voice notes:
- **Neutral System** (majority register): terse, declarative,
  no personality — "You have acquired X." Reads as machinery.
- **Ceremonial System** (isekai/game-literal): "Congratulations!" +
  exclamation marks; Japanese-webnovel DNA. Can feel dated or charming.
- **Sarcastic/alive System** (DCC lineage): the System *comments* —
  editorializes, insults, withholds. The announcements become dialogue
  with a character. High effort, high payoff; commit fully or don't.
- **Silent numbers**: some systems never speak — changes just appear
  on the sheet. Driest option; works for grim tones.

---

## Copy-ready example panels

### 1. RR-style full status box (markdown table stand-in)

```
┌─ STATUS ──────────────────────────────────────────────┐
│ Name: Corin Vale          Race: Human      Level: 14   │
│ Class: Spellblade (Rare)  Title: Ashfield Survivor     │
├────────────────────────────────────────────────────────┤
│ HP: 340/340    MP: 210/260    Stamina: 180/200         │
├────────────────────────────────────────────────────────┤
│ STR 22 │ DEX 31 │ VIT 18 │ INT 45 │ WIS 27 │ CHA 12    │
├────────────────────────────────────────────────────────┤
│ Skills:                                                │
│   Ember Step Lv.7 (LEVEL UP!)    Swordplay Lv.12       │
│   Mana Weaving Lv.5 (NEW!)       Identify Lv.3         │
├────────────────────────────────────────────────────────┤
│ Unspent Stat Points: 6                                 │
└────────────────────────────────────────────────────────┘
```
Conventions inside it: stats abbreviated and columned; resources as
current/max; tags mark the delta; free points shown because readers
want to watch the spend (or yell at the author for sitting on them).
· **Render-line:** the character's HUD — a blue-lit windowpane
hanging in vision: STATUS header, two-column identity row, divider,
resources as fractioned counters, the six-stat column in
abbreviations, skills listed with delta-tags.

### 2. Death Mage–style plain list (the diff-friendly format)

```
Name: Vessa
Race: Dhampir (Night Court)
Age: 4 years old
Title: 【Ghoul King】, 【Threadbare Saint】(NEW!)
Job: Corpse-Singer
Level: 31
Job history: Grave-Tender, Bone-Caller

Vitality: 214
Mana: 3,402,118
Strength: 61
Agility: 48
Stamina: 77
Intelligence: 133

Passive skills:
Death-Attribute Magic: Level 5 (LEVEL UP!)
Rapid Healing: Level 4
Status Effect Resistance: Level 3
Strengthen Followers: Level 6 (LEVEL UP!)
Mental Corruption: Level 10

Active skills:
Corpse-Song: Level 3 (Awakened from Grave-Keening!)
Surpass Limits: Level 4
Cooking: Level 2 (NEW!)

Curses:
Experience gained in previous life not carried over
Cannot learn existing Jobs
```
Conventions: semicolon-free clean lines; skills sorted by type then
level; curses/limits at the bottom so the reader ends on the hook;
(NEW!)/(LEVEL UP!)/(Awakened from) tags ARE the progression display —
the sheet is a changelog, not a snapshot. · **Render-line:** a
forty-line ledger page written on the inside of the skull —
unframed, unbordered; the Curses block at the bottom like a
footnote that bites.

### 3. Bracketed notification run (mid-scene pings)

```
【You have slain a Dire Rat. Experience gained.】
【Cooking skill has reached Level 2!】
【Quest updated: A Cold Hearth — objective 2/3 complete】
```
Dropped between prose paragraphs, one line each. Rule: a ping never
interrupts a sentence — it lands at a breath-point in the action.
· **Render-line:** three bracketed lines stacking between heartbeats
— System text interleaved with the physical world, each line a
breath, each one gone before the next arrives.

### 4. Level-up ceremony block (the full stop-and-celebrate)

```
LEVEL UP!

Corin Vale has reached Level 15.
  +6 HP  +4 MP  +2 Stamina
  5 Stat Points awarded.
  New skill slot unlocked.

Class advancement available: Spellblade → ??? (requirements hidden)
```
Used once per milestone, not per level — overuse inflates to noise.
The `???`/hidden requirement line is a genre-standard foreshadow hook.
· **Render-line:** the world politely pausing — a centered block,
LEVEL UP! at the top, gains itemized beneath like a receipt; the
`???` advancement line hanging off the bottom like a locked door.

### 5. Quest / alert box (the errand format)

```
┌─ NEW QUEST ────────────────────────────────────────────┐
│ The Rat Catcher                                        │
│ The guild wants the granary cleared.                   │
│ Objective: Dire Rats slain 0/12                        │
│ Reward: 40 XP, Copper-tier credit                      │
│ Failure: none recorded                                 │
│ Accept? Y/N                                            │
└────────────────────────────────────────────────────────┘
```
Conventions: flavor-line ("the guild wants…") humanizes the ticket;
objectives in x/y counters; "Failure: none recorded" = the System
implying consequences exist. The Y/N acceptance line only appears when
refusal is actually possible — most systems auto-accept.
· **Render-line:** a framed errand-ticket — NEW QUEST header, a
one-line brief, an 0/12 counter, reward and failure rows, and the
Accept? Y/N prompt blinking like a signature line.

### 6. Sarcastic-System announcement (voice-character format)

```
New Achievement! "Professional Door Opener"
You have opened one hundred (100) doors.
We are so proud of you.
Reward: [Doorknob of Inscrutable Purpose] — probably junk.
```
The joke is the System *noticing*. Use sparingly; a sarcastic System
commenting on every action turns the novel into a two-hander comedy.
· **Render-line:** the same blue box, but its text has posture —
the achievement in quotes, a "We are so proud of you" line, a
rewards row named to insult.

---

## Full screen vs. one-line ping — when to deploy each

**Show the full sheet when:**
- A milestone passed (class change, evolution, major level band) — the
  sheet is the *receipt* readers audit.
- Enough changed that inline pings would spam — bundle 4+ deltas into
  one sheet instead of four notifications.
- The reader needs the numbers for what's coming (a planned build, a
  stat-gated choice, "is he strong enough yet" tension).
- Rhythm demands a breather — sheets force a stop; place them after
  arcs, never mid-fight.

**Use the one-line ping when:**
- The gain is single and small (one skill level, one kill's XP) — a
  40-line sheet for +1 Cooking is parody the genre has already done.
- Action is running — pings keep pace, sheets halt it.
- The character is *ignoring* the notification — an unread ping in a
  crisis is characterization (and a cheap way to surprise them later:
  "when did that happen?").

**Skip the panel entirely when:**
- The change is emotional or narrative, not numeric — grief doesn't
  level. Forcing a box onto it reads as the System trivializing stakes
  (unless that's the point — some stories do exactly this).
- You've shown the same screen twice in three chapters — diminishing
  returns are steep; veteran readers skim sheets by design.

## Craft rules that hold across formats
- **Order never changes.** Whatever sequence the first sheet uses —
  name→race→stats→skills — every sheet keeps it. Readers diff visually.
- **Tags beat narration.** `(LEVEL UP!)` on the sheet does the work of
  a paragraph; don't do both.
- **Numbers must be checkable.** Readers spreadsheet. If Mana was
  1,240 last chapter and the sheet says 1,180 with no cost event,
  someone will post about it.
- **The sheet is a promise.** Every stat on it implies the author will
  use it. Cut stats that never move — "CHA 12" that never matters is
  a dead thread.
- **Sheet silence is a tool too.** The System *not* reporting something
  (a curse it doesn't list, a stat it hides as ???) is a plot mechanism.
