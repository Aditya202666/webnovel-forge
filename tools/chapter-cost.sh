#!/usr/bin/env bash
# chapter-cost.sh — reconstruct a chapter's per-phase pipeline cost from
# file mtimes + its TALLY's findings. Same method the 2026-11-09 latency
# audit used by hand; mtimes drift when files are retro-edited, so read
# phase spans as estimates, not ledger truth.
#
# Usage: bash tools/chapter-cost.sh <novel-root>/work/chapters/ch-NNN[.txt|/]
#        bash tools/chapter-cost.sh --all <novel-root>   (every chapter dir)
set -u
here="$(cd "$(dirname "$0")" && pwd)"
source "$here/_forge-lib.sh"

mtime() { stat -c %Y "$1" 2>/dev/null || echo 0; }

# span <glob...> → echoes "first last" mtimes across existing matches
span() {
  local first=0 last=0 t
  for g in "$@"; do
    for p in $g; do
      [ -e "$p" ] || continue
      t=$(mtime "$p")
      { [ $first -eq 0 ] || [ $t -lt $first ]; } && first=$t
      [ $t -gt $last ] && last=$t
    done
  done
  echo "$first $last"
}

fmt_span() { # first last → "+NNm" or "-"
  # >3d spans are mtime noise (retro-fits / rebuilds), not phase time —
  # mark them instead of printing a real-looking number
  [ "$1" -gt 0 ] && [ "$2" -ge "$1" ] || { echo "-"; return; }
  local m=$(( ($2-$1+30)/60 ))
  [ "$m" -gt 4320 ] && echo ">3d (mtime noise)" || echo "+${m}m"
}

cost_one() {
  local cdir="$1" ch bible
  ch=$(parse_chnum "$cdir"); [ -n "$ch" ] || ch="?"
  bible="$2"
  local d="$cdir"
  [ -d "$d" ] || d=$(dirname "$cdir")

  # phase buckets — new-artifact names first, pre-merge names after /
  declare -A P
  local plan_t render_t draft_t sync_t gate_t score_t dir_t brief_t
  plan_t=($(span "$d/chapter-spec.md" "$d/plan.md" "$d/plan-notes.md" "$d/plan-self-audit.md" "$d"/plan-review-R*.md "$d"/plan-verify-R*.md "$d/plan-vs-draft-verify.md"))
  render_t=($(span "$d/render-pack.md"))
  draft_t=($(span "$d/ch-"*.txt "$d/loads-used" "$d/conventions-ok" "$d/engines.md" "$d/writer-runlog.md" "$d/rereads.md" "$d/claims-ok" "$d/beats-ok" "$d/register-diff.md" "$d/notes.md" "$d/blind-pairs.md"))
  sync_t=($(span "$d/sync.md" "$d/bible-updates.md" "$d/summary.md"))
  gate_t=($(span "$d/audit/"*.md "$d/audit/"*.txt "$d/audit.md"))
  score_t=($(span "$d/score.md" "$d/score-second.md"))
  dir_t=($(span "$d"/* "$d/audit/"* 2>/dev/null))
  brief_t=($(span "$bible/story-bible/director-brief.md"))

  printf "\n== ch-%s — %s ==\n" "$ch" "$(basename "$bible")"
  printf "  %-12s %-10s %s\n" "phase" "span" "artifacts"
  printf "  %-12s %-10s %s\n" "direction" "$(fmt_span ${brief_t[0]} ${brief_t[1]})" "director-brief.md"
  printf "  %-12s %-10s %s\n" "planning" "$(fmt_span ${plan_t[0]} ${plan_t[1]})" "chapter-spec/plan + gate receipts"
  printf "  %-12s %-10s %s\n" "render" "$(fmt_span ${render_t[0]} ${render_t[1]})" "render-pack"
  printf "  %-12s %-10s %s\n" "drafting" "$(fmt_span ${draft_t[0]} ${draft_t[1]})" "txt + loads + receipts + rereads"
  printf "  %-12s %-10s %s\n" "sync" "$(fmt_span ${sync_t[0]} ${sync_t[1]})" "sync/bible-updates/summary"
  printf "  %-12s %-10s %s\n" "gate" "$(fmt_span ${gate_t[0]} ${gate_t[1]})" "audit ledgers + rechecks"
  printf "  %-12s %-10s %s\n" "scored" "$(fmt_span ${score_t[0]} ${score_t[1]})" "score.md"
  printf "  %-12s %-10s %s\n" "TOTAL" "$(fmt_span ${dir_t[0]} ${dir_t[1]})" "all artifacts"

  # artifact count + TALLY disposition rollup (audit.md post-collapse,
  # audit/TALLY.md pre-collapse)
  local nfiles naudit fixed keep fp tally
  nfiles=$(find "$d" -maxdepth 1 -type f | wc -l)
  if [ -f "$d/audit.md" ]; then naudit=1; tally="$d/audit.md"
  else naudit=$(find "$d/audit" -type f 2>/dev/null | wc -l); tally="$d/audit/TALLY.md"; fi
  printf "  artifacts: %s files + %s audit rows (~%s KB)\n" "$nfiles" "$naudit" "$(du -sk "$d" 2>/dev/null | cut -f1)"
  if [ -f "$tally" ]; then
    fixed=$(grep -c 'FIXED' "$tally")
    keep=$(grep -c 'KEEP' "$tally")
    fp=$(grep -c 'FALSE-POSITIVE' "$tally")
    printf "  TALLY: %s FIXED-marked · %s KEEP · %s FP\n" "$fixed" "$keep" "$fp"
  fi
}

if [ "${1:-}" = "--all" ]; then
  [ -d "${2:-}/work/chapters" ] || { echo "usage: chapter-cost.sh --all <novel-root>"; exit 1; }
  for d in "$2"/work/chapters/ch-*/; do cost_one "${d%/}" "$2"; done
  exit 0
fi

arg="${1:?usage: chapter-cost.sh <chapter-dir-or-txt> | --all <novel-root>}"
cdir="$arg"; [ -d "$cdir" ] || cdir=$(dirname "$arg")
[ -d "$cdir" ] || { echo "no dir: $arg"; exit 1; }
novel=$(cd "$cdir/../../.." 2>/dev/null && pwd)
cost_one "$cdir" "$novel"
