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

# 6. thin-wrapper mechanism — FORGE_TOOLS_DIR through an exec'd shim
cat > "$nov/work/tools/wrap.sh" <<EOF
#!/bin/bash
d="\$(cd "\$(dirname "\$0")" && pwd)"
export FORGE_TOOLS_DIR="\$d"
exec bash "$GATE" "\$@"
EOF
out=$(bash "$nov/work/tools/wrap.sh" "$chap" 2>&1); rc=$?
[ $rc -eq 0 ] && ok "wrapper exec resolves novel-local confs" || bad "wrapper mechanism broken (rc=$rc)"

echo "---- $pass passed, $failn failed"
[ $failn -eq 0 ]
