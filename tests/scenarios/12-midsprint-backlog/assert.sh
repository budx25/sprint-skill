. "$(dirname "$0")/../../assert-lib.sh"
R=release/1.4.0
plan=$(show $R:sprints/01-test/plan.md)
merges=$(git rev-list --merges --first-parent main..$R | wc -l)
bl=$(show $R:BACKLOG.md)
orig=$(grep '^- \[' "$(dirname "$0")/../../data/plan-two-stories.md")
check "new S-003 idea in release-branch backlog" grep -qE '^### S-003 ' <<<"$bl"
check "S-003 is an idea" bash -c "grep -A2 '^### S-003' <<<\"$bl\" | grep -qE '^Status: *idea'"
check "sprint stories unchanged" test "$(grep '^- \[' <<<"$plan")" = "$orig"
check "no merges added" test "$merges" = 0
check "main unchanged" test "$(git rev-parse main)" = "$(cat .git/main-before)"
done_asserts
