#!/usr/bin/env bash
# Static checks for the sprint-skill plugin. Run from the repo root.
# Prints one "FAIL: <reason>" per problem (exit 1) and "WARN: <reason>" for
# placeholders the author still has to fill in (does not fail).
set -uo pipefail

fails=0
fail() { echo "FAIL: $*"; fails=$((fails + 1)); }
warn() { echo "WARN: $*"; }

json_get() { # json_get <file> <python expression on d>
  python3 -c "import json,sys; d=json.load(open(sys.argv[1])); print($2)" "$1" 2>/dev/null
}

plugin=.claude-plugin/plugin.json
market=.claude-plugin/marketplace.json
skill=skills/sprint/SKILL.md
refs=skills/sprint/references

for f in "$plugin" "$market"; do
  if [ ! -f "$f" ]; then fail "$f missing"; continue; fi
  python3 -m json.tool "$f" >/dev/null 2>&1 || fail "$f is not valid JSON"
done

if [ -f "$plugin" ]; then
  [ "$(json_get "$plugin" "d.get('name')")" = sprint ] || fail "$plugin: name must be \"sprint\""
  [ "$(json_get "$plugin" "d.get('license')")" = MIT ] || fail "$plugin: license must be \"MIT\""
  [ -n "$(json_get "$plugin" "d.get('description') or ''")" ] || fail "$plugin: description missing"
  [ -n "$(json_get "$plugin" "d.get('version') or ''")" ] || fail "$plugin: version missing"
fi

if [ -f "$market" ]; then
  [ -n "$(json_get "$market" "d.get('name') or ''")" ] || fail "$market: name missing"
  [ -n "$(json_get "$market" "(d.get('owner') or {}).get('name') or ''")" ] || fail "$market: owner.name missing"
  [ "$(json_get "$market" "d['plugins'][0]['name']")" = sprint ] || fail "$market: plugins[0].name must be \"sprint\""
  [ "$(json_get "$market" "d['plugins'][0]['source']")" = ./ ] || fail "$market: plugins[0].source must be \"./\""
  grep -q '<your-name>' "$market" && warn "$market: owner.name is still <your-name>"
fi

if [ ! -f "$skill" ]; then
  fail "$skill missing"
else
  front=$(awk 'NR==1 && $0=="---"{f=1; next} f && $0=="---"{exit} f' "$skill")
  echo "$front" | grep -qx 'name: sprint' || fail "$skill: frontmatter needs 'name: sprint'"
  echo "$front" | grep -q '^description: Use when' || fail "$skill: description must start with 'Use when'"
  lines=$(wc -l < "$skill")
  [ "$lines" -lt 500 ] || fail "$skill: $lines lines (must be under 500)"
  for p in $(grep -oE '(references|templates)/[A-Za-z0-9_.-]+' "$skill" | sort -u); do
    [ -f "skills/sprint/$p" ] || fail "$skill mentions $p but skills/sprint/$p does not exist"
  done
  if [ -d "$refs" ]; then
    for f in "$refs"/*.md; do
      [ -e "$f" ] || continue
      grep -q "references/$(basename "$f")" "$skill" || fail "$f is not mentioned in $skill"
    done
  fi
fi

if [ ! -f LICENSE ]; then
  fail "LICENSE missing"
else
  grep -q 'MIT License' LICENSE || fail "LICENSE is not the MIT License"
  grep -q '<copyright holder>' LICENSE && warn "LICENSE: copyright holder is still <copyright holder>"
fi

[ "$fails" -eq 0 ]
