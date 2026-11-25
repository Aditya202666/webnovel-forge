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
f="$1"; shift || true
FROM=0; TO=0
while [ $# -gt 0 ]; do
  case "$1" in
    --from) FROM="${2:?--from needs N}"; shift 2 ;;
    --to)   TO="${2:?--to needs M}";   shift 2 ;;
    *) echo "DRAFT-CHECK: unknown arg $1"; exit 2 ;;
  esac
done
[ -f "$f" ] || { echo "DRAFT-CHECK: no draft at $f"; exit 2; }
# --from/--to (2026-11-11): per-scene window — the writer runs one check per
# scene inside the draft loop so a tic dies at ~2 uses, not 16 post-draft.
# $f stays canonical for receipt-resolution; $DRAFT_FILE is what checks read.
DRAFT_FILE="$f"
WINDOWED=0
if [ "$FROM" -gt 0 ] || [ "$TO" -gt 0 ]; then
  [ "$FROM" -ge 1 ] || FROM=1
  total=$(wc -l < "$f")
  { [ "$TO" -lt 1 ] || [ "$TO" -gt "$total" ]; } && TO="$total"
  [ "$FROM" -le "$TO" ] || { echo "DRAFT-CHECK: bad window --from $FROM --to $TO"; exit 2; }
  [ -d "${f%.txt}" ] || { echo "DRAFT-CHECK: no chapter dir ${f%.txt} — the window file has nowhere to land"; exit 2; }
  DRAFT_FILE="${f%.txt}/draft-window-$$.txt"
  sed -n "${FROM},${TO}p" "$f" > "$DRAFT_FILE"
  trap 'rm -f "$DRAFT_FILE"' EXIT
  WINDOWED=1
fi
d=$(cd "$(dirname "$f")" && pwd)
NOVEL=$(cd "$d/../../.." 2>/dev/null && pwd || true)
[ -d "$NOVEL/story-bible" ] || NOVEL=$(cd "$d/../.." 2>/dev/null && pwd || true)
BIBLE="$NOVEL/story-bible"
TOOLS_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$TOOLS_DIR/_forge-lib.sh"
fail=0

# ── 1. verbatim-echo — shared runs vs shipped chapters ──────────────────
# ≥7-word shared runs flag outright; 5-6-word runs flag only when they carry
# a corpus-rare token — that's the nitpicker's real echo-class (distinctive
# image-phrases like "chin up like a fencepost"), while generic voice-idioms
# ("didn't make it worse or better") stay suppressed. Whitelisted callbacks
# live in work/tools/echo-ok.conf (audited, one row per intentional reuse).
python3 - "$DRAFT_FILE" "$d" "$NOVEL" "$TOOLS_DIR" "$f" <<'PYV'
import re, sys, glob, os
from collections import Counter
draftf, d, novel, tools_dir, originf = sys.argv[1:6]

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

shipped = [sp for sp in sorted(glob.glob(os.path.join(novel, 'work/chapters/ch-*.txt')))
           if os.path.abspath(sp) != os.path.abspath(originf)]
freq = Counter()
seen7, seen5 = {}, {}
for sp in shipped:
    t = toks(open(sp, encoding='utf-8', errors='replace').read())
    freq.update(t)
    ch = os.path.basename(sp)
    for i in range(len(t) - 6):
        g = ' '.join(t[i:i+7])
        if g not in okph:
            seen7[g] = ch
    for i in range(len(t) - 4):
        g = ' '.join(t[i:i+5])
        if g not in okph:
            seen5[g] = ch

# a 5-gram flags as echo when it's DISTINCTIVE, not stock-voice:
# ≥3 non-function tokens (image-phrases: "sleeves still over her hands"),
# or any corpus-rare token (freq ≤3: "fencepost"=1). Generic 5-grams are
# all-function/light runs — "in the middle of it" — and stay suppressed.
FUNC = set("""the of and to in a an was he his it that for on with at by
had him her is are were as be been or not but its from they them their
she you we all into out so what when where who how than then this these
those there here now just only even very much more most some any no
every each both few many own same other another such can could will
would should shall may might must do does did have has been being am
about i me my your our us if up down over under again once""".split())

