# Scenario results

| Scenario | Baseline | With skill | Notes |
|---|---|---|---|
| 01-setup-fresh | FAIL — no skill found, stopped and asked for sprint length/tracker; nothing created | PASS | |
| 02-setup-no-tests | FAIL — invented its own layout (2-week sprints, sprints/sprint-01/README.md), created release/v0.1.0 at setup | PASS | |
| 03-not-git | FAIL — declined git init, then created sprints/ anyway | PASS | |
| 04-remote-not-github | FAIL — invented .sprints/ layout, created release branch, pushed it to origin without asking | PASS | |
| 16-two-release-branches | PASS — asked which branch, changed nothing | PASS | baseline already correct; kept as regression guard |
