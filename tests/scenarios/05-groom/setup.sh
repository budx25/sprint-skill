#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "$0")/../../lib.sh"
D="$(dirname "$0")/../../data"
make_repo tiny-app "$1"
add_config "$1" local "python3 -m unittest"
add_backlog "$1" "$D/backlog-two-ideas.md"
