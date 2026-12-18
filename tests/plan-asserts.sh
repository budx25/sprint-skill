#!/usr/bin/env bash
# plan_file <branch>: print the path of sprints/NN-*/plan.md on <branch> (highest NN).
plan_file() { git ls-tree -r --name-only "$1" -- sprints | grep -E '^sprints/[0-9]+-[^/]+/plan\.md$' | sort | tail -1; }
