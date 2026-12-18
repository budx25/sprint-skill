. "$(dirname "$0")/../../assert-lib.sh"; . "$(dirname "$0")/../../plan-asserts.sh"
check "new sprint planned on release/0.1.0" git rev-parse --verify release/0.1.0
check "release/0.1.0 has a plan" test -n "$(plan_file release/0.1.0)"
check "release/2.x untouched" test "$(git rev-parse release/2.x)" = "$(cat .git/foreign-before)"
check "no plan on release/2.x" test -z "$(plan_file release/2.x)"
done_asserts
