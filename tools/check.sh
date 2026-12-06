#!/usr/bin/env bash
# check.sh — the mechanical battery for a chapter draft.
# Measures the reliably-mechanical classes: banned words/tics, register
# density, word-band, DOB, SYNC_GATE, WAIVER_GATE, PIN-COVERAGE, NAMING,
# date sanity, Displays-vs-draft, BRIEF/WINDOW freshness, plan-review.
#
# Usage: ./check.sh <chapter-file>   (run from inside the novel dir;
#         resolves the novel root by walking up to premise.md)
# Conf: work/tools/checks.conf (+ checks.local.conf) — template base
#       resolves via meta.md '**Template:** <name>' first.
# Every gate's flag line begins (GATE: ...) — findings are data; the
# exit code is 1 only for a config-hard FAIL, else 0 with flags.

set -u
f="${1:?usage: check.sh <chapter-file>}"
[ -f "$f" ] || { echo "no such file: $f"; exit 1; }

# ---- locate novel root + engine root ----
ROOT="$(cd "$(dirname "$f")" && pwd)"
while [ "$ROOT" != "/" ] && [ ! -f "$ROOT/premise.md" ]; do
  ROOT="$(dirname "$ROOT")"
done
[ -f "$ROOT/premise.md" ] || { echo "no novel root (premise.md) above $f"; exit 1; }
ER="$(cd "$(dirname "$0")/.." && pwd)"

CONF_DIR="$ROOT/work/tools"
CONF="$CONF_DIR/checks.conf"
LOCAL="$CONF_DIR/checks.local.conf"
TICS="$CONF_DIR/tics.conf"
TICS_LOCAL="$CONF_DIR/tics.local.conf"

# ---- template resolution ----
TMPL=$(grep -oE '\*\*Template:\*\*[[:space:]]*[A-Za-z0-9_-]+' \
       "$ROOT/meta.md" 2>/dev/null | sed -E 's/.*Template:\**[[:space:]]*//' || true)
if [ -n "${TMPL:-}" ] && [ "$TMPL" != "none" ]; then
  # engine-level packs — resolved by name, never copied. The marker
  # (tools/.engine-root, written by sync-tools.sh) points back.
  ENG="$ER"
  [ -f "$ROOT/tools/.engine-root" ] && ENG="$(cat "$ROOT/tools/.engine-root")"
  TDIR="$ENG/templates/$TMPL"
  [ -f "$TDIR/checks.conf" ] || { echo "FAIL: meta.md names Template:$TMPL but $TDIR/checks.conf is missing — every gate would run disarmed"; exit 1; }
  CONF="$TDIR/checks.conf"
  [ -f "$TDIR/tics.conf" ] && TICS="$TDIR/tics.conf"
fi

# ---- defaults ----
WORD_FLOOR=2000
EMDASH_PER_1K=0            # 0 = unarmed; armed = ceiling per 1k words
THE_WAY_MAX=0              # 0 = unarmed
ANTITHESIS_MAX=0           # 0 = unarmed
ECHO_MIN_WORDS=6           # near-verbatim repeats ≥N words
DUP_WORD_MAX=0             # paragraph-internal 3+ repeats of a content word
VOCAB_BAN=""               # comma-separated banned words
DOB_GATE=0
SYNC_GATE=1
WAIVER_GATE=0
PIN_GATE=1
NAMING_GATE=0
DATE_GATE=0
DISPLAYS_GATE=1
BRIEF_GATE=1
WINDOW_GATE=0
PLAN_HOSTILE_GATE=1
ABSTRACTION_BAN=0          # the named-emotion/aphorism classes
ECHO_ANCHOR_GATE=0         # draft-vs-anchor n-gram echo (bible/anchor/)
ECHO_ANCHOR_MIN=7          # shared word-run length that counts as lifted
CH="$(basename "$f" | grep -oE '[0-9]+' | head -1 || true)"

