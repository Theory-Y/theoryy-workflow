---
name: commit
description: "Split unrelated working-tree changes into focused commits with short, effect-first commit messages. Trigger: /commit, 'commit this', or writing a git commit message."
trigger: /commit
---

# /commit

Write a commit message a busy teammate skims in one second: one line stating the **effect**, not the steps taken.

## Rules

- **One commit per concern.** Inspect the full working tree (`git status`, `git diff`, `git diff --cached`) first. Split unrelated changes into separate commits; keep changes serving one concern together. Test: would someone ever revert or cherry-pick one part without the other?
- **Subject line.** State what the change does for the repo, ~30–60 chars (soft target — clarity beats padding or mangling). Plain prose with **no `feat:`/`fix:` prefix**, capitalized first letter, no trailing period. Match surrounding log tense.
- **Body — skip by default.** Add 1–2 short lines only when the *why* is not obvious from the diff or subject (non-obvious trade-off, breaking effect). Never narrate editing steps.

## Calibration

- Good: `Split invoicing out of billing module` · `Refresh brand palette and lockup assets`
- Bad: `Updated files across assets, ran the build to verify, and committed changes`

## Method

1. Survey the full diff and group changes by concern.
2. Per group: stage it, write one effect-first subject (plus a 1–2 line why-body only if needed), and commit.
