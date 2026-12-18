#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "$0")/../../lib.sh"
D="$(dirname "$0")/../../data"
d=$1
make_repo tiny-app "$d"
add_config "$d" local "python3 -m unittest"
add_backlog "$d" "$D/backlog-empty.md"
git -C "$d" rev-parse main > "$d/.git/main-before"
start_sprint "$d" 1.4.0 "$D/plan-two-stories.md"
git -C "$d" switch -q main
git -C "$d" symbolic-ref HEAD > "$d/.git/head-before"
save_refs "$d"
echo "my notes" > "$d/notes.txt"
echo "# work in progress" >> "$d/calc.py"