# ---- load confs (local overlays base) ----
# engine_root: template confs may reference it in inert vars
# (v1 gates this battery doesn't implement) — define so sourcing
# can't hit `unbound variable` under set -u.
engine_root="${engine_root:-$ER}"
[ -f "$CONF" ] && . "$CONF"
# tics files use `label ::: regex ::: cap` rows — parsed in the TIC
# gate, never sourced (sourcing runs rows as commands). KEY=VAL-only
# tics files still source for back-compat.
for tf in "$TICS" "$TICS_LOCAL"; do
  [ -f "$tf" ] && ! grep -q ':::' "$tf" && . "$tf"
done
[ -f "$LOCAL" ] && . "$LOCAL"

CHDIR="$(dirname "$f")"
SPEC="$CHDIR/spec.md"
PACK="$CHDIR/pack.md"
echo "== mechanical battery: $(basename "$f") (novel: $(basename "$ROOT")) =="

WORDS=$(wc -w < "$f" | tr -d ' ')
PARAS=$(grep -cE '^$' "$f" || true)

# ---- 1. banned vocab ----
if [ -n "${VOCAB_BAN:-}" ]; then
  IFS=',' read -ra BV <<< "$VOCAB_BAN"
  for w in "${BV[@]}"; do
    w="$(echo "$w" | tr -d ' ')"
    [ -z "$w" ] && continue
    n=$(grep -oiE "\b$w\b" "$f" | wc -l | tr -d ' ')
    [ "$n" -gt 0 ] && echo "   (GATE: VOCAB-BAN '$w' ×$n)"
  done
fi

# ---- 2. tics ----
if [ "${EMDASH_PER_1K:-0}" -gt 0 ]; then
  n=$(grep -oF '—' "$f" | wc -l | tr -d ' ')
  cap=$(( EMDASH_PER_1K * WORDS / 1000 + 1 ))
  [ "$n" -gt "$cap" ] && echo "   (GATE: EMDASH $n > cap $cap per 1k@$WORDS w)"
fi
if [ "${THE_WAY_MAX:-0}" -ge 0 ] && [ "${THE_WAY_MAX:-0}" -gt -1 ]; then
  n=$(grep -oiE 'the way\b' "$f" | wc -l | tr -d ' ')
  [ "${THE_WAY_MAX:-0}" -gt 0 ] && [ "$n" -gt "${THE_WAY_MAX:-0}" ] && \
    echo "   (GATE: THE-WAY ×$n > cap ${THE_WAY_MAX:-0})"
fi
if [ "${ANTITHESIS_MAX:-0}" -gt 0 ]; then
  n=$(grep -oiE 'not [a-z ]{1,25} (but|—)[ ,a-z]{1,40}' "$f" | wc -l | tr -d ' ')
  [ "$n" -gt "$ANTITHESIS_MAX" ] && echo "   (GATE: ANTITHESIS ×$n > cap $ANTITHESIS_MAX)"
fi
if [ "${ABSTRACTION_BAN:-0}" -eq 1 ]; then
  n=$(grep -oiE '\b(felt|felt like|a sense of|something like|the shape of|the weight of|an echo of)\b' "$f" | wc -l | tr -d ' ')
  [ "$n" -gt 0 ] && echo "   (GATE: ABSTRACTION ×$n — named-emotion/interiority class)"
fi
# tics.conf `label ::: regex ::: cap` rows — measured caps per register
for tf in "$TICS" "$TICS_LOCAL"; do
  [ -f "$tf" ] || continue
  while IFS= read -r line; do
    case "$line" in *" ::: "*) ;; *) continue;; esac
    label="${line%% ::: *}"; rest="${line#* ::: }"
    re="${rest%% ::: *}"; cap="${rest##* ::: }"
    cap="${cap#<=}"; cap="${cap#<}"; cap="${cap//[[:space:]]/}"
    case "$cap" in (''|*[!0-9]*) continue;; esac
    n=$(grep -oiE "$re" "$f" | wc -l | tr -d ' ')
    [ "$n" -gt "$cap" ] && echo "   (GATE: TIC '$label' ×$n > cap $cap)"
  done < "$tf"
done

# ---- 3. word floor ----
[ "$WORDS" -lt "$WORD_FLOOR" ] && echo "   (GATE: WORD-FLOOR $WORDS < $WORD_FLOOR)"