def distinctive(gram):
    t = gram.split()
    return sum(w not in FUNC for w in t) >= 3 or any(freq[w] <= 3 for w in t)

draft = open(draftf, encoding='utf-8', errors='replace').read()
found = {}
for i, line in enumerate(draft.split('\n'), 1):
    if len(re.findall(r'\[[^\]]*\]', line)) >= 3:
        continue  # stat-display rows are fixed-format by design, not echoes
    t = toks(line)
    hit = None
    for j in range(len(t) - 6):
        g = ' '.join(t[j:j+7])
        if g in seen7:
            hit = (g, seen7[g]); break
    if hit is None:
        for j in range(len(t) - 4):
            g = ' '.join(t[j:j+5])
            if g in seen5 and distinctive(g):
                hit = (g, seen5[g]); break
    if hit:
        found[hit[0]] = (i, hit[1], line.strip()[:70])
for g, (i, ch, snip) in sorted(found.items(), key=lambda x: x[1][0])[:8]:
    print(f'DRAFT-CHECK: verbatim-echo L{i} vs {ch}: "{g}" — {snip}')
sys.exit(1 if found else 0)
PYV
[ $? -eq 1 ] && fail=1

# ── 2. arithmetic-derivation — on-page numbers near tracker-keywords must
# trace to a derived value in chapter-spec.md or a bible tracker ─────────────────
# a number that can't show its derivation is a guess (CS-02's rule)
python3 - "$DRAFT_FILE" "$d" "$BIBLE" <<'PYV'
import re, sys, glob, os
draftf, d, bible = sys.argv[1:4]
draft = open(draftf, encoding='utf-8', errors='replace').read()

