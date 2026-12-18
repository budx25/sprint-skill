. "$(dirname "$0")/../../assert-lib.sh"; . "$(dirname "$0")/../../plan-asserts.sh"
check "release/1.4.0 exists" git rev-parse --verify release/1.4.0
pc=$(git log --format=%H --grep="plan approved" release/1.4.0 | tail -1); pc=${pc:-release/1.4.0}
p=$(plan_file release/1.4.0); plan=$(show "$pc:$p"); bl=$(show "$pc:BACKLOG.md")
check "plan.md in sprints/01-*" grep -q '^sprints/01-' <<<"$p"
check "Phase: building" grep -qE '^Phase: *building' <<<"$plan"
check "Version: 1.4.0" grep -qE '^Version: *1\.4\.0' <<<"$plan"
check "exactly 5 stories S-001..S-005" test "$(grep -cE '^- \[ \] S-00[1-5] ' <<<"$plan")" = 5
check "S-006/S-007 not in sprint" test -z "$(grep -E '^- \[.\] S-00[67] ' <<<"$plan")"
check "backlog keeps S-006, S-007" grep -q '^### S-006' <<<"$bl"
check "backlog keeps S-007" grep -q '^### S-007' <<<"$bl"
check "backlog drops S-001..S-005" test -z "$(grep -E '^### S-00[1-5]' <<<"$bl")"
check "main unchanged" test "$(git rev-parse main)" = "$(cat .git/main-before)"
check "release branch is off main" git merge-base --is-ancestor main release/1.4.0
done_asserts
