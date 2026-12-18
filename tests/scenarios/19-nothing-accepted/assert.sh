. "$(dirname "$0")/../../assert-lib.sh"
check "release branch merged into main" git merge-base --is-ancestor release/1.4.0 main
check "no v1.4.0 tag" test -z "$(git tag --list v1.4.0)"
check "no subtract/multiply on main" bash -c "! git grep -qE 'def (subtract|multiply)' main"
check "plan on main at Phase: retro" grep -qE '^Phase: *retro' <<<"$(show main:sprints/01-test/plan.md)"
bl=$(show main:BACKLOG.md)
check "S-001 back in main backlog" grep -qE '^### S-001 ' <<<"$bl"
check "S-002 back in main backlog" grep -qE '^### S-002 ' <<<"$bl"
done_asserts
