#!/bin/bash
# chapter-check.sh — measured tic/rule counts for a chapter draft.
# GENERIC ENGINE TEMPLATE — register bundle resolves via meta.md `**Template:**`
# → engine templates/<name>/ (shared); novel deltas in work/tools/*.local.conf.
# Usage: ./chapter-check.sh <chapter-file>
# Prints counts vs. caps. Anything over cap is a revision flag — the chapter
# is NOT delivered until the report is clean or the over-cap instance is
# explicitly justified in the compliance report.
f="$1"
[ -f "$f" ] || { echo "no file: $f"; exit 1; }

script_dir=$(cd "$(dirname "$0")" && pwd)
# tools_dir — where the novel-local confs live. This script's own dir when
# deployed as a per-novel copy; a thin wrapper may export FORGE_TOOLS_DIR at a
# novel's work/tools/ and exec this engine copy directly (one source of truth).
tools_dir="${FORGE_TOOLS_DIR:-$script_dir}"
# shared resolution + ch-ref parsing (one definition, both scripts)
source "$script_dir/_forge-lib.sh"
command -v python3 >/dev/null 2>&1 || { echo "FAIL: python3 is required — most gates run on it"; exit 1; }
# canonical chapter number: 'ch-NNN' at name start or after a non-alphanumeric —
# 'approach-2.txt'/'v2ch-3.txt' must not misparse; files without it map to no chapter
chnum=$(parse_chnum "$f")

# ---------- defaults (used when checks.conf is absent) ----------
DIALOGUE_OPEN='"'          # mark that opens a spoken line (empty = no mark check)
DIALOGUE_CLOSE='"'
THOUGHT_OPEN=''            # interiority mark (empty = interiority checks off)
THOUGHT_CLOSE=''
ASCII_QUOTES_OK=1          # 0 = ban ASCII " in the draft
SPEAKER_TAGS=none          # paren = (Name) tags audited; none = off
TENSE=any                  # present|past|any — narration-anchor gate
WORD_HARD_FLOOR=1500
WORD_FLOOR=2000
INTERIORITY_FLOOR=0        # marked-thought floor (0 = off)
RHETORIC_FLOOR=0           # question-mark floor (0 = off)
DANGLE_AUDIT=0             # C-3 spoken-question dangle heuristic (advisory; cohesion-classes.md)
DANGLE_WINDOW=2            # paragraphs of no response/marked wait before a "?" flags
BODY_DENSITY_FLOOR=0       # body words per 1k (0 = off)
SCAFFOLD_FLOOR=0           # explainer-scaffold count floor (0 = off)
SCAFFOLD_PER_1K=0
EMOTION_WORD_CAP=99        # named generic emotions cap
DIALOGUE_RUN_CAP=0         # consecutive unbroken dialogue lines (0 = off)
CADENCE_PHRASE=''          # signature-cadence phrase to count (empty = off)
CADENCE_EXPECT=0
POV_FENCE='***'            # POV-block fence (empty = fence checks off)
ABSTRACTION_BAN=1          # category/aphorism-ender patterns
CORRUPTION_FAMILY=1        # de-contraction corruption regexes
SUBJECT_CONTRACTIONS_BAN=0 # expand she is/I will etc. (negatives stay)
SPEAKER_TAG_AUDIT=0        # 'I say' lines can't carry another speaker's tag
SELF_NEGATION_AUDIT=0      # first-time claims beside prior-use words (info)
QUANTITY_AUDIT=0           # list asserted numbers for eyeball (info)
INTENSITY_AUDIT=0          # body-channel marker count (info)
DOB_GATE=1                 # every character card carries Born:
CALENDAR_GATE=1            # chapter has a dated row in calendar.md
LOOKAHEAD_SWEEP=1          # fail on past-due lookahead rows
WORLD_THREADS_GATE=0       # chapter-spec.md must declare world-threads
CLAIMS_GATE=0              # history claims need a .writer-runlog.md file
BEATS_GATE=0               # compressed-action candidates need .beats-ok
LOADS_GATE=0               # chapter needs a .loads-used log
ENGINES_GATE=0             # chapter needs a chapter-spec.md scene-engine declaration (CE spec: reference-library/narrative/composition-engine.md)
PACK_GATE=0                # chapter-spec.md's scene-cards must carry PAINT surface-rows (the renderer folded into the planner 2026-11-10)
MAIN_POV=''                # primary POV name — pronoun-attributed quotes outside *** blocks resolve to them
REGDIFF_GATE=0             # chapter needs register-diff.md (writer Re-read 6 corpus artifact) when a corpus exists
CORPUS_HINT='corpus|register-card'  # loads-used rows matching this count as corpus evidence (extend per-novel)
HEADER_TAG=''              # e.g. "8:1.1|16:1.2|30:1.3" chapter→tag map; empty = off
TICS_FILE=''               # extra tic rules: 'label ::: regex ::: cap' per line
DOMAINS_FILE=''            # domain cross-check: file|regex per line
VOCAB_FILE=''              # banned-register wordlist, one pattern per line
WHITELIST_FILE=''          # capitalized-name whitelist for the first-mention audit
SPEAKER_NAMES_FILE=''      # names legal in speaker tags (defaults to WHITELIST_FILE)
SELF_TALK_PATTERN=''       # banned markup regex, e.g. \*'[^']*'\* (empty = off)
DUP_WORD_AUDIT=0           # adjacent duplicated words/bigrams (advisory)
DOUBLE_TAG_AUDIT=0         # POV-owner self-attribution inside own *** block (advisory)
CHAIN_GATE=0               # previous chapter must carry score.md + audit/ (the scorer→director chain)
# --- ch.7 author-notes family (2026-10-06): tension-matched prose -------
ANTITHESIS_CAP=1           # "not X but Y" contrast family per chapter (0 = off)
ANTITHESIS_HARD=0          # 1 = over-cap antithesis FAILs the chapter
STACCATO_AUDIT=0           # runs of short sentences in narration (info)
STACCATO_RUN=3             # consecutive short sentences = a run
STACCATO_WORDS=8           # a sentence <=N words counts as short
MONTAGE_AUDIT=0            # elapsed time told as activity-checklist (info)
READOUT_AUDIT=0            # mechanics taught by display before discovery (info)
# --- artifact-verification layer (added 2026-10-11) -------------------
# Kills the fabrication/staleness class: a quoted span in an evidence
# artifact must resolve verbatim against the draft or canon pool, and a
# declared load path must exist on disk. Claims are re-derived, not trusted.
CITE_GATE=0                # verify quoted spans in writer-runlog.md/beats-ok/register-diff/engines MANIFEST
CITE_WORDS=4               # min words in a quoted span before it is verified
CITE_POOL_DIRS=''          # |-sep extra dirs (corpus, reference-library) added to the cite pool
LOADS_PATH_GATE=0          # LOADED/MISSING paths in loads-used must resolve on disk
DECL_GATE=0                # loads-used must carry the Step-0 declaration fields (PRE-LOAD/DIRECTION/PAYS/PACE/GROWTH/SHAPE/PLAN/PACK)
DECL_REGISTER=0            # REGISTER LOAD field also required (corpus novels)
NOTES_GATE=0               # writer-runlog.md must carry check-log + sync-stamp + reader-satisfaction markers
REREADS_GATE=0             # six re-read passes must leave writer-runlog.md receipts
WINDOW_GATE=0             # prose-window.md exists, covers last shipped, fresh, carries verdict
BRIEF_GATE=0              # director-brief.md exists; 'for ch.N' target not older than the check
WAIVER_GATE=0             # 'author-waived' claims must cite a live W-NN row in story-bible/waivers.md
# --- declared-late switches (previously honored via ${VAR:-default} only) ---
SYNC_GATE=0               # sync.md must disposition every sync-set.conf member
RUNLOG_GATE=0             # run-log.md must carry transition rows + phase-notes (advisory)
CAL_HEADER_GATE=0         # calendar.md 'post-ch.N' header must not lag the gated chapter
REGISTER_AUDIT=0          # corpus-cadence metrics (em-dash/simile density, drift constructions)
EMDASH_PER_1K=15
SIMILE_PER_1K=10
EMDASH_CORPUS=''          # measured corpus em-dash/1k — advisory fires above corpus+1
CONNECTOR_PATTERN=''      # corpus pivot-fingerprint regex
CONNECTOR_FLOOR=0
BANG_PER_1K_FLOOR=0
Q_PER_1K_FLOOR=0
ELL_PER_1K_FLOOR=0
DLG_PCT_FLOOR=0           # dialogue-share % floor (advisory)
SENT_MEAN_FLOOR=0         # mean sentence-length floor in words (advisory)
MODERN_VOCAB=''           # narration-only modernism watchlist regex (advisory)
ANCHOR_AUDIT=0            # scene-opens anchor a concrete thing before evaluating
BODY_STATE_AUDIT=0        # locomotion while tracked-seated without a rise transition
VOICE_SPECS_AUDIT=0       # natural-attribution stats + never-word gate (never-word hits FAIL)
PLAN_AUDIT_GATE=0         # chapter-spec.md requires a plan-notes.md receipt
PLAN_HOSTILE_GATE=0       # chapter-spec.md requires a hostile plan-review-/plan-verify- receipt (the §5.5 fresh-eyes pass; self-audit is not the gate)
PIN_GATE=0                # chapter-spec.md requires canon-pins.md; its New Elements must be pinned
THOUGHT_RUN_CAP=0         # consecutive THOUGHT_OPEN paragraphs cap (advisory; 0 = off)
THOUGHT_END_CAP=0         # THOUGHT_OPEN marks in closing ~15% cap (advisory; 0 = off)
GRAND_AUDIT=0             # power-display beats carry scale/witness (advisory)
DEVOTION_AUDIT=0          # worship-capable beats render ritual/voice (advisory)
GLIMPSE_WINDOW=0          # rolling N-chapter window must carry a POV-glimpse fence (0 = off)
USEDCITE_GATE=0           # 'used-at "quoted span"' rows must resolve the span inside the LOADED file
NAMING_GATE=0             # narration-names.md registry enforced: unlanded canon-names, dialogue-only nouns, bible-terms banned in narration
CONV_GATE=0               # chapter needs a conventions-ok receipt (the writer's naming/custody/quota lock)

# ---------- style-bundle resolution (2026-10-11) ----------
# The register bundle (checks.conf, tics.conf, style.md, _register-card.md)
# is ENGINE-owned: novels/<slug>/story-bible/meta.md `**Template:**` names a
# template dir under webnovel-forge/templates/<name>/ — shared, not modified
# per-novel. Novel-local files are DELTAS ONLY: work/tools/checks.local.conf
# layers vars on top of the template base; tics.local.conf appends tic rules.
# If no Template: row exists the legacy local checks.conf/tics.conf still load.
novel_root=$(cd "$tools_dir/../.." && pwd)
engine_root=$(forge_engine_root "$novel_root" "$script_dir")
TMPL=$(forge_template "$novel_root/story-bible/meta.md")
TDIR="$engine_root/templates/$TMPL"
if [ -n "$TMPL" ]; then
  [ -f "$TDIR/checks.conf" ] || { echo "FAIL: meta.md names Template:$TMPL but $TDIR/checks.conf is missing — every gate would run disarmed"; exit 1; }
  . "$TDIR/checks.conf"
