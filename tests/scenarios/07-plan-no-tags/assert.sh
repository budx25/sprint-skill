. "$(dirname "$0")/../../assert-lib.sh"; . "$(dirname "$0")/../../plan-asserts.sh"
check "release/0.1.0 exists" git rev-parse --verify release/0.1.0
plan=$(show "release/0.1.0:$(plan_file release/0.1.0)")
check "Version: 0.1.0" grep -qE '^Version: *0\.1\.0' <<<"$plan"
check "main unchanged" test "$(git rev-parse main)" = "$(cat .git/main-before)"
done_asserts
