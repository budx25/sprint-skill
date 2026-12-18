#!/usr/bin/env bash
# Sourced by assert.sh files. Each check prints why it failed.
check() { local why=$1; shift; if "$@" >/dev/null 2>&1; then return 0; fi; echo "  ✗ $why"; ASSERT_FAILED=1; }
clean_tree() { [ -z "$(git status --porcelain | grep -v __pycache__)" ]; }
show() { git show "$1" 2>/dev/null; }   # show <rev>:<path>
done_asserts() { [ -z "${ASSERT_FAILED:-}" ]; }