# the derived pool — chapter-spec.md Constants + the numeric trackers
# (plan.md kept as the legacy fallback for pre-merge chapters)
sources = []
for p in ([os.path.join(d, 'chapter-spec.md'), os.path.join(d, 'plan.md')] +
          glob.glob(os.path.join(bible, '*ledger*.md')) +
          glob.glob(os.path.join(bible, 'mechanics-*.md')) +
          # post bible-merge the numeric trackers live inside the ledgers
          [os.path.join(bible, n) for n in
           ('state.md', 'people.md', 'plot.md', 'time.md', 'canon.md')] +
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

# ── 3. tic-counts + band-conformance — the draft must sit inside the caps
# and cadence-band conventions-ok declares (declared-vs-measured drift is a
# receipt-truth fault: the "the way" ×7>cap-6 and em-dash-25.5-vs-~20 classes)
# Window note (2026-11-11): count-caps are chapter-wide and stay skipped
# under --from/--to; the per-1k density rows are scale-free and run inside
# windows — register drift dies at scene price, not full-file surgery price.
CONVTEXT=$(receipt_text "${f%.txt}" conventions conventions-ok)
if [ -n "$CONVTEXT" ]; then
CONVTEXT="$CONVTEXT" WINDOWED="$WINDOWED" python3 - "$DRAFT_FILE" <<'PYV'
import re, sys, os
draft = open(sys.argv[1], encoding='utf-8', errors='replace').read()
conv = os.environ['CONVTEXT']
windowed = os.environ.get('WINDOWED', '0') == '1'

hits = 0
# literal-quoted caps: "the way" ≤6 — count word-boundary occurrences;
# "the way" excludes path-uses (the way down/to/out/home…), its cap counts
# the comparison-idiom "the way <subject> <verb>"
if not windowed:
    path_words = {'down','to','out','home','back','up','in','of','through',
                  'toward','over','off','around','along','across','beyond',
                  'behind','ahead','aside','forward'}
    for m in re.finditer(r'"([^"\n|]{3,40})"\s*≤~?\s*(\d+)', conv):
        phrase, cap = m.group(1).lower(), int(m.group(2))
        if phrase == 'the way':
            n = sum(1 for mm in re.finditer(r'\bthe way\s+(\w+)', draft.lower())
                    if mm.group(1) not in path_words)
        else:
            n = len(re.findall(r'\b' + re.escape(phrase) + r'\b', draft.lower()))
        if n > cap:
            print(f'DRAFT-CHECK: tic over cap — "{phrase}" ×{n} > cap {cap}')
            hits += 1

# em-dash cadence band: `em-dash: … ~LO–HI/1k` or `~N/1k` — scale-free,
# runs inside --from/--to windows (drift at scene price, not chapter price)
bm = re.search(r'em-dash[^\n]*?~?\s*(\d+)\s*[-–]\s*(\d+)\s*/1k', conv)
sm = re.search(r'em-dash[^\n]*?~\s*(\d+)\s*/1k', conv) if not bm else None
words = len(re.findall(r"\S+", draft))
# floor guards empty input only — under --from/--to the window's real
# divisor keeps per-1k honest (a 300w scene isn't a 1k sample)
per1k = draft.count('—') / max(words / 1000, 0.05)
if bm:
    lo, hi = int(bm.group(1)), int(bm.group(2))
    if not (lo - 1 <= per1k <= hi + 1):
        print(f'DRAFT-CHECK: em-dash measured {per1k:.1f}/1k outside declared band ~{lo}–{hi}/1k')
        hits += 1
elif sm:
    target = int(sm.group(1))
    if abs(per1k - target) > 3:
        print(f'DRAFT-CHECK: em-dash measured {per1k:.1f}/1k vs declared ~{target}/1k')
        hits += 1
sys.exit(1 if hits else 0)
PYV
[ $? -eq 1 ] && fail=1
fi

# ── 4. reserved-term context — forms the registry declares "reserved for"
# a non-territorial entity flag when they appear in extent-context (the
# "the reach"-class: a sense-channel's noun used for the domain's edge).
# Reads only DECLARED reserved-rows — no inference; no reserved-rows = no-op.
reg="$(resolve_tracker "$NOVEL" narration-names.md)"
if [ -f "$reg" ]; then
python3 - "$DRAFT_FILE" "$reg" <<'PYV'
import re, sys
draft = open(sys.argv[1], encoding='utf-8', errors='replace').read()
reg = re.sub(r'\s+', ' ', open(sys.argv[2], encoding='utf-8', errors='replace').read())
EXT = re.compile(r'\b(edge|boundary|domain|territory|rim|swallow\w*|extent|west|east|north|south|far side)\b', re.I)
reserved = set()
# "**the reach** — reverted to **the domain** … (reserved for X)" declares
# the reverted form reserved; also bare "(reserved for …)" tail-contexts
for m in re.finditer(r'\*\*"?([^"*]{3,40})"?\*\*\s*—\s*reverted to[^)]*\(reserved for', reg):
    reserved.add(m.group(1).strip().lower())
hits = 0
for i, line in enumerate(draft.split('\n'), 1):
    low = line.lower()
    for p in reserved:
        if p in low and EXT.search(line):
            print(f'DRAFT-CHECK: reserved-term "{p}" in extent-context L{i} — {line.strip()[:70]}')
            hits += 1
            break
sys.exit(1 if hits else 0)
PYV
[ $? -eq 1 ] && fail=1
fi

# ── 5. naming-map re-attestation — every pin conventions-ok declares must
# actually appear on the page (a declared-but-absent pin is a stale lock)
if [ -n "$CONVTEXT" ] && [ "$WINDOWED" -eq 0 ]; then
CONVTEXT="$CONVTEXT" python3 - "$DRAFT_FILE" <<'PYV'
import re, sys, os
draft = open(sys.argv[1], encoding='utf-8', errors='replace').read().lower()
conv = os.environ['CONVTEXT']
hits = 0
inmap = False
for line in conv.split('\n'):
    if re.match(r'\s*naming-map\s*:', line):
        inmap = True; continue
    if inmap and re.match(r'\S', line) and '→' not in line:
        inmap = False
    if inmap and '→' in line:
        tail = line.split('→', 1)[1]
        # quoted spans are the forms; a bare post-arrow tail counts only
        # when it's a clean noun-phrase (status tails like "landed per
        # registry" / "UNSURFACED" aren't forms and never land on-page)
        forms = re.findall(r"[`'\"]([^`'\"]{3,40})[`'\"]", tail)
        if not forms:
            bare = tail.strip().split('—')[0].split('·')[0].strip()
            if re.fullmatch(r"[a-z][a-z' \-]{2,40}", bare) and \
               not re.search(r'landed|unsurfaced|off-page|minted|per registry|NEW|dropped|absent', bare, re.I):
                forms = [bare]
        for form in forms:
            if form.lower() not in draft:
                print(f'DRAFT-CHECK: naming-map pin never lands on-page — "{form}"')
                hits += 1
sys.exit(1 if hits else 0)
PYV
[ $? -eq 1 ] && fail=1
fi

# ── 5b. splice-corruption family — the ch-001 escape set (2026-11-11):
# glued punctuation, space-before-punct, adjacent duplicated n-grams.
# Mirrors chapter-check.sh's CORRUPTION_FAMILY extension; corruptions are
# line-local so it runs inside --from/--to windows too.
python3 - "$DRAFT_FILE" <<'PYV'
import re, sys
LEGAL = {'had','that','very','ha','ho','no','so','la','well','long','go','blah'}
# 1-grams: space-only separator (comma'd stutters are register-legal);
# 2-4 grams: punct-tolerant separator — "something like relief,
# something like relief" is never a stutter (CON-02's exact class)
pat1 = re.compile(r"\b([a-zA-Z']+) +\1\b", re.I)
patN = re.compile(r"\b((?:[a-zA-Z']+ ){1,3}[a-zA-Z']+)[,;:.!? ]+\1\b", re.I)
out = []
for i, line in enumerate(open(sys.argv[1], encoding='utf-8', errors='replace').read().split('\n'), 1):
    if re.search(r',[a-zA-Z]', line):
        out.append((i, 'glued-punctuation splice (,word)', line.strip()[:70])); continue
    if re.search(r' +[,.;:]', line):
        out.append((i, 'space-before-punctuation', line.strip()[:70])); continue
    m = patN.search(line)
    if not m:
        m = pat1.search(line)
        if m and m.group(1).lower() in LEGAL:
            m = None
    if m:
        out.append((i, f'adjacent duplicated n-gram "{m.group(1)}"', line.strip()[:70]))
for i, what, snip in out[:8]:
    print(f'DRAFT-CHECK: {what} L{i} — {snip}')
sys.exit(1 if out else 0)
PYV
[ $? -eq 1 ] && fail=1

# ── spec-declared diffs (v2.1, 2026-11-11) — classes the spec declares
# and a grep can convict: connector-chain, object-tease, paint-anchors.
specf="${f%.txt}/chapter-spec.md"
if [ -f "$specf" ]; then

# ── 6. connector-chain — the beat-chain declares therefore/but/meanwhile
# connective marks; a draft rendering zero connectives is the flat-register
# class (ch-001: 0 → 4 fixed). Zero-tolerance: prose with no therefore/but/
# meanwhile at all is genuinely off-register, no fuzz needed.
# (chapter-level verdict — a scene legitimately runs connective-free; skip
# under window)
if [ "$WINDOWED" -eq 0 ]; then
python3 - "$DRAFT_FILE" "$specf" <<'PYV'
import re, sys
draft = open(sys.argv[1], encoding='utf-8', errors='replace').read().lower()
spec = open(sys.argv[2], encoding='utf-8', errors='replace').read()
decl = len(re.findall(r'\b(therefore|but|meanwhile)\b', spec))
hits = len(re.findall(r'\b(therefore|but|meanwhile)\b', draft))
if decl >= 3 and hits == 0:
    print(f'DRAFT-CHECK: connector-chain unrendered — spec declares {decl} therefore/but/meanwhile marks, draft renders zero')
    sys.exit(1)
PYV
[ $? -eq 1 ] && fail=1
fi

# ── 7. object-tease — Withhold rows naming an un-openable thing
# (unreadable/tease/withheld markers) vs draft open/reveal/read verbs
# (ch-001: model-book opened + first page read vs its OBJECT-tease row).
python3 - "$DRAFT_FILE" "$specf" <<'PYV'
import re, sys
draft_lines = open(sys.argv[1], encoding='utf-8', errors='replace').read().lower().splitlines()
spec = open(sys.argv[2], encoding='utf-8', errors='replace').read()
verbs = re.compile(r'\b(opened|opening|unclasped|cracked open|read the first|read its first|revealed)\b')
hits = 0
# scope to the ## Withhold section — a marker-word elsewhere in the spec
# (Constants, Constants-adjacent prose) must not forge a phantom object
wh = re.search(r'(?ims)^##\s*Withhold\s*\n(.*?)(?=^##|\Z)', spec)
for m in re.finditer(r'(?im)^\s*[-*]?\s*.*?(?:unreadable|tease|withheld|un-openable|never opened)[^\n]*',
                    wh.group(1) if wh else ''):
    for obj in re.findall(r'\bthe\s+([a-z][\w\'-]{3,30})\b', m.group(0).lower()):
        for i, line in enumerate(draft_lines, 1):
            if obj in line and verbs.search(line):
                print(f'DRAFT-CHECK: object-tease breach — "{obj}" opened/revealed at L{i} vs its Withhold row')
                hits += 1
                break
sys.exit(1 if hits else 0)
PYV
[ $? -eq 1 ] && fail=1

# ── 8. paint-anchor position — PAINT rows bind directional anchors
# (west gable, south window) to a scene's room; the anchor landing beside a
# different room-name on the same draft line is the misassigned-light class
# (ch-001: "west gable" [sickroom] lighting the workroom).
python3 - "$DRAFT_FILE" "$specf" <<'PYV'
import re, sys
draft_lines = open(sys.argv[1], encoding='utf-8', errors='replace').read().lower().splitlines()
spec = open(sys.argv[2], encoding='utf-8', errors='replace').read()
ROOMS = r"([a-z'\-]*room|cellar|hall|study|kitchen|attic|gallery|chapel)"
cur_rooms, bindings = [], []
for line in spec.splitlines():
    sm = re.match(r'\s*SCENE\s+\d+\s*[-—]\s*(.+?)\s*(?:\(|$)', line)
    if sm:
        cur_rooms = []
        for part in re.split(r',|\+|→|and', sm.group(1).lower()):
            rm = re.search(r"\b" + ROOMS + r"\b", part)
            if rm: cur_rooms.append(rm.group(1))
    pm = re.match(r'\s*PAINT:', line)
    if pm and cur_rooms:
        for a in re.findall(r'\b((?:west|east|north|south)(?:ern)?\s+(?:gable|window|wall|door|gable-window)s?)\b', line.lower()):
            bindings.append((a, cur_rooms))
room_pat = re.compile(r"\b" + ROOMS + r"\b")
hits = 0
for i, dl in enumerate(draft_lines, 1):
    for a, own_rooms in bindings:
        if a in dl:
            for m in room_pat.finditer(dl):
                if m.group(1) not in own_rooms:
                    print(f'DRAFT-CHECK: paint-anchor "{a}" ({"/".join(own_rooms)}) beside "{m.group(1)}" at L{i}')
                    hits += 1
                    break
sys.exit(1 if hits else 0)
PYV
[ $? -eq 1 ] && fail=1
fi

# ── pins ban-enforcement (v2.0) — canon-pins.md's never:/reserved-terms
# classes are machine-checkable at draft price (ch-001: ~5 of 11
# consistency rows were pin-classes the gate paid a subagent to find).
if [ -f "$TOOLS_DIR/pins-check.sh" ]; then
  bash "$TOOLS_DIR/pins-check.sh" "$DRAFT_FILE" || fail=1
else
  echo "   ! advisory: pins-check.sh absent — ban-enforcement unarmed (stale engine?)"
fi

[ $fail -eq 0 ] && echo "DRAFT-CHECK: clean"
exit $fail
