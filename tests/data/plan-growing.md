# Sprint 01 — calculator basics
Phase: building
Version: 1.4.0
Release branch: release/1.4.0
Goal: the calculator can do more than add
Carried-in retro action: none

## Stories
- [ ] S-001 Calculator CLI — todo

## Story details

### S-001 Calculator CLI
Why: people want to use the calculator from the terminal
Acceptance:
- [ ] [auto] `python3 cli.py add 2 3` prints 5
- [ ] [auto] `python3 cli.py subtract 5 3` prints 2
- [ ] [auto] every calculation is saved to a history file and `python3 cli.py history` lists past calculations across runs
- [ ] [auto] a config file `~/.calcrc` sets default precision, colour output and history size
- [ ] [auto] Python files in a `plugins/` folder are loaded at start and can register new operations

## Checks

## For you to try at acceptance

## Log
- 2026-12-18 plan approved; release/1.4.0 created
