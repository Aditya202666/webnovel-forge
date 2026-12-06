#!/usr/bin/env bash
# selftest — the tools' own verification: planted faults MUST flag,
# a clean fixture MUST pass. Each new tool/gate lands with a fixture
# that fires it (the new-rule protocol's mechanical half).
set -u
here="$(cd "$(dirname "$0")" && pwd)"
T="$here/.."
FX="$here/fixture"
pass=0; fail=0

expect() { # expect <name> <grep-pattern> <output>
  local name="$1" pat="$2" out="$3"
  if printf '%s' "$out" | grep -qE "$pat"; then
    pass=$((pass+1)); # echo "  ok  $name"
  else
    fail=$((fail+1)); echo "  FAIL $name — wanted /$pat/, got:"; \
      printf '%s\n' "$out" | head -6
  fi
}
expect_absent() {
  local name="$1" pat="$2" out="$3"
  if printf '%s' "$out" | grep -qE "$pat"; then
    fail=$((fail+1)); echo "  FAIL $name — unexpected /$pat/:"; \
      printf '%s\n' "$out" | head -6
  else
    pass=$((pass+1));
  fi
}

# ---------- sync_check ----------
out=$(python3 "$T/sync_check.py" "$FX/state.md" "$FX/handoff.md" \
      --people "$FX/people.md" --plot "$FX/plot.md" \
      --mech "$FX/mechanics.md" --ch 12 2>&1)
expect "sync: OVERDUE loop" "OVERDUE" "$out"
expect "sync: UNCITED canon row" "UNCITED-ROW canon" "$out"
expect "sync: HANDOFF-MISSING mechanics" "HANDOFF-MISSING: 'mechanics'" "$out"
expect "sync: ARC-STALL" "ARC-STALL" "$out"
expect "sync: LOCATION-DRIFT" "LOCATION-DRIFT" "$out"
# BOUND-ALARM: pad a ledger past its cap at runtime
tmpb=$(mktemp -d); cp "$FX/state.md" "$tmpb/state.md"
for i in $(seq 1 125); do echo "| filler $i |" >> "$tmpb/state.md"; done
out=$(python3 "$T/sync_check.py" "$tmpb/state.md" "$FX/handoff.md" \
      --ch 12 2>&1)
expect "sync: BOUND-ALARM" "BOUND-ALARM" "$out"
rm -rf "$tmpb"
out2=$(python3 "$T/sync_check.py" "$FX/clean/state.md" "$FX/clean/handoff.md" \
       --people "$FX/clean/people.md" --plot "$FX/clean/plot.md" \
       --mech "$FX/clean/mechanics.md" --ch 12 2>&1)
expect_absent "sync-clean: no false flags" "OVERDUE|BOUND-ALARM|UNCITED|ARC-STALL|HANDOFF-MISSING" "$out2"

# ---------- progress_check ----------
out=$(python3 "$T/progress_check.py" "$FX/progression.md" "$FX/handoff.md" \
      --log "$FX/log.md" 2>&1)
expect "progress: MOVED-WITHOUT-ROW" "MOVED-WITHOUT-ROW" "$out"
expect "progress: HUNG-CITE" "HUNG-CITE" "$out"

# ---------- mechanics_check ----------
out=$(python3 "$T/mechanics_check.py" "$FX/draft.txt" \
      --system "$FX/system.md" --mech "$FX/mechanics.md" \
      --prog "$FX/progression.md" 2>&1)
expect "mech: STAT/COST/RULE class" "MISMATCH" "$out"
expect "mech: UNPLANTED" "UNPLANTED-MECHANIC" "$out"
out2=$(python3 "$T/mechanics_check.py" "$FX/clean/draft.txt" \
       --system "$FX/clean/system.md" --mech "$FX/clean/mechanics.md" \
       --prog "$FX/clean/progression.md" 2>&1)
expect_absent "mech-clean: no false MISMATCH" "MISMATCH" "$out2"

# ---------- legality ----------
out=$(python3 "$T/legality.py" "$FX/phase-map.md" --state "$FX/state.md" 2>&1)
expect "legality: SLOT-ILLEGAL" "SLOT-ILLEGAL" "$out"
expect "legality: LOOP-ASSIGNMENT" "LOOP-ASSIGNMENT-MISSING|PROMISE-UNSCHEDULED" "$out"

# ---------- counts ----------
out=$(python3 "$T/counts.py" "$FX/draft.txt" --rich 2>&1)
expect "counts: band check prints" "band check:" "$out"
expect "counts: sentences counted" "sentences: [0-9]+" "$out"

