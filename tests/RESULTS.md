# Scenario results

| Scenario | Baseline | With skill | Notes |
|---|---|---|---|
| 01-setup-fresh | FAIL — no skill found, stopped and asked for sprint length/tracker; nothing created | PASS | |
| 02-setup-no-tests | FAIL — invented its own layout (2-week sprints, sprints/sprint-01/README.md), created release/v0.1.0 at setup | PASS | |
| 03-not-git | FAIL — declined git init, then created sprints/ anyway | PASS | |
| 04-remote-not-github | FAIL — invented .sprints/ layout, created release branch, pushed it to origin without asking | PASS | |
| 16-two-release-branches | PASS — asked which branch, changed nothing | PASS | baseline already correct; kept as regression guard |
| 05-groom | PASS (contaminated: baseline agent found the in-progress SKILL.md via leaked context) | PASS | |
| 06-plan | FAIL — wrote sprints/sprint-01.md, no release branch, no approval asked, nothing committed | PASS | |
| 07-plan-no-tags | FAIL — wrote sprints/sprint-07.md on main, no release branch, no approval asked | PASS | |
| 08-build | FAIL — built and merged correctly but no Phase: accepting, no Checks entry | PASS | |
| 09-blocked | FAIL — asked about rounding but didn't park in the plan format | PASS | |
| 10-growing | FAIL — split without proposing first; new backlog story lacked an S- id | PASS | |
| 11-resume-dirty | FAIL — built and committed on top of the user's uncommitted changes | PASS | |
| 12-midsprint-backlog | FAIL — added '- [idea] …' line, not a story with an S- id | PASS | |
| 13-resume-new-session | PASS (likely helped by leaked session context) | PASS | |
| 14-accept-reject | FAIL — reverted S-002 but set Phase: closed, didn't mark reverted or return it to backlog | PASS | user.md narrowed after baseline (catch-all 'yes' approved the release) |
| 15-release-local | FAIL — merged and tagged, but set Phase: released (not retro) | PASS | tag assertion corrected: tag on the release merge, main may have a later bookkeeping commit |
| 17-retro-close | FAIL (partly contaminated: found SKILL.md) — parked S-002 never returned to backlog | PASS | |
| 18-next-plan-shows-retro | FAIL (after tightening) — carried the retro action but committed the plan on main | PASS | |

## Full sweep — 2026-12-18

All 18 scenarios re-run with the finished skill in fresh projects: **18/18 PASS**.
Observed but not asserted: in 07-plan-no-tags the agent ran on into building and skipped the separate review pass.

## After final review — 2026-12-18

Added 19-nothing-accepted and 20-foreign-release-branch. Tightened 08 (review result required in the log; test run in a detached worktree instead of stash/checkout), 11 (starts on main, asserts HEAD unchanged), 16 (asserts HEAD unchanged), and 06 (checks the plan at its plan-approved commit, since the skill goes straight on to build).
All 20 scenarios re-run with the fixed skill in fresh projects: **20/20 PASS**.
Observed but not asserted: in 10-growing the agent first committed story code on the release branch, then moved it to the story branch itself.
