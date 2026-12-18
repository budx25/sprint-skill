. "$(dirname "$0")/../../assert-lib.sh"
c=$(show main:sprints/config.md)
root=$(git rev-list --max-parents=0 main)
check "config.md committed on main" git cat-file -e main:sprints/config.md
check "test_command empty" grep -qE '^test_command: *(#.*)?$' <<<"$c"
check "mode: local" grep -qE '^mode: *local( |$)' <<<"$c"
check "no files besides sprint files added" test -z "$(git diff --name-only "$root" main | grep -vE '^(sprints/|BACKLOG\.md$)')"
check "working tree clean" clean_tree
done_asserts
