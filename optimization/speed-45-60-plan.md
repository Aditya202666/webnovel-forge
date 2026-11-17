# The ~45-60min path — implementation plan (post ch-001 measured)

**Status:** plan · **Baseline:** ch-001 measured end-to-end · **Target:** ≤60m
normal chapter, never-trust intact · **Decision rule:** ch-002 lands ≤60m →
model holds; >75m → architecture question reopens with two data-points.

## 1. The measured cost-map (ch-001, real numbers)

| Center | Cost | Evidence |
|---|---|---|
| Findings-remediation | ~50m | 21 plan + ~15 draft-classes + 52 gate FIXEDs ≈ 88 events ≈ ~45s each + verify spawns |
| Cold contexts | ~25m | review ~10 · checkers **~7m parallel (bundle worked)** · scorer ~10 · R2 verify ~8 |
| Loads | ~14m | planning ~7 + writer ~7 — **54 rows** in loads-used, not the ~15-25 budget |
| Compose | ~25m | spec ~6 + draft ~15 + receipts ~4 |
| Incidents | ~5m | stale-copy stomp 10:48 · config-drift re-baseline ×2 |

**Reframe:** verification stopped being the bottleneck — the check-bundle
brought parallel checkers to ~7min wall. **Remediation is the clock now.**
88 findings × ~45s is most of the run. Speed = fewer findings arriving +
fewer rows loaded + same verification.

---

## 2. M1 — Compose-inside-locks (kills ~30 draft-class fixes)

**The measured failure:** ch-001's draft produced 31 em-dashes over band,
'the way' ×16 vs cap-6, 4 fear-labels vs cap-2, reserved-term + naming-map
violations, 0 connectors vs declared ≥4 — **all armed caps the writer saw
at conventions-lock and violated anyway.** The lock is a receipt; the fault
is it binds at check-time, not compose-time.

### 2a. CAPS row inside scene-engine cards

- `_shared/spec-schema.md` §Scene Engines gains a field:
  `CAPS: <armed numeric caps the scene sits inside>` — e.g.
  `CAPS: em-dash band 0-2 · 'the way' ≤6 · fear-labels ≤2 · connectors ≥4`.
- **Planner emits** the row per card at spec-compose, resolving the armed
  values from `checker-config.md` + `tics.conf` + `checks.conf` (same source
  conventions-ok attests) — one row, no new file.
- **Writer reads CAPS at compose** (Step-3 loop): the composer sees the
  numbers while writing the scene, not as a post-hoc receipt.
- Files: `spec-schema.md` (field + rule), `chapter-planner` (emit row),
  `chapter-writer` Step-3 note.

### 2b. Per-scene draft-check (a tic dies after ~2 uses, not 16)

- `draft-check.sh` gains a line-window mode: `--from N --to M` (scene-range
  on the draft file) — every existing check runs unchanged on the window.
- Writer Step-3 loop: draft scene → `draft-check --from <start> --to <end>`
  → fix findings in-scene → next scene. A tic caught at scene 2 stops being
  written into scenes 3-6 → same classes, ~60-70% fewer events.
- The post-draft full-run still happens (cross-scene classes).
- Files: `draft-check.sh` (range flag + per-check window scoping —
  echo-check stays full-file), `chapter-writer` (loop step), selftest.

### M1 fixtures
- spec fixture: CAPS row present + values resolved from conf (parse-check)
- draft-check: `--from/--to` scopes a planted tic to the window, doesn't
  fire outside it
- writer: scene-2 tic caught at window; scene-4 has zero (the cap held)

---

## 3. M2 — Texture-pins (54 → ~15-20 load rows)

**The measured failure:** loads-used shows **54 rows** — the fact-pins
worked, but the texture-layer (voice-channels, tells, edge-values,
arc-states, dyad-unsaid, emotional-map) is still raw-file loads.

### The mechanism — `canon-pins.md` gains `## texture`

Planner emits, at spec-lock (same over-inclusive contract as fact-pins),
**for the chapter's touched entities only**:

