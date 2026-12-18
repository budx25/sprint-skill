# Build

Runs while `Phase: building`. Works through every `todo` story in order without checking in between stories. Stops only when blocked, when a story grows, or when nothing is left `todo`.

**Before starting:** working tree clean (SKILL.md rule 4), release branch checked out, `plan.md` read. Stories marked `in progress` from an interrupted session: inspect their branch, keep what's sound, and finish them first.

## Per story

1. **Read the story** under `## Story details`. If a criterion can't be built without a decision only the user can make (a value, a rule, a behaviour the project doesn't define), ask once. If the answer doesn't settle it, **park** the story (below) and move to the next one. Don't guess.

2. **Mark it started** on the release branch: change its line to `— in progress (branch S-XXX-<slug>)`, commit `sprint NN: start S-XXX`.

3. **Branch:** `git switch -c S-XXX-<slug> release/X.Y.Z`

4. **Build test-first.** For each `[auto]` criterion write a failing test, watch it fail, then write the code that makes it pass. Run the full `test_command`; it must pass. Commit on the story branch: `S-XXX: <what changed>`. **Do not touch `plan.md` or `BACKLOG.md` here.**

5. **Check each `[manual]` criterion yourself** where you can: run the command, script, or request it describes, and note exactly what you saw. If you can't check it (needs a browser, device, or human judgement), note it for the user. Keep these notes until step 8.

6. **Review pass.** Read the full diff (`git diff release/X.Y.Z...HEAD`) fresh, against the story's criteria:
   - every criterion is implemented and covered;
   - no bugs in edge cases the criteria imply;
   - nothing unrelated changed.

   If a subagent tool is available, give a fresh subagent the story text and the diff and ask for exactly that list. Otherwise do it yourself as a separate step after writing the code. Fix what it finds, re-run the tests, commit.

7. **Integrate** into the release branch:
   - `mode: local` → `git switch release/X.Y.Z && git merge --no-ff S-XXX-<slug> -m "Merge S-XXX: <title>"`
   - `mode: pr` → if `origin/release/X.Y.Z` doesn't exist yet, push the release branch first (`git push -u origin release/X.Y.Z`); then push the story branch. The first push this session needs the user's go-ahead. Then `gh pr create --base release/X.Y.Z --head S-XXX-<slug> --title "S-XXX: <title>"`, then `gh pr merge --merge`, then `git switch release/X.Y.Z && git pull --ff-only`.

8. **Record it** on the release branch, in one commit `sprint NN: S-XXX done`:
   - story line → `- [x] S-XXX <Title> — done (merged)`;
   - under `## Checks`: one line per `[manual]` criterion you checked, `- S-XXX [manual] <criterion> — checked: <what you saw>`;
   - under `## For you to try at acceptance`: one line per `[manual]` criterion you couldn't check, `- S-XXX: <what to do and what to expect>`;
   - under `## Log`: `- YYYY-MM-DD S-XXX done; review: <what the review pass found and fixed, or "nothing found">`. This line is required: a story without a review result in the log is not done.

Then the next `todo` story.

## Parking a story

If you already started the story branch, commit whatever is there on it first (`S-XXX: wip, parked`) so the release branch checkout stays clean; never stash, discard, or carry that work over. Then, on the release branch, one commit `sprint NN: park S-XXX`:
- story line → `- [~] S-XXX <Title> — parked: <reason in a few words>`
- log line with the question you asked and the date.

Tell the user what's parked and why, then continue with the next story that doesn't depend on it. A story that depends on a parked one is parked too.

## A story that grows

If, once you look at the code, a story is clearly bigger than one sitting, or its criteria are really several features, **stop before building it** and propose a split:
- the part that stays in this sprint (the smallest piece that delivers value on its own), and
- the rest, as a new backlog story.

Wait for the user's answer. Then, on the release branch:
- edit the story's criteria under `## Story details` to the part that stays;
- add the rest to `BACKLOG.md` as a new story with a new `S-NNN` ID (`references/backlog.md`), `Status: idea` or `ready` as appropriate, with `Notes: split from S-XXX in sprint NN`;
- commit `sprint NN: split S-XXX`, then build the part that stays.

Never build the extra part "while you're there".

## When nothing is left `todo`

1. On the release branch run the full `test_command`. It must pass; if it doesn't, fix it on a new branch the same way.
2. Set `Phase: accepting`, add a log line, commit `sprint NN: build complete`.
3. Continue with `references/accept.md`.

## Don't

- Edit `plan.md` or `BACKLOG.md` on a story branch.
- Squash-merge, rebase the release branch, or merge into the base branch.
- Pull in a story that wasn't in the plan, or build beyond a story's criteria.
- Mark a story done with a failing test or an unchecked, unlisted `[manual]` criterion.
- Check in with the user between stories when nothing is blocking.
