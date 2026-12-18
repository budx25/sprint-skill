# Backlog grooming

Works on `BACKLOG.md` only. Allowed at any time, including mid-sprint. Never edits `plan.md` or changes the running sprint.

**Where to commit:** if a sprint is active, check out its release branch first and commit there. Otherwise commit on the base branch.

## Capture

When the user mentions something to do ("add to the backlog: …"):

1. New ID: one higher than the highest `S-NNN` in `BACKLOG.md` and every `sprints/*/plan.md`.
2. Add it at the position the user implies (default: bottom) as:

```markdown
### S-007 Export results to JSON
Status: idea
```

3. Commit: `backlog: add S-007`. Done. Don't groom it unless asked.

## Groom: make ideas ready

For each `idea` (top first), or the ones the user names:

1. **Why:** one line on who wants it and why. Ask only if you can't infer it.
2. **Acceptance criteria:** specific, checkable statements of behaviour. Ask the user for whatever the criteria can't be written without (values, messages, edge cases). Don't invent product decisions.
3. **Tag every criterion:**
   - `[auto]`: a test can check it. Prefer this whenever it's possible.
   - `[manual]`: someone has to look (visual result, real device, external service).
   - If `test_command` is empty, every criterion is `[manual]`.
4. **Size:** if it couldn't be built in one sitting, split it into stories that each deliver something on their own; each gets a new ID.
5. Set `Status: ready` once it has a why, at least one criterion, and every criterion is tagged.

## Rank

Propose an order (top = next) with one line of reasoning for anything you moved. The user adjusts. Then write the file and commit: `backlog: groom`.

## Example

Before:

```markdown
### S-002 Nicer errors
Status: idea
```

After (user said: "raise ValueError('not a number') for non-numeric input"):

```markdown
### S-002 Nicer errors
Status: ready
Why: confusing TypeErrors when users pass text
Acceptance:
- [ ] [auto] add("a", 1) raises ValueError with message "not a number"
- [ ] [auto] subtract(1, "b") raises ValueError with message "not a number"
```