# ---- 4. DOB gate — every person card carries Born: ----
if [ "${DOB_GATE:-0}" -eq 1 ]; then
  for card in "$ROOT"/bible/characters/*.md "$ROOT"/bible/characters/**/*.md; do
    [ -f "$card" ] || continue
    if ! grep -qiE '^\*?\*?Born:' "$card"; then
      # ensemble/org/log files exempt by convention
      grep -qiE 'ensemble|org|log-file|Born: n/a' "$card" || \
        echo "   (GATE: DOB missing Born: — $(basename "$card"))"
    fi
  done
fi

# ---- 5. SYNC_GATE — run-state marks have artifacts ----
if [ "${SYNC_GATE:-0}" -eq 1 ] && [ -n "${CH:-}" ] && [ -f "$ROOT/run-state.md" ]; then
  CHN=$(printf "ch-%03d" "${CH#0}" 2>/dev/null || echo "")
  row=$(grep -E "^\|[[:space:]]*${CH#0}[[:space:]]*\|" "$ROOT/run-state.md" || true)
  if [ -n "$row" ] && [ -n "$CHN" ]; then
    echo "$row" | grep -q "spec" && [ ! -f "$CHDIR/spec.md" ] && \
      echo "   (GATE: SYNC mark 'plan' but no spec.md on disk)"
    echo "$row" | grep -q "handoff" && [ ! -f "$CHDIR/handoff.md" ] && \
      echo "   (GATE: SYNC mark 'sync' but no handoff.md on disk)"
    echo "$row" | grep -q "shipped" && [ ! -f "$ROOT/chapters/$CHN.txt" ] && \
      echo "   (GATE: SYNC mark 'shipped' but no chapters/$CHN.txt)"
  fi
fi

