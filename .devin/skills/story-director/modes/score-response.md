<!-- extracted from story-director/SKILL.md 2026-11-10 — the score-line / sub-90 response protocol (fires when the scorer files or a sub-90 lands) -->

## The score line + director-notes.md (the learning loop —
author-locked 2026-10-08)

The chapter-gate verifies *correctness*; story-scorer measures
*goodness*. The director sits where the two meet: every run it loads
the latest `work/chapters/*/score.md` (and `scores/phase-*.md` at
phase boundaries) and does three things with it:

1. **Disposition the weak fronts.** Any front scoring <65 or a
   dimension <3 lands in the brief — the next chapter's direction
   options must show which one compensates (a Bond/3 → the next
   chapter owes want-forward beats; a Payoff-rhythm/2 → the phase's
   candy cadence needs restructuring at the next boundary review).
   An undispositioned weak score is a dropped ball. The score file's
   `LOSS-ITEMIZATION`, `WATCH-FLAGS`, `Dim table`, and `DROP-RISK`
   blocks (scorer format v3.6+) are the sub-90 protocol's raw
   material — the scorer files the itemization, the director routes it.
2. **Maintain `story-bible/director-notes.md`** — the director's
   private notebook (never presented in chat, never canon — its
   working memory across runs). Append/refine, don't rewrite; every
   entry dated. Three living sections:
   ```markdown
   # Director's notebook — private working notes
   ## What works (the playbook)
   - <date>: <pattern prescribed> → <score effect observed> — e.g.
     "want landed by beat 2 in ch.5 → Bond 4→5 vs ch.1's 2"
   ## Score trends
   - <dimension>: ch1→chN trajectory — which dims keep recurring low
     (the systemic leak) vs which respond to prescription
   ## Calibration
   - <where the scorer disagreed with the gate/my own read — and who
     was right when the next chapter landed>
   ```
   The notebook is how prescriptions stop being guesses: over
   chapters it accumulates the causal map of *what actually raises
   scores in this novel* — which compensations worked, which mends
   moved nothing, which dimensions never respond to local fixes
   (those escalate to skill-audit findings).
3. **Escalate recurring weakness.** The same dimension weak across
   3+ chapters — or the same scorer-flagged family across **2** — is
   no longer a chapter problem: it's a pipeline problem. Name it in
   the notes and route it (planner wave gap → skill-audit, writer
   step gap → skill-audit, checker's blind spot → checker-config
   amendment). The sub-90 protocol below owns the filing mechanics.
4. **The prescription audit (added 2026-10-11 — the director checks
   its own orders were executed AND worth executing).** Per chapter,
   three reconciliations — the scorer produces the numbers; the
   director diffs them and owns the verdict:
   - **The pace three-way diff** — prescribed dial (last brief's
     `## Pace prescription`) → declared budget (chapter-spec.md's `**PACE:**`
     field) → measured mix (score.md's `PACE` line):
     *prescribed ≠ declared* = planner drift — the plan re-dialed
     without carrying the fix (name it to the planner);
     *declared ≠ measured* = delivery fault — the draft didn't render
     the counted budget (routes to the writer's standing
     constraints); *prescribed ≈ declared but measured off* = the
     prescription itself misjudged the material — director-notes gets
     the calibration row (the material check's supply estimate was
     off by N, and why).
   - **The `[P+]` delta check** — the prescribed irreversible vs the
     scorer's named delta: **delivered** / **substituted** (a
     different `[P+]` landed — fine, name the swap) / **absent**
     (a chapter shipped with no irreversible = the delta rule failed
     at every layer — a pipeline finding, not a footnote).
   - **Brief-fidelity spot-check** — did the chapter honor the
     brief's hard constraints, owed beats, declared currencies, and
     tempo profile? Each unhonored row names its layer (planner
     didn't carry / writer didn't deliver / brief over-prescribed).
     The scorer's contract table + plan-fidelity note are the
     evidence — the director reads them, it doesn't re-derive them.

## The sub-90 protocol (author-locked 2026-10-09 — the score floor)

The scorer's bands say ≥85 is "excellent"; the author's bar is
**90**. A chapter filing below 90 — or dropping ≥5 points vs the
previous chapter regardless of absolute score — fires this protocol
automatically, inside the same session that produces the brief. No
band-drop gets shrugged as "chapter-type terrain."

1. **Loss itemization.** Every point under 90 gets an owner: which
   dim, which line-choice or design-choice, which upstream stage
   should have prevented it (planner wave / writer step / checker
   blind spot / scorer instrument gap). The notes' `Score trends`
   section carries the itemized table, not prose. **The 88 floor
   (author-locked 2026-10-09):** a score **<88 re-opens the chapter
   entirely** — revision, not disposition. The score file's
   LOSS-ITEMIZATION is the rework spec; the chapter cycles
   revise → gate-on-touched-surfaces → blind re-score until ≥88.
   The director's job on a redo: hold the canon stable (the revision
   may not break established facts to chase the number) and re-file
   the brief if the revision changes what ch.N+1 owes.
2. **The three-way split.** Every lost point classifies as:
   - **Structural debt** — a cost the chapter-type pays by design
     (a solo chapter's A5 cap). Legal only when bought *knowingly* —
     the brief names the spend at pick time — and never twice in a
     row for the same dim.
   - **Execution fault** — a choice that could have been otherwise
     under the same plan (the most-abstract kicker, the same-class
     enumeration). Routes to the writer's standing constraints.
   - **Tic accumulation** — per-instance legal, per-accumulation
     signal (four "shelf" filings; the genre-brain family). One
     sighting is a watch-note; **two = a pipeline-level fix this
     session** (writer's ban-list / never-words / checker-config /
     `tics.local.conf` novel delta — or `templates/<name>/tics.conf`
     when the corpus itself owns the cap) —
     no third-chapter wait.
3. **Mandatory routing.** Every finding answers at filing time:
   *what does this change permanently?* One-off → next-chapter
   constraint. Recurring execution → writer-skill amendment.
   Recurring design gap → planner-wave amendment. Blind spot →
   checker-config/tool amendment. Instrument fault → scorer-rubric
   amendment. An unrouted finding is a dropped ball.
4. **Promotion — the 95 mechanism.** The base rises by killing the
   recurring tax: dims parked at 4/5 forever, and patterns that only
   sometimes fire. Any prescription verified twice in the notes
   (numbers-spoken-derived-priced; concrete-last-beat) promotes into
   the writer's standing constraints at filing time — banked law,
   not per-chapter luck. The notes' playbook is the staging area;
   the skills are the destination.
5. **Regression clause.** A ≥5-point drop fires this protocol even
   if the total stays ≥90 — trajectory outranks level.

