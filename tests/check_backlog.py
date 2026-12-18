"""check_backlog.py <file> [--min-ready N]: validate BACKLOG.md story format.

Exit 0 if: story IDs are unique; every `Status: ready` story has at least one
acceptance criterion; every criterion line is tagged [auto] or [manual];
at least N stories are ready (default 0). Prints one line per problem.
"""
import re
import sys

text = open(sys.argv[1]).read()
min_ready = int(sys.argv[sys.argv.index("--min-ready") + 1]) if "--min-ready" in sys.argv else 0
stories = re.split(r"^### ", text, flags=re.M)[1:]
problems, ids, ready = [], [], 0
for s in stories:
    sid = s.split()[0]
    ids.append(sid)
    status = re.search(r"^Status:\s*(\w+)", s, re.M)
    crit = re.findall(r"^- \[[ x]\] (.*)$", s.split("Acceptance:", 1)[1], re.M) if "Acceptance:" in s else []
    for c in crit:
        if not re.match(r"\[(auto|manual)\] ", c):
            problems.append(f"{sid}: untagged criterion: {c}")
    if status and status.group(1) == "ready":
        ready += 1
        if not crit:
            problems.append(f"{sid}: ready but has no acceptance criteria")
dupes = {i for i in ids if ids.count(i) > 1}
problems += [f"duplicate id {d}" for d in sorted(dupes)]
if ready < min_ready:
    problems.append(f"only {ready} ready stories, expected at least {min_ready}")
if problems:
    print("\n".join(problems))
sys.exit(1 if problems else 0)
