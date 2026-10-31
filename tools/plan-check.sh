#!/usr/bin/env bash
# plan-check.sh — deterministic pre-pass over a locked chapter-spec.md, run by
# chapter-planner BEFORE the §5.5 hostile review spawns (armed 2026-11-09:
# ~10 of ch-009's 22 review findings were mechanical classes a grep could
# pre-clear — bible-terms, bare #NN refs, PRE-LOAD gaps, missing risk
# register — leaving the subagent the semantic work it's actually for).
#
# Usage: bash tools/plan-check.sh <path-to>/chapter-spec.md
# Output: PLAN-CHECK rows; exit 1 when any row fires (each is a fix-or-
# disposition BEFORE the hostile review reads this file as cleared context).

set -u
f="$1"
[ -f "$f" ] || { echo "PLAN-CHECK: no chapter-spec.md at $f"; exit 2; }

# resolve the novel root from the plan's path (work/chapters/ch-NNN/chapter-spec.md)
d=$(cd "$(dirname "$f")" && pwd)
NOVEL=$(cd "$d/../../.." 2>/dev/null && pwd || true)
[ -d "$NOVEL/story-bible" ] || NOVEL=$(cd "$d/../.." 2>/dev/null && pwd || true)
BIBLE="$NOVEL/story-bible"
TOOLS_DIR="$(cd "$(dirname "$0")" && pwd)"
ENGINE_DIR="$(cd "$TOOLS_DIR/.." && pwd)"
fail=0

# ── 1. bible-terms / never-on-page vocabulary ────────────────────────────
# narration-names.md rows marked `never on-page|bible-term` — the term is
# banned in plan narration-text the same as prose text.
reg="$BIBLE/narration-names.md"
if [ ! -f "$reg" ]; then
  echo "   ! advisory: narration-names.md unresolved (NOVEL=$NOVEL) — bible-term class skipped"
else
  python3 - "$f" "$reg" <<'PYV'
import re, sys
planf, regf = sys.argv[1], sys.argv[2]
plan = open(planf, encoding='utf-8', errors='replace').read()
reg = open(regf, encoding='utf-8', errors='replace').read()
pm = re.search(r'^##\s.*\(primary POV\).*$', reg, re.M)
sec = reg[pm.start():] if pm else reg
nxt = re.search(r'^##\s', sec[1:], re.M)
sec = sec[:nxt.start()+1] if nxt else sec
banned = []
for m in re.finditer(r'^\s*-\s+(.+?)\s*→\s*(.+?)(?=\n\s*-|\n##|\Z)', sec, re.M | re.S):
    left, right = m.group(1).strip(), m.group(2)
    if not re.search(r'never on-page|bible-term', right):
        continue
    banned += [t for t in re.findall(r"[A-Z][a-zA-Z']+", re.sub(r'\(.*?\)', '', left)) if len(t) >= 3]
    banned += re.findall(r'"([A-Z][a-zA-Z\'-]+)"', left + ' ' + right)
found = 0
for t in sorted(set(banned)):
    # case-insensitive + compound-aware — "attunement-read"/"an Attunement"
    # are the same banned term; the registry pins the capitalized form
    hits = [i+1 for i, l in enumerate(plan.splitlines())
            if re.search(r'\b' + re.escape(t) + r'[-\w]*\b', l, re.I)]
    if hits:
        print(f'PLAN-CHECK: bible-term "{t}" in plan narration-text at lines {hits[:5]} — never-on-page vocabulary')
        found = 1
sys.exit(found)
PYV
  [ $? -eq 1 ] && fail=1
fi

# ── 2. bare '#NN' refs — a row-cite is ambiguous when its line carries no
# ledger/file context (#61 could be pending-ledger or emotional-map) ──────
bare=$(python3 - "$f" <<'PYV'
import re, sys
# a #NN is namespaced when a ledger/file word sits on the line — and the
# loose words (pending / constraint, which double as English) sit within
# ~30 chars of the cite, not merely somewhere on the line
file_ctx = re.compile(r'[a-zA-Z0-9_-]+\.md|ledger|log-|book|map|registry|board|stack', re.I)
near_ctx = re.compile(r'(?:pending|constraint)[\w\s-]{0,25}$', re.I)
for i, l in enumerate(open(sys.argv[1], encoding='utf-8', errors='replace'), 1):
    for m in re.finditer(r'#(\d+)', l):
        if not file_ctx.search(l) and not near_ctx.search(l[:m.start()]):
            print(f'{i}: {l.strip()[:90]}')
            break
PYV
)
if [ -n "$bare" ]; then
  echo "PLAN-CHECK: bare #NN refs — a row-cite outside a ledger/file context is ambiguous (which ledger's #NN?):"; echo "$bare" | head -6 | sed 's/^/   /'
  fail=1
fi

# ── 3. PRE-LOAD completeness vs the writer's canonical Step-0 list ───────
# the plan's PRE-LOAD row must declare every fixed-name file the writer
# loads (context-dependent cards can't be diffed — fixed trackers can).
li="$ENGINE_DIR/.devin/skills/_shared/load-index.md"
if [ -f "$li" ]; then
  preload=$(awk '/PRE-LOAD/{f=1} f{print} f&&/^\*\*[A-Z]/&&!/PRE-LOAD/{exit} f&&/^$/{c++; if(c>1)exit}' "$f" || true)
  if [ -z "$preload" ]; then
    echo "PLAN-CHECK: no PRE-LOAD row in chapter-spec.md"; fail=1
  else
    missing=$(python3 - "$li" "$preload" <<'PYV'
import re, sys
li = open(sys.argv[1], encoding='utf-8', errors='replace').read()
pre = sys.argv[2]
m = re.search(r'chapter-writer.*?(?=\n###?\s+`)', li, re.S)
sec = m.group(0) if m else ''
# unconditional rows only — ALWAYS—FULL/SKIM blocks before RESOLVE/CONDITIONAL
sec = re.split(r'ALWAYS — \*\*RESOLVE|CONDITIONAL', sec)[0]
fixed = set()
for p in re.findall(r'[a-zA-Z0-9_/.-]+\.(?:md|conf)', sec):
    if '<' in p or 'NNN' in p or '*' in p or p.endswith('/'):
        continue
    fixed.add(p.split('/')[-1])
miss = sorted(p for p in fixed if p not in pre)
print('\n'.join(miss))
PYV
)
    if [ -n "$missing" ]; then
      echo "PLAN-CHECK: PRE-LOAD omits files the writer's Step-0 requires:"; echo "$missing" | sed 's/^/   /'
      fail=1
    fi
  fi
fi

# ── 4. risk-register section ─────────────────────────────────────────────
grep -qiE '^#{1,3}.*\brisk' "$f" || { echo "PLAN-CHECK: no risk-register section — the plan's own risk surface is unpinned"; fail=1; }

[ $fail -eq 0 ] && echo "PLAN-CHECK: clean"
exit $fail
