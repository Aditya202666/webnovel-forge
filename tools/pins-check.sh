#!/usr/bin/env bash
# pins-check.sh — enforce canon-pins.md's machine-checkable ban classes
# against the draft (v2.0, 2026-11-11 — the pins are the chapter's distilled
# contract; these classes were being re-derived per-checker at subagent
# price. ch-001: ~5 of 11 consistency rows were pins classes a grep convicts).
#
#   names/forms  — `(never: "form", ...)` / `(never on-page: "form", ...)`
#                  → FAIL per hit (disposition stays hostile: flag, then
#                    KEEP/FIXED with a reason — cheap either way)
#   reserved-terms — `"<term>" — reserved for <scope>` → one advisory row per
#                  occurrence; the carrier-scope is semantic, the locate is free
#
# Usage: bash tools/pins-check.sh work/chapters/ch-NNN.txt
# Exit: 1 when any FAIL row fires; 0 otherwise (no pins = nothing to enforce).

set -u
[ $# -ge 1 ] || { echo "usage: pins-check.sh <draft.txt>"; exit 2; }
f="$1"
[ -f "$f" ] || { echo "PINS-CHECK: no draft at $f"; exit 2; }
pins="${f%.txt}/canon-pins.md"
# window files land inside the chapter dir (draft-check --from/--to) —
# pins resolve one level up, not beside the window name
[ -f "$pins" ] || pins="$(dirname "${f%.txt}")/canon-pins.md"
[ -f "$pins" ] || exit 0

python3 - "$f" "$pins" <<'PY'
import re, sys

draft = open(sys.argv[1], encoding='utf-8', errors='replace').read()
pins  = open(sys.argv[2], encoding='utf-8', errors='replace').read()
lines = draft.split('\n')
fails = 0

# ── names/forms — never:/never on-page: banned quoted forms ───────────
sec = re.search(r'## names/forms.*?(?=\n## |\Z)', pins, re.S)
if sec:
    for row in re.finditer(r'(?m)^\s*-\s+([^→\n]+?)\s*→(.*?)(?=\n\s*-\s|\Z)', sec.group(0), re.S):
        entity = re.sub(r'\s+', ' ', row.group(1)).strip()
        right  = row.group(2)
        for grp in re.findall(r'\(never(?:\s+on-page)?\s*:[^)]*\)', right):
            for form in re.findall(r'"([^"]+)"', grp):
                rx = re.compile(r'\b' + re.escape(form) + r'\b', re.I)
                for i, ln in enumerate(lines, 1):
                    if rx.search(ln):
                        print(f'FAIL: pins §names/forms bans "{form}" for {entity.strip()} — L{i}: {ln.strip()[:90]}')
                        fails += 1

# ── reserved-terms — located occurrences for carrier-scope review ─────
sec = re.search(r'## reserved-terms.*?(?=\n## |\Z)', pins, re.S)
if sec:
    for m in re.finditer(r'"([^"]+)"\s*—\s*reserved for ([^;.\n]+)', sec.group(0)):
        term, scope = m.group(1), m.group(2).strip()
        rx = re.compile(r'\b' + re.escape(term) + r'\b', re.I)
        hits = [i for i, ln in enumerate(lines, 1) if rx.search(ln)]
        for i in hits[:3]:
            print(f'   ! advisory: reserved-term "{term}" (→ {scope}) at L{i} — confirm the carrier is {scope}: {lines[i-1].strip()[:80]}')
        if len(hits) > 3:
            print(f'   ! advisory: reserved-term "{term}" — {len(hits)-3} further occurrences')

sys.exit(1 if fails else 0)
PY
