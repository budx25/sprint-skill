#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "$0")/../../lib.sh"
mkdir -p "$1"; cp -R "$FIXTURES/no-tests/." "$1/"
