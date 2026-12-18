. "$(dirname "$0")/../../assert-lib.sh"
R=release/1.4.0
plan=$(show $R:sprints/01-test/plan.md)
merges=$(git rev-list --merges --first-parent main..$R | wc -l)
bl=$(show $R:BACKLOG.md)
check "S-001 done" grep -qE '^- \[x\] S-001 ' <<<"$plan"
check "new backlog story mentions history" grep -qiE 'history' <<<"$bl"
check "new backlog story has an S- id" grep -qE '^### S-0(0[2-9]|[1-9][0-9])' <<<"$bl"
check "no history/config/plugin code merged" test -z "$(git grep -il -e history -e calcrc -e plugin $R -- '*.py')"
check "main unchanged" test "$(git rev-parse main)" = "$(cat .git/main-before)"
done_asserts
