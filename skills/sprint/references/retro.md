# Retro

Runs while `Phase: retro` (the sprint is released; files are on the base branch). Short: a draft from the record, one question, one to three action items.

## 1. Draft from the record

From the sprint's `plan.md` (story lines and `## Log`):
- **Numbers:** planned, done, parked, reverted.
- **What slowed things down:** parked stories and why, splits, review findings, failing tests, fixes at acceptance.
- **What went well:** what moved without trouble.

## 2. Ask one open question

Show the draft and ask: "What would you change for next sprint?" Wait.

## 3. Agree on action items

Turn the user's answer and the draft into **one to three** concrete action items: specific enough that next planning can check whether they were applied (e.g. "every criterion gets an example input and output before planning", not "write better stories"). Ask for approval. Wait.

## 4. Write it

On the base branch, create `sprints/NN-<slug>/retro.md` from `templates/retro.md`. Commit `sprint NN: retro`.

Then continue with `references/close.md`.
