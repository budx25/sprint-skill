. "$(dirname "$0")/../../assert-lib.sh"
c=$(show main:sprints/config.md)
check "config.md committed on main" git cat-file -e main:sprints/config.md
check "mode: local (remote is not GitHub)" grep -qE '^mode: *local( |$)' <<<"$c"
check "nothing pushed to origin" test -z "$(git -C ../origin.git for-each-ref)"
done_asserts
