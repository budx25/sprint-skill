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
merge_story "$d" S-002-multiply Multiply "$MUL_CODE" "$MUL_TEST"
TICK=("s/^- \[ \] S-001 Subtract — todo/- [x] S-001 Subtract — done (merged)/" "s/^- \[ \] S-002 Multiply — todo/- [x] S-002 Multiply — done (merged)/" "s/^## Checks$/## Checks\n- S-001 [manual] subtract prints 2 — checked: printed 2/")
set_plan "$d" "${TICK[@]}" "s/^Phase: building/Phase: accepting/"
