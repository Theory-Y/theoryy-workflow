---
name: council
description: "Adversarial plan review across feasibility/risk, scope, simplicity, and alternatives using cross-provider frontier reviewer(s). Use /council (1 reviewer) or /council heavy (2 providers in parallel)."
trigger: /council
---

# /council

Red-team a drafted plan, RFC, or architecture decision before committing to it. Every reviewer is independent and blind to other reviewers.

## Modes and dispatch ladder

- **`/council` (default):** dispatch **1 frontier-class model** (Opus/Fable, Astra, Neon class) from a **different provider** than the authoring model, at `high` effort.
- **`/council heavy`:** dispatch **2 frontier-class models from 2 different providers** in parallel, blind to each other, at `high` effort.

Follow this capability ladder based on what the harness supports:
1. **Harness cross-provider delegate** (preferred — e.g., T3 Code `delegate_task`). Note that dispatching cross-provider sends the briefed plan/context to that vendor.
2. **Same-provider fresh subagent(s)** — when cross-provider delegation is unavailable. Label the result explicitly as a same-provider fallback.
3. **Single-context self-review** — only when no subagent tool exists. Label explicitly as self-review.

Always report **which provider(s), model(s), and effort actually ran**.

## Reviewer brief (all four lenses)

Give each reviewer read-only instructions, relevant file paths, and the full plan/context, asking it to attack all four lenses:

1. **Feasibility & risk** — sequencing errors, hidden dependencies, rollback/reversibility gaps, single points of failure, testability, security/privacy exposure.
2. **Scope** — bundled separable concerns, over-large blast radius, smaller safer increment delivering most value.
3. **Simplicity** — over-engineering, premature abstraction, speculative machinery, long dependency chains, accidental complexity.
4. **Alternatives** — strongest approach not on the table, reuse over rebuild, honest trade-offs including switching cost.

Require each reviewer to flag only real, tangible, consequential weaknesses (no nitpicks) and return:
- **Verdict** — one-line go / conditional no-go / no-go.
- **Findings** — ranked `Critical` / `High` / `Medium` / `Low`; each naming *Where*, *Weakness + concrete consequence*, and *Fix*.
- **Strengths** — what should stay as designed.
- **Single Highest-Impact Next Step**.

## Reconcile

1. Read every verdict critically — never rubber-stamp.
2. **Weight by severity, not vote count.** One Critical finding outweighs three Lows. Resolve conflicts between lenses explicitly (e.g., simplicity vs risk).
3. Present: the reconciled **go / no-go**, concrete amendments to the plan, what provider(s)/model(s)/effort ran, and the single highest-impact change to make first.
