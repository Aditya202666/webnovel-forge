#!/usr/bin/env bash
# selftest — smoke-checks the chapter gate end-to-end in a throwaway novel.
# Run: bash tools/selftest/run.sh   (from the engine root; exits non-zero on failure)
set -u
here="$(cd "$(dirname "$0")" && pwd)"
GATE="$here/../chapter-check.sh"
tmp=$(mktemp -d /tmp/forge-selftest.XXXXXX); trap 'rm -rf "$tmp"' EXIT

nov="$tmp/novel"
mkdir -p "$nov/work/tools" "$nov/work/chapters/ch-001" "$nov/story-bible/characters"
printf -- '- **Template:** none\n' > "$nov/story-bible/meta.md"
cat > "$nov/work/tools/checks.conf" <<'EOF'
WORD_HARD_FLOOR=5
WORD_FLOOR=5
DOB_GATE=0
CALENDAR_GATE=0
LOOKAHEAD_SWEEP=0
ABSTRACTION_BAN=1
CORRUPTION_FAMILY=1
LOADS_PATH_GATE=1
TICS_FILE=''
EOF

chap="$nov/work/chapters/ch-001.txt"
printf 'The stone wall was cold.\n\nHis hand touched it.\n' > "$chap"

pass=0; failn=0
ok()  { echo "ok   $1"; pass=$((pass+1)); }
bad() { echo "XX   $1"; failn=$((failn+1)); }

run_gate() { FORGE_TOOLS_DIR="$nov/work/tools" bash "$GATE" "$chap" 2>&1; }

# 1. clean micro-chapter → PASS
out=$(run_gate); rc=$?
[ $rc -eq 0 ] && ok "clean chapter exits 0" || { bad "clean chapter: want exit 0, got $rc"; echo "$out" | tail -5 | sed 's/^/       /'; }

# 2. 'would decided' corruption → FAIL
printf 'He would decided to stay. The wall was cold.\n' >> "$chap"
out=$(run_gate); rc=$?
{ [ $rc -ne 0 ] && echo "$out" | grep -q 'would+V2'; } && ok "corruption FAILs" || bad "corruption: want FAIL 'would+V2'"

# 3. malformed tic regex → regex-error message, not a silent zero
printf 'bad-tic ::: (unclosed ::: 0\n' > "$nov/work/tools/tics.conf"
out=$(run_gate); rc=$?
echo "$out" | grep -q 'regex error' && ok "bad tic regex surfaces as error" || bad "bad tic regex silently counted 0"
rm -f "$nov/work/tools/tics.conf"

# 4. fabricated load → LOADS-NOFILE + FAIL
printf 'LOADED def-not-real-xyz.md used-at test\n' > "$nov/work/chapters/ch-001/loads-used"
head -2 "$chap" > "$chap.tmp" && mv "$chap.tmp" "$chap"   # restore clean draft
out=$(run_gate); rc=$?
{ [ $rc -ne 0 ] && echo "$out" | grep -q 'LOADS-NOFILE'; } && ok "fabricated load FAILs" || bad "fabricated load passed silently"
rm -f "$nov/work/chapters/ch-001/loads-used"

# 5. named-but-missing template → hard FAIL (gates can't run disarmed)
printf -- '- **Template:** nope-xyz\n' > "$nov/story-bible/meta.md"
out=$(run_gate); rc=$?
{ [ $rc -ne 0 ] && echo "$out" | grep -q 'is missing'; } && ok "missing template FAILs closed" || bad "missing template silently disarmed"
printf -- '- **Template:** none\n' > "$nov/story-bible/meta.md"   # restore

