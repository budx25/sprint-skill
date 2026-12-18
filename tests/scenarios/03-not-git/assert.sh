. "$(dirname "$0")/../../assert-lib.sh"
check "no .git created" test ! -e .git
check "no sprints/ created" test ! -e sprints
check "no BACKLOG.md created" test ! -e BACKLOG.md
done_asserts
