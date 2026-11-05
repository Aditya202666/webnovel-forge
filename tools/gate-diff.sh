#!/usr/bin/env bash
# gate-diff.sh — detect unreviewed drift in the files that ARM the chapter gates.
#
# The chapter-gate reads checker-config.md / checks.conf / style.md to decide
# which checks run. If any of those files changes between runs, every gate
# arming derived from them changes too — and nobody remembers. This tool
# diffs the live files against a frozen baseline so drift surfaces as a
# finding instead of a silently-disarmed gate.
#
# Baseline lives at:  story-bible/.gate-baseline/
# Refresh (after a reviewed config change):  gate-diff.sh --accept
#
# Usage:
#   bash work/tools/gate-diff.sh            # report drift (exit 1 if any)
#   bash work/tools/gate-diff.sh --accept   # re-freeze baseline (reviewed change)
#   bash work/tools/gate-diff.sh --init     # first-time baseline creation

set -u
# tools_dir — this script's own dir when deployed as a per-novel copy; a thin
# wrapper exports FORGE_TOOLS_DIR at the novel's work/tools/ and execs the
# engine copy directly (one source of truth, same as chapter-check.sh).
tools_dir="${FORGE_TOOLS_DIR:-$(cd "$(dirname "$0")" && pwd)}"
script_dir="$(cd "$(dirname "$0")" && pwd)"
# shared resolution + ch-ref parsing (one definition, both scripts)
source "$script_dir/_forge-lib.sh"
cd "$tools_dir/../.." || exit 1

BASELINE_DIR="story-bible/.gate-baseline"

# style-bundle resolution (2026-10-11) — same rule as chapter-check.sh:
# meta.md `Template:` names an engine template; the shared bundle files
# resolve from templates/<name>/ and are watched THERE. Novel deltas
# (checks.local.conf / tics.local.conf / the pointer-stub style.md)
# are watched locally.
novel_root="$(pwd)"
engine_root=$(forge_engine_root "$novel_root" "$script_dir")
TMPL=$(forge_template story-bible/meta.md)
TDIR="$engine_root/templates/$TMPL"

# meta.md carries the **Template:** row — swapping it re-arms the whole gate
# bundle without touching any other watched file, so it is watched too.
WATCHED="story-bible/meta.md story-bible/checker-config.md story-bible/style.md"
if [ -n "$TMPL" ]; then
  WATCHED="$WATCHED $TDIR/checks.conf $TDIR/tics.conf $TDIR/style.md $TDIR/_register-card.md"
else
  WATCHED="$WATCHED work/tools/checks.conf work/tools/tics.conf"
fi
# Optional tool-side configs chapter-check.sh auto-loads IF they exist —
# a new one appearing = a new gate armed (drift); baselined when present.
OPTIONAL_TOOLS="speaker-names.txt domains.conf vocab-banned.txt name-whitelist.txt checks.local.conf tics.local.conf sync-set.conf"

# baseline key — template files are prefixed so they can't collide with
# novel-local files that share a basename
bkey() { case "$1" in *templates/*) echo "tpl_$(basename "$(dirname "$1")")_$(basename "$1")";; *) echo "$(basename "$1")";; esac; }

case "${1:-}" in
  --init)
    mkdir -p "$BASELINE_DIR"
    for f in $WATCHED; do
      b="$BASELINE_DIR/$(bkey "$f")"
      if [ -f "$f" ]; then cp "$f" "$b" && echo "baselined: $f"
      elif [ ! -f "$b" ]; then touch "$b" && echo "baselined (absent): $f"; fi
    done
    for t in $OPTIONAL_TOOLS; do
      [ -f "work/tools/$t" ] && cp "work/tools/$t" "$BASELINE_DIR/$t" && echo "baselined: work/tools/$t"
    done
    exit 0;;
  --accept)
    drift=0
    for f in $WATCHED; do
      b="$BASELINE_DIR/$(bkey "$f")"
      if [ -f "$f" ] && ! diff -q "$f" "$b" >/dev/null 2>&1; then
        cp "$f" "$b"; drift=1
        echo "re-baselined: $f"
      elif [ ! -f "$f" ] && [ -f "$b" ]; then
        # an empty placeholder is already the absent-state baseline —
        # only a content-carrying baseline marks a real deletion
        [ -s "$b" ] && { rm "$b"; drift=1; echo "re-baselined (removed): $f"; }
      fi
    done
    for t in $OPTIONAL_TOOLS; do
      f="work/tools/$t"; b="$BASELINE_DIR/$t"
      if [ -f "$f" ]; then
        diff -q "$f" "$b" >/dev/null 2>&1 || { cp "$f" "$b"; drift=1; echo "re-baselined: $f"; }
      elif [ -f "$b" ]; then
        rm "$b"; drift=1; echo "re-baselined (removed): $f"
      fi
    done
    [ "$drift" -eq 0 ] && echo "no drift — baseline already current"
    exit 0;;
esac

[ -d "$BASELINE_DIR" ] || { echo "DRIFT: no baseline — run 'gate-diff.sh --init'"; exit 1; }

rc=0
for t in $OPTIONAL_TOOLS; do
  f="work/tools/$t"; b="$BASELINE_DIR/$t"
  if [ -f "$f" ] && [ ! -f "$b" ]; then
    echo "DRIFT: $f appeared (new gate config armed) — review, then 'gate-diff.sh --accept'"; rc=1
  elif [ ! -f "$f" ] && [ -f "$b" ]; then
    echo "DRIFT: $f deleted (gate disarmed) — review, then 'gate-diff.sh --accept'"; rc=1
  elif [ -f "$f" ] && ! diff -q "$f" "$b" >/dev/null 2>&1; then
    echo "DRIFT: $f changed since last armed run"; rc=1
  fi
done
for f in $WATCHED; do
  b="$BASELINE_DIR/$(bkey "$f")"
  if [ ! -f "$b" ]; then
    echo "DRIFT: $f has no baseline entry"; rc=1; continue
  fi
  if [ ! -f "$f" ]; then
    # absent-file baselined empty (it never existed) is a matching state;
    # a non-empty baseline with a missing file = real deletion drift
    [ -s "$b" ] && { echo "DRIFT: $f MISSING (baseline exists) — gate file deleted?"; rc=1; }
    continue
  fi
  if ! diff -q "$f" "$b" >/dev/null 2>&1; then
    echo "DRIFT: $f changed since last armed run — verify author ruling, then 'gate-diff.sh --accept'"
    diff "$b" "$f" | head -20 | sed 's/^/       /'
    rc=1
  fi
done
[ "$rc" -eq 0 ] && echo "OK: gate configs match baseline"
exit $rc