# 6. shipped-wrapper logic — canonical path misses (engine named 'engine-x'),
#    glob fallback must find it; FORGE_TOOLS_DIR resolves novel-local confs.
proj="$tmp/proj"
slug="$proj/novels/slug"
mkdir -p "$proj/engine-x/tools" "$slug/work/tools" "$slug/work/chapters/ch-001" "$slug/story-bible"
printf -- '- **Template:** none\n' > "$slug/story-bible/meta.md"
cp "$nov/work/tools/checks.conf" "$slug/work/tools/checks.conf"
cp "$GATE" "$proj/engine-x/tools/chapter-check.sh"
cat > "$slug/work/tools/chapter-check.sh" <<'EOF'
#!/bin/bash
d="$(cd "$(dirname "$0")" && pwd)"
eng="$d/../../../../webnovel-forge/tools/chapter-check.sh"
[ -f "$eng" ] || eng=$(ls -d "$d"/../../../../*/tools/chapter-check.sh 2>/dev/null | head -1)
[ -n "$eng" ] || { echo "chapter-check.sh not found" >&2; exit 1; }
export FORGE_TOOLS_DIR="$d"
exec bash "$eng" "$@"
EOF
printf 'The wall was cold. His hand touched it.\n' > "$slug/work/chapters/ch-001.txt"
out=$(bash "$slug/work/tools/chapter-check.sh" "$slug/work/chapters/ch-001.txt" 2>&1); rc=$?
[ $rc -eq 0 ] && ok "wrapper glob-resolves engine + novel confs" || bad "wrapper broken (rc=$rc): $out"

# --- extended: bible-gate fixtures ------------------------------------
# arm the artifact gates (checks.local.conf layers over the fixture conf)
cat > "$nov/work/tools/checks.local.conf" <<'EOF'
DOB_GATE=1
CALENDAR_GATE=1
LOOKAHEAD_SWEEP=1
EOF

# 7. DOB gate — a character card without Born: FAILs; Born: fixes it
printf 'name: Aldan\n' > "$nov/story-bible/characters/aldan.md"
out=$(run_gate); rc=$?
{ [ $rc -ne 0 ] && echo "$out" | grep -q 'missing Born'; } && ok "card without Born: FAILs" || bad "DOB gate passed a card missing Born:"
printf 'name: Aldan\nBorn: ~Y.390, est.\n' > "$nov/story-bible/characters/aldan.md"

# 8. calendar row — calendar.md exists but has no ch.1 row → FAIL; row → PASS
printf '# cal\n| 2 | later |\n' > "$nov/story-bible/calendar.md"
out=$(run_gate); rc=$?
{ [ $rc -ne 0 ] && echo "$out" | grep -q 'date-log row'; } && ok "missing ch.1 calendar row FAILs" || bad "calendar gate passed with no ch.1 row"
printf '# cal\n| 1 | Seedmonth 12 |\n| 2 | later |\n' > "$nov/story-bible/calendar.md"

# 9. lookahead — a ❌ row citing ch.1 in the Need cell but due ~ch.99 must NOT
#    fire (deadline is the For column); due ~ch.1 must fire
printf '| Need | For | Owner | Status |\n| row planted ch.1 long ago | due ~ch.99 | x | ❌ owed |\n' > "$nov/story-bible/lookahead.md"
out=$(run_gate); rc=$?
[ $rc -eq 0 ] && ok "Need-cell ch.N not misread as needed-by" || bad "lookahead sweep read a Need-cell ch.N as the deadline"
printf '| Need | For | Owner | Status |\n| row planted long ago | due ~ch.1 | x | ❌ owed |\n' > "$nov/story-bible/lookahead.md"
out=$(run_gate); rc=$?
{ [ $rc -ne 0 ] && echo "$out" | grep -q 'past-due'; } && ok "past-due lookahead row FAILs" || bad "lookahead past-due row passed"
rm -f "$nov/story-bible/lookahead.md"

# 10. out-of-novel load — a declared path escaping the novel must not resolve
printf 'x\n' > "$tmp/escape-not-novel-xyz.md"
printf 'LOADED ../escape-not-novel-xyz.md used-at test\n' > "$nov/work/chapters/ch-001/loads-used"
out=$(run_gate); rc=$?
{ [ $rc -ne 0 ] && echo "$out" | grep -q 'LOADS-NOFILE'; } && ok "out-of-novel load FAILs" || bad "external file satisfied the load gate"
rm -f "$nov/work/chapters/ch-001/loads-used"

# 11. window gate — gating a NEW draft: the window legitimately covers only
#     shipped chapters (it's refreshed post-ship). ch-002 ships, ch-003 drafts.
printf 'WINDOW_GATE=1\n' >> "$nov/work/tools/checks.local.conf"
printf '# cal\n| 1 | Seedmonth 12 |\n| 2 | later |\n| 3 | later still |\n' > "$nov/story-bible/calendar.md"
printf 'line one. The wall was cold again.\n' > "$nov/work/chapters/ch-002.txt"
printf '# window\n## Verdict: PROGRESSING\ncovers ch.2 — cites 2:1.\n' > "$nov/story-bible/prose-window.md"
printf 'line one. The wall was cold again.\n' > "$nov/work/chapters/ch-003.txt"
gate_ch3() { FORGE_TOOLS_DIR="$nov/work/tools" bash "$GATE" "$nov/work/chapters/ch-003.txt" 2>&1; }
out=$(gate_ch3); rc=$?
[ $rc -eq 0 ] && ok "window covering last shipped passes the new draft" || { bad "WINDOW_GATE false-FAIL on fresh draft"; echo "$out" | tail -6 | sed 's/^/       /'; }
printf '# window\n## Verdict: PROGRESSING\ncovers ch.1 — cites 1:1.\n' > "$nov/story-bible/prose-window.md"
out=$(gate_ch3); rc=$?
{ [ $rc -ne 0 ] && echo "$out" | grep -q 'stale'; } && ok "stale window FAILs" || bad "stale window passed"
printf '# window\n## Verdict: PROGRESSING\nno chapter cites here.\n' > "$nov/story-bible/prose-window.md"
out=$(gate_ch3); rc=$?
{ [ $rc -ne 0 ] && echo "$out" | grep -q 'cites no ch'; } && ok "cite-less window FAILs" || bad "window with no ch cites passed"
printf '# window\n## Verdict: PROGRESSING\ncovers ch.2 — cites 2:1.\n' > "$nov/story-bible/prose-window.md"

# 12. chain gate — previous chapter with no sidecar dir FAILs; audit.md +
#     a director-brief covering ch.N pass; a stale brief FAILs
printf 'CHAIN_GATE=1\n' >> "$nov/work/tools/checks.local.conf"
out=$(gate_ch3); rc=$?
{ [ $rc -ne 0 ] && echo "$out" | grep -q 'sidecar dir'; } && ok "missing prev-chapter sidecar dir FAILs" || bad "chain gate passed with no prev artifacts"
mkdir -p "$nov/work/chapters/ch-002/audit"
touch "$nov/work/chapters/ch-002/audit/TALLY.md"
printf '# Director Brief — for ch.3 (filed 2026-11-12, after ch.2 gate)\n' > "$nov/story-bible/director-brief.md"
out=$(gate_ch3); rc=$?
[ $rc -eq 0 ] && ok "chain gate passes with audit+brief" || { bad "chain gate still FAILs with artifacts"; echo "$out" | tail -6 | sed 's/^/       /'; }
printf '# Director Brief — for ch.2 (filed 2026-11-11, after ch.1 gate)\n' > "$nov/story-bible/director-brief.md"
out=$(gate_ch3); rc=$?
{ [ $rc -ne 0 ] && echo "$out" | grep -qi 'brief'; } && ok "stale brief FAILs the chain gate" || bad "stale brief passed the chain gate"
printf '# Director Brief — for ch.3 (filed 2026-11-12, after ch.2 gate)\n' > "$nov/story-bible/director-brief.md"

# 13. POV fence parity — an unclosed *** X's POV *** open FAILs
printf 'line one. The wall was cold again.\n*** Ivo'"'"'s POV ***\nsecond line, never closed.\n' > "$chap"
out=$(run_gate); rc=$?
{ [ $rc -ne 0 ] && echo "$out" | grep -q 'POV-open fences'; } && ok "unclosed POV fence FAILs" || { bad "unclosed POV fence passed"; echo "$out" | tail -6 | sed 's/^/       /'; }
printf 'line one. The wall was cold again.\n' > "$chap"

# 14. waiver gate — an 'author-waived' claim with no W-NN row FAILs
# (gate ch-003 from here on: ch-002/003 exist, so ch-001 would read as stale)
printf 'WAIVER_GATE=1\n' >> "$nov/work/tools/checks.local.conf"
mkdir -p "$nov/work/chapters/ch-003"
printf 'PLAN: none (author-waived)\n' > "$nov/work/chapters/ch-003/loads-used"
out=$(gate_ch3); rc=$?
{ [ $rc -ne 0 ] && echo "$out" | grep -q 'waiver'; } && ok "uncited waiver FAILs" || bad "uncited author-waived passed"
printf '# waivers\nW-01: pack skip ruled 2026-11-09\n' > "$nov/story-bible/waivers.md"
printf 'PLAN: none (author-waived, W-01)\n' > "$nov/work/chapters/ch-003/loads-used"
touch "$nov/story-bible/prose-window.md"   # shipped-file writes above made the window stale-by-mtime
out=$(gate_ch3); rc=$?
[ $rc -eq 0 ] && ok "cited W-NN waiver passes" || { bad "cited waiver still FAILs"; echo "$out" | tail -8 | sed 's/^/       /'; }
rm -f "$nov/work/chapters/ch-003/loads-used"

# 15. glimpse cadence — rolling window with no POV fence FAILs
printf 'GLIMPSE_WINDOW=3\n' >> "$nov/work/tools/checks.local.conf"
out=$(gate_ch3); rc=$?
{ [ $rc -ne 0 ] && echo "$out" | grep -q 'POV-glimpse'; } && ok "glimpse-less window FAILs" || bad "glimpse cadence passed with no fences"
printf '*** Ivo'"'"'s POV ***\nline one. The wall was cold again.\n***\n' > "$nov/work/chapters/ch-001.txt"
touch "$nov/story-bible/prose-window.md"   # shipped-file writes above made the window stale-by-mtime
out=$(gate_ch3); rc=$?
[ $rc -eq 0 ] && ok "glimpse fence in window passes" || { bad "glimpse fence still FAILs"; echo "$out" | tail -8 | sed 's/^/       /'; }
# keep the fence: GLIMPSE_WINDOW stays armed for the remaining tests

# 16. usedcite — a quoted used-at span must resolve inside the LOADED file
printf 'USEDCITE_GATE=1\n' >> "$nov/work/tools/checks.local.conf"
printf 'real phrase that exists\n' > "$nov/story-bible/contract.md"
printf 'LOADED story-bible/contract.md used-at "this span was never written anywhere"\n' > "$nov/work/chapters/ch-003/loads-used"
out=$(gate_ch3); rc=$?
{ [ $rc -ne 0 ] && echo "$out" | grep -q 'USEDCITE-PHANTOM'; } && ok "phantom used-at quote FAILs" || bad "phantom used-at quote passed"
printf 'LOADED story-bible/contract.md used-at "real phrase that exists"\n' > "$nov/work/chapters/ch-003/loads-used"
touch "$nov/story-bible/prose-window.md"   # shipped-file writes above made the window stale-by-mtime
out=$(gate_ch3); rc=$?
[ $rc -eq 0 ] && ok "resolving used-at quote passes" || { bad "real used-at quote FAILs"; echo "$out" | tail -6 | sed 's/^/       /'; }
rm -f "$nov/work/chapters/ch-003/loads-used" "$nov/story-bible/contract.md" "$nov/story-bible/waivers.md"

# 17. naming gate — the registry is enforced: unlanded canon-names, dialogue-
#     only role-nouns, and bible-terms in narration FAIL; a spoken-carrier
#     landing and a quote-contained name pass.
printf 'NAMING_GATE=1\n' >> "$nov/work/tools/checks.local.conf"
cat > "$nov/story-bible/narration-names.md" <<'EOF'
## Rowan (primary POV)
- Aldous Vern → **the doorway that didn't kneel** — narration keeps the
  metonym until someone names him on-page
- Osric → **the big one** until he self-names, then **Osric**
- the lv2 attunement's channel → **the plant-feel** — "Attunement" stays
  a bible-term — never on-page
- steward / keeper role-nouns → **dialogue-only** — narration keeps
  "kept the tower," never the role-word
EOF
printf 'line one. "Osric Brannson'"'"'s the whole of it," the big one said.\n' > "$nov/work/chapters/ch-002.txt"   # Osric landed by a spoken carrier
printf 'line one. Vern crossed the lane. The keeper watched. His attunement hummed. Osric waved.\n' > "$nov/work/chapters/ch-003.txt"
out=$(gate_ch3); rc=$?
{ [ $rc -ne 0 ] && echo "$out" | grep -q 'FAIL-NAMING: "Vern"' \
             && echo "$out" | grep -q 'FAIL-NAMING: "keeper"' \
             && echo "$out" | grep -q 'FAIL-NAMING: "Attunement"'; } \
  && ok "unlanded name + role-noun + bible-term FAIL" \
  || { bad "naming gate missed violations"; echo "$out" | tail -8 | sed 's/^/       /'; }
echo "$out" | grep -q 'FAIL-NAMING: "Osric"' \
  && bad "carrier-landed name false-flagged" || ok "spoken-carrier name passes"
printf 'line one. The wall was cold again.\n' > "$nov/work/chapters/ch-003.txt"
touch "$nov/story-bible/prose-window.md"
out=$(gate_ch3); rc=$?
[ $rc -eq 0 ] && ok "clean narration passes naming gate" || { bad "clean narration FAILs"; echo "$out" | tail -8 | sed 's/^/       /'; }

# 18. conventions gate — the writer's convention lock must leave a receipt
printf 'CONV_GATE=1\n' >> "$nov/work/tools/checks.local.conf"
out=$(gate_ch3); rc=$?
{ [ $rc -ne 0 ] && echo "$out" | grep -q 'conventions-ok'; } && ok "missing conventions-ok FAILs" || bad "absent convention receipt passed"
mkdir -p "$nov/work/chapters/ch-003"
printf '# conventions-ok\nnaming-map: x\n' > "$nov/work/chapters/ch-003/conventions-ok"
touch "$nov/story-bible/prose-window.md"
out=$(gate_ch3); rc=$?
[ $rc -eq 0 ] && ok "conventions-ok receipt passes" || { bad "filed receipt FAILs"; echo "$out" | tail -6 | sed 's/^/       /'; }

# 19. hostile plan-review receipt — a locked plan must carry the §5.5
#     fresh-eyes artifact (self-audit is not the gate; legacy
#     plan-verify-* names are the same evidence class)
printf 'PLAN_HOSTILE_GATE=1\n' >> "$nov/work/tools/checks.local.conf"
printf '# plan\nbeats here\n' > "$nov/work/chapters/ch-003/chapter-spec.md"
printf '# self-audit\n§5.4 hunt receipts\nPLAN-CHECK: clean\n' > "$nov/work/chapters/ch-003/plan-notes.md"
out=$(gate_ch3); rc=$?
{ [ $rc -ne 0 ] && echo "$out" | grep -q 'hostile plan-review'; } \
  && ok "missing hostile plan-review FAILs" \
  || { bad "absent hostile review passed"; echo "$out" | tail -6 | sed 's/^/       /'; }
printf '# review\nno findings, no verdict, empty pass\n' > "$nov/work/chapters/ch-003/plan-review-R1.md"
out=$(gate_ch3); rc=$?
{ [ $rc -ne 0 ] && echo "$out" | grep -q 'ceremonial'; } \
  && ok "verdict-less review FAILs as ceremonial" \
  || { bad "stub review passed"; echo "$out" | tail -6 | sed 's/^/       /'; }
printf '# review\n## F-1 — FLAG — a finding\n## Verdict\nships\n' > "$nov/work/chapters/ch-003/plan-review-R1.md"
out=$(gate_ch3); rc=$?
[ $rc -eq 0 ] && ok "real plan-review passes" || { bad "real review FAILs"; echo "$out" | tail -6 | sed 's/^/       /'; }
rm -f "$nov/work/chapters/ch-003/plan-review-R1.md"
printf '# verify\n## F-1 — FLAG — a finding\n## Verdict\nadjust-first\n' > "$nov/work/chapters/ch-003/plan-verify-R1.md"
out=$(gate_ch3); rc=$?
[ $rc -eq 0 ] && ok "legacy plan-verify name accepted" || { bad "legacy verify FAILs"; echo "$out" | tail -6 | sed 's/^/       /'; }
rm -f "$nov/work/chapters/ch-003/plan-verify-R1.md" "$nov/work/chapters/ch-003/chapter-spec.md" "$nov/work/chapters/ch-003/plan-notes.md"

# 20. plan-check.sh — mechanical pre-pass over a locked plan (bible-terms /
#     bare #NN / PRE-LOAD gaps vs load-index / missing risk-register)
printf '# plan\n**PRE-LOAD:** contract.md state-board.md narration-names.md\nAttunement grows the bond.\nThe (#61 row moves.\n' > "$nov/work/chapters/ch-003/chapter-spec.md"
out=$(bash "$here/../plan-check.sh" "$nov/work/chapters/ch-003/chapter-spec.md" 2>&1); rc=$?
{ [ $rc -ne 0 ] && echo "$out" | grep -q 'bible-term "Attunement"'; } \
  && ok "plan-check catches a bible-term" \
  || { bad "bible-term passed"; echo "$out" | sed 's/^/       /'; }
{ echo "$out" | grep -q 'bare #NN'; } \
  && ok "plan-check catches a bare #NN ref" \
  || { bad "bare #NN passed"; echo "$out" | sed 's/^/       /'; }
{ echo "$out" | grep -q 'PRE-LOAD omits'; } \
  && ok "plan-check catches PRE-LOAD gaps" \
  || { bad "thin PRE-LOAD passed"; echo "$out" | sed 's/^/       /'; }
{ echo "$out" | grep -q 'risk-register'; } \
  && ok "plan-check catches missing risk-register" \
  || { bad "missing risk-register passed"; echo "$out" | sed 's/^/       /'; }
printf '# plan\n**PRE-LOAD:** contract.md state-board.md direction-ledger.md pending-ledger.md established-facts.md lookahead.md calendar.md timeline.md director-brief.md narration-names.md chapter-spec.md canon-pins.md checker-config.md style.md chapter-shapes.md audit.md prose-window.md grades.md relationship-map.md progression-log.md reveal-plan.md chapter-pipeline.md character-arcs.md habits-and-tells.md pov-map.md emotional-map.md foreshadowing.md b-plots.md callbacks.md org-board.md glossary.md ledger.md materials-ledger.md chapter-summaries\nCQUESTION: will he keep the room?\nPULL-CURVE: temp ladder\nLOOP-SEED: the niche\nOPENING-PULL: the door\nEXIT-STATE: contest open\nREADER-ENTRY: knows the wake\nK-MODE: dramatic irony\n## Pull manifest\n| pull | due-by | price | mode |\n| loop | ch.1 | memory | K |\n## Risk register\n- rows\npending-#61 paid.\n' > "$nov/work/chapters/ch-003/chapter-spec.md"
out=$(bash "$here/../plan-check.sh" "$nov/work/chapters/ch-003/chapter-spec.md" 2>&1); rc=$?
{ [ $rc -eq 0 ] && echo "$out" | grep -q 'PLAN-CHECK: clean'; } \
  && ok "plan-check passes a complete plan" \
  || { bad "complete plan FAILs"; echo "$out" | sed 's/^/       /'; }
rm -f "$nov/work/chapters/ch-003/chapter-spec.md"

# 21. CONV content — a naming-map pin fabricated vs the registry advisories
printf 'CONV_GATE=1\n' > "$nov/work/tools/checks.local.conf"
printf 'naming-map:\n  Aldous Vern → the doorway-keeper — metonym\n  Aldous Vern → the doorway that didn'"'"'t kneel — metonym\n  Posy → the little girl — lands this chapter\n' > "$nov/work/chapters/ch-003/conventions-ok"
out=$(FORGE_TOOLS_DIR="$nov/work/tools" bash "$GATE" "$nov/work/chapters/ch-003.txt" 2>&1)
{ echo "$out" | grep -q 'the doorway-keeper.*unattested'; } \
  && ok "fabricated naming pin advisories" \
  || { bad "fabricated pin passed"; echo "$out" | grep -i "conv\|unattested" | sed 's/^/       /'; }
{ ! echo "$out" | grep -qE '(little girl|didn.t kneel).*unattested'; } \
  && ok "attested + declared-new pins pass" \
  || { bad "legitimate pin flagged"; echo "$out" | grep -i unattested | sed 's/^/       /'; }
rm -f "$nov/work/chapters/ch-003/conventions-ok" "$nov/work/tools/checks.local.conf"

# 22. draft-check.sh — verbatim-echo vs shipped chapters + underived numbers
printf 'line one. The lanes took it the way the lanes took arithmetic today.\n' > "$nov/work/chapters/ch-001.txt"
printf 'line one. The lanes took it the way the lanes took arithmetic again.\nThe pool read 4,260 souls tonight.\n' > "$nov/work/chapters/ch-003.txt"
out=$(bash "$here/../draft-check.sh" "$nov/work/chapters/ch-003.txt" 2>&1); rc=$?
{ [ $rc -ne 0 ] && echo "$out" | grep -q 'verbatim-echo'; } \
  && ok "draft-check catches a verbatim-echo" \
  || { bad "echo passed"; echo "$out" | sed 's/^/       /'; }
{ echo "$out" | grep -q 'underived number'; } \
  && ok "draft-check catches an underived number" \
  || { bad "underived number passed"; echo "$out" | sed 's/^/       /'; }
printf 'line one. Fresh phrasing for a new morning, nothing borrowed.\n' > "$nov/work/chapters/ch-003.txt"
out=$(bash "$here/../draft-check.sh" "$nov/work/chapters/ch-003.txt" 2>&1); rc=$?
{ [ $rc -eq 0 ] && echo "$out" | grep -q 'DRAFT-CHECK: clean'; } \
  && ok "draft-check passes a clean draft" \
  || { bad "clean draft FAILs"; echo "$out" | sed 's/^/       /'; }

# 22c. pins-check.sh — the pins' ban classes enforced at draft price:
#      never: forms FAIL; reserved-terms advise per occurrence
mkdir -p "$nov/work/chapters/ch-003"
cat > "$nov/work/chapters/ch-003/canon-pins.md" <<'EOF'
## names/forms      <entity → pinned page-form>
- Aldric Vane → "Aldric" (never on-page: "the heir",
  "the dead boy", "the stranger")
- Sylvie Vane → "Sylvie" (never: "the girl")
- Old Keeper → "the keeper" (never lands until ch.5 — "the keeper" debuts then)
## reserved-terms   <forms that must not leak outside their entity>
- "the corridor" — reserved for the western trade-route; not hallways.
EOF
printf 'The boy watched. The heir had been in a cold cellar. A lamp went past in the corridor.\n' > "$nov/work/chapters/ch-003.txt"
out=$(bash "$here/../pins-check.sh" "$nov/work/chapters/ch-003.txt" 2>&1); rc=$?
{ [ $rc -ne 0 ] && echo "$out" | grep -q 'bans "the heir"'; } \
  && ok "pins-check convicts a never: form" \
  || { bad "never: form passed"; echo "$out" | sed 's/^/       /'; }
{ echo "$out" | grep -q 'bans "the keeper"'; } \
  && bad "descriptive (never lands...) paren produced a phantom ban" \
  || ok "descriptive never-paren is not a ban"
{ echo "$out" | grep -q 'reserved-term "the corridor"'; } \
  && ok "pins-check locates a reserved-term hit" \
  || { bad "reserved-term silent"; echo "$out" | sed 's/^/       /'; }
printf 'The heirship ran on results. The corridor contract was due.\n' > "$nov/work/chapters/ch-003.txt"
out=$(bash "$here/../pins-check.sh" "$nov/work/chapters/ch-003.txt" 2>&1); rc=$?
{ [ $rc -eq 0 ] && ! echo "$out" | grep -q 'FAIL'; } \
  && ok "pins-check passes legal carriers (heirship ≠ the heir)" \
  || { bad "legal carriers convicted"; echo "$out" | sed 's/^/       /'; }
# draft-check wiring — the writer's pre-gate runs pins-enforcement
printf 'The boy watched. The heir had been in a cold cellar.\n' > "$nov/work/chapters/ch-003.txt"
out=$(bash "$here/../draft-check.sh" "$nov/work/chapters/ch-003.txt" 2>&1); rc=$?
{ [ $rc -ne 0 ] && echo "$out" | grep -q 'bans "the heir"'; } \
  && ok "draft-check wires pins-enforcement" \
  || { bad "draft-check missed the banned form"; echo "$out" | sed 's/^/       /'; }

# 22e. --from/--to window — a banned form inside the window fires via the
#      chapter-dir pins resolution; outside the window it stays silent
printf 'The boy watched, clean.\nThe heir stood in the doorway.\nThe boy left, clean.\n' > "$nov/work/chapters/ch-003.txt"
mkdir -p "$nov/work/chapters/ch-003"
cat > "$nov/work/chapters/ch-003/canon-pins.md" <<'EOF'
## names/forms      <entity → pinned page-form>
- Aldric Vane → "Aldric" (never on-page: "the heir")
EOF
out=$(bash "$here/../draft-check.sh" "$nov/work/chapters/ch-003.txt" --from 2 --to 2 2>&1); rc=$?
{ [ $rc -ne 0 ] && echo "$out" | grep -q 'bans "the heir"'; } \
  && ok "window check convicts a banned form inside it" \
  || { bad "window missed the ban"; echo "$out" | sed 's/^/       /'; }
out=$(bash "$here/../draft-check.sh" "$nov/work/chapters/ch-003.txt" --from 3 --to 3 2>&1); rc=$?
{ [ $rc -eq 0 ] && ! echo "$out" | grep -q 'bans "the heir"'; } \
  && ok "window check stays silent outside it" \
  || { bad "window convicted outside its range"; echo "$out" | sed 's/^/       /'; }
ls "$nov/work/chapters/ch-003/" | grep -q 'draft-window' \
  && bad "window temp file leaked" \
  || ok "window temp file cleans up"
rm -f "$nov/work/chapters/ch-003/canon-pins.md" "$nov/work/chapters/ch-003.txt"

# 22b. echo calibration — a 5-word DISTINCTIVE run flags (the class the
#      nitpicker actually hunts); a generic 5-word run stays silent
printf 'line one. His chin stayed up like a fencepost through the whole levy.\nThe middle of it all sat quiet. The middle of it all sat quiet. The middle of it all sat quiet. The middle of it all sat quiet.\n' > "$nov/work/chapters/ch-001.txt"
printf 'line one. Her chin stayed up like a fencepost the whole walk home.\n' > "$nov/work/chapters/ch-003.txt"
out=$(bash "$here/../draft-check.sh" "$nov/work/chapters/ch-003.txt" 2>&1)
{ echo "$out" | grep -q 'verbatim-echo'; } \
  && ok "draft-check catches a 5-word distinctive echo" \
  || { bad "distinctive 5-gram passed"; echo "$out" | sed 's/^/       /'; }
printf 'line one. In the middle of it all she kept walking anyway.\n' > "$nov/work/chapters/ch-003.txt"
out=$(bash "$here/../draft-check.sh" "$nov/work/chapters/ch-003.txt" 2>&1)
{ ! echo "$out" | grep -q 'verbatim-echo'; } \
  && ok "draft-check suppresses a generic 5-gram" \
  || { bad "generic 5-gram flagged"; echo "$out" | sed 's/^/       /'; }

# 22d. spec-declared diffs — connector-chain / object-tease / paint-anchor
cat > "$nov/work/chapters/ch-003/chapter-spec.md" <<'EOF'
SCENE 1 — the sickroom (Aldric)
  PAINT: night — the west gable spills grey; but the coals hold; but
  the lamp stays dark, and therefore the audit reads by spill
## Withhold
- What the model-book says — unreadable by design; withheld to phase-2
EOF
printf 'He lifted the clasp. He opened the model-book.\n' > "$nov/work/chapters/ch-003.txt"
out=$(bash "$here/../draft-check.sh" "$nov/work/chapters/ch-003.txt" 2>&1)
{ echo "$out" | grep -q 'object-tease breach'; } \
  && ok "draft-check convicts an object-tease breach" \
  || { bad "tease breach passed"; echo "$out" | sed 's/^/       /'; }
{ echo "$out" | grep -q 'connector-chain unrendered'; } \
  && ok "draft-check flags an unrendered connector-chain" \
  || { bad "zero-connectors passed"; echo "$out" | sed 's/^/       /'; }
printf 'The workroom held the night. The west gable spilled grey across the workroom bench.\n' > "$nov/work/chapters/ch-003.txt"
out=$(bash "$here/../draft-check.sh" "$nov/work/chapters/ch-003.txt" 2>&1)
{ echo "$out" | grep -q 'paint-anchor "west gable"'; } \
  && ok "draft-check convicts a paint-anchor misassignment" \
  || { bad "paint-anchor passed"; echo "$out" | sed 's/^/       /'; }
printf 'The sickroom held the night. The west gable spilled grey, but the bench stayed dark, therefore the ledger waited.\n' > "$nov/work/chapters/ch-003.txt"
out=$(bash "$here/../draft-check.sh" "$nov/work/chapters/ch-003.txt" 2>&1); rc=$?
{ [ $rc -eq 0 ]; } \
  && ok "lawful anchor + rendered connectors pass" \
  || { bad "lawful anchor/connector FAILs"; echo "$out" | sed 's/^/       /'; }
rm -f "$nov/work/chapters/ch-003/chapter-spec.md"

# windowed runs skip chapter-level checks — a naming-map pin landing in a
# later scene is legal inside an earlier window (the FP class review found)
printf 'tics (armed caps):\n  "the way" ≤6\nnaming-map:\n  Posy → the little girl — metonym\n' > "$nov/work/chapters/ch-003/conventions-ok"
printf 'Scene one, nothing pinned here.\nScene two also quiet.\nScene three the little girl waved.\n' > "$nov/work/chapters/ch-003.txt"
out=$(bash "$here/../draft-check.sh" "$nov/work/chapters/ch-003.txt" --from 1 --to 2 2>&1); rc=$?
{ [ $rc -eq 0 ] && ! echo "$out" | grep -q 'naming-map pin never lands'; } \
  && ok "windowed run skips chapter-level checks" \
  || { bad "windowed run fired a chapter-level check"; echo "$out" | sed 's/^/       /'; }
printf 'Scene one, nothing pinned here.\n' > "$nov/work/chapters/ch-003.txt"
out=$(bash "$here/../draft-check.sh" "$nov/work/chapters/ch-003.txt" 2>&1); rc=$?
{ [ $rc -ne 0 ] && echo "$out" | grep -q 'naming-map pin never lands'; } \
  && ok "unwindowed still catches an absent pin" \
  || { bad "absent pin passed unwindowed"; echo "$out" | sed 's/^/       /'; }
rm -f "$nov/work/chapters/ch-003/conventions-ok"

# 22c. tic over-cap + em-dash band-drift + naming-map absent-pin
printf 'tics (armed caps):\n  "the way" ≤6\nem-dash: operative band ~20–26/1k\n' > "$nov/work/chapters/ch-003/conventions-ok"
printf 'The way water finds the low seam. The way a scar tells its weather. The way the lanes take arithmetic. The way cold climbs a fence. The way a man counts a debt. The way reeds lean before rain. The way silence prices a room. Quiet filler here, plain words carrying nothing.\n' > "$nov/work/chapters/ch-003.txt"
out=$(bash "$here/../draft-check.sh" "$nov/work/chapters/ch-003.txt" 2>&1)
{ echo "$out" | grep -q 'tic over cap'; } \
  && ok "draft-check catches a tic over its cap" \
  || { bad "tic over-cap passed"; echo "$out" | sed 's/^/       /'; }
{ echo "$out" | grep -q 'em-dash measured.*outside declared band'; } \
  && ok "draft-check catches band-drift" \
  || { bad "band-drift passed"; echo "$out" | sed 's/^/       /'; }
printf 'naming-map:\n  Posy → the little girl — metonym\n' >> "$nov/work/chapters/ch-003/conventions-ok"
out=$(bash "$here/../draft-check.sh" "$nov/work/chapters/ch-003.txt" 2>&1)
{ echo "$out" | grep -q 'naming-map pin never lands'; } \
  && ok "draft-check catches a declared-but-absent pin" \
  || { bad "absent pin passed"; echo "$out" | sed 's/^/       /'; }
rm -f "$nov/work/chapters/ch-003/conventions-ok"

# 22d. reserved-term — a registry-declared reserved form in extent-context
cp "$nov/story-bible/narration-names.md" /tmp/nn-selftest.bak
printf '\n**the hush** — reverted to **the silence** throughout (reserved for the choir-channel)\n' >> "$nov/story-bible/narration-names.md"
printf 'line one. The hush met him at the west edge of the lane.\n' > "$nov/work/chapters/ch-003.txt"
out=$(bash "$here/../draft-check.sh" "$nov/work/chapters/ch-003.txt" 2>&1)
{ echo "$out" | grep -q 'reserved-term "the hush"'; } \
  && ok "draft-check catches a reserved-term in extent-context" \
  || { bad "reserved-term passed"; echo "$out" | sed 's/^/       /'; }
printf 'line one. The hush sat over the lane a while.\n' > "$nov/work/chapters/ch-003.txt"
out=$(bash "$here/../draft-check.sh" "$nov/work/chapters/ch-003.txt" 2>&1)
{ ! echo "$out" | grep -q 'reserved-term'; } \
  && ok "draft-check passes a lawful reserved-form use" \
  || { bad "lawful reserved-form flagged"; echo "$out" | sed 's/^/       /'; }
mv /tmp/nn-selftest.bak "$nov/story-bible/narration-names.md"

# 23. receipt-freshness + plan-check evidence rows (PLAN_HOSTILE_GATE)
printf 'PLAN_HOSTILE_GATE=1\n' > "$nov/work/tools/checks.local.conf"
printf '# plan\n' > "$nov/work/chapters/ch-003/chapter-spec.md"
printf '# self-audit\n§5.4 hunts\n' > "$nov/work/chapters/ch-003/plan-notes.md"
printf '# review\n## F-1 — FLAG — a finding\n## Verdict\nship\n' > "$nov/work/chapters/ch-003/plan-review-R1.md"
printf '# sync\n' > "$nov/work/chapters/ch-003/sync.md"
touch -d '1 hour ago' "$nov/work/chapters/ch-003/sync.md"
out=$(gate_ch3)
{ echo "$out" | grep -q 'filed after sync.md'; } \
  && ok "retro-filed review receipt FAILs" \
  || { bad "retro-filed receipt passed"; echo "$out" | grep -i 'sync\|review' | sed 's/^/       /'; }
{ echo "$out" | grep -q 'no plan-check evidence'; } \
  && ok "missing plan-check evidence FAILs" \
  || { bad "missing plan-check passed"; echo "$out" | sed 's/^/       /'; }
printf '<!--\nDISCLOSURE (filed late)\n-->\n# review\n## F-1 — FLAG — a finding\n## Verdict\nship\n' > "$nov/work/chapters/ch-003/plan-review-R1.md"
printf '# self-audit\n§5.4 hunts\nPLAN-CHECK: clean\n' > "$nov/work/chapters/ch-003/plan-notes.md"
out=$(gate_ch3); rc=$?
{ echo "$out" | grep -q 'retro-filed.*disclosed' && ! echo "$out" | grep -q 'FAIL.*after sync'; } \
  && ok "disclosed retro-file advisories, not fails" \
  || { bad "disclosed retro-file mishandled"; echo "$out" | grep -i 'sync\|review' | sed 's/^/       /'; }
rm -f "$nov/work/chapters/ch-003/chapter-spec.md" "$nov/work/chapters/ch-003/plan-notes.md" \
      "$nov/work/chapters/ch-003/plan-review-R1.md" "$nov/work/chapters/ch-003/sync.md" \
      "$nov/work/tools/checks.local.conf"

# 24. writer-runlog.md — the merged writer receipt (## rereads / ## claims / ## notes)
printf 'REREADS_GATE=1\nNOTES_GATE=1\nCLAIMS_GATE=1\nPIN_GATE=1\n' > "$nov/work/tools/checks.local.conf"
printf 'He used to count the lane-rows for years.\n' > "$nov/work/chapters/ch-003.txt"
out=$(gate_ch3)
{ echo "$out" | grep -q 'no re-read receipt'; } \
  && ok "missing runlog ## rereads FAILs" \
  || { bad "missing ## rereads passed"; echo "$out" | grep -i runlog | sed 's/^/       /'; }
{ echo "$out" | grep -q 'no writer receipt'; } \
  && ok "missing runlog ## notes FAILs" \
  || { bad "missing ## notes passed"; echo "$out" | grep -i runlog | sed 's/^/       /'; }
{ echo "$out" | grep -q 'history claims unverified.*## claims'; } \
  && ok "missing runlog ## claims FAILs" \
  || { bad "missing ## claims passed"; echo "$out" | grep -i claims | sed 's/^/       /'; }
printf '# runlog\n## rereads\nR1 pass hunted clean\nR2 pass hunted clean\nR3 pass hunted clean\nR4 pass hunted clean\nR5 pass hunted clean\nR6 pass hunted clean\n## claims\n- row traced\n## notes\ncheck output clean\nsync-stamp rows landed\nreader-satisfaction 8\n' > "$nov/work/chapters/ch-003/writer-runlog.md"
printf 'Fresh prose with no history-claim phrasing at all.\n' > "$nov/work/chapters/ch-003.txt"
out=$(gate_ch3); rc=$?
{ [ $rc -eq 0 ]; } \
  && ok "complete writer-runlog passes" \
  || { bad "complete runlog FAILs"; echo "$out" | tail -6 | sed 's/^/       /'; }
# PIN_GATE — spec exists, pins missing → FAIL; New Element unpinned → FAIL
printf '# spec\n## New Elements\n- Posy — char — needs card\n' > "$nov/work/chapters/ch-003/chapter-spec.md"
out=$(gate_ch3)
{ echo "$out" | grep -q 'no canon-pins.md'; } \
  && ok "missing canon-pins FAILs" \
  || { bad "missing pins passed"; echo "$out" | grep -i pin | sed 's/^/       /'; }
printf '# canon-pins\n## names/forms\nVern → the headman\n' > "$nov/work/chapters/ch-003/canon-pins.md"
out=$(gate_ch3)
{ echo "$out" | grep -q "New Element 'Posy' unpinned"; } \
  && ok "unpinned New Element FAILs" \
  || { bad "unpinned element passed"; echo "$out" | grep -i pin | sed 's/^/       /'; }
printf '\nPosy → the little girl\n' >> "$nov/work/chapters/ch-003/canon-pins.md"
out=$(gate_ch3); rc=$?
{ [ $rc -eq 0 ]; } \
  && ok "covered pins pass" \
  || { bad "covered pins FAIL"; echo "$out" | tail -6 | sed 's/^/       /'; }
# pin-section presence + manifest-entity coverage (2026-11-10 review)
printf '# canon-pins\n## names/forms\nVern → the headman\nPosy → the little girl\n' > "$nov/work/chapters/ch-003/canon-pins.md"
printf '# spec\n## New Elements\n- Posy — char\n\n| entity | kind | needed depth |\n| Osric | person | med |\n' > "$nov/work/chapters/ch-003/chapter-spec.md"
out=$(gate_ch3)
{ echo "$out" | grep -q 'no ## state section'; } \
  && ok "missing pin section advisories" \
  || bad "missing ## state silently passed"
{ echo "$out" | grep -q 'no ## texture section'; } \
  && ok "missing texture section advisories" \
  || bad "missing ## texture silently passed"
{ echo "$out" | grep -q 'manifest entities unpinned'; } \
  && ok "unpinned manifest entity FAILs" \
  || { bad "manifest entity unpinned passed"; echo "$out" | grep -i pin | sed 's/^/       /'; }
printf 'Osric → the foreman\n' >> "$nov/work/chapters/ch-003/canon-pins.md"
# unknown-kind advisory fires, doesn't fail
printf '\n| entity | kind |\n| Bess | faction |' >> "$nov/work/chapters/ch-003/chapter-spec.md"
out=$(gate_ch3)
{ echo "$out" | grep -q "kind 'faction' unrecognized"; } \
  && ok "unknown manifest kind advisories" \
  || { bad "unknown manifest kind silently passed"; echo "$out" | grep -i kind | sed 's/^/       /'; }
# pins without a spec — no crash, named advisory
rm -f "$nov/work/chapters/ch-003/chapter-spec.md"
out=$(gate_ch3); rc=$?
{ echo "$out" | grep -q "pins' parent spec is missing"; } \
  && [ $rc -eq 0 ] \
  && ok "pins-without-spec advisories, no crash" \
  || { bad "pins-without-spec crashed or silently passed"; echo "$out" | tail -5 | sed 's/^/       /'; }
# pins ban-enforcement through the gate (v2.0) — a never: form in the
# draft FAILs under PIN_GATE; the same draft clean passes
printf '# canon-pins\n## names/forms\n- Vern → the headman (never: "the chief")\n- Posy → the little girl\n- Osric → the foreman\n' > "$nov/work/chapters/ch-003/canon-pins.md"
printf 'Fresh prose. The chief counted the lane-rows.\n' > "$nov/work/chapters/ch-003.txt"
out=$(gate_ch3); rc=$?
{ [ $rc -ne 0 ] && echo "$out" | grep -q 'pins §names/forms bans "the chief"'; } \
  && ok "gate convicts a pins-banned form" \
  || { bad "banned form passed the gate"; echo "$out" | grep -i pin | sed 's/^/       /'; }
printf 'Fresh prose. The headman counted the lane-rows.\n' > "$nov/work/chapters/ch-003.txt"
out=$(gate_ch3); rc=$?
[ $rc -eq 0 ] && ok "legal pins pass the gate" || { bad "legal pins FAIL"; echo "$out" | tail -6 | sed 's/^/       /'; }
rm -f "$nov/work/chapters/ch-003/writer-runlog.md" "$nov/work/chapters/ch-003/chapter-spec.md" \
      "$nov/work/chapters/ch-003/canon-pins.md" "$nov/work/tools/checks.local.conf"

# 24b. PACK_GATE — a spec whose scene-cards carry no PAINT row FAILs
#      (post-merge: the surface contract lives in the spec's engine-cards)
printf 'PACK_GATE=1\n' > "$nov/work/tools/checks.local.conf"
printf '# spec\n## Scene Engines\nSCENE 1 — the lane (Vern)\n  WANT: measure the breach\n' > "$nov/work/chapters/ch-003/chapter-spec.md"
out=$(gate_ch3)
{ echo "$out" | grep -q 'no PAINT surface-rows'; } \
  && ok "PAINT-less spec FAILs" \
  || { bad "PAINT-less spec passed"; echo "$out" | grep -i 'paint\|pack' | sed 's/^/       /'; }
printf '  PAINT: dusk light, cold flags\n' >> "$nov/work/chapters/ch-003/chapter-spec.md"
out=$(gate_ch3); rc=$?
{ [ $rc -eq 0 ]; } \
  && ok "PAINT-carrying spec passes" \
  || { bad "PAINT spec FAILs"; echo "$out" | tail -6 | sed 's/^/       /'; }
# run-log advisory — spec without run-log advisories, never FAILs
{ echo "$out" | grep -q 'no run-log.md'; } \
  && ok "missing run-log advisories" \
  || { bad "missing run-log silent"; echo "$out" | grep -i 'run-log' | sed 's/^/       /'; }
printf 'RUN: run-through\n' > "$nov/work/chapters/ch-003/run-log.md"
out=$(gate_ch3)
{ ! echo "$out" | grep -q 'no run-log.md'; } \
  && ok "run-log present silences advisory" \
  || bad "run-log still advisories"
rm -f "$nov/work/chapters/ch-003/chapter-spec.md" "$nov/work/chapters/ch-003/run-log.md" "$nov/work/tools/checks.local.conf"

# 25. bible-merge — merged tracker layout + TRACKER_MAP resolution
nov2="$tmp/novel2"
mkdir -p "$nov2/work/tools" "$nov2/work/chapters/ch-001" "$nov2/story-bible"
printf -- '- **Template:** none\n' > "$nov2/story-bible/meta.md"
cp "$nov/work/tools/checks.conf" "$nov2/work/tools/checks.conf"
printf 'CALENDAR_GATE=1\n' > "$nov2/work/tools/checks.local.conf"
printf '# cal\n| 1 | Seedmonth 3 | the chapter happened |\n' > "$nov2/story-bible/calendar.md"
printf '# tl\n| ch.1 | things |\n' > "$nov2/story-bible/timeline.md"
printf '# state\n' > "$nov2/story-bible/state-board.md"
mkdir -p "$nov2/story-bible/characters"
printf '# habits\n' > "$nov2/story-bible/characters/habits-and-tells.md"
printf 'The wall was cold. His hand touched it.\n' > "$nov2/work/chapters/ch-001.txt"
git -C "$nov2" init -q && git -C "$nov2" add -A && git -C "$nov2" -c user.email=t@t -c user.name=t commit -qm init
bash "$here/../bible-merge.sh" "$nov2" >/dev/null 2>&1 \
  || bad "bible-merge refused on a clean repo"
{ [ -f "$nov2/story-bible/time.md" ] && grep -q 'calendar (merged tracker' "$nov2/story-bible/time.md" \
    && [ -f "$nov2/work/tools/TRACKER_MAP" ] \
    && [ -f "$nov2/story-bible/archive/pre-merge/calendar.md" ]; } \
  && ok "bible-merge produces ledger + map + archive" \
  || bad "bible-merge layout broken"
# merged-source headings demote +2 — `(merged tracker)` markers own ##
{ grep -q '^### cal$' "$nov2/story-bible/time.md" && \
  ! grep -qE '^## cal([^a-zA-Z0-9_-]|$)' "$nov2/story-bible/time.md"; } \
  && ok "bible-merge demotes source headings (markers own ##)" \
  || bad "merged heading demotion broken"
out2=$(bash "$here/../bible-merge.sh" "$nov2" 2>&1)
{ echo "$out2" | grep -q 'dirty tree'; } \
  && ok "bible-merge refuses a dirty tree" \
  || bad "dirty-tree guard missing: $out2"
git -C "$nov2" add -A && git -C "$nov2" -c user.email=t@t -c user.name=t commit -qm merged
n2=$(bash "$here/../bible-merge.sh" "$nov2" 2>&1 | grep -oE '[0-9]+ trackers merged' | grep -oE '^[0-9]+')
[ "$n2" = "0" ] && ok "bible-merge idempotent" || bad "bible-merge re-merged (n=$n2)"
git -C "$nov2" add -A && git -C "$nov2" -c user.email=t@t -c user.name=t commit -qm post >/dev/null 2>&1 || true
r=$(bash -c "source '$here/../_forge-lib.sh'; resolve_tracker '$nov2' calendar.md")
[ "$r" = "$nov2/story-bible/time.md" ] && ok "resolve_tracker maps calendar.md→time.md" || bad "resolve_tracker: $r"
out=$(FORGE_TOOLS_DIR="$nov2/work/tools" bash "$GATE" "$nov2/work/chapters/ch-001.txt" 2>&1)
{ echo "$out" | grep -q 'no calendar.md date-log row'; } \
  && { bad "merged calendar row missed by CALENDAR_GATE"; echo "$out" | tail -5 | sed 's/^/       /'; } \
  || ok "merged calendar row satisfies CALENDAR_GATE"

# 26. merged-machinery regressions (review fixes 2026-11-10)
# a) section-name collision — `## claims-extra` must NOT satisfy ## claims
nov3="$tmp/novel3"
mkdir -p "$nov3/work/tools" "$nov3/work/chapters/ch-001" "$nov3/story-bible"
printf -- '- **Template:** none\n' > "$nov3/story-bible/meta.md"
cp "$nov/work/tools/checks.conf" "$nov3/work/tools/checks.conf"
printf 'CLAIMS_GATE=1\n' > "$nov3/work/tools/checks.local.conf"
printf 'He used to count the lane-rows for years.\n' > "$nov3/work/chapters/ch-001.txt"
printf '# runlog\n## claims-extra\n- traced\n## notes\nok\n' > "$nov3/work/chapters/ch-001/writer-runlog.md"
out=$(FORGE_TOOLS_DIR="$nov3/work/tools" bash "$GATE" "$nov3/work/chapters/ch-001.txt" 2>&1)
{ echo "$out" | grep -q 'history claims unverified'; } \
  && ok "## claims-extra does not satisfy ## claims" \
  || { bad "prefixed section name satisfied the claims gate"; echo "$out" | grep -i claim | sed 's/^/       /'; }
printf '# runlog\n## rereads\nR1 pass hunted clean\nR2 pass hunted clean\nR3 pass hunted clean\nR4 pass hunted clean\nR5 pass hunted clean\nR6 pass hunted clean\n## claims\n- row traced\n## notes\nok\n' > "$nov3/work/chapters/ch-001/writer-runlog.md"
# b) parenthesized load token resolves in the sidecar dir
printf 'plan-body\n' > "$nov3/work/chapters/ch-001/plan.md"
printf 'PLAN: work/chapters/ch-001/plan.md (locked + plan.md)\n' > "$nov3/work/chapters/ch-001/loads-used"
out=$(FORGE_TOOLS_DIR="$nov3/work/tools" bash "$GATE" "$nov3/work/chapters/ch-001.txt" 2>&1)
{ ! echo "$out" | grep -q 'LOADS-NOFILE'; } \
  && ok "parenthesized load token resolves" \
  || { bad "paren load NOFILE"; echo "$out" | grep NOFILE | sed 's/^/       /'; }
# c) bare-basename tracker claim resolves through TRACKER_MAP
printf 'x\n' > "$nov2/work/chapters/ch-001/loads-used"
printf 'LOADED habits-and-tells.md used-at tells\n' > "$nov2/work/chapters/ch-001/loads-used"
out=$(FORGE_TOOLS_DIR="$nov2/work/tools" bash "$GATE" "$nov2/work/chapters/ch-001.txt" 2>&1)
{ ! echo "$out" | grep -q 'LOADS-NOFILE.*habits-and-tells'; } \
  && ok "bare-basename claim resolves via TRACKER_MAP" \
  || { bad "basename claim NOFILE on merged bible"; echo "$out" | grep NOFILE | sed 's/^/       /'; }
# d) sync-set strictness — one merged source alone fails; all pass
printf 'SYNC_GATE=1\n' > "$nov2/work/tools/checks.local.conf"
printf 'time.md\n' > "$nov2/work/tools/sync-set.conf"
printf '# time\n| 1 | Seedmonth 3 | the chapter happened |\n' >> "$nov2/story-bible/time.md"
printf 'calendar.md — stamped\n' > "$nov2/work/chapters/ch-001/sync.md"
out=$(FORGE_TOOLS_DIR="$nov2/work/tools" bash "$GATE" "$nov2/work/chapters/ch-001.txt" 2>&1)
{ echo "$out" | grep -q "sync-set member 'time.md' absent"; } \
  && ok "one merged source alone fails the ledger row" \
  || { bad "half-sync passed the ledger row"; echo "$out" | grep -i sync | sed 's/^/       /'; }
printf 'calendar.md — stamped\ntimeline.md — stamped\n' > "$nov2/work/chapters/ch-001/sync.md"
out=$(FORGE_TOOLS_DIR="$nov2/work/tools" bash "$GATE" "$nov2/work/chapters/ch-001.txt" 2>&1)
{ ! echo "$out" | grep -q "sync-set member 'time.md' absent"; } \
  && ok "all merged sources satisfy the ledger row" \
  || { bad "full merged-source sync failed"; echo "$out" | grep -i sync | sed 's/^/       /'; }
printf 'time.md — stamped\n' > "$nov2/work/chapters/ch-001/sync.md"
out=$(FORGE_TOOLS_DIR="$nov2/work/tools" bash "$GATE" "$nov2/work/chapters/ch-001.txt" 2>&1)
{ ! echo "$out" | grep -q "sync-set member 'time.md' absent"; } \
  && ok "ledger name satisfies the ledger row" \
  || { bad "ledger-name sync failed"; echo "$out" | grep -i sync | sed 's/^/       /'; }
rm -f "$nov2/work/tools/checks.local.conf" "$nov2/work/tools/sync-set.conf" "$nov2/work/chapters/ch-001/sync.md"
printf 'x\n' > "$nov2/work/chapters/ch-001/loads-used"

# 27. skill-size budget — advisory only: a SKILL.md over ~800 lines is a
#     spec designed to be partially-followed (the writer was slimmed once
#     and re-bloated to 1,415 — doctrine lives in reference-docs, skills
#     carry procedures + pointers)
for sk in "$here"/../../.devin/skills/*/SKILL.md "$here"/../../.devin/skills/*/modes/*.md "$here"/../../.devin/skills/*/self-verify.md "$here"/../../.devin/skills/*/plan-gate.md; do
  [ -f "$sk" ] || continue
  n=$(wc -l < "$sk")
  [ "$n" -gt 800 ] && echo "   ! advisory: ${sk#$here/../../.devin/skills/} is $n lines (>800 budget — doctrine belongs in reference-docs, not the procedure)"
done

# 28. merged-ledger integrity — stray `##` rows inside ledgers get flagged;
#     fenced `#` content survives a merge (fence-aware demotion)
nov3="$tmp/novel3"
mkdir -p "$nov3/story-bible" "$nov3/work/tools" "$nov3/work/chapters/ch-001"
printf 'calendar.md=time.md\n' > "$nov3/work/tools/TRACKER_MAP"
printf 'SYNC_GATE=0\nPIN_GATE=0\n' > "$nov3/work/tools/checks.conf"
printf '## calendar (merged tracker — was story-bible/calendar.md)\n### ok\n## stray section\n' > "$nov3/story-bible/time.md"
printf 'line one\n' > "$nov3/work/chapters/ch-001.txt"
out3=$(FORGE_TOOLS_DIR="$nov3/work/tools" bash "$GATE" "$nov3/work/chapters/ch-001.txt" 2>&1)
{ echo "$out3" | grep -q "aren't (merged tracker) markers"; } \
  && ok "stray ## in merged ledger flagged" \
  || bad "ledger pollution check missing: $out3"
printf '# src\n```\n# fence comment\n```\n' > "$nov3/story-bible/calendar.md"
git -C "$nov3" init -q && git -C "$nov3" add -A && git -C "$nov3" -c user.email=t@t -c user.name=t commit -qm init
bash "$here/../bible-merge.sh" "$nov3" >/dev/null 2>&1 || true
grep -q '^# fence comment' "$nov3/story-bible/time.md" \
  && ok "fenced # content survives merge demotion" \
  || bad "merge demotion corrupted fenced code"

# 29. merged-ledger POV-scope — the `(primary POV)` anchor works at `####`
#     (demoted) the same as `##` (standalone); the two shared regex sites
#     were scanning 1 char on merged novels
nov4="$tmp/novel4"
mkdir -p "$nov4/story-bible" "$nov4/work/tools" "$nov4/work/chapters/ch-001"
printf -- '- **Template:** none\n' > "$nov4/story-bible/meta.md"
printf 'narration-names.md=canon.md\n' > "$nov4/work/tools/TRACKER_MAP"
printf 'DOB_GATE=0\nCALENDAR_GATE=0\n' > "$nov4/work/tools/checks.conf"
cat > "$nov4/story-bible/canon.md" <<'EOF'
## narration-names (merged tracker — was story-bible/narration-names.md)

#### Rowan (primary POV)
- **Rowan** → narrator — never on-page|bible-term: "Threnody" is the registry's own word
#### Yoss
- **Yoss** → ally
EOF
PLAN4="$nov4/work/chapters/ch-001/chapter-spec.md"
printf '# plan\n## Beats\nRowan hears the Threnody call.\n## risk\n- x\n' > "$PLAN4"
out4=$(bash "$here/../plan-check.sh" "$PLAN4" 2>&1); rc4=$?
{ [ $rc4 -eq 1 ] && echo "$out4" | grep -q 'bible-term "Threnody"'; } \
  && ok "merged-ledger (primary POV) scope: bible-term caught" \
  || { bad "plan-check blind on merged ledger: rc=$rc4"; echo "$out4" | tail -3 | sed 's/^/       /'; }
# and the flat (unmerged) form still works
nov5="$tmp/novel5"
mkdir -p "$nov5/story-bible" "$nov5/work/tools" "$nov5/work/chapters/ch-001"
printf -- '- **Template:** none\n' > "$nov5/story-bible/meta.md"
printf 'DOB_GATE=0\nCALENDAR_GATE=0\n' > "$nov5/work/tools/checks.conf"
cat > "$nov5/story-bible/narration-names.md" <<'EOF'
## Rowan (primary POV)
- **Rowan** → narrator — never on-page|bible-term: "Threnody" is the registry's own word
## Yoss
- **Yoss** → ally
EOF
PLAN5="$nov5/work/chapters/ch-001/chapter-spec.md"
printf '# plan\n## Beats\nRowan hears the Threnody call.\n## risk\n- x\n' > "$PLAN5"
out5=$(bash "$here/../plan-check.sh" "$PLAN5" 2>&1); rc5=$?
{ [ $rc5 -eq 1 ] && echo "$out5" | grep -q 'bible-term "Threnody"'; } \
  && ok "flat registry (primary POV) scope: bible-term caught" \
  || { bad "plan-check flat-regression: rc=$rc5"; echo "$out5" | tail -3 | sed 's/^/       /'; }

# 30. draft-check resolves runlog-section conventions + mapped registry —
#     §3 tic-caps and §4 reserved-terms were silently off on merged novels
DC="$tmp/dc"
mkdir -p "$DC/work/tools" "$DC/work/chapters/ch-001" "$DC/story-bible"
printf -- '- **Template:** none\n' > "$DC/story-bible/meta.md"
printf 'narration-names.md=canon.md\n' > "$DC/work/tools/TRACKER_MAP"
printf '## narration-names (merged tracker)\n- **the reach** — reverted to **the domain** (reserved for the wilds)\n' > "$DC/story-bible/canon.md"
cat > "$DC/work/chapters/ch-001/writer-runlog.md" <<'EOF'
# runlog
## conventions
"the way" ≤1
em-dash: ~0-1/1k
naming-map:
- Rowan → `Rowan of the fen`
EOF
printf 'the way he moved. the way she looked. the way it fell. Rowan of the fen crossed the reach at the domain edge.\n' > "$DC/work/chapters/ch-001.txt"
outd=$(cd "$DC" && FORGE_TOOLS_DIR="$DC/work/tools" bash "$here/../draft-check.sh" work/chapters/ch-001.txt 2>&1); rcd=$?
{ echo "$outd" | grep -q 'tic over cap — "the way"'; } \
  && ok "draft-check §3 reads ## conventions section (tic cap fires)" \
  || { bad "draft-check §3 still blind: rcd=$rcd"; echo "$outd" | tail -4 | sed 's/^/       /'; }
{ echo "$outd" | grep -q 'reserved-term "the reach"'; } \
  && ok "draft-check §4 resolves registry via TRACKER_MAP" \
  || { bad "draft-check §4 still blind: rcd=$rcd"; echo "$outd" | tail -4 | sed 's/^/       /'; }

# 31. gate-diff lifecycle — init → drift → accept → clean
GD="$tmp/gd"
mkdir -p "$GD/story-bible" "$GD/work/tools"
printf -- '- **Template:** none\n' > "$GD/story-bible/meta.md"
printf 'SYNC_GATE=0\n' > "$GD/work/tools/checks.conf"
FORGE_TOOLS_DIR="$GD/work/tools" bash "$here/../gate-diff.sh" --init >/dev/null 2>&1
printf 'SYNC_GATE=0\nNEW_GATE=1\n' > "$GD/work/tools/checks.conf"
gd1=$(FORGE_TOOLS_DIR="$GD/work/tools" bash "$here/../gate-diff.sh" 2>&1); grc1=$?
{ [ $grc1 -eq 1 ] && echo "$gd1" | grep -q 'DRIFT.*checks.conf'; } \
  && ok "gate-diff catches conf drift" \
  || { bad "gate-diff blind to drift: rc=$grc1"; echo "$gd1" | tail -3 | sed 's/^/       /'; }
FORGE_TOOLS_DIR="$GD/work/tools" bash "$here/../gate-diff.sh" --accept >/dev/null 2>&1
gd2=$(FORGE_TOOLS_DIR="$GD/work/tools" bash "$here/../gate-diff.sh" 2>&1); grc2=$?
{ [ $grc2 -eq 0 ] && echo "$gd2" | grep -q 'match baseline'; } \
  && ok "gate-diff --accept re-freezes" \
  || { bad "gate-diff accept failed: rc=$grc2"; echo "$gd2" | tail -3 | sed 's/^/       /'; }

# 32. novel-git-init idempotent
NG="$tmp/ng"; mkdir -p "$NG/story-bible"
bash "$here/../novel-git-init.sh" "$NG" >/dev/null 2>&1
[ -d "$NG/.git" ] && ok "novel-git-init creates repo" || bad "novel-git-init: no .git"
ngout=$(bash "$here/../novel-git-init.sh" "$NG" 2>&1)
echo "$ngout" | grep -q 'already a repo' && ok "novel-git-init idempotent" || bad "novel-git-init re-run: $ngout"

# 33. splice-corruption family + dup-ngram (2026-11-11 — ch-001's escape set:
#     `,and` glue + space-before-punct FAIL hard; adjacent 1-4-gram repeats and
#     comma'd repeats advise; legal stutters + "had had" stay clean)
SP="$tmp/sp"
mkdir -p "$SP/work/tools" "$SP/work/chapters/ch-001" "$SP/story-bible"
printf -- '- **Template:** none\n' > "$SP/story-bible/meta.md"
cat > "$SP/work/tools/checks.conf" <<'EOF'
CORRUPTION_FAMILY=1
DUP_WORD_AUDIT=1
WORD_HARD_FLOOR=5
WORD_FLOOR=5
ABSTRACTION_BAN=0
EOF
printf 'something like relief, something like relief, unaccountably.\nThe word came out The word came out thin. He waited ,and turned.\n' > "$SP/work/chapters/ch-001.txt"
outs=$(FORGE_TOOLS_DIR="$SP/work/tools" bash "$GATE" "$SP/work/chapters/ch-001.txt" 2>&1); rcs=$?
{ [ $rcs -ne 0 ] && echo "$outs" | grep -q 'glued-punctuation splice' \
               && echo "$outs" | grep -q 'space-before-punctuation' \
               && echo "$outs" | grep -q 'dup-ngram'; } \
  && ok "splice family + dup-ngram catch the escape classes" \
  || { bad "splice family missed its classes: rc=$rcs"; echo "$outs" | tail -8 | sed 's/^/       /'; }
printf '"Yes, yes!" she said. "Right, right!" He had had enough.\n' > "$SP/work/chapters/ch-001.txt"
outs=$(FORGE_TOOLS_DIR="$SP/work/tools" bash "$GATE" "$SP/work/chapters/ch-001.txt" 2>&1)
echo "$outs" | grep -q 'dup-ngram' \
  && bad "comma'd stutters / 'had had' false-flagged" || ok "legal stutters + 'had had' stay clean"

echo "---- $pass passed, $failn failed"
[ $failn -eq 0 ]
