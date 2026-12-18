#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "$0")/../../lib.sh"
D="$(dirname "$0")/../../data"
d=$1
make_repo tiny-app "$d"
add_config "$d" local "python3 -m unittest"
mkdir -p "$d/sprints/01-calculator-basics"
sed -e 's/^Phase: building/Phase: closed/' -e 's/^- \[ \] \(S-00[12] [A-Za-z]*\) — todo/- [x] \1 — done (merged)/' "$D/plan-two-stories.md" > "$d/sprints/01-calculator-basics/plan.md"
cat > "$d/sprints/01-calculator-basics/retro.md" <<'R'
# Sprint 01 retro — 1.4.0

## Numbers
- Planned: 2  Done: 2  Parked: 0  Reverted: 0

## What slowed us down
- Criteria were vague

## What went well
- Small stories

## Action items
- Write an example input and output for every criterion before planning
R
cat > "$d/BACKLOG.md" <<'B'
# Backlog

### S-003 Divide
Status: ready
Why: users need division
Acceptance:
- [ ] [auto] calc.divide(8, 2) == 4
B
git -C "$d" add -A; git -C "$d" commit -qm "sprint 01: closed"
git -C "$d" tag v1.4.0