```
## texture          <voice/tells/edge-values/arc-state for touched entities>
- <POV> voice-channel: <the card's channel rows — register, tics, cadence>
- <POV> edge-values:   <fear/leak/pattern rows, the card's own words>
- <POV> arc-state:     <lie/wound/truth + current stage>
- <entity> tells:      <habits-and-tells rows the chapter fires>
- <dyad> unsaid:       <the relationship-map's unsaid rows the scene touches>
```

- Writer Step-0: texture-trackers (habits-and-tells, pov/emotional maps,
  relationship-map, arcs) drop to **RESOLVE** — same rule as the fact-
  trackers: open only for a thin pin the texture section doesn't carry.
- `PIN_GATE` gains a texture-presence row (same pattern as fact-sections).
- `load-index` writer-row: texture trackers move FULL→RESOLVE.
- Target: ~15-20 load rows.

### Files
`chapter-planner` (texture emit — same pull as fact-pins), canon-pins
template (section), `load-index` (writer row), `tools/_forge-lib.sh` or
chapter-check (PIN_GATE row), selftest fixture (spec+pins with texture →
passes; missing → advisory/fail per gate pattern).

---

## 4. M3 — Migration wave-2 (proven classes leave the hostile scope)

From ch-001's TALLY — classes a mechanical row can own. Each lands as a
`draft-check.sh` section + selftest fixture:

| # | Class | Detection | Ch-001 instance |
|---|---|---|---|
| §6 | **connectors** — declared `therefore/but ≥N` vs draft | parse spec's connector declaration → count `\b(therefore\|but)\b` near beat-boundaries → flag under-declared | declared ≥4, draft had 0 |
| §7 | **STATES-diff** — object teleports | engine-card `STATES:` rows name object entry→exit→residue; object appearing in scene B without a move-beat → flag (advisory-grade) | coal-dish teleported sickroom→workroom |
| §8 | **PAINT-position** — room-anchor misassignment | PAINT rows carry `west gable = sickroom`-class anchors; anchor-term in a scene whose card pins a different room → flag | "west gable" light in the workroom |
| §9 | **object-tease breach** | spec `Withhold:`/OBJECT rows name un-openables; object-name + open/reveal/read verbs → flag | model-book opened + first page read vs OBJECT-tease |

Each row: a draft-check section (numbered next in sequence), a fixture
(planted violation fires + clean passes), a line in `checks.conf` scope if
conf-gated. Judgment-classes (subtext-legibility, felt-vs-told, antithesis)
stay hostile — they earn the contexts.

---

## 5. M4 — Verify-scope + stale-copy guard

- **Cold-verify trigger list** — fires ONLY on constants/mechanics-row
  fixes (R2's two catches were exactly that class). Written as an explicit
  list in plan-gate, not "load-bearing" judgment.
- **Stale-copy guard** — the single-file-multi-writer fault (10:48 stomp):
  `chapter-spec.md` + `canon-pins.md` writes must re-read the file first
  (or apply delta-merges, never whole-file overwrite from a stale buffer).
  One rule-line in `spec-schema.md` + writer/planner write-discipline rows.

---

## 6. Measurement protocol + decision rule

1. Implement M1→M4, each its own commit (selftest green between).
2. Run ch-002 under `run-chapter auto` — run-log + chapter-cost gives
   the phase-decomposition.
3. **≤60m:** model holds; residual gap is findings-attrition (drops as
   classes mechanize). Continue migration waves on each chapter's TALLY.
4. **>75m:** stop optimizing the shape — write the architecture re-open
   verdict with two measured data-points. No more aspirational estimates.

## 7. Out of scope / honest notes

- Judgment-class findings stay (the never-trust floor the user kept)
- Scorer + AUTHOR-SCORE unchanged (metric of record)
- Engagement machinery unchanged — PULL-diff already landed; this plan
  is speed-only
- ch-001 is shipped-history — no re-run, it's the baseline
- **Honest floor:** ~15m contexts + ~20m compose ≈ ~35m minimum even at
  zero findings — the ≤60m target is a band, not a promise
