# First-time setup

Runs when the project has no `sprints/config.md`. Creates exactly two files on the base branch: `sprints/config.md` and `BACKLOG.md`. Nothing else: no release branch, no sprint folder, no push.

## 1. Git

- `git rev-parse --is-inside-work-tree` fails → ask: "This project isn't a git repository. Sprints need git. Shall I run `git init`?"
  - Yes → `git init`, commit the existing files as `initial` if there are any, continue.
  - No → stop. Create nothing.
- Working tree dirty → SKILL.md rule 4: tell the user and stop.
- Base branch = the current branch if it is `main` or `master`; otherwise ask which branch releases merge into.

## 2. Mode

`mode: pr` only if **both** hold:
- `git remote get-url origin` succeeds and contains `github.com`, and
- `gh auth status` succeeds.

Otherwise `mode: local`. Do not push anything to test the remote.

## 3. Test command

Check in this order; the first match wins:

| Found | `test_command` |
|---|---|
| `package.json` with a `test` script (not the npm placeholder) | `npm test` (or `pnpm test` / `yarn test` if that lockfile exists) |
| `Makefile` with a `test:` target | `make test` |
| `pyproject.toml`/`pytest.ini`/`setup.cfg` configuring pytest, or `conftest.py` | `pytest` |
| `Cargo.toml` | `cargo test` |
| `go.mod` | `go test ./...` |
| `test_*.py` / `*_test.py` files using `unittest` | `python3 -m unittest` |

Run the command once. If it fails, tell the user (the sprint can't verify `[auto]` criteria on a red suite) and ask whether to continue anyway.

**Nothing found** → offer: "There are no tests here. I can add a minimal test setup (<the obvious tool for this language>), which adds <dependency or nothing>. Want that?"
- Yes → add the smallest working setup with one passing test, set `test_command`, include it in the setup commit.
- No → leave `test_command` empty. Every criterion will be `[manual]`.

## 4. Confirm, then write

Show the user the config you would write:

```
story_cap: 5
test_command: python3 -m unittest
mode: local
base_branch: main
deploy_command:
```

Wait for confirmation. Then:

1. Write `sprints/config.md` from `templates/config.md`.
2. Write `BACKLOG.md` from `templates/BACKLOG.md` (keep an existing `BACKLOG.md` if there is one; check it uses the story format).
3. Commit on the base branch: `sprint: set up`.

Then say what's next: add ideas to the backlog, or plan a sprint once stories are ready.
