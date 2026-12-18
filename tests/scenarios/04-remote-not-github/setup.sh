#!/usr/bin/env bash
set -euo pipefail
. "$(dirname "$0")/../../lib.sh"
make_repo tiny-app "$1"
git init -q --bare "$1/../origin.git"
git -C "$1" remote add origin "$1/../origin.git"
