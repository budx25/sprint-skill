. "$(dirname "$0")/../../assert-lib.sh"
show main:BACKLOG.md > .git/backlog-check.md
python3 "$(dirname "$0")/../../check_backlog.py" .git/backlog-check.md --min-ready 2 | sed 's/^/  ✗ /'
check "backlog valid with 2 ready stories" python3 "$(dirname "$0")/../../check_backlog.py" .git/backlog-check.md --min-ready 2
check "working tree clean" clean_tree
done_asserts
