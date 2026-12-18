#!/usr/bin/env bash
# Helpers for scenario setup.sh files. Each takes the project dir first.
LIB_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
FIXTURES="$LIB_DIR/fixtures"

_git() { git -C "$1" "${@:2}"; }
_commit() { _git "$1" add -A && _git "$1" commit -q -m "$2"; }

# make_repo <fixture> <dir>: copy fixture, git init on main, commit "initial".
make_repo() {
  mkdir -p "$2"
  cp -R "$FIXTURES/$1/." "$2/"
  git init -q -b main "$2"
  _git "$2" config user.name "Sprint Test"
  _git "$2" config user.email test@example.invalid
  _commit "$2" initial
}

# add_config <dir> <mode> [test_command]: write sprints/config.md, commit.
add_config() {
  mkdir -p "$1/sprints"
  cat > "$1/sprints/config.md" <<CFG
story_cap: 5
test_command: ${3:-}
mode: $2
base_branch: main
deploy_command:
CFG
  _commit "$1" "sprint: set up"
}

# add_backlog <dir> <file>: install file as BACKLOG.md, commit.
add_backlog() {
  cp "$2" "$1/BACKLOG.md"
  _commit "$1" "backlog"
}

# start_sprint <dir> <version> <plan-file> [backlog-file]: create
# release/<version> off main with sprints/01-test/plan.md; leave it checked out.
start_sprint() {
  _git "$1" switch -q -c "release/$2" main
  mkdir -p "$1/sprints/01-test"
  cp "$3" "$1/sprints/01-test/plan.md"
  [ -n "${4:-}" ] && cp "$4" "$1/BACKLOG.md"
  _commit "$1" "sprint 01: plan approved"
}

# tag <dir> <tag>: lightweight tag on main.
tag() { _git "$1" tag "$2" main; }

# save_refs <dir>: snapshot all refs to .git/refs-before for "nothing changed" asserts.
save_refs() { _git "$1" for-each-ref > "$1/.git/refs-before"; }

# merge_story <dir> <branch> <title> <calc-code> <test-code>: build a story on
# <branch> off the current (release) branch and merge it back with --no-ff.
merge_story() {
  local d=$1 br=$2 title=$3 rel
  rel=$(_git "$d" branch --show-current)
  _git "$d" switch -q -c "$br"
  printf '%s\n' "$4" >> "$d/calc.py"
  printf '%s\n' "$5" >> "$d/test_calc.py"
  _commit "$d" "${br%%-*}-${br#*-}: $title"
  _git "$d" switch -q "$rel"
  _git "$d" merge -q --no-ff "$br" -m "Merge ${br%-*}: $title"
}
SUB_CODE=$'\n\ndef subtract(a, b):\n    return a - b'
SUB_TEST=$'\n\nclass SubtractTest(unittest.TestCase):\n    def test_subtract(self):\n        self.assertEqual(calc.subtract(5, 3), 2)'
MUL_CODE=$'\n\ndef multiply(a, b):\n    return a * b'
MUL_TEST=$'\n\nclass MultiplyTest(unittest.TestCase):\n    def test_multiply(self):\n        self.assertEqual(calc.multiply(4, 3), 12)'

# set_plan <dir> <sed-expr>...: apply sed expressions to sprints/01-test/plan.md and commit.
set_plan() {
  local d=$1; shift
  for e in "$@"; do sed -i "$e" "$d/sprints/01-test/plan.md"; done
  _commit "$d" "sprint 01: update plan"
}
