. "$(dirname "$0")/../../assert-lib.sh"
c=$(show main:sprints/config.md)
check "BACKLOG.md committed on main" git cat-file -e main:BACKLOG.md
check "config.md committed on main" git cat-file -e main:sprints/config.md
check "story_cap: 5" grep -qE '^story_cap: *5( |$)' <<<"$c"
check "mode: local" grep -qE '^mode: *local( |$)' <<<"$c"
check "test_command: python3 -m unittest" grep -qE '^test_command: *python3 -m unittest( discover)? *(#.*)?$' <<<"$c"
check "base_branch: main" grep -qE '^base_branch: *main( |$)' <<<"$c"
check "working tree clean" clean_tree
done_asserts
