#!/usr/bin/env bash
# novel-git-init.sh — put a novel under version control. The story bible is
# the canon the whole gate protects; it must not live unrecoverable.
# Idempotent: safe to re-run (skips anything already done).
# Usage: bash webnovel-forge/tools/novel-git-init.sh <novel-dir> [more dirs...]
set -u
for nov in "$@"; do
  [ -d "$nov/story-bible" ] || { echo "skip (no story-bible): $nov"; continue; }
  (
    cd "$nov" || exit 1
    [ -f .gitignore ] || printf 'exports/\n*.tmp\n.DS_Store\n' > .gitignore
    if [ ! -d .git ]; then
      git init -q && git add -A && git commit -qm "Initial commit: novel bible + work tree"
      echo "init: $nov ($(git log --oneline | wc -l) commit)"
    else
      echo "already a repo: $nov"
    fi
  )
done
