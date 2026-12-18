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
