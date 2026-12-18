#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "$0")/../../lib.sh"
make_repo tiny-app "$1"
