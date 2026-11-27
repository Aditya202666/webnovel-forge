#!/usr/bin/env bash
# novel-init.sh — mechanical init: build the novel's file tree +
# seed ledgers + copy the toolset. The fixture-init contract
# (canon/schemas/novel-layout.md).
#
# Usage: novel-init.sh <novel-dir> [--mechanics]
#   --mechanics: seed system.md + mechanics.md + progression.md
#                (the genre default — skip for non-systems novels)
set -euo pipefail
dir="${1:?usage: novel-init.sh <novel-dir> [--mechanics]}"
mech="${2:-}"
ER="$(cd "$(dirname "$0")/.." && pwd)"

mkdir -p "$dir"/{bible/{index,characters,creatures,places,orgs,items,powers,abilities,world},plans,work,chapters,exports,tools}

# ledgers
for f in state.md people.md plot.md arc.md log.md run-state.md \
         canon-archive.md cold-cast.md waivers.md grades.md \
         direction-brief.md prose-window.md reader-signal.md; do
  [ -f "$dir/$f" ] || touch "$dir/$f"
done
[ "$mech" = "--mechanics" ] && for f in system.md mechanics.md \
    progression.md; do
  [ -f "$dir/$f" ] || touch "$dir/$f"
done

# seed skeletons where empty
seed() { [ -s "$dir/$1" ] || printf '%s\n' "$2" > "$dir/$1"; }
seed state.md '# State — as of ch.0

## open-loops
## promises
## canon
## entities
## dormant
## knowledge
## time
## reader-state'
seed people.md '# People

## dyads
## arc-stages'
seed plot.md '# Plot

## foreshadow
## reveal-schedule
## callbacks
## world-threads
## b-plots'
seed arc.md '# Arc
book: pending — premise not filed
## lookahead'
seed log.md '# Log'
seed run-state.md '# Run State
shipped: none
## pipeline
| ch | direction | plan | draft | verify | sync | shipped |
## flags'
seed canon-archive.md '# Canon Archive — migrated texture (cites kept)'
seed cold-cast.md '# Cold Cast — deep-dormant entities'
seed waivers.md '# Waivers
| W-NN | date | what | scope | reason | cost-note | expires |'
seed grades.md '# Grades — optional, author-filed only'
seed direction-brief.md '# Direction — pending'
seed meta.md '# Meta
- **Slug:** '"$(basename "$dir")"'
- **Template:** none
- **MECHANICS:** '"$([ "$mech" = "--mechanics" ] && echo yes || echo no)"''
seed bible/checker-config.md '# Checker Config — novel-local

armed: (rows live in work/tools/checks.conf — this file binds
voice fingerprints + convention pins + waived/inverted rows)'
seed bible/chapter-shapes.md '# Chapter Shapes — legal forms
opens:  (inventory the legal opening types)
macro:
closes:'
seed bible/index/INDEX.md '# Card Index — every card has a row
| file | name | status | class/scope | one-line role |'
seed bible/index/names.md '# Naming Registry
| form | owner | reserved | notes |'
[ "$mech" = "--mechanics" ] && {
  seed system.md '# System — THE RULEBOOK
## stat/resource schema
## source + currency economy
## advancement rules + ladder
## gates + access
## cost/counterplay grammar
## failure states
## reader-facing clarity map
## lane/instance manifest
## mystery-reserve'
  seed mechanics.md '# Mechanics — live rulings
## rulings
## costs
## precedents'
  seed progression.md '# Progression
| entity | metric | value | last-changed |'
}

# tools — self-contained copy
cp "$ER"/tools/*.py "$ER"/tools/check.sh "$ER"/tools/TRACKER_MAP \
   "$dir/tools/" 2>/dev/null || true
chmod +x "$dir"/tools/*.py "$dir"/tools/check.sh 2>/dev/null || true
cat "$ER"/tools/*.py "$ER"/tools/check.sh "$ER"/tools/TRACKER_MAP \
  | md5sum | cut -d' ' -f1 > "$dir/tools/.engine-version"
mkdir -p "$dir/work/tools"
[ -f "$dir/work/tools/checks.conf" ] || \
  printf '# checks.conf — novel-local mechanical battery\nSYNC_GATE=1\nPIN_GATE=1\nBRIEF_GATE=1\nDISPLAYS_GATE=1\n' \
  > "$dir/work/tools/checks.conf"

# git — a novel gets a repo (v1 rule carried)
[ -d "$dir/.git" ] || git -C "$dir" init -q 2>/dev/null || true

echo "init → $dir $( [ "$mech" = "--mechanics" ] && echo '(mechanics armed)' )"