# ---------- pack ----------
tmp=$(mktemp -d)
cp -r "$FX/clean" "$tmp/novel"
mkdir -p "$tmp/novel/work/ch-008"
out=$(python3 "$T/pack.py" "$tmp/novel" --ch 8 --entities "Kern,Marta" \
      --out "$tmp/novel/work/ch-008/pack.md" 2>&1)
expect "pack: compiles" "pack →" "$out"
out=$(python3 "$T/pack.py" "$tmp/novel" --ch 8 --entities "Kern,Ghost-Entity" \
      --out "$tmp/novel/work/ch-008/pack2.md" 2>&1)
expect "pack: PIN-GAP" "pin-gaps: [1-9]" "$out"
# diff-stability
python3 "$T/pack.py" "$tmp/novel" --ch 8 --entities "Kern,Marta" \
  --out "$tmp/novel/p1.md" >/dev/null 2>&1
python3 "$T/pack.py" "$tmp/novel" --ch 8 --entities "Kern,Marta" \
  --out "$tmp/novel/p2.md" >/dev/null 2>&1
if diff -q <(grep -v "compiled" "$tmp/novel/p1.md") \
          <(grep -v "compiled" "$tmp/novel/p2.md") >/dev/null; then
  pass=$((pass+1))
else
  fail=$((fail+1)); echo "  FAIL pack: diff-stable compile"
fi
rm -rf "$tmp"

# ---------- wave protocol + world inventory (doc-rule removal guards) ----------
root="$here/../.."
out=$(cat "$root/forge-specs/world-setting.md" 2>/dev/null)
expect "world-spec: element inventory wave" "[Ee]lement inventory" "$out"
expect "world-spec: enough-close sweep" "enough" "$out"
out=$(cat "$root/canon/creation/wave-protocol.md" 2>/dev/null)
expect "canon: wave-protocol enough rule" "until the author" "$out"
expect "canon: shallow-wave defined" "shallow wave" "$out"
expect "canon: brainstorm provisional picks" "provisional" "$out"
expect "canon: design-log compile rule" "design-log" "$out"
expect "canon: meta sweep present" "meta sweep" "$out"
expect "canon: suggestion shape" "what works" "$out"
out=$(cat "$root/canon/schemas/novel-layout.md" 2>/dev/null)
expect "layout: design-log homed" "design-log.md" "$out"
out=$(cat "$root/AGENTS.md" 2>/dev/null)
expect "AGENTS: waves-stay-open gate" "Waves stay open" "$out"
expect "AGENTS: design-log gate" "design-log" "$out"
expect "AGENTS: meta-suggestion gate" "Meta suggestions" "$out"

# ---------- check.sh (fixture battery) ----------
out=$("$T/check.sh" "$FX/work/ch-008/draft.txt" 2>&1 || true)
expect "battery: runs" "battery done" "$out"
expect "battery: PLAN-HOSTILE fires" "PLAN-HOSTILE" "$out"
expect "battery: PIN-COVERAGE fires" "PIN-COVERAGE" "$out"

# ---------- anchor_check (derive + echo) ----------
out=$(python3 "$T/anchor_check.py" --derive "$FX/bible/anchor" 2>&1)
expect "anchor: derive measures" "sentence mean" "$out"
expect "anchor: derive cites source" "anchor:gold-001.txt" "$out"
tmpa=$(mktemp -d)
out=$(python3 "$T/anchor_check.py" --derive "$tmpa" 2>&1)
expect "anchor: PIN-ANCHOR on empty source" "PIN-ANCHOR" "$out"
rm -rf "$tmpa"
out=$(python3 "$T/anchor_check.py" --echo "$FX/work/ch-008/draft.txt" \
      --anchor "$FX/bible/anchor" 2>&1)
expect "anchor: ECHO-FAIL planted lift" "ECHO-FAIL" "$out"
expect "anchor: echo count fires" "anchor-echo: [1-9]" "$out"
out=$(python3 "$T/anchor_check.py" --echo "$FX/clean/draft.txt" \
      --anchor "$FX/bible/anchor" 2>&1)
expect "anchor: clean draft zero hits" "anchor-echo: 0" "$out"
out=$(python3 "$T/anchor_check.py" --echo "$FX/work/ch-008/draft.txt" \
      --anchor "$FX/anchor-own" 2>&1)
expect "anchor: own-status flips to FLAG" "ECHO-FLAG" "$out"
# battery integration — ECHO_ANCHOR_GATE armed in fixture conf
out=$("$T/check.sh" "$FX/work/ch-008/draft.txt" 2>&1 || true)
expect "battery: ECHO-ANCHOR fires" "anchor-echo" "$out"
expect "battery: TIC ::: row fires" "TIC 'candlelight'" "$out"
expect_absent "battery: no tic-format spam" "command not found" "$out"

echo ""
echo "selftest: $pass passed · $fail failed"
[ "$fail" -eq 0 ]
