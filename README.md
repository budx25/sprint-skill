# sprint-skill

A Claude Code skill for running sprints when you work alone and Claude writes the code. You keep a backlog, Claude plans a small sprint from it, builds each story test-first, and stops for you at a few checkpoints: approving the plan, accepting the result, approving the release. Each sprint ends as a tagged version, followed by a short retro whose action items show up at the next planning.

Everything lives in markdown files and git in your project, so you can close the session and say "continue the sprint" tomorrow.

## Install

```
/plugin marketplace add <owner>/sprint-skill
/plugin install sprint@sprint-skill
```

## Using it

Talk to Claude normally in your project:

| You say | What happens |
|---|---|
| "set up sprints" | Checks git, detects your test command, writes `sprints/config.md` and `BACKLOG.md` after you confirm |
| "add to the backlog: CSV export" | Adds an idea with a new story ID |
| "groom the backlog" | Turns ideas into ready stories with acceptance criteria, asking you what it can't infer |
| "plan a sprint" | Proposes a goal, a version and up to 5 ready stories. Nothing is created until you approve |
| "continue the sprint" | Picks up wherever the sprint is: building, acceptance, release, retro |
| "where are we?" | Summarises the current sprint |

## How a sprint runs

```
main ─────────────────────────────────────────●  (you merge the release)
  └─ release/1.4.0 ──●────────●────────●─────┘
                     ↑        ↑        ↑
                  S-012-…  S-013-…  S-015-…     (one branch per story)
```

1. **Plan.** Claude proposes the sprint. When you approve, it creates `release/X.Y.Z` off `main` with the plan in `sprints/NN-<slug>/plan.md`.
2. **Build.** For each story: a branch, tests first, then code, a separate review pass over the diff, then a merge commit into the release branch. If a story is blocked, Claude parks it and asks you. If a story turns out bigger than planned, it proposes a split. It never adds stories mid-sprint.
3. **Accept.** Claude shows what was built and how each criterion was checked. You accept, ask for a fix, or reject each story. Rejected stories are reverted and go back to the backlog.
4. **Release.** Claude writes the changelog and bumps version files. In `pr` mode it opens a release PR for you to merge; in `local` mode it merges once you say go. Then it tags `vX.Y.Z`.
5. **Retro and close.** A short retro with one to three action items. Parked stories go back to the top of the backlog and merged branches are cleaned up.

`main` doesn't change until you accept the release. Claude never pushes, merges into `main`, pushes a tag or deploys without asking you in the current session.

## Acceptance criteria

Every criterion is tagged:

- `[auto]`: needs a passing test.
- `[manual]`: Claude checks it itself where it can (runs the command, requests the page) and records what it saw. Anything it can't check goes on a list for you to try at acceptance.

If the project has no tests, setup offers to add a minimal test setup. If you decline, every criterion is `[manual]`.

## Files in your project

```
BACKLOG.md                    ranked stories, top = next
sprints/config.md             settings (below)
sprints/01-calculator-basics/
  plan.md                     goal, version, stories and their state, checks, log
  retro.md
CHANGELOG.md
```

`sprints/config.md`:

```
story_cap: 5               # max stories per sprint
test_command: npm test     # empty = no automated tests
mode: pr                   # pr (GitHub remote + gh) or local
base_branch: main
deploy_command:            # empty = never deploy
```

A story looks like this:

```markdown
### S-012 Export report as CSV
Status: ready
Why: users want to open results in a spreadsheet
Acceptance:
- [ ] [manual] "Export CSV" button on the report page downloads a .csv
- [ ] [auto] Columns match the on-screen table, in order
```

## Requirements

- git.
- For `pr` mode: a GitHub remote and an authenticated `gh`. Without them the skill uses `local` mode with the same branches and local merges.

## Developing the skill

`scripts/validate.sh` checks the plugin structure. `tests/` holds scripted scenarios, each a throwaway git repo plus a simulated user. A fresh agent runs every scenario twice, first without the skill and then with it, and shell assertions check the resulting files and git history:

```
bash tests/run.sh 08-build              # prints the project dir and the agent prompt's path
# give the prompt to a fresh agent, then:
bash tests/run.sh --assert 08-build <dir>
```

`tests/RESULTS.md` records the latest results. `pr` mode needs a real GitHub repo and isn't covered by the automated scenarios.

## License

MIT. See [LICENSE](LICENSE).
