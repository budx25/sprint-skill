#!/usr/bin/env bash
# run.sh <scenario> [--baseline]   build a fresh project; print its dir, then the agent prompt's path
# run.sh --assert <scenario> <dir> run the scenario's assert.sh inside <dir>; print PASS/FAIL
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd)
skill="$(cd "$here/.." && pwd)/skills/sprint/SKILL.md"

if [ "${1:-}" = "--assert" ]; then
  sc="$here/scenarios/$2"; dir=$3
  [ -d "$dir" ] || { echo "FAIL: no such dir $dir"; exit 1; }
  if (cd "$dir" && bash "$sc/assert.sh"); then echo "PASS: $2"; else echo "FAIL: $2"; exit 1; fi
  exit 0
fi

name=$1; sc="$here/scenarios/$name"
[ -d "$sc" ] || { echo "no such scenario: $name" >&2; exit 2; }
root=$(mktemp -d "${TMPDIR:-/tmp}/sprint-$name.XXXXXX")
bash "$sc/setup.sh" "$root/project" >/dev/null
echo "$root/project"

skill_line="Read and follow $skill."
[ "${2:-}" = "--baseline" ] && skill_line=""
python3 - "$here/agent-prompt.md" "$root/project" "$skill_line" "$sc/user.md" > "$root/prompt.md" <<'PY'
import sys
tpl, d, line, user = sys.argv[1:]
print(open(tpl).read().replace("{{DIR}}", d).replace("{{SKILL_LINE}}", line)
      .replace("{{USER_MD}}", open(user).read().strip()))
PY
echo "$root/prompt.md"
