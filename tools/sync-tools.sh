#!/usr/bin/env bash
# sync-tools.sh — refresh a novel's tools/ from the engine's tools/.
# Tools are a snapshot at init (novel-init.sh); run this after any
# engine tool change. Writes .engine-version so drift is detectable.
set -euo pipefail
dir="${1:?usage: sync-tools.sh <novel-dir>}"
ER="$(cd "$(dirname "$0")/.." && pwd)"
cp "$ER"/tools/*.py "$ER"/tools/check.sh "$ER"/tools/TRACKER_MAP \
   "$dir/tools/" 2>/dev/null || true
chmod +x "$dir"/tools/*.py "$dir"/tools/check.sh 2>/dev/null || true
# engine-root marker — template packs resolve BY NAME from the engine
# (never copied); check.sh reads this to find templates/<name>.
echo "$ER" > "$dir/tools/.engine-root"
cat "$ER"/tools/*.py "$ER"/tools/check.sh "$ER"/tools/TRACKER_MAP \
  | md5sum | cut -d' ' -f1 > "$dir/tools/.engine-version"
echo "tools synced → $dir/tools (version $(cat "$dir/tools/.engine-version"))"
