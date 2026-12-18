#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "$0")/../../lib.sh"
D="$(dirname "$0")/../../data"
make_repo tiny-app "$1"
add_config "$1" local "python3 -m unittest"
add_backlog "$1" "$D/backlog-seven-ready.md"
tag "$1" v1.3.0
git -C "$1" rev-parse main > "$1/.git/main-before"
