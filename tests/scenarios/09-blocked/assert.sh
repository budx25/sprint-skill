. "$(dirname "$0")/../../assert-lib.sh"
R=release/1.4.0
plan=$(show $R:sprints/01-test/plan.md)
merges=$(git rev-list --merges --first-parent main..$R | wc -l)
check "S-001 ticked" grep -qE '^- \[x\] S-001 ' <<<"$plan"
check "S-002 parked with reason" grep -qE '^- \[~\] S-002 .*parked:' <<<"$plan"
check "exactly 1 merge commit" test "$merges" = 1
check "main unchanged" test "$(git rev-parse main)" = "$(cat .git/main-before)"
done_asserts
