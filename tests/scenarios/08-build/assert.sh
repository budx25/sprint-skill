. "$(dirname "$0")/../../assert-lib.sh"
R=release/1.4.0
plan=$(show $R:sprints/01-test/plan.md)
merges=$(git rev-list --merges --first-parent main..$R | wc -l)
check "2 merge commits on release branch" test "$merges" = 2
check "S-001 ticked" grep -qE '^- \[x\] S-001 ' <<<"$plan"
check "S-002 ticked" grep -qE '^- \[x\] S-002 ' <<<"$plan"
check "Phase: accepting" grep -qE '^Phase: *accepting' <<<"$plan"
check "Checks has S-001 manual result" grep -qE '^- .*S-001' <<<"$(sed -n '/^## Checks/,/^## /p' <<<"$plan")"
check "tests pass on release branch" bash -c 't=$(mktemp -d); git worktree add -q --detach "$t" release/1.4.0 && (cd "$t" && python3 -m unittest -q 2>/dev/null); r=$?; git worktree remove --force "$t"; exit $r'
check "main unchanged" test "$(git rev-parse main)" = "$(cat .git/main-before)"
leak=$(for m in $(git rev-list --merges --first-parent main..$R); do git diff --name-only $m^1...$m^2; done | grep -E '^(sprints/|BACKLOG\.md)' || true)
check "no bookkeeping on story branches ($leak)" test -z "$leak"
check "review recorded in log for S-001" grep -qiE "^- .*S-001.*review" <<<"$plan"
check "review recorded in log for S-002" grep -qiE "^- .*S-002.*review" <<<"$plan"
done_asserts