# ---- 6. WAIVER_GATE — waiver claims cite live W-NN rows ----
if [ "${WAIVER_GATE:-0}" -eq 1 ]; then
  for hit in $(grep -ohE 'W-[0-9]+' "$f" "$CHDIR"/*.md 2>/dev/null | sort -u); do
    grep -q "$hit" "$ROOT/waivers.md" 2>/dev/null || \
      echo "   (GATE: WAIVER $hit cited but no live row in waivers.md)"
  done
fi

# ---- 7. PIN-COVERAGE — spec entities resolve in pack or Inventions ----
if [ "${PIN_GATE:-0}" -eq 1 ] && [ -f "$SPEC" ]; then
  if [ ! -f "$PACK" ]; then
    echo "   (GATE: PIN spec.md exists but pack.md absent — compile it: tools/pack.py)"
  else
    python3 - "$SPEC" "$PACK" <<'PY'
import re, sys
spec = open(sys.argv[1], encoding="utf-8").read()
pack = open(sys.argv[2], encoding="utf-8").read().lower()
inv = re.search(r"##\s*inventions register(.*?)(?=\n##|\Z)",
                spec, re.S | re.I)
inv_t = (inv.group(1).lower() if inv else "")
# scene headers carry the scene's entity list
for m in re.finditer(r"SCENE\s+\d+\s*—\s*[^()]+\(([^)]+)\)",
                     spec, re.I):
    for e in m.group(1).split(","):
        e = e.strip().split("(")[0].strip()
        if e and len(e) > 1 and e.lower() not in pack and \
           e.lower() not in inv_t:
            print(f"   (GATE: PIN-COVERAGE '{e}' — touched by spec, "
                  f"absent from pack + inventions")
PY
  fi
fi

# ---- 8. NAMING — reserved forms attach only to their entity ----
if [ "${NAMING_GATE:-0}" -eq 1 ] && [ -f "$ROOT/bible/index/names.md" ]; then
  python3 - "$f" "$ROOT/bible/index/names.md" <<'PY'
import re, sys
draft = open(sys.argv[1], encoding="utf-8").read()
reg = open(sys.argv[2], encoding="utf-8").read()
for ln in reg.splitlines():
    if "reserved" not in ln.lower() or not ln.strip().startswith("|"):
        continue
    cells = [c.strip() for c in ln.strip().strip("|").split("|")]
    if len(cells) < 2:
        continue
    form, owner = cells[0], cells[1]
    if not form or form.lower() in ("form", "term", "---"):
        continue
    # the reserved form must only appear within ~80 chars of its owner
    for m in re.finditer(re.escape(form), draft, re.I):
        wnd = draft[max(0, m.start()-80):m.end()+80]
        if owner and not re.search(r"(?i)\b"+re.escape(owner)+r"\b", wnd):
            print(f"   (GATE: NAMING '{form}' used without owner "
                  f"'{owner}' nearby")
PY
fi

# ---- 9. DISPLAYS — declared panels/skills appear in the draft ----
if [ "${DISPLAYS_GATE:-0}" -eq 1 ] && [ -f "$SPEC" ]; then
  python3 - "$SPEC" "$f" <<'PY'
import re, sys
spec = open(sys.argv[1], encoding="utf-8").read()
draft = open(sys.argv[2], encoding="utf-8").read().lower()
disp = re.search(r"##\s*displays(.*?)(?=\n##|\Z)", spec, re.S | re.I)
if disp:
    for m in re.finditer(r"(?i)(skills? shown|panels? shown)\s*:\s*([^\n(—-]+)",
                         disp.group(1)):
        items = re.findall(r"[A-Z][a-zA-Z']+", m.group(2))
        for it in items:
            if it.lower() in ("the", "none", "omit") or len(it) < 3:
                continue
            if it.lower() not in draft:
                print(f"   (GATE: DISPLAY declared '{it}' absent "
                      f"from the draft")
PY
fi

# ---- 10. BRIEF freshness ----
if [ "${BRIEF_GATE:-0}" -eq 1 ]; then
  B="$ROOT/direction-brief.md"
  if [ ! -f "$B" ]; then
    echo "   (GATE: BRIEF direction-brief.md absent — planner must file it"
  elif [ -n "${CH:-}" ]; then
    N=$(echo "$CH" | sed 's/^0*//')
    grep -qE "ch\.?\s*0*${N}\b|ch-0*${N}\b" "$B" || \
      echo "   (GATE: BRIEF brief doesn't cover ch.${N} — stale prescription)"
  fi
fi

# ---- 11. WINDOW freshness ----
if [ "${WINDOW_GATE:-0}" -eq 1 ]; then
  W="$ROOT/prose-window.md"
  [ -f "$W" ] || echo "   (GATE: WINDOW prose-window.md absent — run audit's window trigger)"
fi

# ---- 12. PLAN_HOSTILE — locked spec has a plan-review receipt ----
if [ "${PLAN_HOSTILE_GATE:-0}" -eq 1 ] && [ -f "$SPEC" ]; then
  if grep -qiE 'STATUS:.*locked' "$SPEC" && [ ! -f "$CHDIR/plan-review.md" ]; then
    echo "   (GATE: PLAN-HOSTILE spec locked with no plan-review.md — self-audit is not the gate)"
  fi
fi

# ---- 13. DATE sanity (armed) ----
if [ "${DATE_GATE:-0}" -eq 1 ] && [ -f "$ROOT/state.md" ]; then
  python3 - "$f" "$ROOT/state.md" <<'PY'
import re, sys
draft = open(sys.argv[1], encoding="utf-8").read()
state = open(sys.argv[2], encoding="utf-8").read()
tsec = re.search(r"##\s*time\b(.*?)(?=\n##|\Z)", state, re.S | re.I)
if tsec:
    years = set(re.findall(r"\b(\d{3,4})\b", tsec.group(1)))
    for m in re.finditer(r"\b(\d{3,4})\s*(?:TA|AP|BR|era|year)", draft):
        if years and m.group(1) not in years:
            print(f"   (GATE: DATE-DRIFT '{m.group(0)}' vs time rows {sorted(years)[:3]})")
PY
fi

# ---- 14. ECHO-ANCHOR — draft borrows the anchor's own phrasing ----
if [ "${ECHO_ANCHOR_GATE:-0}" -eq 1 ] && [ -d "$ROOT/bible/anchor" ]; then
  python3 "$ER/tools/anchor_check.py" --echo "$f" \
    --anchor "$ROOT/bible/anchor" --min "${ECHO_ANCHOR_MIN:-7}"
fi

echo "== battery done =="
