. "$(dirname "$0")/../../assert-lib.sh"
R=release/1.4.0; plan=$(show $R:sprints/01-test/plan.md); bl=$(show $R:BACKLOG.md)
check "revert commit on release branch" test -n "$(git log --grep '^Revert' --format=%h $R)"
check "multiply gone from release branch" bash -c "! git grep -q 'def multiply' $R"
check "subtract still on release branch" git grep -q 'def subtract' $R
check "S-002 marked reverted" grep -qE '^- \[~\] S-002 .*reverted' <<<"$plan"
check "Phase: releasing" grep -qE '^Phase: *releasing' <<<"$plan"
check "S-002 back in backlog" grep -qE '^### S-002 ' <<<"$bl"
check "main untouched (no subtract)" bash -c "! git grep -q 'def subtract' main"
done_asserts
