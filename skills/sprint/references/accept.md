# Self-acceptance

Runs while `Phase: accepting`. The user checks the sprint's result and decides, story by story, what ships. Work happens on the release branch.

## 1. Present (one message)

- The sprint goal, and whether it's met.
- Each story: done / parked / reverted, and for done stories, how each criterion was verified (test name, or the `## Checks` line).
- Parked stories and why.
- `## For you to try at acceptance`: the exact steps for each item.
- How to run it: `git switch release/X.Y.Z`, then the commands or pages that show the new behaviour.

Then ask: for each done story, **accept**, **fix now**, or **reject**? **Stop and wait.**

## 2. Act on each decision

**Accept** → nothing to change.

**Fix now** (small, the user says what's wrong) → back through `references/build.md` steps 3–8 for that story on a new branch `S-XXX-<slug>-fix`, merged into the release branch the same way. Then present that story again.

**Reject** → on the release branch:
1. Find the story's merge commit: `git log --merges --first-parent --format='%H %s' release/X.Y.Z | grep 'S-XXX'` (all of them, if it was fixed).
2. `git revert -m 1 <merge>` for each, newest first. Run the full `test_command`; it must pass.
3. Story line → `- [~] S-XXX <Title> — reverted`.
4. Put the story back at the top of `BACKLOG.md` (full text from `## Story details`, `Status: ready`), adding `Notes: reverted at acceptance in sprint NN: <user's reason>`.
5. Log line. Commit `sprint NN: revert S-XXX`.

## 3. Finish

When every done story is accepted or reverted:
- If nothing is accepted, there is nothing to release, but the release branch still holds the reverts and the backlog changes. Ask for the go-ahead to fold it back without a version. On a yes: set `Phase: retro` with a log line `nothing accepted; folded back without a release` and commit, then `mode: local` → `git switch <base_branch> && git merge --no-ff release/X.Y.Z -m "Sprint NN: nothing released"`; `mode: pr` → push and open a PR into the base branch titled `Sprint NN: nothing released` for the user to merge. No tag, no changelog. Then continue with `references/retro.md` once it's on the base branch.
- Otherwise set `Phase: releasing`, log line, commit `sprint NN: accepted`, and continue with `references/release.md`.

## Don't

- Treat silence or "looks fine" about one story as accepting the others. Get a decision for each.
- Reset or rewrite the release branch to drop a story. Revert it.
- Merge anything into the base branch here.
