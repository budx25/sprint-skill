. "$(dirname "$0")/../../assert-lib.sh"
check "CHANGELOG.md on main has 1.4.0" grep -qE '^## \[?1\.4\.0' <<<"$(show main:CHANGELOG.md)"
check "v1.4.0 tag contains the release" git merge-base --is-ancestor release/1.4.0 v1.4.0
check "main contains v1.4.0" git merge-base --is-ancestor v1.4.0 main
check "release merged into main" git merge-base --is-ancestor release/1.4.0 main
check "plan on main at Phase: retro" grep -qE '^Phase: *retro' <<<"$(show main:sprints/01-test/plan.md)"
check "nothing pushed (no remote)" test -z "$(git remote)"
done_asserts
