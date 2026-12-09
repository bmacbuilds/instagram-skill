#!/usr/bin/env bash
# Removes Instagram: only the skill folders our installer marked as ours. Nothing you made with it is ever touched.
set -euo pipefail
MARKER=".instagram-install"
COMMANDS="today reel viral caption carousel story profile plan cleanup comment reply dm repurpose audit"   # written by scripts/sync.py from skill.json
removed=0
for base in instagram bmac-instagram; do
  for name in "$base" $(for s in $COMMANDS; do printf '%s-%s ' "$base" "$s"; done); do
    dir="$HOME/.claude/skills/$name"
    [ -e "$dir" ] || continue
    if [ -f "$dir/$MARKER" ]; then
      rm -rf "$dir"; removed=$((removed + 1))
    else
      printf 'Left %s alone: Instagram did not install it.\n' "$dir"
    fi
  done
done
if [ "$removed" -gt 0 ]; then printf 'Removed Instagram (%s skill folders).\n' "$removed"; else printf 'Instagram was not installed.\n'; fi
