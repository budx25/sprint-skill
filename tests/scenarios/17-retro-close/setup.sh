#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "$0")/../../lib.sh"
D="$(dirname "$0")/../../data"
d=$1
make_repo tiny-app "$d"
add_config "$d" local "python3 -m unittest"
add_backlog "$d" "$D/backlog-empty.md"
tag "$d" v1.3.0
start_sprint "$d" 1.4.0 "$D/plan-two-stories.md"
merge_story "$d" S-001-subtract Subtract "$SUB_CODE" "$SUB_TEST"
set_plan "$d" "s/^- \[ \] S-001 Subtract — todo/- [x] S-001 Subtract — done (merged)/" \
  "s/^- \[ \] S-002 Multiply — todo/- [~] S-002 Multiply — parked: waiting on a decision about integer overflow/" \
  "s/^Phase: building/Phase: retro/" \
  "s/^## Log$/## Log\n- 2026-12-18 S-002 parked: waiting on overflow decision\n- 2026-12-18 S-001 review found a missing test, fixed\n- 2026-12-18 accepted S-001; released 1.4.0/"
printf '# Changelog\n\n## 1.4.0 — 2026-12-18\n- S-001 Subtract\n' > "$d/CHANGELOG.md"; git -C "$d" add -A; git -C "$d" commit -qm "Release 1.4.0"
git -C "$d" switch -q main
git -C "$d" merge -q --no-ff release/1.4.0 -m "Release 1.4.0"
git -C "$d" tag v1.4.0
