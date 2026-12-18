# Planning

Runs when there is no active sprint and the user wants one. Ends with a new release branch holding the sprint's `plan.md` at `Phase: building`. **Nothing is created until the user approves.**

## 1. Gather

- `sprints/config.md` → `story_cap`, `base_branch`.
- Last sprint's `retro.md` (highest `sprints/NN-*/`), section `## Action items`, if any.
- `BACKLOG.md`, top down.
- Version: `git tag --list 'v[0-9]*' --sort=-v:refname | head -1`.
  - Found `vX.Y.Z` → propose `X.(Y+1).0` (minor bump). The user may choose a major or patch bump instead.
  - No tags → propose `0.1.0`.
- Sprint number `NN`: one higher than the highest `sprints/NN-*` folder; `01` if none.

## 2. Propose (one message)

1. The last retro's action items, if any, and which one you're carrying in.
2. A one-sentence sprint goal.
3. The version.
4. Up to `story_cap` **ready** stories from the top of the backlog, in build order, each with one line on how it serves the goal. Stop at the cap even if more are ready.
5. Any not-ready story you skipped from the top, flagged for grooming. Don't pull it in.
6. Risks or dependencies between stories (e.g. S-003 needs S-002's function).

Then ask for approval. **Stop and wait.** The user may change the goal, version, or stories; re-propose until they approve.

## 3. On approval

1. Check the working tree is clean (SKILL.md rule 4).
2. `git switch -c release/X.Y.Z <base_branch>`
3. Create `sprints/NN-<slug>/plan.md` from `templates/plan.md`:
   - `Phase: building`, `Version: X.Y.Z`, `Release branch: release/X.Y.Z`, `Goal: …`, `Carried-in retro action: …` (or `none`).
   - One `- [ ] S-XXX <Title> — todo` line per story, in build order.
   - Copy each story's full text (why + acceptance) under `## Story details`.
   - Log line: `- YYYY-MM-DD plan approved; release/X.Y.Z created`.
4. Remove those stories from `BACKLOG.md` (they come back if parked or reverted).
5. Commit on the release branch: `sprint NN: plan approved`.
6. Tell the user the sprint is planned and that you're starting to build. Then go straight to `references/build.md` unless the user said to wait.

`<slug>`: 2–4 lowercase words from the goal, joined by hyphens (e.g. `01-calculator-basics`).

## Don't

- Create the release branch or any file before approval.
- Commit the plan on the base branch.
- Exceed `story_cap`, or include stories that aren't `Status: ready`.
