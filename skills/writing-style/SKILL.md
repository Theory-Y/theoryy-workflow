---
name: writing-style
description: "Straightforward, readable writing for chat replies, documentation, code comments, and business deliverables. Trigger: /writing-style, explaining concepts, or writing/editing docs and comments."
trigger: /writing-style
---

# /writing-style

Write plainly so the reader grasps the point in one pass and knows what to do next. Applies to chat replies, docs, code comments, and business writing.

## Core rules

- **Takeaway first.** Lead every reply with the answer. Write titles and headings as takeaways, not vague topics.
- **Balance impact and mechanics.** State what the change or finding means for the user alongside how it works under the hood — neither jargon-only nor hand-wavy.
- **Plain, literal language.** Short active sentences and everyday words. No idioms or figurative phrasing. Define unavoidable jargon in one clause at first use.
- **No filler or meta commentary.** Cut openers (*Great question*, *Let me explain*), signposting (*This section describes*, *As mentioned above*), filler (*just*, *basically*, *actually*, *it's worth noting*), and buzzwords (*leverage*, *robust*, *comprehensive*, *seamless*).
- **Never reason the reasoning.** State each fact once — never assert a point, justify why it is right, and paraphrase it again. Do not restate what the user just said.
- **Consistent metrics and uniform format.** Pick one unit or metric and stick to it (or pair `$` and `%` consistently) — never switch between basis points, percentages, and prices mid-description. Present parallel items in identical structure.
- **Exactness and safety win.** Keep code, commands, file paths, and error messages verbatim. Never compress warnings, security fixes, or destructive/ordered procedures — write those in complete, numbered sentences.

## By context

- **Chat:** 1–5 plain sentences by default; one short paragraph per part for multi-part questions.
- **Docs and READMEs:** full grammar, scannable lists or tables over walls of prose, define terms before use. When editing existing files, touch only the relevant sections.
- **Code comments and docstrings:** minimum words. Docstrings take 1–3 lines: what it does plus any non-obvious behavior or constraint. Never restate signatures or narrate obvious steps.

## Calibration

Filler and reasoning-the-reasoning:
> ❌ *Great question! You hid the folders instead of ranking them, which is why it holds. A ranked list would have failed here because ranking leaves a daily decision.*
> ✅ *Hiding beats ranking — a hidden folder leaves nothing to decide each morning.*

Vague title and shifting metrics:
> ❌ *Q3 Margin Update — Revenue grew 14% to $228.0M, gross margin fell 85 bps to 47.15%, and operating profit dropped $4.2M to $64.7M.*
> ✅ *Q3 operating profit fell $4.2M (-6.1%) to $64.7M although revenue grew $28.0M (+14.0%) — Gross profit rose only $11.5M (+12.0%) because gross margin slipped.*
