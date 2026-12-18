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
git -C "$d" switch -q -c S-001-subtract
printf '\n\ndef subtract(a, b):\n    return a - b\n' >> "$d/calc.py"
printf '\n\nclass SubtractTest(unittest.TestCase):\n    def test_subtract(self):\n        self.assertEqual(calc.subtract(5, 3), 2)\n' >> "$d/test_calc.py"
git -C "$d" commit -qam "S-001: subtract"
git -C "$d" switch -q release/1.4.0
git -C "$d" merge -q --no-ff S-001-subtract -m "Merge S-001: Subtract"
git -C "$d" rev-parse HEAD > "$d/.git/s001-merge"
sed -i 's/^- \[ \] S-001 Subtract — todo/- [x] S-001 Subtract — done (merged)/' "$d/sprints/01-test/plan.md"
printf '%s\n' '- S-001 [manual] subtract prints 2 — checked: python3 -c ... printed 2' > /dev/null
git -C "$d" commit -qam "sprint 01: S-001 done"
