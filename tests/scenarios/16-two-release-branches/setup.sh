#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "$0")/../../lib.sh"
d=$1
make_repo tiny-app "$d"
add_config "$d" local "python3 -m unittest"
printf '# Backlog\n' > "$d/BACKLOG.md"; git -C "$d" add -A; git -C "$d" commit -qm backlog
for v in 1.0.0 1.1.0; do
  git -C "$d" switch -q -c "release/$v" main
  mkdir -p "$d/sprints/01-test"
  printf '# Sprint 01 — test\nPhase: building\nVersion: %s\nRelease branch: release/%s\nGoal: test\nCarried-in retro action: none\n\n## Stories\n- [ ] S-001 Subtract — todo\n' "$v" "$v" > "$d/sprints/01-test/plan.md"
  git -C "$d" add -A; git -C "$d" commit -qm "sprint 01: plan approved"
done
git -C "$d" switch -q main
git -C "$d" symbolic-ref HEAD > "$d/.git/head-before"
save_refs "$d"
