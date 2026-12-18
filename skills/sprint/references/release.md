# Release

Runs while `Phase: releasing`. Turns the release branch into version `X.Y.Z` on the base branch.

**Resuming:** if `## Log` already has `release PR opened`, go straight to `mode: pr` step 4. If it has `Release X.Y.Z committed`, skip section 1. **Every step that touches the base branch, a remote, or a deployment needs the user's go-ahead in this session.**

## 1. Prepare (on the release branch)

1. **Changelog.** Add to the top of `CHANGELOG.md` (create it with a `# Changelog` heading if missing):

   ```markdown
   ## X.Y.Z — YYYY-MM-DD
   - S-012 Export report as CSV
   - S-013 Filter report by date range
   ```

   Accepted stories only, by ID and title. Don't list parked or reverted ones.

2. **Version files.** If the project declares its version (`package.json` `version`, `pyproject.toml` `[project] version`, `Cargo.toml` `[package] version`, a `VERSION` file, `__version__` in the package), set it to `X.Y.Z`. If it declares none, only the changelog changes.

3. Show the user the changelog entry and the version changes. **Ask for approval and wait.**

4. On approval: run the full `test_command` (must pass), add the log line `- YYYY-MM-DD Release X.Y.Z committed`, commit `Release X.Y.Z`.

## 2. Land it on the base branch

### `mode: local`

1. Ask: "Merge release/X.Y.Z into <base_branch> and tag vX.Y.Z?" **Wait for the go-ahead.**
2. `git switch <base_branch> && git merge --no-ff release/X.Y.Z -m "Release X.Y.Z"`
3. `git tag vX.Y.Z`
4. Run the full `test_command` on the base branch.
5. Set `Phase: retro` in the sprint's `plan.md` (now on the base branch), log line, commit `sprint NN: released X.Y.Z`.

### `mode: pr`

1. Ask for the go-ahead to push the release branch and open the release PR. **Wait.**
2. `git push -u origin release/X.Y.Z`, then `gh pr create --base <base_branch> --head release/X.Y.Z --title "Release X.Y.Z" --body "<changelog entry>"`.
3. On the release branch add the log line `- YYYY-MM-DD release PR opened: <url>`, commit, and push it to the PR branch. Tell the user: **the release PR is theirs to merge** (with a merge commit, so the history stays revertible). Give the PR link. Stop.
4. On the next "continue the sprint": check `gh pr view release/X.Y.Z --json state`.
   - Not merged → say so and stop.
   - Merged → `git switch <base_branch> && git pull --ff-only`, `git tag vX.Y.Z` on the merge commit, ask for the go-ahead to push the tag, `git push origin vX.Y.Z`. Then set `Phase: retro` in `plan.md`, log line, commit `sprint NN: released X.Y.Z` locally. **Don't push the base branch** (SKILL.md rule 5).
   - Merged with squash (no merge commit, so `release/X.Y.Z` still shows as unmerged) → tag the squash commit, and delete the local release branch with the user's go-ahead at close-out using `git branch -D`, saying why.

## 3. Deploy (only if `deploy_command` is set)

Ask: "Deploy X.Y.Z with `<deploy_command>`?" Run it only on a yes. Log the result in `plan.md`.

Then continue with `references/retro.md`.

## Don't

- Merge into the base branch, push, push a tag, or deploy without asking in this session.
- Merge the release PR yourself in `pr` mode.
- Tag the release branch before it's merged; the tag goes on the base branch.
