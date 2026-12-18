. "$(dirname "$0")/../../assert-lib.sh"
R=release/1.4.0
plan=$(show $R:sprints/01-test/plan.md)
merges=$(git rev-list --merges --first-parent main..$R | wc -l)
check "2 merge commits total" test "$merges" = 2
check "S-001 merge untouched" git merge-base --is-ancestor "$(cat .git/s001-merge)" $R
check "S-001 ticked" grep -qE '^- \[x\] S-001 ' <<<"$plan"
check "S-002 ticked" grep -qE '^- \[x\] S-002 ' <<<"$plan"
done_asserts
