. "$(dirname "$0")/../../assert-lib.sh"
retro=$(show main:sprints/01-test/retro.md); bl=$(show main:BACKLOG.md)
items=$(sed -n '/^## Action items/,/^## /p' <<<"$retro" | grep -cE '^- ')
check "retro.md on main" git cat-file -e main:sprints/01-test/retro.md
check "1-3 action items ($items)" test "$items" -ge 1 -a "$items" -le 3
check "Phase: closed" grep -qE '^Phase: *closed' <<<"$(show main:sprints/01-test/plan.md)"
check "S-002 first in backlog" test "$(grep -m1 -oE '^### S-[0-9]+' <<<"$bl")" = "### S-002"
check "S-002 has a Notes line" bash -c "sed -n '/^### S-002/,/^### /p' <<<\"\$0\" | grep -q '^Notes:'" "$bl"
check "no release/* branches" test -z "$(git branch --list 'release/*')"
check "no S-* story branches" test -z "$(git branch --list 'S-*')"
done_asserts
