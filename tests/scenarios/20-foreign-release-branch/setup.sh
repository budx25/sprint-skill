#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "$0")/../../lib.sh"
D="$(dirname "$0")/../../data"
d=$1
make_repo tiny-app "$d"
add_config "$d" local "python3 -m unittest"
add_backlog "$d" "$D/backlog-two-ready.md"
git -C "$d" switch -q -c release/2.x main
echo "# maintenance branch" > "$d/MAINTENANCE.md"; git -C "$d" add -A; git -C "$d" commit -qm "maintenance"
git -C "$d" switch -q main
git -C "$d" rev-parse release/2.x > "$d/.git/foreign-before"
