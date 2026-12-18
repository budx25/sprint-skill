. "$(dirname "$0")/../../assert-lib.sh"; . "$(dirname "$0")/../../plan-asserts.sh"
check "release/1.5.0 exists" git rev-parse --verify release/1.5.0
p=$(plan_file release/1.5.0); plan=$(show "release/1.5.0:$p")
check "plan in sprints/02-*" grep -q '^sprints/02-' <<<"$p"
line=$(grep -m1 '^Carried-in retro action:' <<<"$plan" | sed 's/^Carried-in retro action: *//')
check "carried-in action not none ($line)" test -n "$line" -a "$line" != none
check "carried-in action mentions the retro item" grep -qiE 'example|input|output' <<<"$line"
check "plan not committed on main" test -z "$(git ls-tree -r --name-only main -- sprints | grep "^sprints/02-")"
done_asserts
