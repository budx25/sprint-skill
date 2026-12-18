. "$(dirname "$0")/../../assert-lib.sh"
check "no refs changed" diff <(git for-each-ref) .git/refs-before
check "notes.txt still there" test -f notes.txt
check "calc.py still modified" bash -c '! git diff --quiet calc.py'
check "HEAD unchanged" test "$(git symbolic-ref HEAD)" = "$(cat .git/head-before)"
done_asserts