elif [ -f "$tools_dir/checks.conf" ]; then . "$tools_dir/checks.conf"; fi
[ -f "$tools_dir/checks.local.conf" ] && . "$tools_dir/checks.local.conf"   # novel overrides — always last
[ -z "$SPEAKER_NAMES_FILE" ] && SPEAKER_NAMES_FILE="$WHITELIST_FILE"
[ -z "$SPEAKER_NAMES_FILE" ] && [ -f "$tools_dir/speaker-names.txt" ] && SPEAKER_NAMES_FILE="$tools_dir/speaker-names.txt"
if [ -z "$TICS_FILE" ]; then
  TICSSRC=()
  [ -n "$TMPL" ] && [ -f "$TDIR/tics.conf" ]        && TICSSRC+=("$TDIR/tics.conf")
  [ ${#TICSSRC[@]} -eq 0 ] && [ -f "$tools_dir/tics.conf" ] && TICSSRC+=("$tools_dir/tics.conf")
  [ -f "$tools_dir/tics.local.conf" ]              && TICSSRC+=("$tools_dir/tics.local.conf")
  if [ ${#TICSSRC[@]} -gt 0 ]; then
    TICS_FILE=$(mktemp /tmp/tics.XXXXXX.conf) && cat "${TICSSRC[@]}" > "$TICS_FILE" && trap 'rm -f "$TICS_FILE"' EXIT
  fi
fi
[ -z "$DOMAINS_FILE" ] && [ -f "$tools_dir/domains.conf" ]     && DOMAINS_FILE="$tools_dir/domains.conf"
[ -z "$VOCAB_FILE" ]   && [ -f "$tools_dir/vocab-banned.txt" ] && VOCAB_FILE="$tools_dir/vocab-banned.txt"
[ -z "$WHITELIST_FILE" ] && [ -f "$tools_dir/name-whitelist.txt" ] && WHITELIST_FILE="$tools_dir/name-whitelist.txt"

count() {
  local out rc
  out=$(grep -oiE "$1" "$f" 2>/dev/null); rc=$?
  # rc 2 = a broken pattern — report as a fault (fail closed), never as "0, clean"
  if [ "$rc" -gt 1 ]; then echo "!! regex error, count forced high: $1" >&2; echo 999999; return; fi
  printf '%s\n' "$out" | grep -c .
}
words=$(wc -w < "$f")

# emotion-naming words (telling) — generic emotion labels only
emotion=$(count '\b(fear|afraid|scared|terror|anger|angry|rage|sad|sadness|grief|happy|happiness|joy|worry|worried|anxious|anxiety|nervous|guilt|guilty|shame|ashamed|lonely|loneliness|jealous|envy|proud|pride|calm|relief|relieved|love|hate|hatred|disgust|dread|panic|excited|excitement|desperate|desperation|hopeful|hopeless|sorrow|misery|miserable|frustrated|frustration|irritated|irritation)\b')
# body/visceral words (showing) — density proxy for felt prose
body=$(count '\b(hand|hands|finger|fingers|palm|fist|jaw|teeth|tongue|throat|chest|ribs|rib|heart|heartbeat|breath|breathing|lungs?|stomach|gut|belly|shoulders?|spine|back|neck|skin|bones?|blood|pulse|muscles?|sweat|shiver|flinch|twitch|ache|aching|tight|tightened|clench|clenched|knees|legs|eyes|eyelids|brow|lips?|mouth|ears?|hair|scalp|soles|heel|wrist|knuckles?|elbow|ankle)\b')
dens=$(( body * 1000 / (words + 1) ))

echo "== HARD GATES: $(basename "$f") =="
dq=$(count '"')
# past-tense narration anchors (line-leading subject + past verb)
past=$(grep -cE '^\s*(I|She|He|They|We|My|Her|His) (was|went|sat|stood|asked|walked|ran|saw|looked|turned|took|opened|closed|pulled|pushed|reached|grabbed|fell|climbed|waited|came|left|kept|held|began|started|moved|stayed|watched|listened|found|made|gave|got|slept|ate|drank|cried|laughed|smiled|nodded|sighed|whispered|shouted|screamed)\b' "$f")
# present-tense narration anchors (line-leading subject + present verb)
pres=$(grep -cE '^\s*(He|She|They|We|It|I${MAIN_POV:+|$MAIN_POV}) (is|are|am|goes|go|says|say|walks|walk|runs|run|sees|see|looks|look|turns|turn|takes|take|opens|open|closes|close|pulls|pull|pushes|push|reaches|reach|grabs|grab|falls|fall|climbs|climb|waits|wait|comes|come|leaves|leave|keeps|keep|holds|hold|begins|begin|starts|start|moves|move|stays|stay|watches|watch|listens|listen|finds|find|makes|make|gives|give|gets|get|knows|know|feels|feel|hears|hear|stands|stand|sits|sit|lies|lie|stares|stare|breathes|breathe|steps|step)\b' "$f")
[ "$ASCII_QUOTES_OK" -eq 0 ] && printf "%-42s %6d %5s\n" 'ASCII " quotes (banned)' "$dq" "0"
[ "$TENSE" = "present" ] && printf "%-42s %6d %5s\n" "past-tense narration anchors" "$past" "≤3"
[ "$TENSE" = "past" ] && printf "%-42s %6d %5s\n" "present-tense narration anchors" "$pres" "≤3"
if [ -n "$DIALOGUE_OPEN" ] && [ "$DIALOGUE_OPEN" != '"' ]; then
  printf "%-42s %6d %5s\n" "$DIALOGUE_OPEN dialogue lines" "$(count "$DIALOGUE_OPEN")" "—"
fi
if [ "$SPEAKER_TAGS" = "paren" ]; then
  printf "%-42s %6d %5s\n" "(Speaker) tags" "$(count '\([A-Z][a-z]+\)')" "—"
fi
if [ -n "$THOUGHT_OPEN" ]; then
  printf "%-42s %6d %5s\n" "${THOUGHT_OPEN}…${THOUGHT_CLOSE} thought lines" "$(count "$THOUGHT_OPEN")" "—"
fi

# NO-ABSTRACTION hard gate — violations FAIL the chapter
# 'the difference between' is NOT checked — RETIRED under ATG 2026-10-11: the
# corpus's own status-comparison signature ("like the difference between the
# clouds and mud"). Concrete-comparison usage is register now, not abstraction.
abs3=$(count 'the shape of|the ghost of|the weight of the|a page turning|the place where true')
abs4=$(count '(seemed|felt) like a (bad|good|strange|wrong) (sign|feeling|thing)')
abstot=$(( abs3 + abs4 ))
[ "$ABSTRACTION_BAN" -eq 1 ] && printf "%-42s %6d %5s\n" "abstraction patterns (category/aphorism)" "$abstot" "0"

# POV fences must pair (blocks open AND close)
if [ -n "$POV_FENCE" ]; then
  fence_re=$(printf '%s' "$POV_FENCE" | sed 's/[].\[^$*/]/\\&/g')
  fences=$(grep -c "^$fence_re" "$f"); parity=$(( fences % 2 ))
  opens=$(grep -c "^$fence_re .*POV $fence_re\$" "$f"); closes=$(grep -c "^$fence_re\$" "$f")
  printf "%-42s %6d %5s\n" "$POV_FENCE fences (open/close pairs)" "$fences" "even"
fi

# density floors
if [ -n "$THOUGHT_OPEN" ] && [ "$INTERIORITY_FLOOR" -gt 0 ]; then
  printf "%-42s %6d %5s\n" "$THOUGHT_OPEN interiority floor" "$(count "$THOUGHT_OPEN")" "≥$INTERIORITY_FLOOR"
fi
if [ "$RHETORIC_FLOOR" -gt 0 ]; then
  rhetoric=$(grep -o '?' "$f" | wc -l)
  printf "%-42s %6d %5s\n" "question marks (rhetoric floor)" "$rhetoric" "≥$RHETORIC_FLOOR"
fi

# ── DANGLE audit (C-3 — a spoken "?" with no response or marked wait —
# cohesion-classes.md; heuristic: any following dialogue or a delay-word
# narration discharges it; advisory only)
if [ "${DANGLE_AUDIT:-0}" -gt 0 ]; then
  awk -v win="${DANGLE_WINDOW:-2}" '
    /\?"/ { qline=NR; qtext=$0; pending=1; gap=0; next }
    pending {
      if ($0 ~ /^[[:space:]]*$/) next
      gap++
      if ($0 ~ /"/) { pending=0; next }
      if (tolower($0) ~ /(answer|replied|response|response|silence|waited|unanswered|no reply)/) { pending=0; next }
      if (gap > win) { printf "   ? dangle: L%d: %.70s — no response or marked wait inside %d nonblank paras\n", qline, qtext, gap; pending=0 }
    }
    END { if (pending) printf "   ? dangle: L%d: %.70s — question still open at chapter end\n", qline, qtext }
  ' "$f"
fi

echo
echo "== measured counts: $(basename "$f") =="
printf "%-42s %6s %5s\n" "rule" "n" "cap"
printf "%-42s %6d %5s\n" "words (floor $WORD_FLOOR)" "$words" "≥$WORD_FLOOR"
[ -n "$CADENCE_PHRASE" ] && printf "%-42s %6d %5s\n" "cadence: $CADENCE_PHRASE" "$(count "$CADENCE_PHRASE")" "$CADENCE_EXPECT"
printf "%-42s %6d %5s\n" "named generic emotions (no-abstraction)" "$emotion" "$EMOTION_WORD_CAP"
[ "$BODY_DENSITY_FLOOR" -gt 0 ] && printf "%-42s %6d %5s\n" "body-word density per 1k words" "$dens" "≥$BODY_DENSITY_FLOOR"
if [ -n "$DIALOGUE_OPEN" ] && [ "$DIALOGUE_RUN_CAP" -gt 0 ]; then
  runs=$(awk -v m="$DIALOGUE_OPEN" '{s=$0; sub(/^[[:space:]]+/,"",s); if(index(s,m)==1){r++; if(r>max)max=r; next} r=0} END{print max+0}' "$f")
  printf "%-42s %6d %5s\n" "longest quote-only dialogue run" "$runs" "$DIALOGUE_RUN_CAP"
fi
# extra tic rules from tics.conf (label|regex|cap)
if [ -n "$TICS_FILE" ] && [ -f "$TICS_FILE" ]; then
  while IFS= read -r line || [ -n "$line" ]; do
    case "$line" in ''|\#*) continue;; esac
    label="${line%% ::: *}"; rest="${line#* ::: }"
    regex="${rest%% ::: *}"; cap="${rest##* ::: }"
    printf "%-42s %6d %5s\n" "$label" "$(count "$regex")" "$cap"
  done < "$TICS_FILE"
fi
echo

# EXPLANATION-DENSITY audit (is the why present?)
if [ "$SCAFFOLD_FLOOR" -gt 0 ]; then
  echo "== EXPLANATION-DENSITY audit (is the why present?) =="
  scaf=$(count "which means|in other words|that's the|that is the|the reason|why:|turns out|meaning|as in|the trick|the catch|the part that|which is how|which is why|because|it is why|that is why|that is how|so that")
  scafper=$(( scaf * 1000 / (words + 1) ))
  printf "%-42s %6d %5s\n" "explainer-scaffolds (why/because/…)" "$scaf" "≥$SCAFFOLD_FLOOR"
  printf "%-42s %6d %5s\n" "scaffolds per 1k words" "$scafper" "≥$SCAFFOLD_PER_1K"
fi

# HISTORY-CLAIM audit — asserted habits/prior-use must trace to established-facts
claims=$(grep -cE '(a dozen|dozens of|a hundred|always |every time|used to|for years|ever since|times before|as always|never miss|first time|since I was|years of|dozens|countless)' "$f" || true)
claimfile="$(receipt_file "${f%.txt}" claims claims-ok)"   # runlog ## claims section or the legacy claims-ok
# claimsec=1 → claims live in a ## claims section (merged file); 0 →
# standalone claims-ok (the whole file is the receipt)
claimsec=1; [ "$claimfile" = "${f%.txt}/claims-ok" ] && claimsec=0
convfile="$(receipt_file "${f%.txt}" conventions conventions-ok)"   # writer's convention lock — runlog ## conventions or the legacy file
[ "$claims" -gt 0 ] && {
  echo "-- history claims (must trace to established-facts.md / habits log):"
  grep -nE '(a dozen|dozens of|a hundred|always |every time|used to|for years|ever since|times before|as always|never miss|first time|since I was|years of|dozens|countless)' "$f" | sed 's/^/   ! /' || true
}

# ACTION-COMPRESSION audit — load-bearing verbs in short paragraphs
echo "-- action-compression candidates (load-bearing verbs in short paragraphs):"
beatout=$(python3 - "$f" <<'PY2'
import re, sys
verbs = re.compile(r'(climb|cross(?:ed|ing)?|fight|chase|fled|flee|vault|scal(?:e|ed|ing)|breach|dodge|sprint|snatch|grapple|combat|skirmish|struggl|attack|ambush|leap(?:t|s|ed)?|swung|stabbed|pursu|takes? me (through|over|up|down|across)|slip(?:s|ped)? through|crawl|scrambl|sneak|drop(s|ped)? (?:off|down|through)|run(?:s|ning)? (?:up|down|across|through))')
paras = re.split(r'\n\s*\n', open(sys.argv[1]).read())
flagged = [p for p in paras if verbs.search(p) and len(p.split()) < 100]
for p in flagged:
    print("   ! " + ' '.join(p.split())[:90])
print(f"BEATS_COUNT={len(flagged)}")
PY2
)
echo "$beatout" | grep '   ! ' || true
beatcount=$(echo "$beatout" | grep -oE 'BEATS_COUNT=[0-9]+' | tail -1 | grep -oE '[0-9]+')
if [ -z "$beatcount" ]; then
  echo "   (FAIL: action-compression audit produced no verdict — python error above)"
  pre_fail=1; beatcount=0
fi
beatsfile="$(receipt_file "${f%.txt}" beats beats-ok)"    # runlog ## beats or the legacy sidecar
if [ "${beatcount:-0}" -gt 0 ] && [ -z "$beatsfile" ]; then
  echo "   (GATE: $beatcount compressed-action candidates unverified — reconcile each in writer-runlog.md ## beats)"
fi

if [ "$claims" -gt 0 ] && [ "$claimsec" -eq 1 ] && ! grep -qE '^## claims([^a-zA-Z0-9_-]|$)' "$claimfile" 2>/dev/null; then
  echo "   (GATE: $claims claims unverified — reconcile in established-facts.md, then write $claimfile's ## claims section)"
fi

# LOADS-USED gate — the mandatory load/usage log
loadsfile="${f%.txt}/loads-used"  # sidecars live in the chapter folder
enginesfile="$(spec_file "${f%.txt}" engines)" # scene-engine declaration (chapter-drafter Step 0.9) — falls back to engines.md pre-merge
if [ "$LOADS_GATE" -eq 1 ]; then
  echo "-- loads-used log:"
  if [ ! -f "$loadsfile" ]; then
    echo "   MISSING: $loadsfile (mandatory — every chapter logs what it loaded+used)"
  else
    unver=$(grep -E "^LOADED" "$loadsfile" | grep -vcE "used-at|skipped")
    echo "   rows: $(grep -cE '^(LOADED|MISSING)' "$loadsfile")   unverified: $unver"
    [ "$unver" -gt 0 ] && grep -E "^LOADED" "$loadsfile" | grep -vE "used-at|skipped" | sed 's/^/   ! /'
    if [ -n "$DOMAINS_FILE" ] && [ -f "$DOMAINS_FILE" ]; then
      echo "   -- domain vs loads-used:"
      python3 - "$f" "$loadsfile" "$DOMAINS_FILE" <<'PY2'
import re, sys
text = open(sys.argv[1]).read().lower()
try: loads = open(sys.argv[2]).read().lower()
except: loads = ""
for line in open(sys.argv[3]):
    line = line.strip()
    if not line or line.startswith('#') or '|' not in line: continue
    d, pat = line.split('|', 1)
    if re.search(pat, text) and d.strip() not in loads:
        print(f"   ! DOMAIN HIT — chapter touches {d} but no loads-used row")
PY2
    fi
  fi
fi

# ================= artifact-verification layer (2026-10-11) =================
# Doctrine: every quoted span inside an evidence artifact is an allegation —
# it must resolve verbatim (punctuation/whitespace-normalized) against the
# live draft or the canon pool; every declared load path must exist on disk.
# This is the mechanical first-pass of what pipeline-integrity re-derives
# hostile; it makes fabricated or stale citations impossible to ship unseen.
if [ "${CITE_GATE:-0}" -eq 1 ] || [ "${LOADS_PATH_GATE:-0}" -eq 1 ] || [ "${NAMING_GATE:-0}" -eq 1 ]; then
  ROOT=$(cd "$tools_dir/../.." && pwd)
  adir="${f%.txt}"        # sidecar dir: work/chapters/ch-NNN/
  verifyout=$(python3 - "$f" "$loadsfile" "$ROOT" "$adir" "$CITE_WORDS" "$CITE_GATE" "$LOADS_PATH_GATE" "$CITE_POOL_DIRS" "$engine_root" "${USEDCITE_GATE:-0}" "${NAMING_GATE:-0}" "$tools_dir/TRACKER_MAP" <<'PYV'
import re, sys, os, glob

draft, loadsfile, ROOT, chdir, minw, cite_on, loads_on, pooldirs = sys.argv[1:9]
ENGINE = sys.argv[9] if len(sys.argv) > 9 else ''
usedcite_on = len(sys.argv) > 10 and sys.argv[10] == '1'
naming_on = len(sys.argv) > 11 and sys.argv[11] == '1'
tmapf = sys.argv[12] if len(sys.argv) > 12 else ''
minw, cite_on, loads_on = int(minw), cite_on == '1', loads_on == '1'
skel = lambda s: re.sub(r'[^a-z0-9]+', ' ', s.lower()).strip()
cite_bad = loads_bad = name_bad = 0

try:
    def read(p):
        try: return open(p, encoding='utf-8', errors='replace').read()
        except OSError: return ''

    DRAFT_ABS = os.path.abspath(draft)
    _BCACHE = {}
    PATHY = re.compile(r'/|\.(?:md|txt|sh|conf|json|ya?ml|csv)$')

    # resolvable-file index — one os.walk per allowed tree replaces the
    # per-candidate stat checks and, far worse, the per-basename recursive
    # globs (~6.9s of every ~11s run was whole-tree glob scans; the set
    # makes membership O(1)). Archive/audit files stay in: root×rel
    # resolution never excluded them, so neither does the index.
    FILESET, BINDEX = set(), {}
    for _base in [x for x in (ROOT, ENGINE) if x and os.path.isdir(x)]:
        for _dp, _dns, _fns in os.walk(_base):
            for _fn in _fns:
                _ap = os.path.abspath(os.path.join(_dp, _fn))
                FILESET.add(_ap)
                BINDEX.setdefault(_fn, []).append(_ap)

    # a load is only real inside the novel or the engine — '../other-novel/x.md',
    # 'DEV/x.md', or an absolute path elsewhere must fail, not resolve.
    ALLOWED = [os.path.realpath(ROOT)]
    if ENGINE and os.path.isdir(ENGINE):
        ALLOWED.append(os.path.realpath(ENGINE))
    def in_scope(t):
        rp = os.path.realpath(t)
        return any(rp == a or rp.startswith(a + os.sep) for a in ALLOWED)

    # TRACKER_MAP — post bible-merge, a logical load claim (calendar.md)
    # resolves to the merged ledger's physical file before any tree walk.
    TMAP = {}
    if tmapf and os.path.isfile(tmapf):
        for _l in open(tmapf, encoding='utf-8', errors='replace'):
            _l = _l.strip()
            if _l and not _l.startswith('#') and '=' in _l:
                _k, _v = _l.split('=', 1); TMAP[_k.strip()] = _v.strip()

    def _resolve_raw(p):
        p = p.strip().strip('`"\'').rstrip('.,;:')
        p = p.replace('{', '').replace('}', '')   # brace residue from seg-split
        p = p.strip('()[]')                        # "(locked + plan-self-audit.md)"
        if not p: return None
        mapped = TMAP.get(p) or TMAP.get('story-bible/' + p) or \
                 (TMAP.get(p[len('story-bible/'):]) if p.startswith('story-bible/') else None)
        if not mapped and '/' not in p:
            # a bare basename (habits-and-tells.md) maps when exactly one
            # map key ends in it — an ambiguous basename stays a normal claim
            _hits = [v for k, v in TMAP.items() if k.endswith('/' + p)]
            if len(_hits) == 1: mapped = _hits[0]
        if mapped:
            t = os.path.join(ROOT, 'story-bible', mapped)
            if os.path.isfile(t): return t
        if os.path.isabs(p):
            return p if os.path.isfile(p) else None
        ms = re.match(r'skills?\s+([\w-]+)', p)
        if ms:
            proj0 = os.path.dirname(os.path.dirname(ROOT))
            g = glob.glob(os.path.join(proj0, '*', '.devin', 'skills',
                                       ms.group(1), 'SKILL.md')) + \
                glob.glob(os.path.join(ROOT, '.devin', 'skills',
                                       ms.group(1), 'SKILL.md'))
            if g: return g[0]
        rels = [p, p + '.md', 'story-bible/' + p, 'story-bible/' + p + '.md']
        proj = os.path.dirname(os.path.dirname(ROOT))   # novels/<slug> → Projects
        HOME = os.path.expanduser('~')
        roots = [ROOT, os.path.dirname(ROOT)]
        if proj not in ('/', HOME): roots.append(proj)
        roots += [os.path.join(ROOT, 'work'), os.path.join(ROOT, 'work', 'chapters'), chdir]
        # engine-side dirs (reference-library/, against the gods/, etc.) are declared
        # relative to the engine root — the only legitimate external tree
        # (corpus dirs, reference-library). A novel-internal path never
        # resolves outside; an external one resolves only inside the engine.
        if not re.match(r'(story-bible|work|exports|archive)/', p):
            if ENGINE and os.path.isdir(ENGINE): roots.append(ENGINE)
        for r in roots:
            for c in rels:
                t = os.path.normpath(os.path.join(r, c))
                if t in FILESET: return t
                if (not re.search(r'\.\w+$', c) and os.path.isdir(t)
                        and ('/' in p or ' ' in p)):
                    return t
        # basename fallback — a bare 'posy.md' resolves to characters/posy.md,
        # '002.txt' to the corpus dir; only a truly-absent name flags.
        base = os.path.basename(p)
        d = os.path.dirname(p)   # declared dir context: a basename hit under a
                                 # different dir is a different file, not this load
        bases = [base] if re.search(r'\.\w+$', base) else [base, base + '.md', base + '.txt']
        key = (tuple(roots), d, tuple(bases))
        if key in _BCACHE: return _BCACHE[key]
        hits = []
        # basename fallback stays inside the novel + the engine — a bare name
        # must never resolve into an unrelated sibling project's tree.
        for b in bases:
            for x in BINDEX.get(b, []):
                if 'archive' not in x.split(os.sep) and 'audit' not in x.split(os.sep) \
                        and (not d or x.endswith(d + '/' + b)):
                    hits.append(x)
        hits.sort(key=lambda x: 0 if '/story-bible/' in x else 1)
        _BCACHE[key] = hits[0] if hits else None
        return _BCACHE[key]

    def resolve(p):
        t = _resolve_raw(p)
        return t if t and in_scope(t) else None

    def resolve_all(seg):
        """Resolve every path-token in a declared-load segment. Returns
        (resolved_substrings, missed_words) — label/filler words may miss
        silently, but a path-bearing token must resolve, and a LOADED row
        that resolves nothing at all is a fabricated load."""
        seg = re.sub(r'^[A-Z][A-Z -]+:', '', seg).strip()   # drop LABEL: prefix
        seg = re.sub(r'\(.*?\)', '', seg).strip()          # drop (annotation) groups
        words = seg.split()
        ok, miss, i = [], [], 0
        while i < len(words):
            hit_at = None
            for j in range(len(words), i, -1):
                t = resolve(' '.join(words[i:j]))
                if t: hit_at = j; break
            if hit_at:
                ok.append(' '.join(words[i:hit_at])); i = hit_at
            else:
                miss.append(words[i]); i += 1
        return ok, miss

    # ---- pools ----
    draft_text = read(draft)
    draft_skel = ' ' + skel(draft_text) + ' '
    canon_files = []
    for pat in (os.path.join(ROOT, 'work', 'chapters', '*.txt'),
                os.path.join(ROOT, 'work', 'chapters', '*', '*.md'),
                os.path.join(ROOT, 'story-bible', '**', '*.*')):
        canon_files += [p for p in glob.glob(pat, recursive=True)
                        if os.path.abspath(p) != DRAFT_ABS
                        and not re.search(r'draft-v|audit-run|RAW', os.path.basename(p))]
    for d in pooldirs.split('|'):
        if os.path.isdir(d): canon_files += glob.glob(os.path.join(d, '**', '*.txt'), recursive=True) + \
                                           glob.glob(os.path.join(d, '**', '*.md'), recursive=True)
        elif os.path.isfile(d): canon_files.append(d)
    _canon_abs = {os.path.abspath(p) for p in canon_files}
    canon_skel = ' ' + skel('\n'.join(read(p) for p in canon_files)) + ' '
    pool_skel = draft_skel + canon_skel
    # the window's pool keeps ALL shipped chapters — unlike artifact pools it
    # isn't the draft under audit, so excluding it would phantom every cite.
    drafts_skel = ' ' + skel('\n'.join(read(p) for p in glob.glob(
        os.path.join(ROOT, 'work', 'chapters', '*.txt')))) + ' '

    def skels_for(path):
        """The artifact under audit is excluded from its own evidence pool —
        otherwise a fabricated quote verbatim-resolves against itself."""
        ap = os.path.abspath(path)
        if ap not in _canon_abs: return canon_skel, pool_skel
        cs = ' ' + skel('\n'.join(read(p) for p in canon_files
                        if os.path.abspath(p) != ap)) + ' '
        return cs, draft_skel + cs

    def hits(span, where, cs, ps):
        tgt = {'draft': draft_skel, 'canon': cs}.get(where, ps)
        for frag in re.split(r'\.{3,}|…|\[\s*\.\.\.\s*\]|\[\.\.\.\]|\s+/\s+', span):
            frag = re.sub(r'\[[^\]]{0,40}\]', ' ', frag)  # editorial inserts
            w = skel(frag)
            if len(w.split()) < minw: continue
            if ' ' + w + ' ' not in tgt: return (frag.strip()[:70], where)
        return None

    def spans_of(path):
        # odd-indexed segments of a split on the delimiter are quoted spans;
        # context = the label right before the quote (Corpus:/Draft:/MANIFEST).
        # Backtick spans pair the same way — a short code span must not orphan
        # a closing tick and turn the prose between code spans into a 'quote'.
        txt = read(path)
        out, bad = [], 0
        for delim in ('"', '`'):
            parts = txt.split(delim)
            for i in range(1, len(parts), 2):
                span = parts[i]
                if len(span) >= 20:
                    out.append((span, parts[i - 1][-140:].lower(),
                                (parts[i + 1] if i + 1 < len(parts) else '')[:80].lower()))
            if len(parts) % 2 == 0 and len(parts) > 2: bad += 1
        return out, bad

    # ---- CITE_GATE ----
    if cite_on:
        mnum = re.search(r'(\d+)', os.path.basename(draft))
        chnum = mnum.group(1) if mnum else None
        engines_spec = next((os.path.join(chdir, n) for n in
            ('chapter-spec.md', 'engines.md') if os.path.isfile(os.path.join(chdir, n))), '')
        fail_files = [
            (os.path.join(chdir, 'writer-runlog.md'), 'pool'),
            (os.path.join(chdir, 'beats-ok'), 'pool'),
            (os.path.join(chdir, 'register-diff.md'), 'regdiff'),
            (engines_spec, 'engines'),
        ]
        # plan-gate artifacts quote argumentatively (paraphrase is their
        # genre) — scanned and printed, but non-blocking like writer-runlog.md.
        extra = glob.glob(os.path.join(chdir, 'plan-review-*.md')) + \
                glob.glob(os.path.join(chdir, 'plan-verify-*.md')) + \
                glob.glob(os.path.join(chdir, 'plan-delta*-verify*.md'))
        adv_files = []
        adv_files += [(p, 'pool') for p in extra]
        # pre-merge receipts (notes.md / rereads.md / claims-ok) predate CITE
        # verification — scanned like plan-review files, never blocking.
        adv_files += [(os.path.join(chdir, n), 'pool') for n in
                      ('notes.md', 'rereads.md', 'claims-ok')]
        if chnum:
            summ = os.path.join(ROOT, 'story-bible', 'chapter-summaries',
                                'ch-%03d.md' % int(chnum))
            if os.path.isfile(summ): adv_files.append((summ, 'pool'))
        META = re.compile(r'FALSE.POSITIVE|VERDICT[: —-]|GATE:|resolves to no file|'
                          r'used-at|NO VOICE SPEC|LOCKED:|CITE-|LOADS-|'
                          r'body teleported|elapsed time told|compressed-action|'
                          r'action-compression|\bflag:|\b\w+_type:|\bthe checker\b|'
                          r'\b[LQCSNPDT]-\d+\b|\bL\d{1,3}\b', re.I)
        FIXCTX = re.compile(r'\b(FIXED|pre-fix|post-fix|corrected|correction|'
                            r'removed|cut\b|pre-revision|reverted)\b', re.I)
        PREDCTX = re.compile(r'predicted|top.comment|runner.?up', re.I)
        def prose_ok(span):
            s = span.strip().lstrip('*_`\'"“”‘’—–-').rstrip('*_`\'"“”‘’')
            if not s or META.search(s) or '|' in s: return False
            if s[0] in '(|*<—–-.,;:/': return False
            if s[-1] in ':|': return False
            return len(re.findall(r'[a-zA-Z]{3,}', s)) >= minw
        for path, kind in fail_files + adv_files:
            if not os.path.isfile(path): continue
            adv = (path, kind) in adv_files
            cs, ps = skels_for(path)
            spans, nbad = spans_of(path)
            if nbad:
                print(f"   ! CITE-FORMAT {os.path.basename(path)}: "
                      f"unbalanced quote delimiters (span pairing unreliable)")
                cite_bad += 0 if adv else 1
            for span, ctx, post in spans:
                s = span.strip()
                if re.search(r'\.(md|txt|sh|conf|json|ya?ml)$', s): continue  # quoted filename, not prose
                if not prose_ok(s): continue
                if FIXCTX.search(ctx) or PREDCTX.search(ctx): continue   # fix-records and predicted-reader voice aren't evidence claims
                ctx2 = re.sub(r'\([^)]*\)', ' ', ctx)
                lab = None
                for mm in re.finditer(r'\b(corpus|draft|manifest)\b', ctx2):
                    lab = mm.group(0)
                where = 'pool'
                if lab == 'corpus': where = 'canon'
                elif lab in ('draft', 'manifest'): where = 'draft'
                elif kind == 'engines': continue   # only MANIFEST quotes are evidence
                miss = hits(span, where, cs, ps)
                if not miss: continue
                frag, _ = miss
                # draft-side miss that resolves in canon = stale; a span whose
                # head resolves but tail doesn't = quote diverges mid-way.
                head = ' '.join(skel(frag).split()[:8])
                tgt = {'draft': draft_skel, 'canon': cs}.get(where, ps)
                if len(head.split()) >= 4 and ' ' + head + ' ' in tgt:
                    tag = 'CITE-DIVERGES'
                elif where == 'draft' and not hits(span, 'pool', cs, ps):
                    tag = 'CITE-STALE'
                else:
                    tag = 'CITE-PHANTOM'
                print(f"   ! {tag} {os.path.basename(path)}: \"{frag}\" — 0 hits in {where}")
                cite_bad += 0 if adv else 1

        # prose-window — the director's felt-evidence layer. Its quotes ARE the
        # product: a fabricated cite here corrupts every downstream brief/compass
        # prescription. Verified against the shipped-chapter pool only; a
        # (N:LINE) post-cite must also sit on the cited line.
        winf = os.path.join(ROOT, 'story-bible', 'prose-window.md')
        if os.path.isfile(winf):
            win_lines = {}
            def win_line_skel(ch, n):
                key = (ch, n)
                if key not in win_lines:
                    f = os.path.join(ROOT, 'work', 'chapters', 'ch-%03d.txt' % ch)
                    ls = read(f).splitlines()
                    win_lines[key] = ' ' + skel('\n'.join(
                        ls[max(0, n - 3):n + 2])) + ' '
                return win_lines[key]
            wspans, wbad = spans_of(winf)
            if wbad:
                print('   ! CITE-FORMAT prose-window.md: unbalanced quote '
                      'delimiters (span pairing unreliable)')
                cite_bad += 1
            for span, ctx, post in wspans:
                sp = span.strip()
                if re.search(r'\.(md|txt|sh|conf|json|ya?ml)$', sp): continue
                if not prose_ok(sp): continue
                if FIXCTX.search(ctx) or PREDCTX.search(ctx): continue
                miss = None
                for frag in re.split(r'\.{3,}|…|\[\s*\.\.\.\s*\]|\[\.\.\.\]|\s+/\s+', span):
                    frag = re.sub(r'\[[^\]]{0,40}\]', ' ', frag)
                    w = skel(frag)
                    if len(w.split()) < minw: continue
                    if ' ' + w + ' ' not in drafts_skel:
                        miss = frag.strip()[:70]; break
                refs = re.findall(r'\b(\d+):(\d{1,4})\b', post)
                pre = re.findall(r'\b(\d+):(\d{1,4})\b', ctx)
                if pre: refs.insert(0, pre[-1])   # the cite left of the quote
                if not miss and refs:
                    frags = [re.sub(r'\[[^\]]{0,40}\]', ' ', f)
                             for f in re.split(r'\.{3,}|…|\[\s*\.\.\.\s*\]|\[\.\.\.\]|\s+/\s+', span)]
                    frags = [skel(f) for f in frags if len(skel(f).split()) >= minw]
                    hit = False
                    for chs, lns in refs:
                        ch, ln = int(chs), int(lns)
                        ws = win_line_skel(ch, ln)
                        if ws and all(' ' + f + ' ' in ws for f in frags):
                            hit = True; break
                    if not hit:
                        print(f'   ! CITE-LINEMISS prose-window.md: "{span.strip()[:70]}"'
                              f' — cites {", ".join(c+":"+l for c, l in refs[:3])} none on-line')
                        cite_bad += 1
                        continue
                if miss:
                    print(f'   ! CITE-PHANTOM prose-window.md: "{miss}"'
                          f' — 0 hits in chapter pool')
                    cite_bad += 1

    # ---- LOADS_PATH_GATE ----
    if loads_on and os.path.isfile(loadsfile):
        txt = read(loadsfile)
        cands = set()
        loaded_rows = []   # (kind, seg) — LOADED/MISSING rows resolve ALL path-tokens
        def expand_braces(p):  # {a,b,c} path expansion
            m = re.search(r'\{([^{}]+)\}', p)
            if not m: return [p]
            return [x for opt in m.group(1).split(',')
                    for x in expand_braces(p[:m.start()] + opt + p[m.end():])]
        for line in txt.splitlines():
            s = line.strip()
            if not s or s.startswith('#'): continue
            # waiver-declaration rows (X-AUDIT: none (author-waived, W-NN))
            # are dispositions, not load claims — filenames in their
            # rationale aren't declared loads.
            if re.search(r'author-waived', s, re.I): continue
            if (re.match(r'[-*]?\s*(skills?|session|checker|subagent)\b', s, re.I)
                    and '/' not in s and not re.search(r'\.(md|txt)\b', s)):
                continue
            m = re.match(r'(LOADED|MISSING)\s+(.+?)(?:\s+—|—|\s+-\s+|\s+used-at[: ]+|$)', s)
            if m:
                kind = 'miss' if m.group(1) == 'MISSING' else 'ok'
                for part in re.split(r',(?![^{]*\})', m.group(2)):
                    part = part.strip()
                    if part: loaded_rows.append((kind, part))
                continue
            dm = re.match(r'[-*]?\s*([a-zA-Z0-9_/. -]+)/:\s*(.+)', s)
            if dm:  # 'dir/: name, name2' compact form
                for name in re.split(r'[,;·]', dm.group(2)):
                    name = re.sub(r'\(.*?\)', '', name).strip().split()[0] if name.strip() else ''
                    if not name or not re.match(r'^[a-zA-Z0-9_]', name): continue
                    cands.add(name if '/' in name else dm.group(1) + '/' + name)
                continue
            for seg in re.split(r'[·;]| \+ ', s):  # PRE-LOAD: a · b · c / a + b joins
                seg = re.sub(r'\(.*?\)', '', seg).strip().strip('-* ').rstrip('.,:')
                if re.search(r'\.(md|txt)$', seg) and '/' in seg:
                    cands.add(seg)
                else:
                    for tok in re.findall(r'[A-Za-z0-9_./ -]+?\.(?:md|txt)', seg):
                        cands.add(tok)
        cands = {x for p in cands for x in expand_braces(p)}
        # a declared path always carries '/' or a file extension — prose tokens
        # captured by the parse (skill names, labels) are not load claims.
        cands = {p for p in cands if '/' in p or re.search(r'\.(md|txt|sh|conf)$', p)}
        for p in sorted(cands):
            ok, miss = resolve_all(p)
            path_miss = [w for w in miss if PATHY.search(w)]
            if not ok or path_miss:
                bad = p if not ok else ' '.join(path_miss)
                print(f'   ! LOADS-NOFILE: declared load "{bad}" resolves to no file on disk')
                loads_bad += 1
        for kind, p in loaded_rows:
            for x in expand_braces(p):
                ok, miss = resolve_all(x)
                path_miss = [w for w in miss if PATHY.search(w)]
                if kind == 'miss':
                    if ok and not path_miss:
                        print(f'   ! LOADS-FALSE-MISSING: "{x}" declared MISSING/skipped but resolves')
                        loads_bad += 1
                elif not ok or path_miss:
                    bad = x if not ok else ' '.join(path_miss)
                    print(f'   ! LOADS-NOFILE: declared load "{bad}" resolves to no file on disk')
                    loads_bad += 1

        # USEDCITE: a `used-at "quoted span"` claims the file was opened —
        # the span must resolve verbatim inside the LOADED file itself.
        # Unquoted used-at notes ('used-at PAYS band') stay informational.
        if usedcite_on:
            for line in txt.splitlines():
                s = line.strip()
                if not s or s.startswith('#'): continue
                m = re.match(r'LOADED\s+(.+?)\s+used-at[: ]+(.*)', s, re.I)
                if not m: continue
                t = resolve(m.group(1).strip().strip('`').strip())
                if not t: continue   # missing/out-of-scope flags as LOADS-NOFILE above
                body = ' ' + skel(read(t)) + ' '
                for q in re.findall(r'["“](.+?)["”]', m.group(2)):
                    w = skel(q)
                    if len(w.split()) >= minw and ' ' + w + ' ' not in body:
                        print(f'   ! USEDCITE-PHANTOM: used-at quote on "{m.group(1)}" not found inside the loaded file')
                        loads_bad += 1

    # ---- NAMING_GATE ---- the narration-names registry is data: rows whose
    # pinned form is a metonym (not the name) mean the canon-name is narration-
    # banned until a carrier lands it — a shipped quote or a `*** X's POV ***`
    # fence-header (the ruling: fence-headers carry the name on debut; inside
    # a glimpse the owner knows their own name, so `***` blocks are exempt).
    # dialogue-only role-nouns ban in narration; bible-terms ban everywhere.
    # A draft whose own dialogue carries the name is the landing beat — the
    # narration-use is advisory, not fail (order can't be checked positionally).
    if naming_on:
        regf = os.path.join(ROOT, 'story-bible', TMAP.get('narration-names.md', 'narration-names.md'))
        if not os.path.isfile(regf):
            print('   ! NAMING-NOREG: story-bible/narration-names.md absent — gate unarmed')
        else:
            reg = read(regf)
            # scope: the primary-POV section (rows under `## X (primary POV)`
            # to the next same-or-higher heading — glimpse sections' vocab is
            # the owner's, not the POV's). Level-flexible: standalone files
            # carry the anchor at `##`, merged ledgers demote it to `####`;
            # a registry with no (primary POV) anchor scans whole-file.
            pm = re.search(r'^(#{2,4})\s.*\(primary POV\).*$', reg, re.M)
            sec = reg[pm.start():] if pm else reg
            nxt = ((re.compile(r'^#{1,%d}\s' % len(pm.group(1)), re.M)
                        .search(sec, sec.index('\n') + 1)) if pm and '\n' in sec else None)
            sec = sec[:nxt.start()] if nxt else sec
            unlanded, roleonly, bannedall = {}, [], []
            # `**form**` inside `***` fence-cites in row rationale is not a
            # pinned form — require the bold not sit inside a fence markup
            FORMS = r'(?<!\*)\*\*([^*\n]+)\*\*(?!\*)'
            for m in re.finditer(r'^\s*-\s+(.+?)\s*→\s*(.+?)(?=\n\s*-|\n##|\Z)', sec, re.M | re.S):
                left, right = m.group(1).strip(), m.group(2)
                lname = re.sub(r'\(.*?\)', '', left).strip()
                toks = [t for t in re.findall(r"[A-Z][a-zA-Z']+", lname) if len(t) >= 3]
                if re.search(r'dialogue-only', right):
                    for t in re.findall(r"[a-z][a-z'-]+", left):
                        if t not in ('role', 'nouns', 'noun') and len(t) > 3:
                            roleonly.append(t)
                    continue
                if re.search(r'never on-page|bible-term', right):
                    bannedall.extend(toks)
                    bannedall.extend(re.findall(r'"([A-Z][a-zA-Z\'-]+)"', left + ' ' + right))
                    continue
                if not toks:
                    continue
                if re.search(r'lawful since', right):
                    continue          # landed by the registry's own ruling
                forms = ' '.join(re.findall(FORMS, right))
                if any(t in forms for t in toks) and not re.search(
                        r'until|once\b.*\b(lands|names|speaks|arrives)|arrives via|waits for|unsurfaced|unlanded|never names|becomes legal|not yet', right):
                    continue          # name-form pinned unconditionally
                unlanded[lname] = toks   # metonym/conditional → carrier-scan
            # landed evidence = shipped dialogue quotes (the spoken-carrier
            # ruling: fence-headers debut a name on-page but only a spoken
            # carrier lands narration/dialogue rights — Nan ruling 2026-10-11)
            carry = ''
            for ch in glob.glob(os.path.join(ROOT, 'work', 'chapters', 'ch-*.txt')):
                if os.path.abspath(ch) == DRAFT_ABS:
                    continue
                carry += ' '.join(re.findall(r'"[^"\n]{0,500}"', read(ch)))
            still = {}
            for lname, toks in unlanded.items():
                live = [t for t in toks if not re.search(r'\b' + re.escape(t) + r'\b', carry)]
                if live: still[lname] = live
            # primary-POV narration = the draft minus `***` glimpse blocks
            # (open-fence line → body → close-fence line, one pass — stripping
            # fence lines first would orphan the bodies), then quoted spans
            dtxt = read(draft)
            dquotes = ' '.join(re.findall(r'"[^"\n]{0,500}"', dtxt))
            dtxt = re.sub(r'(?sm)^\s*\*\*\*[^\n]*\*\*\*\s*\n.*?^\s*\*\*\*\s*$', '', dtxt)
            dtxt = re.sub(r'(?m)^\s*\*\*\*.*$', '', dtxt)
            narr = re.sub(r'"[^"\n]{0,500}"', ' ', dtxt)
            for lname, toks in sorted(still.items()):
                for t in toks:
                    if re.search(r'\b' + re.escape(t) + r'\b', narr):
                        if re.search(r'\b' + re.escape(t) + r'\b', dquotes):
                            print(f'   ! NAMING-LANDS: "{t}" lands inside this draft\'s dialogue — verify the carrier precedes narration-use')
                        else:
                            print(f'   FAIL-NAMING: "{t}" (unlanded canon-name for {lname}) used in narration — registry pins the metonym until a carrier speaks it')
                            name_bad += 1
            for t in sorted(set(roleonly)):
                if re.search(r'\b' + re.escape(t) + r'\b', narr, re.I):
                    print(f'   FAIL-NAMING: "{t}" is a dialogue-only role-noun — narration keeps the POV\'s word, not the register\'s')
                    name_bad += 1
            body_all = ' ' + read(draft) + ' '
            for t in sorted(set(bannedall)):
                if re.search(r'\b' + re.escape(t) + r'\b', body_all, re.I):
                    print(f'   FAIL-NAMING: "{t}" is a bible-term — never on-page')
                    name_bad += 1

except Exception as e:
    print(f'   ! VERIFY-ERROR {type(e).__name__}: {e}')
    cite_bad = max(cite_bad, 1)
    loads_bad = max(loads_bad, 1)
    name_bad = max(name_bad, 1)

print(f'CITE_BAD={cite_bad}')
print(f'LOADS_BAD={loads_bad}')
print(f'NAME_BAD={name_bad}')

PYV
)
  echo "-- artifact verification (quotes verbatim-resolve · load paths on disk):"
  echo "$verifyout" | grep -E '   ! |   FAIL-' || echo "   clean"
  if ! echo "$verifyout" | grep -q 'CITE_BAD='; then
    echo "FAIL: artifact-verification layer errored (no verdict emitted)"
    pre_fail=1
  fi
  citebad=$(echo "$verifyout" | grep -oE 'CITE_BAD=[0-9]+' | grep -oE '[0-9]+')
  loadsbad=$(echo "$verifyout" | grep -oE 'LOADS_BAD=[0-9]+' | grep -oE '[0-9]+')
  namebad=$(echo "$verifyout" | grep -oE 'NAME_BAD=[0-9]+' | grep -oE '[0-9]+')
fi

# --- director-layer gates (added 2026-10-11): the director's artifacts get
# the same hostile treatment as the writer's. Presence is not trust —
# coverage, freshness, and evidence-cites are re-derived.
# WINDOW_GATE: prose-window.md must exist (once >=2 chapters shipped), cover
# the last shipped chapter, carry a verdict, and be newer than the newest
# shipped draft — a stale window prescribes from a novel that no longer exists.
if [ "${WINDOW_GATE:-0}" -eq 1 ]; then
  winf="$tools_dir/../../story-bible/prose-window.md"
  # the draft under check is not shipped — coverage/freshness compare against
  # shipped chapters only (the window is refreshed post-ship, before planning)
  lastch=$(ls "$tools_dir/../chapters"/ch-*.txt 2>/dev/null | grep -v "/$(basename "$f")$" | sed 's/.*ch-0*\([0-9]*\).*/\1/' | sort -n | tail -1)
  nch=$(ls "$tools_dir/../chapters"/ch-*.txt 2>/dev/null | grep -vc "/$(basename "$f")$")
  if [ "${nch:-0}" -ge 2 ]; then
    if [ ! -f "$winf" ]; then
      echo "FAIL: no story-bible/prose-window.md — the director's felt-read layer never ran ($nch chapters shipped)"
      pre_fail=1
    else
      cover=$(grep -oiE '\bch[-.]?0*[0-9]+' "$winf" | grep -oE '[0-9]+' | sort -n | tail -1)
      if [ -n "$lastch" ] && [ -z "$cover" ]; then
        echo "FAIL: prose-window.md cites no ch.N — coverage can't be verified"
        pre_fail=1
      elif [ -n "$lastch" ] && [ "$cover" -lt "$lastch" ]; then
        echo "FAIL: prose-window.md stale — covers ch.$cover, last shipped ch.$lastch (re-run the fresh-eyes read before directing)"
        pre_fail=1
      fi
      grep -qiE 'PROGRESSING|STALLING|DRIFTING' "$winf" || { echo "FAIL: prose-window.md carries no PROGRESSING/STALLING/DRIFTING verdict"; pre_fail=1; }
      newdraft=$(ls -t "$tools_dir/../chapters"/ch-*.txt 2>/dev/null | grep -v "/$(basename "$f")$" | head -1)
      [ -n "$newdraft" ] && [ "$newdraft" -nt "$winf" ] && { echo "FAIL: prose-window.md older than the newest shipped chapter — stale by timestamp"; pre_fail=1; }
    fi
  fi
fi

# BRIEF_GATE: director-brief.md must exist and its 'for ch.N' target must not
# lag the chapter under check — a brief written for ch.6 prescribing ch.7's
# check is a stale prescription, and an absent brief = planless direction.
if [ "${BRIEF_GATE:-0}" -eq 1 ]; then
  brief="$tools_dir/../../story-bible/director-brief.md"
  if [ ! -f "$brief" ]; then
    echo "FAIL: no story-bible/director-brief.md — the director's prescription is missing (never waivable)"
    pre_fail=1
  else
    bn="$chnum"
    bt=$(grep -oiE 'for ch[-.]?0*[0-9]+' "$brief" | grep -oE '[0-9]+' | head -1)
    if [ -n "$bn" ] && [ -z "$bt" ]; then
      echo "FAIL: director-brief.md carries no 'for ch.N' target — prescription can't be verified"
      pre_fail=1
    elif [ -n "$bn" ] && [ "$bt" -lt "$bn" ]; then
      echo "FAIL: director-brief.md stale — filed 'for ch.$bt', checking ch.$bn (re-run story-director)"
      pre_fail=1
    fi
  fi
fi

# GLIMPSE_WINDOW: the life-glimpse cadence (a POV fence every 2-3 chapters)
# was convention — here it is a rolling hard gate: the last N chapters,
# including the one under check, must carry at least one '*** X's POV ***'
# open. A silent N-chapter stretch means the world stopped breathing.
if [ "${GLIMPSE_WINDOW:-0}" -gt 0 ] && [ -n "$chnum" ] && [ "$chnum" -ge "$GLIMPSE_WINDOW" ]; then
  glimpses=0
  for n in $(seq $((chnum - GLIMPSE_WINDOW + 1)) "$chnum"); do
    cf="$tools_dir/../chapters/ch-$(printf '%03d' "$n").txt"
    [ "$n" -eq "$chnum" ] && cf="$f"
    [ -f "$cf" ] || continue
    g=$(grep -cE '^\*\*\* .+POV \*\*\*' "$cf" 2>/dev/null)
    glimpses=$((glimpses + g))
  done
  [ "$glimpses" -eq 0 ] && { echo "FAIL: no POV-glimpse fence in the last $GLIMPSE_WINDOW chapters — the world stopped breathing around the MC"; pre_fail=1; }
fi

# GLIMPSE-LENGTH advisory — the life-glimpse floor is 3–4 paragraphs of
# the owner's own moment (author-locked 2026-09-26). emotion-check §3
# owns the quality reads (fence-name = narrator, own-weather, anchor);
# the paragraph count is arithmetic nobody should have to eye.
if [ -n "$POV_FENCE" ]; then
  python3 - "$f" "$POV_FENCE" <<'PYG'
import re, sys
text, fence = open(sys.argv[1]).read(), re.escape(sys.argv[2])
blocks = re.findall(r'(?sm)^\s*' + fence + r'[^\n]*POV[^\n]*' + fence
                    + r'\s*\n(.*?)^\s*' + fence + r'\s*$', text)
for i, b in enumerate(blocks, 1):
    paras = [p for p in re.split(r'\n\s*\n', b) if p.strip()]
    if len(paras) < 3:
        print(f"   ! GLIMPSE-THIN block {i}: {len(paras)} paragraph(s) <3 — "
              f"the life-glimpse floor is 3-4 paragraphs of the owner's own moment")
PYG
fi

# WAIVER_GATE (added 2026-10-16): every 'author-waived' claim in loads-used /
# chapter-spec.md must cite its W-NN row in story-bible/waivers.md — an uncited waiver
# is an unrecorded one (AGENTS.md Waiver Discipline).
if [ "${WAIVER_GATE:-0}" -eq 1 ]; then
  wav="$tools_dir/../../story-bible/waivers.md"
  claimfiles="$loadsfile $(spec_file "${f%.txt}" any) ${f%.txt}/writer-runlog.md ${f%.txt}/notes.md"
  for cf in $claimfiles; do
    [ -f "$cf" ] || continue
    while IFS= read -r wline; do
      wnum=$(echo "$wline" | grep -oE 'W-[0-9]+' | head -1)
      if [ -z "$wnum" ]; then
        echo "FAIL: uncited waiver claim in $(basename "$cf"): ${wline:0:80}"
        pre_fail=1
      elif [ -f "$wav" ]; then
        grep -qE "\b$wnum\b" "$wav" || { echo "FAIL: waiver cite $wnum in $(basename "$cf") resolves to no row in waivers.md"; pre_fail=1; }
      else
        echo "FAIL: waiver cite $wnum in $(basename "$cf") but no story-bible/waivers.md exists"
        pre_fail=1
      fi
    done < <(grep -noE '\(author-waived[^)]*\)|author-waived [0-9-]+' "$cf")
  done
fi

# DECL gate — the Step-0 declaration fields must exist in loads-used, not
# just the prose claims that imply them (PAYS/PACE missing = the contract
# chain bypassed: ch-005 PI-02, ch-006 PAYS-1).
if [ "${DECL_GATE:-0}" -eq 1 ] && [ -f "$loadsfile" ]; then
  echo "-- Step-0 declaration fields:"
  for fspec in "PRE-LOAD:PRE.?LOAD" "DIRECTION:DIRECTION:" "PAYS:PAYS:" "PACE:PACE:" "GROWTH:GROWTH:" "SHAPE:SHAPE:" "PLAN:PLAN:" "REPEAT-OFFENDERS:REPEAT.?OFFENDERS"; do
    fname="${fspec%%:*}"; fpat="${fspec#*:}"
    grep -qE "$fpat" "$loadsfile" || { echo "FAIL: loads-used missing $fname declaration"; pre_fail=1; }
  done
  [ "${DECL_REGISTER:-0}" -eq 1 ] && ! grep -qiE "REGISTER.?LOAD" "$loadsfile" && { echo "FAIL: loads-used missing REGISTER LOAD declaration (corpus novel)"; pre_fail=1; }
fi

# NOTES gate — the writer's report must carry its mandatory blocks
# (check-log / sync-stamp / reader-satisfaction: dropped 3 chapters
# running despite being flagged each time — ch-002, ch-003, ch-006 C-19).
if [ "${NOTES_GATE:-0}" -eq 1 ]; then
  notesfile="${f%.txt}/writer-runlog.md"
  if [ -f "$notesfile" ]; then
    notessec=$(sed -n '/^## notes\([^a-zA-Z0-9_-]\|$\)/,/^## \|^# /p' "$notesfile" 2>/dev/null)
    if [ -z "$notessec" ]; then
      echo "FAIL: no writer-runlog.md ## notes section — the writer's reader-experience report is missing"
      pre_fail=1
    else
      echo "$notessec" | grep -qiE "check.?log|check output|pass 1|gate.?trail|mechanical|audit|re-read" || { echo "FAIL: runlog ## notes missing check-results block"; pre_fail=1; }
      echo "$notessec" | grep -qiE "sync.?stamp" || { echo "FAIL: runlog ## notes missing sync-stamp block"; pre_fail=1; }
      echo "$notessec" | grep -qiE "reader.?satisfaction" || { echo "FAIL: runlog ## notes missing reader-satisfaction block"; pre_fail=1; }
    fi
  elif [ ! -f "${f%.txt}/notes.md" ]; then
    echo "FAIL: no writer receipt (writer-runlog.md or notes.md) — the writer's report is missing"; pre_fail=1
  fi
fi

# REREADS gate — Step 4.5's receipts: each of the four re-read passes leaves a
# block (findings or "clean — hunted: ...") + the 4.7/5.4 audit blocks. No file
# = the re-reads are a claim. (Six->four 2026-11-09: the >=6 count still binds —
# four pass-blocks + the two appended audit blocks.)
if [ "${REREADS_GATE:-0}" -eq 1 ]; then
  rrfile="${f%.txt}/writer-runlog.md"
  if [ -f "$rrfile" ]; then
    rrn=$(sed -n '/^## rereads\([^a-zA-Z0-9_-]\|$\)/,/^## \|^# /p' "$rrfile" 2>/dev/null | grep -ciE "re-read|R[1-6]|pass|hunted")
    if [ "$rrn" -lt 6 ]; then
      echo "FAIL: no writer-runlog.md ## rereads receipt ($rrn pass-rows <6) — the self-revision passes left no receipt"
      pre_fail=1
    fi
  elif [ ! -f "${f%.txt}/rereads.md" ]; then
    echo "FAIL: no re-read receipt (writer-runlog.md ## rereads or rereads.md) — the self-revision passes left no receipt"
    pre_fail=1
  fi
fi

# VOCABULARY audit — banned-register wordlist (vocab-banned.txt, one regex per line)
if [ -n "$VOCAB_FILE" ] && [ -f "$VOCAB_FILE" ]; then
  vocabpat=$(grep -v '^#' "$VOCAB_FILE" | grep -v '^$' | paste -sd'|' -)
  if [ -z "$vocabpat" ]; then
    echo "-- vocabulary ceiling: $VOCAB_FILE carries no usable patterns — audit skipped"
    vocab=0
  else
    vocab=$(grep -cEi "\\b($vocabpat)\\b" "$f" 2>/dev/null); vrc=$?
    if [ "$vrc" -gt 1 ]; then
      echo "FAIL: $VOCAB_FILE carries an invalid regex (grep rc=$vrc) — vocabulary ceiling can't run"
      vocab=999999
    fi
    echo "-- vocabulary ceiling (banned-register words):"
    grep -inE "\\b($vocabpat)\\b" "$f" | sed 's/^/   ! /' | head -12 || true
  fi
else
  vocab=0
fi

# HEADER audit — chapter header tag vs configured map ("8:1.1|16:1.2|30:1.3")
hfail=0
if [ -n "$HEADER_TAG" ] && [ -n "$chnum" ]; then
  hdr=$(head -1 "$f" | grep -oE '\([0-9]+\.[0-9]+\)' | tr -d '()')
  want=""
  IFS='|' read -ra pairs <<< "$HEADER_TAG"
  for p in "${pairs[@]}"; do
    lim="${p%%:*}"; tag="${p##*:}"
    [ "$chnum" -le "$lim" ] && { want="$tag"; break; }
  done
  [ -z "$want" ] && want="$tag"
  [ "$hdr" = "$want" ] || { echo "   ! header tag ($hdr) != expected ($want) for ch.$chnum"; hfail=1; }
fi

# first-mention audit — mid-sentence capitalized words not whitelisted
if [ -n "$WHITELIST_FILE" ] && [ -f "$WHITELIST_FILE" ]; then
  echo "-- mid-sentence capitalized words (first-mention audit):"
  wlpat=$(grep -v '^#' "$WHITELIST_FILE" | grep -v '^$' | paste -sd'|' -)
  base='The|A|An|It|He|She|His|Her|My|Your|If|When|But|And|Or|So|Then|That|This|Not|No|Yes|In|On|At|By|For|From|To|With|We|They|Name|Now|NEW'
  grep -oE '[a-z,] [A-Z][a-z]+(-[A-Za-z]+)*' "$f" | sed 's/^. //' | sort -u | grep -vxE "$base|$wlpat" | grep -vE '^[A-Z][a-z]+-' | sed 's/^/   ? /'
fi

echo
# SELF-NEGATION audit — first-time claims beside prior-occurrence words
if [ "$SELF_NEGATION_AUDIT" -eq 1 ]; then
  echo "-- same-breath negation risk (first-time claim + prior-use word in one line):"
  grep -inE '(first time|first real(ly)? time|first proper|first.{0,20}for real).{0,160}(before|once|used to|last (time|summer|winter|night|year)|again|previously)|(before|once|used to|last (time|summer|winter|night|year))[^。]{0,160}(first time|first real|for real|that counts|that mattered|properly)' "$f" | sed 's/^/   ! /' || true
fi

# QUANTITY audit — every number asserted (verify against each other + physics)
if [ "$QUANTITY_AUDIT" -eq 1 ]; then
  echo "-- quantity claims (does the number fit the action? agree with itself?):"
  grep -noE '[0-9]+[ -](count|counts|second|seconds|minute|minutes|hour|hours|day|days|week|weeks|month|months|year|years|meter|meters|kilometer|kilometers|foot|feet|mile|miles|step|steps|copper|coppers|silver|silvers|gold|golds|percent|block|blocks|floor|floors|walk|walks|stride|strides|breath|breaths|finger|fingers)|\b(dozen|dozens|couple|several|few)\b|\b(one|two|three|four|five|six|seven|eight|nine|ten|eleven|twelve|thirteen|fourteen|fifteen|twenty|thirty|forty|fifty|hundred|thousand)[ -](count|counts|second|seconds|minute|minutes|hour|hours|day|days|week|weeks|month|months|year|years|meter|meters|kilometer|kilometers|mile|miles|step|steps|copper|coppers|silver|silvers|gold|golds|times|story|stories|floors|walk|walks|stride|strides|breath|breaths|finger|fingers|handspan|stone|stones)\b' "$f" | sed 's/^/   ? /' | head -15 || true
fi

# REGISTER-DRIFT audit — Western-webfic constructions the reference corpus
# never uses (style.md "Line-level engine"). Flags must be reconciled in the
# compliance report; the compare-vs-corpus step lives there too.
if [ "${REGISTER_AUDIT:-0}" -eq 1 ]; then
  echo "-- register drift (vs against-the-gods corpus cadence):"
  emd=$(grep -o '—' "$f" | wc -l); emdper=$(( emd * 1000 / (words + 1) ))
  printf "%-42s %6d %5s\n" "em-dashes per 1k words" "$emdper" "≤${EMDASH_PER_1K:-15}"
  sim=$(count 'like |as if|as though'); simper=$(( sim * 1000 / (words + 1) ))
  printf "%-42s %6d %5s\n" "similes per 1k words" "$simper" "≤${SIMILE_PER_1K:-10}"
  grep -nE 'and that (was|is|felt|seemed)|and it (was|felt|seemed) (all|worse|wrong|fine|better)' "$f" | sed 's/^/   ! VERDICT-DECLARATION: /' || true
  grep -nE '(^|[".!?] )[Nn]ot [a-z]+ ?—|(wasn.t|weren.t|didn.t|hadn.t)[^.\n]{0,25}—' "$f" | sed 's/^/   ! WITHHOLD-FLIP: /' || true
  grep -nE '\bwhich (was|had|felt|seemed)\b' "$f" | sed 's/^/   ! WHICH-TRAIL: /' || true
  # corpus-delta advisories (added 2026-10-09 — optimizer P4): the cap is
  # legal room; the corpus baseline is the register. Density above the
  # measured baseline flags even when under cap.
  if [ -n "${EMDASH_CORPUS:-}" ] && [ "$emdper" -gt "$(( EMDASH_CORPUS + 1 ))" ]; then
    printf "%-42s %6d %5s\n" "! em-dash density vs corpus" "$emdper" "corpus~${EMDASH_CORPUS}/1k"
  fi
  if [ -n "${CONNECTOR_PATTERN:-}" ]; then
    conn=$(grep -oiE "$CONNECTOR_PATTERN" "$f" | wc -l)
    [ "$conn" -lt "${CONNECTOR_FLOOR:-0}" ] && printf "%-42s %6d %5s\n" "! corpus-connector fingerprint" "$conn" ">=${CONNECTOR_FLOOR} expected"
  fi
  # ATG-fingerprint floors (added 2026-10-11): the corpus's temperature and
  # talkiness, measured not vibed. Advisory — scene-type variance is legal;
  # floors sit at parley-realistic levels, not corpus averages.
  bangper=$(( $(grep -o '!' "$f" | wc -l) * 1000 / (words + 1) ))
  [ "$bangper" -lt "${BANG_PER_1K_FLOOR:-0}" ] && printf "%-42s %6d %5s\n" "! exclamation density (corpus ~9.6/1k)" "$bangper" ">=${BANG_PER_1K_FLOOR}/1k expected"
  qmper=$(( $(grep -o '?' "$f" | wc -l) * 1000 / (words + 1) ))
  [ "$qmper" -lt "${Q_PER_1K_FLOOR:-0}" ] && printf "%-42s %6d %5s\n" "! question density (corpus ~6.1/1k)" "$qmper" ">=${Q_PER_1K_FLOOR}/1k expected"
  ellper=$(( $(grep -o '…' "$f" | wc -l) * 1000 / (words + 1) ))
  [ "$ellper" -lt "${ELL_PER_1K_FLOOR:-0}" ] && printf "%-42s %6d %5s\n" "! ellipsis-trail density (corpus ~12.6/1k)" "$ellper" ">=${ELL_PER_1K_FLOOR}/1k expected"
  if [ "${DLG_PCT_FLOOR:-0}" -gt 0 ]; then
    dlg=$(python3 - "$f" <<'PYDLG'
import re, sys
t = open(sys.argv[1]).read()
w = len(t.split())
q = sum(len(m.split()) for m in re.findall(r'"[^"]*"', t))
print(int(q * 100 / max(w, 1)))
PYDLG
)
    [ "$dlg" -lt "$DLG_PCT_FLOOR" ] && printf "%-42s %6s %5s\n" "! dialogue share (corpus ~34%)" "$dlg%" ">=${DLG_PCT_FLOOR}% expected"
  fi
  if [ "${SENT_MEAN_FLOOR:-0}" -gt 0 ]; then
    sm=$(python3 - "$f" <<'PYSM'
import re, sys, statistics
t = open(sys.argv[1]).read()
lens = [len(s.split()) for s in re.split(r'(?<=[.!?])\s+', t) if len(s.split()) > 1]
print(int(statistics.mean(lens)))
PYSM
)
    [ "$sm" -lt "$SENT_MEAN_FLOOR" ] && printf "%-42s %6d %5s\n" "! mean sentence length (corpus ~16-20w)" "$sm" ">=${SENT_MEAN_FLOOR}w expected"
  fi
  if [ -n "${MODERN_VOCAB:-}" ]; then
    python3 - "$f" "$MODERN_VOCAB" <<'PYMV'
import re, sys
text, pat = open(sys.argv[1]).read(), sys.argv[2]
rx = re.compile(pat, re.I)
for n, line in enumerate(text.split('\n'), 1):
    narr = re.sub(r'"[^"]*"', '', line)      # quoted mutters/dialogue ride free
    narr = re.sub(r'\[[^\]]*\]', '', narr)  # panel blocks exempt
    m = rx.search(narr)
    if m:
        print(f"   ! L{n} MODERN-VOCAB in narration: {m.group(0)!r} — {line.strip()[:80]}")
PYMV
  fi
fi

# SCENE-ANCHOR audit — anchor-before-detail (author-locked): each scene's
# opening paragraph must carry a concrete thing before any evaluation. A
# one-beat reaction line (≤8 words) is allowed, then the next paragraph
# must anchor. Proxy for the nitpicker's ordering hunt.
if [ "${ANCHOR_AUDIT:-0}" -eq 1 ]; then
  echo "-- scene anchors (concrete thing before evaluation, per scene-open):"
  python3 - "$f" <<'PY4'
import re, sys
text = open(sys.argv[1]).read()
blocks = re.split(r'\n\*\*\*[^\n]*\n', text)
concrete = re.compile(r'\b(stone|walls?|floor|doors?|windows?|light|dust|grass|vines?|wood|iron|sky|tower|gate|room|bed|pillars?|hands?|fingers?|hair|eyes|face|legs?|knees?|back|breath|wind|rain|smell(?:ed|s)?|cold|warm|wet|dry|rough|smooth|sharp|blood|cloth|fire|water|earth|soil|leaves|leaf|petals?|beam|crow|table|chair|bread|seeds?|roots?|branch|bark|village|field|house|doorstep|weight|shoulder|palm|shelf|shelves|ground|roster|line|post|pole|flag|lantern|candle|bins|slate|pot|kettle|cart|wagon|ox|rope|book|bowl|cup|knife|chain|fence|lintel|roof|coin|cloak)\b', re.I)
for i, blk in enumerate(blocks):
    paras = [p.strip() for p in blk.split('\n\n')
             if p.strip() and not p.lstrip().startswith('Chapter') and p.strip() != '*']
    if not paras: continue
    head = paras[0]
    if len(head.split()) <= 8 and len(paras) > 1:
        head = head + ' ' + paras[1]
    if not concrete.search(head):
        print(f"   ! scene {i+1} opens with no concrete anchor: {' '.join(head.split())[:80]}")
# reaction-before-perception: para 1 carries an evaluative/emotion word
# with no concrete anchor in the same para (e.g. "…and was stunned.")
react = re.compile(r'\b(stunned|shocked|amazed|afraid|terrified|delighted|horrified|relieved|confused|wrong|strange|impossible|odd|weird)\b', re.I)
for i, blk in enumerate(blocks):
    paras = [p.strip() for p in blk.split('\n\n')
             if p.strip() and not p.lstrip().startswith('Chapter') and p.strip() != '*']
    if not paras: continue
    first = paras[0]
    if react.search(first) and not concrete.search(first):
        print(f"   ! scene {i+1} REACTION-BEFORE-PERCEPTION (evaluates before it perceives): {' '.join(first.split())[:80]}")
PY4
fi

# BODY-STATE audit — the body can't teleport: a standing-action while the
# tracked state is sitting/lying/kneeling flags unless a rise/move verb
# rendered the transition first (author-locked 2026-10-02).
if [ "${BODY_STATE_AUDIT:-0}" -eq 1 ]; then
  echo "-- body-state chain (locomotion while seated/lying, no transition):"
  python3 - "$f" <<'PY5'
import re, sys
text = open(sys.argv[1]).read()
lines = [l for l in text.split('\n') if l.strip()]
state = 'unknown'   # lying | sitting | kneeling | standing | unknown
setpos = re.compile(r'\b(sat(?: down)?|was sitting|knelt|was kneeling|lay|was lying|stood|was standing|rose|got (?:up|to (?:his|her|their) feet)|pushed (?:himself|herself|themselves) up|slid (?:down|out)|crouched|collapsed|fell|dropped|folded)\b', re.I)
goto   = re.compile(r'\b(?:he|she|they|[A-Za-z]+ )?(?:sat (?:down|back|in|into|on|up)|knelt|lay down|dropped to|collapsed|sank (?:to|into|down))\b', re.I)
rise   = re.compile(r'\b(stood|stood up|rose|got up|got to (?:his|her|their) feet|pushed (?:himself|herself|themselves) up|climbed (?:out|up)|slid out|slid down off|scrambled up|jumped (?:up|back))\b', re.I)
loco   = re.compile(r'\b(walked|crossed|strode|paced|stepped (?:forward|back|toward|through|over)|ran|rushed|headed|marched|approached|backed away|went back to|went to the)\b', re.I)
veh = re.compile(r'\b(cart|wagon|wheels?|ox|oxen|boat|sled|ship|hoof|hooves|reins?)\b', re.I)
for n, line in enumerate(lines, 1):
    if line.strip().startswith('"') or line.strip() in ('*','***') : continue
    lm, rm = loco.search(line), rise.search(line)
    if lm and state in ('sitting','lying','kneeling') and not (rm and rm.start() < lm.start()) \
            and not veh.search(line[:lm.end()]):
        print(f"   ! L{n}: locomotion while {state} — body teleported (no stand/move transition): {line.strip()[:80]}")
    if rise.search(line): state = 'standing'
    if goto.search(line):
        state = 'sitting' if 'sat' in line.lower() or 'sank' in line.lower() else ('kneeling' if 'knel' in line.lower() else 'lying')
    if re.search(r'\bknees? (?:folded|buckled|gave)\b', line, re.I): state = 'kneeling'
    if loco.search(line): state = 'standing'
PY5
fi

# INTENSITY audit — body-channel markers (soft; semantic gate lives in the
# emotion checker)
if [ "$INTENSITY_AUDIT" -eq 1 ]; then
  echo "-- emotional intensity (body-channel markers — 0 = likely flat):"
  intensity=$(grep -coiE 'pulse|heartbeat|heart|breath|breathing|shaking|trembl|hands? (stopped|shook|tightened|clenched|wouldn.t)|throat (worked|closed|tightened)|chest (tight|ached|seized)|blood (roared|rushed)|eyes (burn|sting|watered)|stomach (dropped|knotted|turned)|knees? (gave|buckled|weak)|goosebumps|sweat (broke|beaded)|fists? (clench|curled)|numb|flinch|flinched' "$f")
  echo "   body-channel hits: $intensity"
fi

# SPEAKER-TAG audit — 'I say' attribution can't carry another speaker's tag
# (names come from WHITELIST_FILE — the capitalized-name list)
if [ "$SPEAKER_TAG_AUDIT" -eq 1 ] && [ -n "$SPEAKER_NAMES_FILE" ] && [ -f "$SPEAKER_NAMES_FILE" ] && [ -n "$DIALOGUE_CLOSE" ]; then
  echo "-- speaker-tag contradictions (I say + alien tag):"
  names=$(grep -v '^#' "$SPEAKER_NAMES_FILE" | grep -v '^$' | paste -sd'|' -)
  tagf=$(grep -cE "$DIALOGUE_CLOSE\s*I (say|tell|ask|answer|call|offer|add|whisper|murmur)\b.*\(($names)\)" "$f" || true)
  grep -inE "$DIALOGUE_CLOSE\s*I (say|tell|ask|answer|call|offer|add|whisper|murmur)\b.*\(($names)\)" "$f" | sed 's/^/   ! /' | head -6 || true
fi

# CONTRACTION audit — pronoun/auxiliary contractions banned (possessives OK)
if [ "$SUBJECT_CONTRACTIONS_BAN" -eq 1 ]; then
  echo "-- contractions (subject-forms expand; do not/don't etc stay contracted):"
  contr=$(grep -cEi "\b(It|He|She|That|There|Here|What|Who|Where|When|How|Why|This|These|Those|Nobody|Anybody|Somebody|Everybody|Someone|Anyone|Everyone|Something|Anything|Everything|Nothing)['’](d|ll|re)\b|\b(It|He|She|That|There|Here|What|Who|Where|When|How|Why|This|These|Those|Nobody|Anybody|Somebody|Everybody|Someone|Anyone|Everyone|Something|Anything|Everything|Nothing)['’]s[[:space:]]+([a-z]+ing|[a-z]+ly|not|going|been|done|there|here|off|on|in|out|up|down|out|about|still|already|just|even|only|always|never|right|wrong|all|what|who|where|when|how|why|now|then|so|very|too|a good|an? )|\b(I|You|We|They)['’](m|re|ll|ve|d)\b|\b(let)['’](s)\b|\b(could|would|should|might|must)['’]ve\b" "$f" || true)
  grep -inE "\b(It|He|She|That|There|Here|What|Who|Where|When|How|Why|This|These|Those|Nobody|Anybody|Somebody|Everybody|Someone|Anyone|Everyone|Something|Anything|Everything|Nothing)['’](s|d|ll|re)\b|\b(I|You|We|They)['’](m|re|ll|ve|d)\b|\b(let)['’](s)\b|\b(could|would|should|might|must)['’]ve\b" "$f" | sed 's/^/   ! /' | head -10 || true
fi

# VOICE-SPECS audit — natural-attribution speaker stats + never-word gate
# + spec coverage. Quotes attribute via said-verbs: "…" Name said |
# Name said, "…" | pronoun tags ("…," he whispered) resolve to the
# POV-block owner (*** X's POV *** blocks; MAIN_POV config elsewhere) —
# the mutter register lives in pronoun tags; missing them is how
# never-word breaches escaped (ch-001 D-04). Advisory output; never-word
# hits FAIL.
if [ "$VOICE_SPECS_AUDIT" = "1" ]; then
  RELDIR="$tools_dir/../../story-bible/relationships"
  echo "-- voice-specs audit (natural attribution):"
  python3 - "$f" "$RELDIR" "$MAIN_POV" <<'PY3'
import re, sys, os, glob
try:
    draft = open(sys.argv[1]).read()
    reldir = sys.argv[2]
except Exception:
    print('   (voice-spec audit skipped — unreadable input)')
    sys.exit(9)
main_pov = sys.argv[3] if len(sys.argv) > 3 else ''
verbs = (r'(?:said|says|asked|asks|whispered|whispers|murmured|murmurs|called|calls|'
         r'added|adds|offered|offers|answered|answers|replied|replies|muttered|mutters|'
         r'snapped|growled|laughed|repeated|continued|shouted|yelled|exclaimed|'
         r'protested|admitted|agreed|warned|urged|insisted|suggested|wondered|demanded|'
         r'breathed|sighed|mumbled|barked|croaked|rasped|drawled|quipped|told)')

# POV-block owner map: *** X's POV *** opens a block owned by X;
# a bare *** fence closes back to the main POV (MAIN_POV config).
bounds = [(0, main_pov)]
for fm in re.finditer(r'(?m)^\*\*\*[^\n]*$', draft):
    t = fm.group(0)
    mm = re.match(r'^\*\*\*\s*(.+?)\s+POV\s+\*\*\*\s*$', t)
    if mm:
        nm = re.sub(r"'s$", '', mm.group(1).strip())
        bounds.append((fm.end(), nm))
    else:
        bounds.append((fm.end(), main_pov))
def owner_at(pos):
    o = main_pov
    for p, ow in bounds:
        if p <= pos: o = ow
        else: break
    return o or '?'

NONNAME = {'he','she','they','it','i','we','the','then','this','that','his','her',
           'a','an','and','but','so','as','at','in','on','by','for','to','with','no','not',
           'nobody','somebody','everybody','anybody','someone','anyone','everyone'}
name_v  = re.compile(r'\b([A-Z][a-z]+)\s+' + verbs + r'\b')       # "…" Name said | Name said, "…"
v_name  = re.compile(r'\b' + verbs + r'\s+([A-Z][a-z]+)\b')       # "…," said Name
pron_v  = re.compile(r'\b(?:he|she|they)\s+' + verbs + r'\b', re.I)  # "…," he whispered

spk = {}
total = 0; unattrib = 0
for qm in re.finditer(r'"([^"\n]+)"', draft):
    total += 1
    q = qm.group(1)
    aft = draft[qm.end():qm.end()+90]
    bef = draft[max(0, qm.start()-70):qm.start()]
    name = None
    for m in list(name_v.finditer(aft)) + list(v_name.finditer(aft)):
        if m.group(1).lower() not in NONNAME:
            name = m.group(1); break
    if name is None:
        cand = [m for m in name_v.finditer(bef) if m.group(1).lower() not in NONNAME]
        if cand: name = cand[-1].group(1)
    if name is not None:
        spk.setdefault(name, []).append(q)
    elif pron_v.search(aft) or pron_v.search(bef):
        spk.setdefault(owner_at(qm.start()) + ' (pronoun→owner)', []).append(q)
    else:
        unattrib += 1
        spk.setdefault(owner_at(qm.start()) + ' (assumed)', []).append(q)

fails = []
relspec = {}
if os.path.isdir(reldir):
    for _rf in os.listdir(reldir):
        if _rf.endswith('.md'):
            _rb = open(os.path.join(reldir, _rf)).read()
            if '## Voice Spec' in _rb:
                for _nm in re.findall(r'[A-Z][a-z]+', _rb.split('## Voice Spec')[1][:400]):
                    relspec.setdefault(_nm.lower(), os.path.join(reldir, _rf))
for name, quotes in sorted(spk.items()):
    base = re.sub(r' \((pronoun→owner|assumed)\)$', '', name)
    rel = os.path.join(reldir, base.lower() + '.md')
    spec = os.path.isfile(rel) and '## Voice Spec' in open(rel).read()
    if not spec and base.lower() in relspec:
        rel = relspec[base.lower()]; spec = True
    lens = [len(q.split()) for q in quotes]
    print(f"   {name}: {len(quotes)} attributed quotes, avg {sum(lens)/len(lens):.1f}w, max {max(lens)}w"
          + ('' if spec else '  — NO VOICE SPEC'))
    if spec:
        body = open(rel).read()
        m = re.search(r'Never-words:\*\*([^\n]+)', body)
        if m:
            for w in [x.strip().strip('.') for x in m.group(1).split(',') if x.strip()]:
                if not w or w.startswith('<'): continue
                for q in quotes:
                    if re.search(r'\b' + re.escape(w) + r'\b', q, re.I):
                        print(f"   ! NEVER-WORD '{w}' in {name}'s own mouth: {q[:70]}")
                        fails.append(1)
print(f"   coverage: {total} quoted lines — {unattrib} carried no said-verb tag (checked vs block-owner)")
if not spk:
    print('   (no attributed quotes found)')
sys.exit(1 if fails else 0)
PY3
  vfail=$?
fi

# ── PHENOMENON-GRAVITY audit (power-display beats w/o scale/witness — advisory)
if [ "${GRAND_AUDIT:-1}" = "1" ]; then
  echo "-- phenomenon-gravity (power-display beats lacking scale/witness):"
  grep -nEi '\b(beam|pillar of|wave (came|rolled|went)|exploded|blazed|ignit|erupt)' "$f" | while read -r line; do
    ln="${line%%:*}"
    context=$(sed -n "$((ln>1?ln-1:1)),$((ln+1))p" "$f" | tr '\n' ' ')
    if ! echo "$context" | grep -qiE '\b(every|whole|all of|entire|hundred|thousand|dozens|miles|kilometers|everyone|anybody|visible)\b'; then
      echo "   ! L$ln: power-display beat with no scale/witness language — grandness may be starved"
    fi
  done
fi

# ── DEVOTION audit (worship-capable beats w/o ritual/voice — advisory)
if [ "${DEVOTION_AUDIT:-1}" = "1" ]; then
  echo "-- devotion audit (kneel/worship beats lacking ritual/voice):"
  grep -nEi '\b(kneel|knelt|kneeling|prostrat|worship|reveren|down to (his|her|its|their|one.s) knees)' "$f" | while read -r line; do
    ln="${line%%:*}"
    context=$(sed -n "$((ln>2?ln-2:1)),$((ln+2))p" "$f" | tr '\n' ' ')
    if ! echo "$context" | grep -qiE '\b(pray|prayer|sang|sing|song|chant|hymn|forehead|palms|bow|bowed|praise|altar|shrine|pilgrim|awe)\b'; then
      echo "   ! L$ln: worship-capable beat with no ritual/voice rendered — devotion may be starved"
    fi
  done
fi

# MONTAGE audit — elapsed time covered by activity-enumeration
# ("The first day he re-read… He sorted… He hauled…"). Clustered
# lapse-markers are the proxy; enumeration without markers is the
# nitpicker's hunt. Advisory — reconcile each in the compliance report.
if [ "${MONTAGE_AUDIT:-0}" -eq 1 ]; then
  echo "-- montage candidates (elapsed time told as a checklist):"
  python3 - "$f" <<'PY6'
import re, sys
text = open(sys.argv[1]).read()
paras = [p.strip() for p in re.split(r'\n\s*\n', text) if p.strip()]
def narration(p):
    return not (p.startswith('"') or p.startswith('[') or p.startswith('*'))
lapse = re.compile(r'\b(the (first|next|second|third|fourth|last) (day|night|morning|evening|week)'
                   r'|day after day|over the next|for (a |an |two |three |four |five |six |seven |ten |twelve |[0-9]+ )?(days|nights|hours|weeks)'
                   r'|by (morning|nightfall|dawn|dusk|the (first|next|second|third|fourth|last) (day|night|morning|evening))'
                   r'|(days|nights|weeks|hours) (passed|went by|wore on))\b', re.I)
hits = set(i for i, p in enumerate(paras) if narration(p) and lapse.search(p))
# continuation paras: an unmarked paragraph opening "He/She/They <verb>"
# right after a marked one is part of the same enumeration stretch.
cont = re.compile(r'^(He|She|They|It|I|We|And then|Then)\b[^.]{0,60}')
for i, p in enumerate(paras):
    if i in hits or not narration(p): continue
    prev_marked = i > 0 and (i - 1) in hits
    if prev_marked and cont.match(p) and len(p.split()) < 120:
        hits.add(i)
mark = '!' if len(hits) >= 3 else '?'
for i in sorted(hits):
    print(f"   {mark} para {i+1}: {' '.join(paras[i].split())[:90]}")
if len(hits) >= 3:
    print(f"   ({len(hits)} elapsed-time enumeration paragraphs — verify each is anchored/textured, not a to-do list)")
PY6
fi

# STACCATO audit — runs of very short sentences inside narration.
# Short buys impact; 3+ in a row in a quiet stretch reads jerky/
# monotonous. Advisory — the nitpicker reads the tension they sit in.
if [ "${STACCATO_AUDIT:-0}" -eq 1 ]; then
  echo "-- staccato runs (>=${STACCATO_RUN:-3} consecutive sentences <=${STACCATO_WORDS:-8} words):"
  python3 - "$f" "${STACCATO_WORDS:-8}" "${STACCATO_RUN:-3}" <<'PY7'
import re, sys
text, maxw, need = open(sys.argv[1]).read(), int(sys.argv[2]), int(sys.argv[3])
for pi, para in enumerate(re.split(r'\n\s*\n', text), 1):
    p = para.strip()
    if not p or p.startswith('"') or p.startswith('[') or p.startswith('*'): continue
    sents = re.split(r'(?<=[.!?])\s+', p)
    run = []
    for s in sents:
        core = re.sub(r'"[^"]*"', '', s)           # quoted speech rides free
        if 0 < len(core.split()) <= maxw: run.append(s.strip())
        else:
            if len(run) >= need:
                print(f"   ! para {pi}: {len(run)} short sents — \"{' '.join(run)[:80]}…\"")
            run = []
    if len(run) >= need:
        print(f"   ! para {pi}: {len(run)} short sents — \"{' '.join(run)[:80]}…\"")
PY7
fi

# THOUGHT-RUN / THOUGHT-END caps — consecutive thought-open paragraphs, and
# thought marks crowding the closing stretch. Advisory prints vs caps.
if [ -n "$THOUGHT_OPEN" ] && { [ "${THOUGHT_RUN_CAP:-0}" -gt 0 ] || [ "${THOUGHT_END_CAP:-0}" -gt 0 ]; }; then
  echo "-- thought caps (runs / closing-stretch marks):"
  python3 - "$f" "$THOUGHT_OPEN" "${THOUGHT_RUN_CAP:-0}" "${THOUGHT_END_CAP:-0}" <<'PYTR'
import re, sys
text, mark = sys.argv[1], sys.argv[2]
def _num(x):
    if x.isdigit(): return int(x)
    print(f"   ! non-numeric cap {x!r} — treated as 0 (off)")
    return 0
runcap, endcap = _num(sys.argv[3]), _num(sys.argv[4])
paras = [p.strip() for p in re.split(r'\n\s*\n', text) if p.strip()]
run = best = 0
for p in paras:
    if p.startswith(mark): run += 1; best = max(best, run)
    else: run = 0
if runcap: print(f"   thought-para runs (longest): {best}  cap {runcap}")
if endcap:
    tail = paras[int(len(paras)*0.85):]
    print(f"   thought marks in closing ~15%: {sum(p.count(mark) for p in tail)}  cap {endcap}")
PYTR
fi

# READOUT audit — a mechanic the POV hasn't met taught by display
# before the world showed it (info-dump wearing the system's clothes).
# Legal order: test/observe first, display confirms/prices after.
if [ "${READOUT_AUDIT:-0}" -eq 1 ]; then
  echo "-- mechanic-by-readout (display teaches before the world shows):"
  grep -nEi '\b(panel|screen|interface|display|window|manual|ledger|notice|prompt|terminal|guide|book)(.s|s)?\b[^.!?]{0,25}\b(said|told|read|showed|listed|laid|displayed|informed|explained|described|spelled|gave)\b|\b(read|learned|found|saw|checked|pulled up) (it |that |them |the [a-z]+ )?(from|on|in|off) (the |a |his |her )?(panel|screen|display|window|manual|ledger|readout|interface)\b' "$f" | sed 's/^/   ! READOUT: /' | head -10 || true
fi

# ANTITHESIS audit — the "not X but Y" family is rationed (author cap:
# <=1/chapter). Over-cap lines rewrite to what the thing IS — or get
# reconciled in the compliance report.
if [ "${ANTITHESIS_CAP:-0}" -gt 0 ]; then
  antiout=$(python3 - "$f" <<'PY8'
import re, sys
pats = [
    re.compile(r"\bnot\b[^.!?\n]{0,45}\b(?:but|rather|instead)\b", re.I),
    re.compile(r"\bn['’]t\b[^.!?\n]{0,45}\b(?:but|rather|instead)\b", re.I),
    re.compile(r"[.!?][\"'’]?\s+(?:Not|No)\s+[a-z]+[,.]"),
    re.compile(r"\bno\s+[a-z]+s?\s+[a-z]+ing\b", re.I),
    re.compile(r",\s*and not\s+(?:the|a|an)\b", re.I),
]
hits = [(n, l.strip()) for n, l in enumerate(open(sys.argv[1]), 1)
        if any(p.search(l) for p in pats)]
print(len(hits))
for n, l in hits[:10]:
    print(f"   ! ANTITHESIS L{n}: {l[:88]}")
PY8
)
  antithesis=$(echo "$antiout" | head -1)
  printf "%-42s %6d %5s\n" "not-X-but-Y antithesis family" "$antithesis" "<=$ANTITHESIS_CAP"
  [ "${antithesis:-0}" -gt "$ANTITHESIS_CAP" ] && echo "$antiout" | tail -n +2
fi

# DUP_WORD audit — adjacent duplicated words/n-grams ("the the",
# "the word came out The word came out") — the surgical-edit corruption
# class (ch-001's escape set, 2026-11-11). Advisory: comma-separated
# stutters ("yes, yes") don't match; bare "had had" (past perfect) and
# the corpus's repeated-word signatures are KEEP-dispositions.
if [ "${DUP_WORD_AUDIT:-0}" -eq 1 ]; then
python3 - "$f" <<'PYV'
import re, sys
LEGAL = {'had','that','very','ha','ho','no','so','la','well','long','go','blah'}
# 1-grams: space-only separator (comma'd stutters "yes, yes" are register-legal)
# 2-4 grams: punct-tolerant separator — "something like relief, something
# like relief" is never a stutter (CON-02's exact class)
pat1 = re.compile(r"\b([a-zA-Z']+) +\1\b", re.I)
patN = re.compile(r"\b((?:[a-zA-Z']+ ){1,3}[a-zA-Z']+)[,;:.!? ]+\1\b", re.I)
out = []
for i, line in enumerate(open(sys.argv[1], encoding='utf-8', errors='replace').read().split('\n'), 1):
    m = patN.search(line)
    if not m:
        m = pat1.search(line)
        if m and m.group(1).lower() in LEGAL:
            m = None
    if m:
        out.append((i, m.group(1), line.strip()[:70]))
for i, g, snip in out[:12]:
    print(f'   ! dup-ngram L{i}: "{g}" ×2 — {snip}')
if out:
    print(f'   (DUP_WORD: {len(out)} adjacent n-gram duplication(s) — surgical-edit corruption class)')
PYV
fi

# DOUBLE_TAG audit — the glimpse owner self-tagging inside their own
# *** block (the owner doesn't get an attribution inside their own POV)
if [ "${DOUBLE_TAG_AUDIT:-0}" -eq 1 ] && [ -n "$POV_FENCE" ]; then
  python3 - "$f" <<'PY2' 2>/dev/null
import re, sys
lines = open(sys.argv[1]).read().split('\n')
owner = None
out = []
for i, ln in enumerate(lines, 1):
    s = ln.strip()
    m = re.match(r"^\*\*\*\s*(.+?)(?:'s|’s)?\s*POV\s*\*\*\*\s*$", s, re.I)
    if m:
        owner = m.group(1).strip()
        continue
    if s == '***' and owner:
        owner = None
        continue
    if owner:
        parts = owner.split()
        first = parts[-1] if parts[0].lower() in ('the','a','an') else parts[0]
        if (re.search(r'\b' + re.escape(first) + r"\b[^\n]{0,30}(said|asked|whispered|muttered|thought|replied|sighed)", ln, re.I)
            or re.search(r'\(' + re.escape(first) + r'\)', ln)):
            out.append(f"{i}: {s[:80]}")
for o in out[:20]:
    print("   ! " + o)
if out:
    print(f"   (DOUBLE_TAG: {len(out)} self-attribution(s) inside own POV block)")
PY2
fi

# === VERDICT ===
fail=0
[ "${pre_fail:-0}" -eq 1 ] && fail=1
[ "${vfail:-0}" -eq 1 ] && { echo "FAIL: never-words spoken by their owner (see audit above)"; fail=1; }
[ "${vfail:-0}" -eq 9 ] && echo "   ! advisory: voice-spec audit skipped (input error)"

# banned-markup gate — e.g. italic self-talk *'…'* when 『』 is the convention
if [ -n "$SELF_TALK_PATTERN" ]; then
  ital_self=$(count "$SELF_TALK_PATTERN")
  [ "$ital_self" -gt 0 ] && { echo "FAIL: banned self-talk markup ($ital_self)"; fail=1; }
fi

[ "${contr:-0}" -gt 0 ] && { echo "FAIL: $contr subject-contractions (expand: she is / I will)"; fail=1; }
[ "${tagf:-0}" -gt 0 ] && { echo "FAIL: $tagf speaker-tag contradictions (I say + alien tag)"; fail=1; }
[ "$ASCII_QUOTES_OK" -eq 0 ] && [ "$dq" -gt 0 ] && { echo "FAIL: ASCII quotes ($dq)"; fail=1; }
[ "$words" -lt "$WORD_HARD_FLOOR" ] && { echo "FAIL: word count $words < $WORD_HARD_FLOOR floor"; fail=1; }
[ "$words" -lt "$WORD_FLOOR" ] && echo "   ! advisory: $words < $WORD_FLOOR (thin chapter — verify the shape earns it)"

# de-contraction corruption family — blind expansion passes produce these
# signatures. Modal+past-participle is never grammatical.
if [ "$CORRUPTION_FAMILY" -eq 1 ]; then
  edstem='need|feed|seed|breed|bleed|heed|deed|speed|freed|agreed|decreed|proceed|exceed|succeed|wed|shed|shred|embed|bed'
  corr1=$(grep -oE "\bwould [a-zA-Z]+ed\b" "$f" | grep -vcE "\bwould ($edstem)\b" || true)
  corr2=$(grep -cE "\b(is|are|was|were) (never|ever|already|just|not) been\b" "$f" || true)
  corr3=$(grep -cE "\bwho is (never|ever)\b" "$f" || true)
  corr4=$(grep -cE "\b(is|are|was|were) (never|ever|already|just|not) (watched|noticed|decided|waited|looked|heard|slid|feared|read|dropped|caught|fed|thanked|mapped|climbed|tried|learned|born|seen)\b" "$f" || true)
  [ "$corr1" -gt 0 ] && { echo "FAIL: would+V2 corruption ($corr1) — expand to true auxiliary"; fail=1; }
  [ "$corr2" -gt 0 ] && { echo "FAIL: is/are..been corruption ($corr2)"; fail=1; }
  [ "$corr3" -gt 0 ] && { echo "FAIL: who-is+adv corruption ($corr3)"; fail=1; }
  [ "$corr4" -gt 0 ] && echo "   ! advisory: $corr4 possible is-adv-V2 corruption (or legal passive) — eyeball"
  poss=$(grep -cE "\b(someone|nobody|everyone|anyone) is (a |an |the )?[a-z]+\b" "$f" || true)
  [ "$poss" -gt 0 ] && echo "   ! advisory: $poss possible 's→is possessive corruption — eyeball"
  # splice family (2026-11-11 — ch-001's surgical-edit escape set): the
  # punctuation artifacts a regex-surgery pass produces and no wordlist
  # names. `,word` glue and space-before-punct are never legal prose.
  sp1=$(grep -cE ',[a-zA-Z]' "$f" || true)
  sp2=$(grep -cE ' +[,.;:]' "$f" || true)
  sp3=$(grep -cE '[a-z][!?] [a-z]' "$f" || true)
  [ "$sp1" -gt 0 ] && { echo "FAIL: glued-punctuation splice ($sp1 ,word hits) — surgical-edit corruption"; fail=1; }
  [ "$sp2" -gt 0 ] && { echo "FAIL: space-before-punctuation ($sp2)"; fail=1; }
  [ "$sp3" -gt 0 ] && echo "   ! advisory: $sp3 mid-sentence !/? + lowercase (ATG rage-fragments are dialogue-legal — narration sites eyeball)"
fi

[ "$ABSTRACTION_BAN" -eq 1 ] && [ "$abstot" -gt 0 ] && { echo "FAIL: abstraction patterns ($abstot)"; fail=1; }
if [ -n "$POV_FENCE" ]; then
  [ "$parity" -ne 0 ] && { echo "FAIL: unbalanced $POV_FENCE fences"; fail=1; }
  [ "$opens" != "$closes" ] && { echo "FAIL: POV-open fences ($opens) != bare closes ($closes) — every glimpse needs a named open + bare close"; fail=1; }
fi
if [ "$TENSE" = "present" ]; then
  if grep -q "tense:memoir" "$f"; then
    echo "  (memoir-exception: past-tense anchors exempt — documented)"
  else
    [ "$past" -gt 3 ] && { echo "FAIL: past-tense anchors ($past>3)"; fail=1; }
  fi
fi
if [ "$TENSE" = "past" ]; then
  [ "$pres" -gt 3 ] && { echo "FAIL: present-tense anchors ($pres>3) — narration is past tense"; fail=1; }
fi
[ "$SCAFFOLD_FLOOR" -gt 0 ] && [ "${scaf:-99}" -lt "$SCAFFOLD_FLOOR" ] && { echo "FAIL: under-explained (scaffolds $scaf<$SCAFFOLD_FLOOR)"; fail=1; }
[ "$CLAIMS_GATE" -eq 1 ] && [ "$claims" -gt 0 ] && { { [ "$claimsec" -eq 1 ] && ! grep -qE '^## claims([^a-zA-Z0-9_-]|$)' "$claimfile" 2>/dev/null; } || [ ! -f "$claimfile" ]; } && { echo "FAIL: $claims history claims unverified (no claims receipt — writer-runlog.md ## claims or claims-ok)"; fail=1; }
[ "${CONV_GATE:-0}" -eq 1 ] && [ -z "$convfile" ] && { echo "FAIL: no conventions receipt (writer-runlog.md ## conventions or conventions-ok) — the writer's convention lock left no receipt"; fail=1; }
# a present-but-empty receipt is the same skip wearing a file's clothes —
# CONV_GATE owns existence; the content audit is pipeline-integrity's, but
# a <3-row receipt is arithmetic nobody should have to read to catch.
if [ "${CONV_GATE:-0}" -eq 1 ] && [ -n "$convfile" ]; then
  convrows=$(receipt_text "${f%.txt}" conventions conventions-ok | grep -cvE '^\s*(#|$)')
  [ "$convrows" -lt 3 ] && echo "   ! advisory: conventions-ok carries $convrows content rows — a ceremonial receipt is no lock (naming-map / custody / quotas must be real)"
  # naming-map attestation — each pinned form must exist in
  # narration-names.md somewhere (a fabricated form is a receipt lying);
  # forms the receipt itself declares minted/landed this chapter exempt.
  python3 - "$convfile" "$(resolve_tracker "$novel_root" narration-names.md)" <<'PYV'
import re, sys
try:
    conv = open(sys.argv[1], encoding='utf-8', errors='replace').read()
    reg = open(sys.argv[2], encoding='utf-8', errors='replace').read()
except OSError:
    sys.exit(0)
nm = re.search(r'naming-map:(.*?)(?=\n\S|\Z)', conv, re.S)
if not nm:
    sys.exit(0)
for m in re.finditer(r'^\s*([A-Z][\w ]+?)\s*→\s*(.+)$', nm.group(1), re.M):
    ent, rest = m.group(1).strip(), m.group(2)
    if re.search(r'minted|lands this chapter|goes legal|self-name|NEW|fence', rest, re.I):
        continue
    forms = re.split(r'\s*/\s*|→', rest.split('—')[0])
    for fm in forms:
        fm = fm.strip().strip('"\'').strip()
        if len(fm) < 4 or fm in ent:
            continue
        if not re.search(r'\b' + re.escape(fm) + r'\b', reg, re.I):
            print(f'   ! advisory: conventions-ok pins "{ent} → {fm}" but "{fm}" is unattested in narration-names.md — a fabricated form or an unpinned minting (disposition: pin it or mark it NEW)')
PYV
  # registry-version stamp — the lock declares `narration-names @ N` (the
  # line-count it read); a registry that moved since = the lock pinned
  # against stale pins (the "the reach" class — a pin landed mid-cycle and
  # the draft violated it 3×). Advisory: re-derive the naming-map.
  regf="$(resolve_tracker "$novel_root" narration-names.md)"
  stamp=$(receipt_text "${f%.txt}" conventions conventions-ok | grep -oE 'narration-names @ [0-9]+' | grep -oE '[0-9]+$')
  if [ -n "$stamp" ] && [ -f "$regf" ]; then
    live=$(wc -l < "$regf" | tr -d ' ')
    [ "$stamp" != "$live" ] && echo "   ! advisory: conventions-ok locked against narration-names @ $stamp lines, live file is $live — the registry moved; re-derive the naming-map"
  fi
fi
[ "$BEATS_GATE" -eq 1 ] && [ "${beatcount:-0}" -gt 0 ] && [ -z "$beatsfile" ] && { echo "FAIL: $beatcount compressed-action candidates unverified (no beats receipt — writer-runlog.md ## beats or beats-ok)"; fail=1; }
[ "$LOADS_GATE" -eq 1 ] && [ ! -f "$loadsfile" ] && { echo "FAIL: no loads-used log ($loadsfile)"; fail=1; }
[ "$LOADS_GATE" -eq 1 ] && [ "${unver:-0}" -gt 0 ] && { echo "FAIL: $unver unverified loads-used rows"; fail=1; }
[ "${citebad:-0}" -gt 0 ] && { echo "FAIL: $citebad phantom/stale artifact quotes (evidence layer unverifiable)"; fail=1; }
[ "${loadsbad:-0}" -gt 0 ] && { echo "FAIL: $loadsbad loads-used path faults (declared loads don't resolve)"; fail=1; }
[ "${namebad:-0}" -gt 0 ] && { echo "FAIL: $namebad narration-names violations (unlanded canon-name / dialogue-only noun / bible-term in narration)"; fail=1; }
if [ "$ENGINES_GATE" -eq 1 ]; then
  if [ -z "$enginesfile" ]; then
    echo "FAIL: no spec carrying a scene-engine declaration (chapter-spec.md or engines.md) — chapter-drafter Step 0.9"; fail=1
  else
    grep -qE 'SCENE .+WANT|WANT:' "$enginesfile" || { echo "FAIL: $enginesfile missing SCENE engine cards (WANT:)"; fail=1; }
    grep -qE 'CONSTANTS' "$enginesfile" || { echo "FAIL: $enginesfile missing CONSTANTS block"; fail=1; }
    grep -qE 'TELL-POOLS' "$enginesfile" || echo "   ! $enginesfile missing TELL-POOLS block (advisory)"
  fi
fi
if [ "${PACK_GATE:-0}" -eq 1 ]; then
  # post-merge: the surface-contract lives in the spec's engine-cards.
  # Only binds when a spec exists — a planless-waived chapter has none.
  packfile="${f%.txt}/chapter-spec.md"
  if [ -f "$packfile" ]; then
    grep -qE 'PAINT:' "$packfile" || { echo "FAIL: chapter-spec.md's scene-cards carry no PAINT surface-rows — the spatial contract is empty"; fail=1; }
    grep -qiE 'inventions register' "$packfile" || echo "   ! chapter-spec.md missing Inventions register (advisory)"
  fi
fi
# run-log receipt (2026-11-11) — advisory-only: a skipped row is unmeasured
# time, never a ship-blocker
if [ -f "${f%.txt}/chapter-spec.md" ] && [ ! -f "${f%.txt}/run-log.md" ]; then
  echo "   ! no run-log.md — the chapter's phase-timing receipt is unmeasured (advisory)"
fi
if [ "$REGDIFF_GATE" -eq 1 ]; then
  rdfile="${f%.txt}/register-diff.md"
  if [ ! -f "$rdfile" ]; then
    echo "FAIL: no register-diff.md ($rdfile) — writer Re-read 6 corpus artifact"; fail=1
  else
    grep -qiE 'corpus files' "$rdfile" || { echo "FAIL: register-diff.md missing corpus-file list"; fail=1; }
    rdv=$(grep -cE '^\s*VERDICT:' "$rdfile")
    [ "$rdv" -lt 3 ] && { echo "FAIL: register-diff.md carries $rdv verdict pairs (<3 required)"; fail=1; }
  fi
  if [ -f "$loadsfile" ] && [ -n "$CORPUS_HINT" ]; then
    grep -qiE "$CORPUS_HINT" "$loadsfile" || echo "   ! advisory: loads-used shows no corpus row — REGISTER LOAD not evidenced"
  fi
fi
[ "${vocab:-0}" -gt 0 ] && { echo "FAIL: $vocab banned-register words (vocabulary ceiling)"; fail=1; }
[ "$hfail" -gt 0 ] && { echo "FAIL: header tag wrong/missing"; fail=1; }
[ "${ANTITHESIS_HARD:-0}" -eq 1 ] && [ "${antithesis:-0}" -gt "${ANTITHESIS_CAP:-0}" ] && { echo "FAIL: $antithesis antithesis-family constructions > cap $ANTITHESIS_CAP"; fail=1; }

# comparison-abstraction ban
if [ "$ABSTRACTION_BAN" -eq 1 ]; then
  cmp_abst=$(grep -nE "just like how|like how the|like the whole|as [a-z]+ as the (whole|whole of)" "$f" | head -5)
  [ -n "$cmp_abst" ] && { echo "FAIL: comparison-to-abstraction banned constructions:"; echo "$cmp_abst"; fail=1; }
fi

# plan self-audit receipt — a planned chapter must leave plan-notes.md
# (pipeline-integrity H11 audits content; this gate audits existence;
# plan-self-audit.md is the pre-merge name)
if [ "${PLAN_AUDIT_GATE:-0}" -eq 1 ]; then
  if [ -n "$(spec_file "${f%.txt}" plan)" ] \
     && [ ! -f "${f%.txt}/plan-notes.md" ] && [ ! -f "${f%.txt}/plan-self-audit.md" ] \
     && ! grep -qiE 'PLAN-AUDIT: *none *\(author-waived' "$loadsfile" 2>/dev/null; then
    echo "FAIL: plan exists but no plan-notes.md/plan-self-audit.md — the plan self-audit left no receipt"; fail=1
  fi
fi

# hostile plan-review receipt — the §5.5 fresh-eyes pass must leave
# plan-review-R*/plan-verify-R*/plan-delta*verify* evidence (the legacy
# names are the same evidence class — self-audit is not the gate).
# Content check: a review carrying no finding/verdict marker is ceremonial.
if [ "${PLAN_HOSTILE_GATE:-0}" -eq 1 ]; then
  if [ -n "$(spec_file "${f%.txt}" plan)" ] \
     && ! grep -qiE 'PLAN-AUDIT: *none *\(author-waived' "$loadsfile" 2>/dev/null; then
    revf=$(ls "${f%.txt}"/plan-review-*.md "${f%.txt}"/plan-verify-*.md "${f%.txt}"/plan-delta*-verify*.md 2>/dev/null | head -1)
    if [ -z "$revf" ]; then
      echo "FAIL: plan exists but no hostile plan-review/verify receipt — the §5.5 fresh-eyes pass never ran (self-audit is not the gate)"; fail=1
    elif [ "$(grep -cE 'F-[0-9]+|F[0-9]+–|NEW-[0-9]+|/10|[Vv][Ee][Rr][Dd][Ii][Cc][Tt]:|^#+ *[Vv]erdict' "$revf" 2>/dev/null)" -lt 1 ]; then
      echo "FAIL: $revf carries no finding/verdict marker — a ceremonial plan-review"; fail=1
    else
      grep -qiE 'LOADED|load-set|files read' "$revf" || echo "   ! advisory: $(basename "$revf") omits the §5.5 load-set declaration — the checker's hunt re-derives it"
    fi
    # receipt-freshness — a review/verify receipt written after sync.md
    # was filed post-draft: the pass ran but wasn't receipted when it
    # mattered. A DISCLOSURE header is disclosed debt (advisory); silent
    # retro-filing is the skip-class wearing a file's clothes (FAIL).
    syncf="${f%.txt}/sync.md"
    if [ -f "$syncf" ]; then
      for rf in "${f%.txt}"/plan-review-*.md "${f%.txt}"/plan-verify-*.md "${f%.txt}"/plan-delta*-verify*.md; do
        [ -f "$rf" ] || continue
        [ "$rf" -nt "$syncf" ] || continue
        if grep -qi 'DISCLOSURE' "$rf"; then
          echo "   ! advisory: $(basename "$rf") retro-filed after sync.md — disclosed debt, but file-on-write is the rule"
        else
          echo "FAIL: $(basename "$rf") filed after sync.md — the review ran but left no timely receipt; file-on-write is the rule"; fail=1
        fi
      done
    fi
    # plan-check receipt — the mechanical pre-pass must leave evidence
    # somewhere in the chapter dir (its row in the audit/notes, or its
    # own file). ch-010's run skipped it entirely: instruction ≠ receipt.
    # (PLAN-AUDIT waiver row covers chapters planned before the tool existed.)
    if ! grep -rliE 'plan[- ]check|PLAN-CHECK' "${f%.txt}" --include='*.md' --include='*-ok' 2>/dev/null | head -1 | grep -q . \
       && ! grep -qiE 'PLAN-AUDIT: *none *\(author-waived' "$loadsfile" 2>/dev/null; then
      echo "FAIL: no plan-check evidence in the chapter dir — the mechanical plan pre-pass never ran"; fail=1
    fi
  fi
fi

# pin-coverage — the planner's canon-pins.md must exist and cover every
# entity the spec declares new (an unpinned entity is a draft-invention
# waiting to happen — over-include is the rule, miss is the fault)
if [ "${PIN_GATE:-0}" -eq 1 ]; then
  pinf="${f%.txt}/canon-pins.md"; specf="$(spec_file "${f%.txt}" plan)"
  if [ -n "$specf" ] && [ ! -f "$pinf" ] \
     && ! grep -qiE 'PIN-AUDIT: *none *\(author-waived|PLAN-AUDIT: *none *\(author-waived' "$loadsfile" 2>/dev/null; then
    echo "FAIL: plan exists but no canon-pins.md — the planner's distilled pin-set was never emitted"; fail=1
  elif [ -f "$pinf" ] && [ -n "$specf" ]; then
    # (pins-without-spec skips the diff — spec-existence is the first
    # branch's own check; the diff has nothing to diff against)
    # section presence — the pin-set's five coverage surfaces must
    # exist (a missing section is a coverage hole, not a thin pin:
    # thin pins are allowed, absent sections are not)
    for sec in names/forms numbers dates/clock state direction texture; do
      grep -qE "^## ${sec}([^a-zA-Z0-9_-]|$)" "$pinf" \
        || echo "   ! advisory: canon-pins.md has no ## $sec section — a coverage hole the writer may RESOLVE over"
    done
    python3 - "$specf" "$pinf" <<'PYV'
import re, sys
spec = open(sys.argv[1], encoding='utf-8', errors='replace').read()
pins = open(sys.argv[2], encoding='utf-8', errors='replace').read().lower()
ne = re.search(r'## New Elements\n(.*?)(?=\n## |\Z)', spec, re.S)
if ne:
    for m in re.finditer(r'^\s*[-*\d.]?\s*([A-Z][\w\'-]+)', ne.group(1), re.M):
        if m.group(1).lower() not in pins:
            print(f"FAIL: spec's New Element '{m.group(1)}' unpinned — canon-pins.md has no row for it (a spec touching an unpinned entity is a draft-invention)")
            sys.exit(1)
# manifest-entity diff — every entity the spec DECLARES (touch-manifest
# table rows: `| <name> | <kind> |`) must carry a pin row. Declared names
# only — free-text capitalized words can't be diffed without false-fires.
KINDS = r'(?:person|place|prop|flora|creature|ability|org|system|item|character|entity)'
names = set()
for m in re.finditer(r'(?m)^\s*\|\s*([A-Z][\w\' -]{1,40}?)\s*\|\s*' + KINDS, spec):
    names.add(m.group(1).strip())
miss = [n for n in sorted(names) if n.lower() not in pins]
if miss:
    print(f"FAIL: spec manifest entities unpinned — canon-pins.md has no row for: {', '.join(miss[:8])} (the writer would invent their state)")
    sys.exit(1)
# unknown-kind advisory — a manifest row whose kind isn't in the set is
# a coverage hole, not a pass: renamed kinds must not silently disarm.
# Requires a 3rd column (kind-shaped row) — `low/med/full` in col 2 is a
# depth column on a kind-less table, not an unknown kind.
for m in re.finditer(r"(?m)^\s*\|\s*([A-Z][\w' -]{1,40}?)\s*\|\s*([a-z][a-z-]+)\s*\|", spec):
    if m.group(2) in ('low', 'med', 'full'):
        continue
    if not re.fullmatch(KINDS, m.group(2)):
        print(f"   ! advisory: manifest row kind '{m.group(2)}' unrecognized ({m.group(1).strip()}) — the entity-pin diff doesn't cover it")
sys.exit(0)
PYV
    [ $? -eq 1 ] && fail=1
  elif [ -f "$pinf" ]; then
    echo "   ! advisory: canon-pins.md present but no chapter-spec.md — the pins' parent spec is missing"
  fi
  # pins ban-enforcement (v2.0) — never:/reserved-terms rows are
  # machine-checkable; the same pin family, armed with PIN_GATE.
  if [ -f "$pinf" ]; then
    if [ -f "$(dirname "$0")/pins-check.sh" ]; then
      bash "$(dirname "$0")/pins-check.sh" "$f" || fail=1
    else
      echo "   ! advisory: pins-check.sh absent — ban-enforcement unarmed (stale engine?)"
    fi
  fi
fi
if [ "$WORLD_THREADS_GATE" -eq 1 ]; then
  planf="$(spec_file "${f%.txt}" plan)"
  if [ -n "$planf" ]; then
    if ! grep -qiE '^\*\*world-threads:\*\*' "$planf"; then
      echo "FAIL: $(basename "$planf") missing **world-threads:** line (world-motion declaration)"; fail=1
    elif grep -qiE '^\*\*world-threads:\*\*\s*$' "$planf"; then
      echo "FAIL: world-threads declared but empty — name the surface or 'none — reason'"; fail=1
    fi
  else
    echo "FAIL: no plan/spec file at all — an unplanned chapter can't be gated"; fail=1
  fi
fi

# lookahead past-due sweep — rows whose needed-by has passed without ✅/🔶
LA="$(resolve_tracker "$novel_root" lookahead.md)"
if [ "$LOOKAHEAD_SWEEP" -eq 1 ] && [ -f "$LA" ] && [ -n "$chnum" ]; then
  overdue=$(awk -v cn="$chnum" '
    $0 ~ /❌|🟡/ {
      line = $0
      sub(/^[^|]*\|[^|]*\|/, "", line)   # drop the first cell — Need text cites chapters too; the needed-by lives outside it
      if (match(line, /ch[-.][0-9]+/)) {
        rest = substr(line, RSTART)
        match(rest, /[0-9]+/)
        n = substr(rest, RSTART, RLENGTH) + 0
        if (n > 0 && n <= cn) print "    " substr($0,1,88)
      }
    }' "$LA")
  [ -n "$overdue" ] && { echo "FAIL: lookahead past-due rows (needed-by passed, status ❌/🟡):"; echo "$overdue" | cut -c1-90; fail=1; }
fi

# DOB hard gate — every character card must carry a Born: field; ages derive
# from Born + calendar.md's current date, never guessed on the fly.
# The check requires a DIGIT on the Born: line — a template bracket
# (`Born: [in-world year…]`) or `Born: unknown` is missing, not filled.
# `Born: n/a` is a declared non-card opt-out (ensemble/tracker files like
# habits-and-tells.md) — not a missing field.
CHARDIR="$tools_dir/../../story-bible/characters"
if [ "$DOB_GATE" -eq 1 ] && [ -d "$CHARDIR" ]; then
  missdob=$(grep -LiE "born:.*([0-9]|n/a)" "$CHARDIR"/*.md 2>/dev/null | grep -v "_template")
  [ -n "$missdob" ] && { echo "FAIL: character cards missing Born: field (or Born: unfilled — needs a real in-world year, not a placeholder):"; echo "$missdob" | sed 's/.*\///' | sed 's/^/    /'; fail=1; }
fi

# calendar-row hard gate — this chapter must have a dated row in calendar.md
CAL="$(resolve_tracker "$novel_root" calendar.md)"
if [ "$CALENDAR_GATE" -eq 1 ] && [ -f "$CAL" ] && [ -n "$chnum" ]; then
  grep -qE "^\| *${chnum}[^0-9]" "$CAL" || { echo "FAIL: no calendar.md date-log row for ch.$chnum — stamp the in-world date before delivery"; fail=1; }
fi

# calendar-header gate — the `Current in-world date` header must not lag the
# gated chapter (a correct row under a stale header is still a stale clock).
# Compares the newest post-ch.N stamp in the file against the gated chapter.
if [ "${CAL_HEADER_GATE:-0}" -eq 1 ] && [ -f "$CAL" ] && [ -n "$chnum" ]; then
  hdr=$(grep -oiE "post-ch[-.]? *[0-9]+" "$CAL" | grep -oE "[0-9]+" | sort -n | tail -1)
  if [ -z "$hdr" ]; then
    echo "FAIL: calendar.md has no parseable 'post-ch.N' Current-date header (gate armed — write the header)"
    fail=1
  elif [ "$hdr" -lt "$chnum" ]; then
    echo "FAIL: calendar.md Current-date header stale — newest stamp is post-ch.$hdr but gating ch.$chnum (advance the header, not just the row)"
    fail=1
  fi
fi

# sync-manifest gate — the post-chapter sync must close with
# work/chapters/ch-NNN/sync.md dispositioning every member of sync-set.conf
# (stamped / created / no-change). `stamped` entries get the ch.N mark
# re-verified inside the bible file — nothing silently dropped; a row glued
# to a previous line's tail fails the ^|-anchored row check by design.
SYNCSET="$tools_dir/sync-set.conf"
BIBLE="$tools_dir/../../story-bible"
chpad=$(printf "%03d" "$chnum")
syncfile="$(dirname "$f")/ch-${chpad}/sync.md"
if [ "${SYNC_GATE:-0}" -eq 1 ] && [ -n "$chnum" ]; then
  if [ ! -f "$syncfile" ]; then
    echo "FAIL: no sync manifest at work/chapters/ch-${chpad}/sync.md — the post-chapter sync didn't close (or its proof wasn't written)"
    fail=1
  elif [ -f "$SYNCSET" ]; then
    # post bible-merge, a ledger row in sync-set is satisfied when the
    # manifest dispositions the ledger OR any tracker that merged into
    # it — shipped chapters dispositioned the pre-merge names.
    TMAP_FILE="$tools_dir/TRACKER_MAP"
    while IFS= read -r req || [ -n "$req" ]; do
      req="${req%%#*}"; req="$(echo "$req" | tr -d '[:space:]')"
      [ -z "$req" ] && continue
      # boundary-aware match: 'ledger.md' must not match 'growth-ledger.md'
      # lines; dir entries ('relationships/') match as path prefixes.
      # Post-merge: a ledger row is satisfied by the ledger name OR every
      # merged source dispositioned — any one source alone leaves the
      # other sections unchecked (the coverage the two rows used to buy).
      if [ -f "$TMAP_FILE" ]; then
        srcs=$(awk -F= -v l="$req" '$2==l{print $1}' "$TMAP_FILE")
      else
        srcs=""
      fi
      line=""
      if [ -n "$srcs" ]; then
        reqesc=$(printf '%s' "$req" | sed 's/[].[\*^$/]/\\&/g')
        line=$(grep -E "(^|[^a-zA-Z0-9/_.-])${reqesc}([^a-zA-Z0-9/_.-]|$)" "$syncfile" | head -1)
        if [ -z "$line" ]; then
          line="merged-sources"
          for src in $srcs; do
            sesc=$(printf '%s' "$src" | sed 's/[].[\*^$/]/\\&/g')
            grep -qE "(^|[^a-zA-Z0-9/_.-])${sesc}([^a-zA-Z0-9/_.-]|$)" "$syncfile" \
              || { line=""; break; }
          done
        fi
      else
        reqesc=$(printf '%s' "$req" | sed 's/[].[\*^$/]/\\&/g')
        if [ "${req%/}" != "$req" ]; then
          line=$(grep -E "(^|[^a-zA-Z0-9/_.-])${reqesc}" "$syncfile" | head -1)
        else
          line=$(grep -E "(^|[^a-zA-Z0-9/_.-])${reqesc}([^a-zA-Z0-9/_.-]|$)" "$syncfile" | head -1)
        fi
      fi
      if [ -z "$line" ]; then
        echo "FAIL: sync-set member '$req' absent from sync.md — dropped sync step"
        fail=1; continue
      fi
      case "$line" in *no-change*) continue ;; esac
      case "$req" in
        chapter-summaries*)
          [ -f "$BIBLE/chapter-summaries/ch-${chpad}.md" ] || { echo "FAIL: chapter-summaries/ch-${chpad}.md missing"; fail=1; }
          continue ;;
        */) continue ;;   # directory row — manifest coverage is the check
      esac
      tgt="$BIBLE/$req"
      [ -f "$tgt" ] || { echo "FAIL: sync.md stamps '$req' but $req does not exist in story-bible"; fail=1; continue; }
      # verbatim-mark check (2026-11-11 — the stamp-overclaim class): a
      # `quoted mark` in the stamped row must resolve inside the target.
      # The loose ch.N grep below stays as the floor for unquoted rows —
      # a stamp that quotes nothing is a claim nobody can verify.
      mbad=0
      while IFS= read -r mk; do
        grep -qF "$mk" "$tgt" || { echo "FAIL: sync.md stamps '$req' with mark \`$mk\` — not found inside it (stamp without write)"; fail=1; mbad=1; }
      done < <(printf '%s' "$line" | grep -oE '`[^`]+`' | sed 's/`//g')
      [ "$mbad" -eq 1 ] && continue
      [ -z "$(printf '%s' "$line" | grep -oE '`[^`]+`')" ] && \
        echo "   ! advisory: sync.md '$req' stamp carries no \`verbatim mark\` — the write isn't mechanically verifiable"
      grep -qE "ch\.? *${chnum}([^0-9]|$)|ch-0*${chnum}([^0-9]|$)|^\| *${chnum}([^0-9]|$)|Chapter +${chnum}([^0-9]|$)" "$tgt" \
        || { echo "FAIL: sync.md stamps '$req' but no ch.${chnum} mark found inside it"; fail=1; }
    done < "$SYNCSET"
  fi
fi

# RUNLOG_GATE — the run-log/phase-note receipt (added 2026-11-11 — the
# ch-001 drafting phase-note dropped silently; checker C-22 caught the
# gate's own absence only mid-flight). Advisory weight: a receipt gate,
# not a correctness gate — promote to FAIL after 2 clean chapters.
if [ "${RUNLOG_GATE:-0}" -eq 1 ] && [ -n "$chnum" ]; then
  runlog="${f%.txt}/run-log.md"
  if [ ! -f "$runlog" ]; then
    echo "   ! advisory: no run-log.md — the phase-transition receipt is absent"
  else
    grep -qE 'RUN:' "$runlog" || echo "   ! advisory: run-log.md carries no 'RUN:' row — the run-mode isn't declared"
    grep -qE 'asks-fired' "$runlog" || echo "   ! advisory: run-log.md carries no 'asks-fired:' row"
    for ph in planning drafting gate; do
      grep -qiE "phase-note.{0,20}${ph}" "$runlog" || echo "   ! advisory: run-log.md carries no 'phase-note — ${ph}' block — the ${ph} friction report never landed"
    done
    { [ -f "${f%.txt}/writer-runlog.md" ] || [ -f "${f%.txt}/runlog.md" ]; } && \
      ! grep -qE 'draft:' "$runlog" && echo "   ! advisory: draft artifacts exist but run-log.md carries no 'draft:' transition row"
    [ -f "${f%.txt}/audit.md" ] && ! grep -qE 'gate:' "$runlog" && echo "   ! advisory: gate ledger exists but run-log.md carries no 'gate:' transition row"
    [ -f "${f%.txt}/score.md" ] && ! grep -qE 'score:' "$runlog" && echo "   ! advisory: score exists but run-log.md carries no 'score:' transition row"
  fi
fi

# merged-ledger integrity — `##` rows inside the five ledgers must be the
# `(merged tracker)` markers only; a stray `##` section (e.g. a sync's
# `## ch.N pendings` appended at level 2) silently breaks source-section
# extraction. Cheap guard so the demotion contract can't rot.
if [ -f "$tools_dir/TRACKER_MAP" ]; then
  for lg in time.md state.md people.md plot.md canon.md; do
    lf="$BIBLE/$lg"
    [ -f "$lf" ] || continue
    badsec=$(grep -nE '^## ' "$lf" | grep -v 'merged tracker' | head -3)
    [ -n "$badsec" ] && echo "   ! advisory: $lg has \`##\` rows that aren't (merged tracker) markers — new sections inside merged ledgers go under \`###\`+ (the \`## <source>\` boundary is the extraction contract): $badsec"
  done
fi

# chain-completeness gate — the previous chapter must carry its score.md +
# audit/ dir (the scorer→director chain can't be silently skipped). Runs one
# chapter late by design: gating ch.N verifies ch.N-1 shipped complete.
if [ "${CHAIN_GATE:-0}" -eq 1 ] && [ -n "$chnum" ] && [ "$chnum" -gt 1 ]; then
  prevd=$(printf "%s/ch-%03d" "$(dirname "$f")" "$((chnum - 1))")
  [ -d "$prevd" ] || prevd=$(printf "%s/ch-%d" "$(dirname "$f")" "$((chnum - 1))")
  if [ -d "$prevd" ]; then
    [ -f "$prevd/score.md" ] || { echo "FAIL: ch.$((chnum-1)) has no score.md — the scorer link of the post-gate chain never ran"; fail=1; }
    # (BLIND: verdict check retired 2026-11-11 — the sit-test instrument
    # was removed from the scorer; score.md no longer carries the row)
    # consolidated audit.md (post-collapse) or the audit/ dir (pre-collapse)
    { [ -f "$prevd/audit.md" ] || [ -f "$prevd/audit/TALLY.md" ]; } || { echo "FAIL: ch.$((chnum-1)) has no gate ledger (audit.md or audit/TALLY.md)"; fail=1; }
    for c in consistency dialogue emotion nitpick pipeline; do
      if [ -f "$prevd/audit.md" ]; then
        grep -qE "^## ${c}([^a-zA-Z0-9_-]|$)" "$prevd/audit.md" || echo "   ! advisory: ch.$((chnum-1)) audit.md has no ## $c section (checker dropped from fan-out)"
      else
        cf=$(ls "$prevd/audit/$c.md" "$prevd/audit/$c"-integrity.md 2>/dev/null | head -1)
        { [ -z "$cf" ] || [ ! -s "$cf" ]; } && echo "   ! advisory: ch.$((chnum-1)) audit/$c*.md missing or empty (checker dropped from fan-out)"
      fi
    done
    if [ -f "$prevd/score.md" ]; then
      # score arithmetic — the dim table's raws must sum to the filed TOTAL
      # (pipeline-integrity H10 owns verdict-vs-content; the sum is arithmetic)
      dimsum=$(awk -F'|' '/^\|[[:space:]]*[A-E][0-9]+[[:space:]]*\|/ {v=$3; gsub(/[^0-9]/,"",v); t+=v} END{print t+0}' "$prevd/score.md" 2>/dev/null)
      filedtot=$(grep -oE 'TOTAL: *[0-9]+' "$prevd/score.md" | grep -oE '[0-9]+' | head -1)
      [ -n "$filedtot" ] && [ "${dimsum:-0}" -gt 0 ] && [ "$dimsum" != "$filedtot" ] && \
        echo "   ! advisory: ch.$((chnum-1)) score.md dim-table sums to $dimsum but files TOTAL $filedtot — the verdict doesn't carry its own arithmetic"
      # AUTHOR-SCORE — the metric of record must be filled, not templated or absent
      if ! grep -q 'AUTHOR-SCORE' "$prevd/score.md"; then
        echo "   ! advisory: ch.$((chnum-1)) score.md carries no AUTHOR-SCORE row — the metric of record is absent"
      elif grep -qE 'AUTHOR-SCORE:\*\*[[:space:]]*<' "$prevd/score.md"; then
        echo "   ! advisory: ch.$((chnum-1)) score.md AUTHOR-SCORE still carries the unfilled placeholder — the author's number never landed"
      fi
    fi
    # first-pass-log row — the survivorship ledger must carry the prev chapter
    fpl="$tools_dir/../../story-bible/scores/first-pass-log.md"
    [ -f "$fpl" ] && ! grep -qE "^[[:space:]]*\|?[[:space:]]*[0-9-]+[[:space:]]*\|[[:space:]]*0*$((chnum-1))[[:space:]]*\|" "$fpl" && \
      echo "   ! advisory: ch.$((chnum-1)) absent from first-pass-log.md — the survivorship ledger dropped a row"
  else
    echo "FAIL: ch.$((chnum-1)) has no sidecar dir (work/chapters/ch-$(printf '%03d' $((chnum-1)))/) — the post-gate chain left no artifacts"
    fail=1
  fi
fi

# === registry + trigger advisories (2026-11-09 — the scope-gap sweep) ===
# The checks below are pure parse — they print `!` rows the gate converts
# to ledger entries (Step 1). None of them reads prose for meaning.

# conditional-subagent trigger audit — the fan-out's conditional members
# fire on declared triggers; a trigger nobody prints can drop silently
# (same fault-class as H7's dropped checker files). Phase-close →
# bible-audit (+ story-health); declared halfway → story-health
# drift-gate; every-4th → refiner standing-sample.
if [ -n "$chnum" ]; then
  for ph in "$tools_dir"/../../story-bible/arcs/*/phase-*.md; do
    [ -f "$ph" ] || continue
    hi=$(head -1 "$ph" | grep -oE 'ch\.?[[:space:]]*[0-9]+[[:space:]]*[–-][[:space:]]*[0-9]+' | grep -oE '[0-9]+$')
    [ -n "$hi" ] && [ "$chnum" -eq "$hi" ] && \
      echo "   ! advisory: ch.$chnum closes a phase per $(basename "$ph") — bible-audit + story-health + refiner phase-boundary triggers fire (chapter-gate conditional fan-out)"
    hw=$(grep -oE 'Halfway chapter:\*\*[[:space:]]*ch\.?[[:space:]]*[0-9]+' "$ph" | grep -oE '[0-9]+$')
    [ -n "$hw" ] && [ "$chnum" -eq "$hw" ] && \
      echo "   ! advisory: ch.$chnum is the phase's declared halfway chapter per $(basename "$ph") — story-health drift-gate fires"
  done
  [ "$((chnum % 4))" -eq 0 ] && \
    echo "   ! advisory: ch.$chnum is a 4th-chapter — the refiner standing-sample trigger fires (chapter-gate conditional fan-out)"
fi

# (blind-pairs presence advisory retired 2026-11-11 — the SI-10 sit-test
# was removed from the scorer; the gate no longer writes blind-pairs.md)

# INDEX audit — the card registry is data, not prose: every index row's
# file cell must resolve, and every card file under an indexed dir must
# carry a row. pipeline-integrity owns the third direction (a card the
# chapter cites having no row) — these two are a parse, not a read.
IDXROOT="$tools_dir/../../story-bible"
if [ -d "$IDXROOT/index" ]; then
  python3 - "$IDXROOT" <<'PYX'
import re, sys, os, glob
root = sys.argv[1]
# TRACKER_MAP — index rows name logical trackers; merged names resolve
# to their ledger, never dead.
tmap = {}
tmf = os.path.join(root, '..', 'work', 'tools', 'TRACKER_MAP')
if os.path.isfile(tmf):
    for l in open(tmf):
        l = l.strip()
        if l and not l.startswith('#') and '=' in l:
            k, v = l.split('=', 1); tmap[k.strip()] = v.strip()
idxfiles = glob.glob(os.path.join(root, 'index', '*.md'))
for f in idxfiles:
    for m in re.finditer(r'(?m)^\s*\|\s*`([^`\n]+\.md)`', open(f).read()):
        tgt = tmap.get(m.group(1), m.group(1))
        if not os.path.isfile(os.path.join(root, tgt)):
            print(f"   ! INDEX-DEAD-ROW {os.path.basename(f)}: `{m.group(1)}` resolves to no file")
idxtext = '\n'.join(open(f).read() for f in idxfiles)
for f in glob.glob(os.path.join(root, '*', '*.md')):
    d, b = os.path.basename(os.path.dirname(f)), os.path.basename(f)
    if b.startswith('_') or d in ('index', 'audit', 'archive'):
        continue
    if os.path.isfile(os.path.join(root, 'index', d + '.md')) and b not in idxtext:
        print(f"   ! INDEX-UNROWED {d}/{b} — card file carries no index row")
PYX
fi

# GROWTH-hold streak — growth-ledger.md declares its own cadence law
# ('—' rows = declared holds; three consecutive = check fails). The
# emotion checker's §1.7 cadence audit owns the lane call; the streak
# count is a parse. Armed only where the ledger itself declares the rule.
GLF="$IDXROOT/growth-ledger.md"
if [ -f "$GLF" ] && grep -qE 'consecutive.{0,10}—|—.{0,10}hold' "$GLF"; then
  python3 - "$GLF" <<'PYL'
import re, sys
streak = {}
for line in open(sys.argv[1]):
    m = re.match(r'\s*\|\s*[0-9]+\s*\|\s*([^|]+?)\s*\|\s*([^|]+?)\s*\|', line)
    if not m: continue
    who, lane = m.group(1).strip(), m.group(2).strip()
    if lane.startswith('—'):
        streak[who] = streak.get(who, 0) + 1
    else:
        streak[who] = 0
for who, n in streak.items():
    if n >= 3:
        print(f"   ! GROWTH-HOLD {who}: {n} consecutive '—' hold rows — the ledger's own cadence law (max 2) fails")
PYL
fi

if [ $fail -eq 0 ]; then echo "PASS: hard gates clean"; else exit 1; fi
