---
name: flow
description: "Adaptive workflow from idea to done: brainstorm, plan, review, and execute/delegate. Auto-detects stage or runs a single stage via /flow [brainstorm|plan|review]. Skip for trivial one-edit tasks."
trigger: /flow
---

# /flow

Take non-trivial work from cold idea to verified delivery: **brainstorm → plan → review → execute**. For a trivial, obvious edit, skip this skill and do it directly.

## Stage detection and gates

- Auto-detect where the work stands and **state the detected stage** before acting:
  - Fuzzy goal or competing approaches → `brainstorm`
  - Settled direction, no plan → `plan`
  - Drafted plan, not yet vetted → `review`
  - Approved plan → `execute`
- **Explicit stage overrides stop after their deliverable:** `/flow brainstorm`, `/flow plan`, or `/flow review` ends once that stage finishes. Never turn a planning or review request into execution.
- **User gates:** stop for user confirmation on (1) chosen direction after `brainstorm`, and (2) go/no-go after `review` before changing files.
- **Batches:** for several items at once, list each with its detected stage in one table. Move every item to its next gate in one pass: finish low-stakes items, stop the rest at their gate, and ask all gate questions in one reply. Keep one PR per independent change.

## Stages

### 1. Brainstorm
- Read the relevant code or context first so options are grounded in reality.
- State the underlying problem in one sentence, present 2–4 genuinely distinct directions (essence, strength, trade-off), and ask the 1–3 forking questions that decide between them. Stop for direction approval.

### 2. Plan
- Check open GitHub Issues or Projects (when available) so you do not duplicate or jump ahead of planned work.
- Write a concise plan: one-sentence goal, smallest checkable steps, dependencies (parallel vs sequential), risks/reversibility, and **runnable done-conditions** (commands + expected results wherever possible).
- Put the plan in the GitHub Issue, PR description, or chat — do not create tracking files the repo does not use.

### 3. Review
- Skip only for low-stakes plans: docs, read-only checks, or edits a single revert undoes. Otherwise invoke `/council` (or `/council heavy` for irreversible or high-blast-radius changes).
- Reconcile findings, amend the plan, and get explicit user go/no-go before executing.

### 4. Execute
- Small or tightly-coupled edits: execute directly.
- Independent, parallelizable units: delegate using the rules below.

## Delegation rules

- **When not to fan out.** Parallel subagents multiply token cost (~15×) and pay off only when units are independent. Use one worker — or do it yourself — when steps share tight context or edit the same code path.
- **Hands-on by default.** Delegate independent bulk work; do one-shot edits, architectural cores, and context-bound synthesis yourself. Switch to pure manager mode only when asked.
- **Self-contained briefs.** Subagents do not inherit your chat. Pass deliverable, constraints, file paths (not pasted contents), done-condition, and a return cap (~200 words unless specified). Pick the right model tier (standard/fast for routine work, frontier only for high-stakes complexity) and instruct subagents not to spawn further subagents.
- **Verify yourself.** Run runnable done-conditions and inspect `git diff` yourself; treat a subagent's report as a claim, not proof. Load-bearing work gets an independent adversarial check.
- **Finish cleanly.** Summarize what changed, what you verified, and any open items. Update the GitHub Issue or PR if one tracks the work, and commit via `/commit`.
