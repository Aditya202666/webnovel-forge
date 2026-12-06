# Webnovel Forge — Always-On Rules

A skill-based fiction engine for detailed, systemic, world-rich
fantasy/RPG serials. These rules bind every session and every
novel-related request.

## Routing

- All novel work routes through `.devin/skills/forge/SKILL.md` —
  read it first for any story task (create, design, plan, write,
  check, audit, publish, continue).
- The forge routes to sibling skills in `.devin/skills/<name>/` —
  when a task matches a skill, read that SKILL.md and follow its
  procedure. Don't improvise a procedure a skill already owns.

## Step discipline

Every procedural step in a skill is mandatory unless it carries an
explicit condition or the author waives it in chat. "Should" and
"recommended" describe output quality, not permission to skip.
Planner waves are mandatory — the *option picked* is open; *the
wave running* is not. A run that silently drops a step fails.

## Novel root

- Novels live in `novels/<slug>/` (sibling of this engine).
  Layout per `canon/schemas/novel-layout.md`; init via
  `tools/novel-init.sh <dir> --mechanics`.
- No active novel or ambiguous task → ask which novel.

## The chapter loop — four parts, asks between (author-locked)

1. **direction** — `planner` files `direction-brief.md` → asks
   *"Plan ch.N?"*
2. **plan** — `chapter-planner` locks `work/ch-NNN/spec.md` via
   ONE decision-table + concurrent plan-review → asks *"Write?"*
3. **draft** — `chapter-drafter` drafts + verifies (battery +
   counts + mechanics_check + READ + VERIFY probes) → asks
   *"Sync?"*
4. **closeout** — `planner` syncs the handoff → `run-chapter`
   stamps shipped → Part 1's ask again.

A "yes" invokes the next part; anything else stops with state +
the resume line. *"Run ch.N through"* = documented pre-auth —
unattended until a decision-table/finding needs the author.

## Templates

Register packs live engine-level at `templates/<name>/` —
adopted by name via `meta.md`'s `**Template:**` row, never copied
or forked. Novel deltas layer via `work/tools/*.local.conf`;
`bible/checker-config.md` stays novel-local (voice fingerprints).

## The ledgers (bounded, cite-required)

`state.md` `people.md` `plot.md` `mechanics.md` `progression.md`
`arc.md` `log.md` — section shapes + caps in
`canon/schemas/state-schema.md`. Every row carries a cite
(`[ch.N]` etc. — `canon/schemas/spec-tags.md`); an uncited row is
invented state. Bounds have cold paths (`canon-archive.md`,
`cold-cast.md`, `growth.md`); a section over cap is BOUND-ALARM —
compact/migrate at once. `tools/TRACKER_MAP` resolves legacy
tracker names → ledger sections.

## Non-negotiable gates

- **The pack** — `work/ch-NNN/pack.md` is compiled by
  `tools/pack.py` from the ledgers; a chapter never drafts from
  memory. `PIN-GAP`/`PIN-COVERAGE` rows mean fix the source,
  never guess.
- **Verbatim sync** — handoff deltas apply verbatim or become
  `CONTRADICTION` findings. Never silently absorb (the drift
  class).
- **Stamp = artifact** — `run-state.md` marks flip only on
  artifact existence (SYNC_GATE; the receipt-stack class).
- **Cold contexts** — plan-review, READ, VERIFY, bible-audit,
  prose-window run intent-stripped; a warm check re-reads its
  own guesses (the corrupted-audit class).
- **Dispositions** — every finding resolves FIXED /
  KEEP-with-reason / FALSE-POSITIVE-with-evidence; "minor" is
  not a disposition; ship needs a clean recheck by a non-fixer.
- **prose-window** — fresh before each brief (stale → `audit`'s
  window trigger; the brief still files, the flag is named).
- **DOB** — every person card carries `Born:` (TA year; `~TA
  9XX, est.` for soft cues; ensembles/orgs `Born: n/a`).
- **Card locks** — cards lock `canon-pending` + index row; only
  `audit`'s creation audit flips LOCKED.
- **Relationships before debut** — keystone dyads exist pre-
  debut (`forge-specs/dyad.md`).
- **Breadth contract** — a system isn't locked until its
  instance manifest is filed (`forge-specs/system.md`).
- **Waves stay open** — creation + chapter-design elicitation
  runs until the author calls enough; click-only picks are
  shallow waves (`canon/creation/wave-protocol.md`).
- **The design log** — book-start brainstorm (premise, world,
  trajectories) treats picks as provisional; every ratified
  point lands in `work/design-log.md` at the time, and docs
  compile from the file — never from chat memory.
- **Meta suggestions** — brainstorm waves run the signal pass:
  a web check where the tool exists + every suggestion lands
  what/how/why-cited; a vibe doesn't enter the wave
  (`canon/creation/wave-protocol.md`).
- **Re-run rules** — every new gate/rule needs a selftest
  fixture that fires it, an enforcement mechanism, and a
  removal condition (`tools/selftest/run.sh` is the engine's
  own verification).
- **The ask-rule** — no part auto-invokes the next; declined
  handoffs never soften requirements.

## Honest measurement

Conformity is mechanically checkable; reader impact is not —
gates prove craft-classes are absent, never that prose is good.
The only quality marks: author-filed `grades.md` rows (optional
forever, never asked, never blocking) and post-publish reader
signal. Unmetered axes (token cost) name their proxy, never a
fake count.
