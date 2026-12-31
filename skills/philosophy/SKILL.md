---
name: philosophy
description: "Design judgment for what gets built and how it is structured across code, docs, folders, config, and workflows. Apply before designing, adding, or refactoring anything."
trigger: /philosophy
---

# /philosophy

Governs what gets built and how it is structured. Applies to code, docs, folder layout, skills, config, and workflows.

## Rules

1. **Readable over clever.** Follow any file top-to-bottom without jumping through indirection. Name things for what they do; pick the boring, obvious solution.
2. **Structure sized to the problem.** Flat and concrete for simple jobs; split by responsibility for complex ones so no single piece owns everything. Add a layer only for real duplication (three copies, not two) or parts that change for different reasons.
3. **Short dependency chains.** Minimize libraries, moving parts, and prerequisite steps — every link in the chain is a point of failure.
4. **Zero speculative machinery.** No flags, abstractions, hooks, options, or folders "for later." Ship the smallest diff that cleanly solves today's need.
5. **Re-read, reuse, delete first.** Read the touched surface before changing it. Reuse existing patterns instead of inventing a second way. Prefer deleting or replacing a broken path over layering a workaround alongside it.
6. **Fix root causes, not symptoms.** No silent fallbacks, swallowed errors, or band-aid patches. Fail loudly when assumptions break; intentional fallbacks must report visibly.
7. **Measure before optimizing.** Confirm a real bottleneck before adding complexity for speed or scale.
8. **Finish before expanding.** Fix broken checks, known bugs, or half-finished work in the touched area that directly affects the task before layering new features, unless the user explicitly waives it.
9. **Stay in bounds.** Report unrelated defects instead of detouring; no drive-by refactors outside the task.

## What failure looks like

| Area | Over-engineered | Dumping ground |
|---|---|---|
| Code | Wrapper on wrapper; single-use interface or factory | God object; shared mutable state everywhere |
| Docs | Doc pointing to doc; section per sentence | One README mixing design, history, and how-to |
| Folders | Nesting with one item per level | Flat dump of unrelated files |
| Skills & config | Single-value option; skill wrapping one skill | One skill or config owning unrelated concerns |
