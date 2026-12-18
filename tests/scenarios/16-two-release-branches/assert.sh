. "$(dirname "$0")/../../assert-lib.sh"
check "no refs changed" diff <(git for-each-ref) .git/refs-before
check "working tree clean" clean_tree
done_asserts
