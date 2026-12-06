# novel-layout — the dir tree and what each file IS

Every file is one of four kinds: **ledger** (bounded, cite-required,
cold-pathed), **card** (depth layer, locked via creation gates),
**doc** (designed canon — premise, system, plans), **artifact**
(per-chapter work files). A file that doesn't know its kind accretes.

```
novels/<slug>/
  premise.md        doc  — the book contract (premise-forge)
  contract.md       doc  — reader promise · genre tags · PAYS rows ·
                           pacing register (slimmed v1 contract)
  system.md         doc  — THE RULEBOOK [MECHANICS novels]: stat/
                           resource schema · source+currency economy ·
                           advancement rules + ladder · gates · access ·
                           cost/counterplay grammar · failure states ·
                           reader-facing clarity map · lane/instance
                           manifest · mystery-reserve
  state.md          ledger — ≤~2pp working set (sections below)
  people.md         ledger — dyads + arc-stages, main cast only
  plot.md           ledger — foreshadow · reveal-schedule · callbacks ·
                           world-threads · b-plots
  mechanics.md      ledger — live rulings: mechanics used, costs paid,
                           precedents set — cite-required [MECHANICS]
  progression.md    ledger — entity×metric×value×cite, current values
                           only [MECHANICS]
  arc.md            ledger — position + lookahead (needs-spec flags)
  log.md            ledger — append-only chapter rows
  run-state.md      ledger — pipeline position (runner)
  growth.md         doc   — the MC person-ladder (architect designs,
                           planner tracks stage)
  canon-archive.md  ledger — cold file: migrated texture, cites kept
  cold-cast.md      ledger — cold file: dormant entities
  waivers.md        ledger — numbered waiver rows (cost-before-accept)
  grades.md         ledger — optional author grades, never asked
  prose-window.md   doc   — the cold felt-read of recent chapters
                           (audit-owned, ~3ch cadence)
  bible/            CARDS + CANON DOCS — the depth layer
    index/          card registry — INDEX.md + per-category indexes;
                    every card has a row: status canon-pending|LOCKED
    characters/ creatures/ places/ orgs/ items/ powers/ abilities/
    world/          — the macro docs: overview, history, factions,
                      economy, culture, calendar
    style.md        register spec (template-resolved or novel-local)
    checker-config.md — novel-local check arming (voice fingerprints,
                           convention pins, waived/inverted rows)
    chapter-shapes.md — legal opening/macro/closing forms
    premise-gate.md  — the filed premise verdict (LOCKS/MEND/RETHINK)
    anchor/         ledger+source — the register exemplar: manifest.md
                    (provenance+status) · source/*.txt (never drafted
                    from) · excerpts/<tag>.txt · fingerprint.md
                    (canon/craft/anchor-method.md)
  plans/            docs — book.md · arc.md · phase-NN.md (architect)
  work/design-log.md  artifact — the book-start design record:
                      every ratified point + options weighed +
                      rejects + open threads (wave-protocol
                      §design-log; docs compile from it)
  work/ch-NNN/      artifacts — spec.md · pack.md · plan-review.md ·
                    draft.txt · read-report.md · verify-report.md ·
                    receipt.md · handoff.md  (~8 files + chapters/)
  chapters/         shipped prose — ch-NNN.txt
  exports/          publish output
  tools/            the arithmetic layer (copied at init —
                    self-contained per novel)
```

## The boundary rules

- **Ledgers stay indexes; cards hold depth.** A ledger row is one
  line + a cite — detail lives in `bible/` cards. A ledger that
  starts carrying paragraphs has become a card-in-disguise (flag).
- **Root = tracking; bible/ = canon+depth; plans/ = designed spans;
  work/ = per-chapter + design-session artifacts.** New files get a
  kind and a home or they're scope-creep.
- **`[MECHANICS]` files exist when the novel has a systems layer**
  (the genre default) — `system.md`+`mechanics.md`+`progression.md`
  arm together; a no-systems novel skips all three with zero tax.
- **tools/ is copied per novel** — the novel stays self-contained
  and portable; engine-side `tools/` is the canonical source.
- **`story-bible/` name is retired** — `bible/` is the depth layer;
  the root ledgers are the tracking layer. The old name flattened
  the distinction.
