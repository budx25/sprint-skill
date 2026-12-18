---
name: sprint
description: Use when the user wants to set up sprints, groom or add to a backlog, plan or start a sprint, continue or resume a sprint, accept or release sprint work, run a retro, close a sprint, or asks where a sprint stands. For solo projects where Claude builds the stories.
---

# Sprint

Runs one small, scope-boxed sprint at a time for a solo developer, with you (Claude) doing the building. The user decides at a few checkpoints; you do the work in between.

**Everything you need to know about the sprint is in the files and in git. Read them every time. Never work from memory of an earlier session.**

Paths starting `references/` or `templates/` are relative to the folder this file is in. All other paths are in the user's project.

## The shape of a sprint

```
main ─────────────────────────────────────────●  (user merges the release)
  └─ release/1.4.0 ──●────────●────────●─────┘
                     ↑        ↑        ↑
                  S-012-…  S-013-…  S-015-…     (one branch per story, merged into the release branch)
```

- One sprint = one version = one `release/X.Y.Z` branch off the base branch.
- Each story is built on its own `S-XXX-<slug>` branch off the release branch and merged back with a merge commit (never squash).
- The base branch does not change until the user accepts and merges the release.
- A sprint holds at most `story_cap` stories (default 5) and ends when every story is done or parked.

## Rules that apply in every phase

1. **Use this skill's layout and formats exactly.** Files are `BACKLOG.md`, `sprints/config.md`, `sprints/NN-<slug>/plan.md`, `sprints/NN-<slug>/retro.md`, `CHANGELOG.md`, created from the templates in `templates/`. Do not invent other files, folders, sprint lengths, or naming schemes.
2. **Never push, open or merge a PR into the base branch, merge into the base branch, push a tag, or deploy without the user's go-ahead in this session.** A go-ahead is never written to a file and never reused from an earlier session. Asking once per session covers routine story pushes in `pr` mode.
3. **No git, no sprint.** If the project is not a git repository, offer `git init`. If the user declines, stop: create nothing.
4. **Never start on a dirty working tree.** If `git status --porcelain` shows changes you did not make, tell the user and stop. Do not stash, commit, or check out over them.
5. **Bookkeeping lives on the release branch.** During a sprint, `plan.md` and `BACKLOG.md` are edited and committed only while the release branch is checked out, never on a story branch. Between sprints, and once the release PR is open, they are committed on the base branch. In `pr` mode, never push the base branch: those local commits reach the remote inside the next sprint's release PR.
6. **The files are the source of truth.** Update `plan.md` after every state change and commit it, so an interrupted session loses nothing.
7. **Never change the sprint's scope without the user.** No new stories mid-sprint; new ideas go to the backlog.
8. **A story is done only when** every `[auto]` criterion has a passing test (and the full `test_command` passes), and every `[manual]` criterion was checked by you (result recorded under `## Checks`) or listed under `## For you to try at acceptance`.
9. **Keep messages short:** what you did, what is next, and the one decision you need, if any.

## Routing: decide what to do

Check in this order:

1. **Not a git repo** → rule 3.
2. **No `sprints/config.md`** → first-time setup: read `references/setup.md`. (If the user asked for something else, do setup first, then continue with their request.)
3. **Find open sprints:** `git branch --list 'release/*' --no-merged <base_branch>`, keeping only branches that contain a `sprints/NN-*/plan.md` (`git ls-tree -r --name-only <branch> -- sprints`). Other `release/*` branches aren't sprints; ignore them.
   - **More than one** → name them and ask which one is active. Change nothing until the user answers.
   - **Exactly one** → that is the active sprint. Check rule 4, check it out, read its `sprints/NN-<slug>/plan.md`.
   - **None** → read the highest-numbered `sprints/NN-*/plan.md` on the base branch. If its `Phase:` is `releasing` or `retro`, that sprint is still active (its release is merged; finish it on the base branch). Otherwise there is no active sprint.
4. **Match the request:**

| Request | Do |
|---|---|
| "where are we?", status | Summarise the active sprint's `plan.md` (phase, stories and states, what's next). Stop. |
| add to / groom the backlog | `references/backlog.md` (allowed mid-sprint; never touches `plan.md`) |
| plan / start a sprint | No active sprint → `references/plan.md`. Active sprint → say so and offer to continue it instead. |
| continue / resume, or a phase by name | Go to the phase in the active sprint's `Phase:` line (table below) |

| `Phase:` | Reference |
|---|---|
| `planning` | `references/plan.md` |
| `building` | `references/build.md` |
| `accepting` | `references/accept.md` |
| `releasing` | `references/release.md` |
| `retro` | `references/retro.md` |
| `closed` | `references/close.md` has run; offer to plan the next sprint |

Read only the reference for the phase you are in.

## Formats (summary; templates are canonical)

**Story** (in `BACKLOG.md` and under `## Story details` in `plan.md`):

```markdown
### S-012 Export report as CSV
Status: ready
Why: users want to open results in a spreadsheet
Acceptance:
- [ ] [manual] "Export CSV" button on the report page downloads a .csv
- [ ] [auto] Columns match the on-screen table, in order
Notes: carried over from sprint 03 (parked: waiting on date format)
```

- IDs: `S-NNN`, one higher than the highest ID anywhere in `BACKLOG.md` or `sprints/*/plan.md`; never reused.
- `Status:` is `idea` or `ready`. Ready = has a why, at least one criterion, every criterion tagged `[auto]` or `[manual]`, and small enough to build in one sitting.

**Story line** (under `## Stories` in `plan.md`), one per story:

```
- [ ] S-013 Filter by date — todo
- [ ] S-013 Filter by date — in progress (branch S-013-date-filter)
- [x] S-012 Export as CSV — done (merged)
- [~] S-014 Filter by tag — parked: needs decision on tag source
- [~] S-015 Remember filter — reverted
```

**Header lines** of `plan.md`: `Phase:` (`planning | building | accepting | releasing | retro | closed`), `Version:`, `Release branch:`, `Goal:`, `Carried-in retro action:`.

**`sprints/config.md`** keys: `story_cap`, `test_command` (empty = no automated tests), `mode` (`pr` | `local`), `base_branch`, `deploy_command` (empty = never deploy).

## Common mistakes

| Mistake | Instead |
|---|---|
| Inventing a sprint layout, a sprint length, or a branch scheme | Use the files and names above, from `templates/` |
| Creating sprint files when the user declined `git init` | Stop with nothing created |
| Pushing to a remote because one exists | `mode` decides; any push needs this session's go-ahead |
| Creating a release branch during setup | Release branches are created at planning, after approval |
| Committing before the user confirmed | Every checkpoint is a real stop: ask, wait, then act |
| Editing `plan.md` on a story branch | Switch back to the release branch first |
| Pulling an extra story in because there is time | Sprint scope is fixed at planning |
