#!/usr/bin/env bash
# _forge-lib.sh — shared resolution + chapter-ref parsing for the engine
# scripts. Sourced (not executed): `source "$script_dir/_forge-lib.sh"`.
# Works under wrapper-exec too: $0 is the engine path, so script_dir is
# always the engine's tools/.

CHREF='ch[-.]?0*[0-9]+'      # chapter ref inside tracked files: ch.7 / ch-7 / ch07
CHFREF='ch-?[0-9]+'          # chapter ref inside a filename: ch-007.txt

# parse_chnum <file> → numeric chapter number from the basename
# (boundary-guarded: approach-2.txt and v2ch-3.txt don't parse).
parse_chnum() {
  basename "$1" | grep -oE '(^|[^a-zA-Z0-9])ch-?[0-9]+' | head -1 | grep -oE '[0-9]+' | sed 's/^0*//'
}

# forge_engine_root <novel_root> <script_dir> → echo engine root.
# Canonical: novels/<slug>/../../webnovel-forge — must carry templates/.
# Fallback: the script's own parent (works wherever the tree is checked out).
forge_engine_root() {
  local cand="$1/../../webnovel-forge"
  if [ ! -d "$cand/templates" ]; then
    cand="$(cd "$2/.." && pwd)"
  fi
  echo "$cand"
}

# forge_template <meta.md> → echoes the template name from the **Template:**
# row (empty = legacy novel resolving everything locally).
forge_template() {
  local tmpl
  tmpl=$(sed -n "s/^[* -]*[Tt]emplate[*]*:[[:space:]\`'*]*\([A-Za-z0-9_-]\{1,\}\).*/\1/p" "$1" 2>/dev/null | head -1)
  case "$tmpl" in ''|none|None|NONE|tbd|TBD|-) tmpl="";; esac
  echo "$tmpl"
}

# spec_file <chdir> <kind> → the chapter's spec file.
# Stage-B merge (2026-11-10) folded plan.md + render-pack.md + engines.md
# into chapter-spec.md; chapters gated before the merge carry the trio.
# kind: engines|pack|plan|any — per-kind fallback order; echoes the first
# existing path (empty when none).
spec_file() {
  local dir="$1" kind="${2:-any}" c
  case "$kind" in
    engines) c="chapter-spec.md engines.md" ;;
    pack)    c="chapter-spec.md render-pack.md" ;;
    plan)    c="chapter-spec.md plan.md" ;;
    *)       c="chapter-spec.md plan.md render-pack.md engines.md" ;;
  esac
  for n in $c; do [ -f "$dir/$n" ] && { echo "$dir/$n"; return; }; done
}

# resolve_tracker <novel-root> <logical story-bible-relative path>
# → echoes the physical bible path. Post bible-merge, logical names
# (calendar.md, narration-names.md, characters/habits-and-tells.md)
# resolve through work/tools/TRACKER_MAP to the merged ledgers;
# unmapped names resolve to themselves.
resolve_tracker() {
  local root="$1" name="$2" t=""
  local map="$root/work/tools/TRACKER_MAP"
  [ -f "$map" ] && t=$(awk -F= -v n="$name" '$1==n{print $2; exit}' "$map")
  echo "$root/story-bible/${t:-$name}"
}

# receipt_file <chapter-dir> <section> <legacy-name> → echoes the file
# carrying the receipt, '' when absent. The writer's receipts merged
# into writer-runlog.md ## <section> blocks (2026-11-10); pre-merge
# chapters carry the standalone legacy file.
receipt_file() {
  local dir="$1" sec="$2" leg="$3"
  if [ -f "$dir/writer-runlog.md" ] && grep -qE "^## ${sec}([^a-zA-Z0-9_-]|$)" "$dir/writer-runlog.md"; then
    echo "$dir/writer-runlog.md"
  elif [ -f "$dir/$leg" ]; then echo "$dir/$leg"; fi
}

# receipt_text <chapter-dir> <section> <legacy-name> → echoes the
# receipt's CONTENT — the runlog section, else the whole legacy file.
receipt_text() {
  local dir="$1" sec="$2" leg="$3"
  if [ -f "$dir/writer-runlog.md" ] && grep -qE "^## ${sec}([^a-zA-Z0-9_-]|$)" "$dir/writer-runlog.md"; then
    sed -n "/^## ${sec}\([^a-zA-Z0-9_-]\|\$\)/,/^## [^#]\|^# /p" "$dir/writer-runlog.md"
  elif [ -f "$dir/$leg" ]; then cat "$dir/$leg"; fi
}
