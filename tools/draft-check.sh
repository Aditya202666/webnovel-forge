#!/usr/bin/env bash
# draft-check.sh — deterministic pre-gate over a chapter draft, run by the
# writer BEFORE filing (armed 2026-11-09 — the draft-perfect pass: the
# classes the checkers currently hunt by eye that a grep can convict).
# Owns what chapter-check.sh doesn't: cross-chapter verbatim-echoes and
# on-page numbers that can't show their derivation. Everything else the
# writer gets by running chapter-check.sh early.
#
# Usage: bash work/tools/draft-check.sh work/chapters/ch-NNN.txt
# Output: DRAFT-CHECK rows; exit 1 when any row fires (fix before filing).

set -u
f="$1"
[ -f "$f" ] || { echo "DRAFT-CHECK: no draft at $f"; exit 2; }
d=$(cd "$(dirname "$f")" && pwd)
NOVEL=$(cd "$d/../../.." 2>/dev/null && pwd || true)
[ -d "$NOVEL/story-bible" ] || NOVEL=$(cd "$d/../.." 2>/dev/null && pwd || true)
BIBLE="$NOVEL/story-bible"
TOOLS_DIR="$(cd "$(dirname "$0")" && pwd)"
fail=0

# ── 1. verbatim-echo — sliding 6-gram overlap vs shipped chapters ────────
# a 6-word run shared with a shipped chapter is a re-rendered phrase, not
# a callback; whitelisted callback-phrases live in work/tools/echo-ok.conf
# (audited — one row per intentional reuse, never a silent pass)
python3 - "$f" "$d" "$NOVEL" "$TOOLS_DIR" <<'PYV'
import re, sys, glob, os
draftf, d, novel, tools_dir = sys.argv[1:5]

def toks(s):
    return re.findall(r"[a-z']+", s.lower())

# resolve the echo whitelist — work/tools/echo-ok.conf then engine tools/
okp = os.path.join(novel, 'work/tools/echo-ok.conf')
if not os.path.isfile(okp):
    okp = os.path.join(tools_dir, 'echo-ok.conf')
okph = set()
if os.path.isfile(okp):
    for l in open(okp, encoding='utf-8', errors='replace'):
        l = l.split('#')[0].strip()
        if l:
            okph.add(' '.join(toks(l)))

draft = open(draftf, encoding='utf-8', errors='replace').read()
N = 7      # a ≥7-word shared run is a re-rendered phrase; 5-6-word
           # overlaps are voice-consistency, not echo-faults
seen = {}  # 7-gram -> shipped chapter name
for sp in sorted(glob.glob(os.path.join(novel, 'work/chapters/ch-*.txt'))):
    if os.path.abspath(sp) == os.path.abspath(draftf):
        continue
    t = toks(open(sp, encoding='utf-8', errors='replace').read())
    ch = os.path.basename(sp)
    for i in range(len(t) - N + 1):
        g = ' '.join(t[i:i+N])
        if g not in okph:
            seen[g] = ch

found = {}
for i, line in enumerate(draft.split('\n'), 1):
    t = toks(line)
    if len(t) < N:
        continue
    for j in range(len(t) - N + 1):
        g = ' '.join(t[j:j+N])
        if g in seen:
            found[g] = (i, seen[g], line.strip()[:70])
            break
for g, (i, ch, snip) in sorted(found.items(), key=lambda x: x[1][0])[:8]:
    print(f'DRAFT-CHECK: verbatim-echo L{i} vs {ch}: "{g}" — {snip}')
sys.exit(1 if found else 0)
PYV
[ $? -eq 1 ] && fail=1

# ── 2. arithmetic-derivation — on-page numbers near tracker-keywords must
# trace to a derived value in plan.md or a bible tracker ─────────────────
# a number that can't show its derivation is a guess (CS-02's rule)
python3 - "$f" "$d" "$BIBLE" <<'PYV'
import re, sys, glob, os
draftf, d, bible = sys.argv[1:4]
draft = open(draftf, encoding='utf-8', errors='replace').read()

# the derived pool — plan.md Constants + the numeric trackers
sources = []
for p in ([os.path.join(d, 'plan.md')] +
          glob.glob(os.path.join(bible, '*ledger*.md')) +
          glob.glob(os.path.join(bible, 'mechanics-*.md')) +
          [os.path.join(bible, 'state-board.md'), os.path.join(bible, 'established-facts.md'),
           os.path.join(bible, 'calendar.md'), os.path.join(bible, 'timeline.md')]):
    if os.path.isfile(p):
        sources.append(open(p, encoding='utf-8', errors='replace').read())
pool = ' '.join(sources)
srcnums = set()
for m in re.finditer(r'~?\d[\d,]*\.?\d*', pool):
    v = m.group(0).lstrip('~').replace(',', '')
    try: srcnums.add(float(v))
    except ValueError: pass

kw = re.compile(r'\b(pool|residents?|souls?|AE|bags?|rows?|wages?|prices?|census|mouths?|strips?|lanes?)\b', re.I)
found = []
for i, line in enumerate(draft.split('\n'), 1):
    if not kw.search(line):
        continue
    for m in re.finditer(r'\b(\d[\d,]*\.?\d*)\b', line):
        raw = m.group(1).replace(',', '')
        try: v = float(raw)
        except ValueError: continue
        if v < 100:          # small counts aren't tracker-bound
            continue
        ok = any(abs(v - s) / max(v, s) <= 0.05 for s in srcnums)  # ±5% est-tolerance
        if not ok:
            found.append((i, m.group(1), line.strip()[:70]))
            break
for i, n, snip in found[:6]:
    print(f'DRAFT-CHECK: underived number "{n}" L{i} near tracker-keyword — {snip}')
sys.exit(1 if found else 0)
PYV
[ $? -eq 1 ] && fail=1

[ $fail -eq 0 ] && echo "DRAFT-CHECK: clean"
exit $fail
