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
source "$TOOLS_DIR/_forge-lib.sh"
fail=0

# ── 1. bible-terms / never-on-page vocabulary ────────────────────────────
# narration-names.md rows marked `never on-page|bible-term` — the term is
# banned in plan narration-text the same as prose text.
reg="$(resolve_tracker "$NOVEL" narration-names.md)"
if [ ! -f "$reg" ]; then
  echo "   ! advisory: narration-names.md unresolved (NOVEL=$NOVEL) — bible-term class skipped"
else
  python3 - "$f" "$reg" <<'PYV'
import re, sys
planf, regf = sys.argv[1], sys.argv[2]
plan = open(planf, encoding='utf-8', errors='replace').read()
reg = open(regf, encoding='utf-8', errors='replace').read()
# level-flexible scope: standalone registries carry `## X (primary POV)`;
# merged ledgers demote it to `####`; no anchor → scan whole registry
pm = re.search(r'^(#{2,4})\s.*\(primary POV\).*$', reg, re.M)
sec = reg[pm.start():] if pm else reg
nxt = ((re.compile(r'^#{1,%d}\s' % len(pm.group(1)), re.M)
            .search(sec, sec.index('\n') + 1)) if pm and '\n' in sec else None)
sec = sec[:nxt.start()] if nxt else sec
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
m = re.search(r'###?\s+`chapter-drafter`.*?(?=\n###?\s+`)', li, re.S)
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

# ── 4b. spec-size advisory (v2.0) — the spec is the writer's top-attention
# context + every checker's diff-source; ch-011 measured 56KB vs 23KB
# prose. Advisory only — over the budget the planner declares why.
kb=$(( $(wc -c < "$f") / 1024 ))
[ "$kb" -gt 35 ] && echo "   ! advisory: chapter-spec.md ${kb}KB > 35KB budget — compress Constants to derived tables / cap surface rows"

# ── 4c. pull-manifest section (v2.0) — the declared pull-ledger the gate
# diffs declared-vs-rendered; absent = the chapter ships unaudited intent.
# 2026-11-11 (pull rebuild): now FAIL-class — the manifest is required,
# not advisory, and the pull header rows join the schema.
grep -qiE '^#{1,3}.*\bpull manifest' "$f" || { echo "PLAN-CHECK: no Pull manifest section — the chapter's pull intent is undeclared"; fail=1; }

# ── 4d. pull-layer presence (2026-11-11 — the pull rebuild; presence
# only — the gate hunts honesty, this greps absence) ─────────────────
for row in 'CQUESTION:' 'PULL-CURVE:' 'LOOP-SEED:' 'OPENING-PULL:' 'EXIT-STATE:'; do
  grep -q "$row" "$f" || { echo "PLAN-CHECK: missing $row — the spec carries no declared pull layer"; fail=1; }
done
grep -q 'READER-ENTRY:' "$f" || { echo "PLAN-CHECK: no READER-ENTRY rows — the scene cards carry no reader-side block"; fail=1; }
grep -q 'K-MODE:' "$f" || { echo "PLAN-CHECK: no K-MODE rows — reader-vs-POV knowledge positions undeclared"; fail=1; }

# ── 4e. pull-layer completeness — manifest columns + per-scene blocks ──
# (same date): one honest card among empty scenes is the common fake.
pm=$(sed -n '/^#\{1,3\}.*[Pp]ull [Mm]anifest/,/^#\{1,3\} /p' "$f")
if [ -n "$pm" ]; then
  for col in 'due-by' 'price' 'mode'; do
    printf '%s' "$pm" | grep -qi "$col" || { echo "PLAN-CHECK: Pull manifest missing '$col' — ledger rows unpriced/unscheduled"; fail=1; }
  done
fi
scenes=$(grep -cE '^\s*SCENE +[0-9]+' "$f")
entries=$(grep -c 'READER-ENTRY:' "$f")
if [ "$scenes" -gt 0 ] && [ "$entries" -lt "$scenes" ]; then
  echo "PLAN-CHECK: $scenes SCENE cards but only $entries READER-ENTRY rows — reader-side block missing on some scenes"; fail=1
fi

# ── 5. --verify-fixes <receipt.md> — mechanical fix-row verification ─────
# After dispositions land, the FIXED rows' quoted claims are greppable:
# an "after"-string must resolve in chapter-spec.md, a "before"-string
# must be gone (the §5.5 residual sweep, mechanized). Rows carrying no
# quoted strings stay for the cold verifier — this covers the rest.
# Exit 1 on any violated row.
if [ "${2:-}" = "--verify-fixes" ]; then
  receipt="$3"
  [ -f "$receipt" ] || { echo "VERIFY-FIX: no receipt at $receipt"; exit 2; }
  python3 - "$f" "$receipt" <<'PYV'
import re, sys
spec = open(sys.argv[1], encoding='utf-8', errors='replace').read()
lines = open(sys.argv[2], encoding='utf-8', errors='replace').read().splitlines()

def norm(s):
    return re.sub(r'\s+', ' ', s.strip())

fail = covered = 0
for i, l in enumerate(lines, 1):
    if not re.search(r'\bFIXED\b', l):
        continue
    # pattern A: "before" → "after"  or  `before` → `after`
    m = re.search(r'["`]([^"`]{4,120})["`]\s*→\s*["`]([^"`]{4,120})["`]', l)
    if m:
        before, after = norm(m.group(1)), norm(m.group(2))
        if before in norm(spec):
            print(f'VERIFY-FIX:{i}: stale "before" still in spec: "{before[:60]}"'); fail += 1
        elif after not in norm(spec):
            print(f'VERIFY-FIX:{i}: "after" not found in spec: "{after[:60]}"'); fail += 1
        else:
            covered += 1
        continue
    # pattern B: → "after"  (fix text only)
    m = re.search(r'→\s*["`]([^"`]{4,120})["`]', l)
    if m:
        after = norm(m.group(1))
        if after not in norm(spec):
            print(f'VERIFY-FIX:{i}: fix text not found in spec: "{after[:60]}"'); fail += 1
        else:
            covered += 1
        continue
    # pattern C: stale "<s>" sweep / zero remaining — before-string only.
    # ADVISORY only: a string can survive legitimately in a re-attributed
    # context (ch-010's "~20×" stayed, re-pinned to the guides' figure) —
    # residue-vs-unfixed-site needs eyes, not a grep verdict.
    m = re.search(r'stale\s+["`]([^"`]{4,120})["`]|["`]([^"`]{4,120})["`]\s*(?:sweep|gone|removed|zero)', l, re.I)
    if m:
        s = norm(m.group(1) or m.group(2))
        if s in norm(spec):
            print(f'   ? VERIFY-FIX:{i}: "stale" string still in spec — eyeball the site: "{s[:60]}"')
        else:
            covered += 1
print(f'VERIFY-FIX: {covered} quoted fix-rows verified against spec; {fail} violated' if covered or fail
      else 'VERIFY-FIX: no quoted fix-rows — rows without quotes need the cold verifier')
sys.exit(1 if fail else 0)
PYV
  exit $?
fi

[ $fail -eq 0 ] && echo "PLAN-CHECK: clean"
exit $fail
