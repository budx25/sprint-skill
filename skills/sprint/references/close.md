# Close-out

Runs after the retro. Leaves a clean starting point for the next sprint. Everything happens on the base branch.

1. **Carry over.** Every story still `parked` in `plan.md` goes back to the **top** of `BACKLOG.md`, in plan order, above everything else: full text from `## Story details`, `Status: ready` (or `idea` if it was parked for a missing decision), plus `Notes: parked in sprint NN: <reason>`. Reverted stories are already there from acceptance; leave them.

2. **Close the plan.** Set `Phase: closed`, add a log line. Commit `sprint NN: closed` (one commit with the backlog change).

3. **Clean up branches.** Ask once: "Delete the merged local branches (release/X.Y.Z and the story branches)?" On a yes:
   - `git branch -d release/X.Y.Z` and `git branch -d S-…` for each story branch of this sprint. Use `-d`, never `-D`: if git refuses, the branch isn't merged; leave it and say so. (Only exception: a release PR the user squash-merged, see `references/release.md`.)
   - Remote branches: only in `mode: pr`, only on a separate go-ahead.

4. Tell the user the sprint is closed, what carried over, and offer to plan the next sprint. The next planning will show this retro's action items.
