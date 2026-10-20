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
