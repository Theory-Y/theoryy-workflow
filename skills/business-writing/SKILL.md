---
name: business-writing
description: "Shapes business documents (emails, memos, reports, one-pagers) and runs a whole-document consistency check on numbers, tables, terms, and titles before delivery. Trigger: /business-writing, or writing a business document for someone to read or act on."
trigger: /business-writing
---

# /business-writing

Make a business document easy to follow, not only correct. `/writing-style` sets the sentence rules; this skill adds the document shape and a consistency check on the finished draft.

## Shapes

| Document | Order |
|---|---|
| Email | Ask or answer in the first line → the 2–3 facts that support it → next step with owner and date. |
| Memo | Title that states the conclusion → one-paragraph summary → supporting sections, one point each → risks → decision or next step. |
| Report / one-pager | Conclusion and the numbers behind it → one section per supporting point → table of key figures → appendix for method and detail. |

Each section heading states that section's point. A reader who reads only the headings gets the argument.

## Consistency check

Run on the finished draft, top to bottom, and fix it in place.

1. **Titles.** Every title and heading states a claim and its cause ("Margins fell because freight costs doubled"), not a topic ("Margin update", "Why margins fell").
2. **Finished thoughts.** Every sentence ends its thought. No sentence stops at "because", "as", or a dash with the reason missing.
3. **One metric basis per description.** Within a paragraph, bullet, or slide, use one basis for every change: all `$`, all `%`, or `$ (+%)` pairs. Do not mix basis points, percentages, and prices. Basis points convert without a base (120 bps = 1.2 percentage points), so write rate and margin changes in percentage points next to `%` figures. A figure that needs a missing base to convert stays as it is, in its own sentence, and you ask the user for the base. Use the same choice everywhere the same measure appears.
4. **Same number format everywhere.** Same rounding for the same measure, same scale (`$4.2M`, not `$4.2M` and `$4,200K`), same date format, same negative style (`-6.1%` or `(6.1%)`, not both).
5. **Figures reconcile.** A figure in the summary matches the same figure in the body and tables; parts add up to their totals.
6. **One name per thing.** A product, segment, metric, or company keeps one name throughout (not "EBITDA margin" then "operating margin" for the same number).
   **Abbreviations.** Spell out any abbreviation or shortened word the reader may not know at its first visible use ("value-added services (VAS)"), not only in a source line or footnote. Abbreviations standard for the audience need no definition (`$M`, `YoY`, `EBITDA` for investors). Never invent shortenings ("cons." for consensus).
7. **Parallel items match.** Items in a list, table, or set of sections share one structure and order.
8. **Tables.** Numbers right-aligned; unit and scale in the column header (`Revenue ($M)`), not in each cell; totals row last; the same data uses the same column order in every table.

**Never invent a figure.** Change a number only when source data or arithmetic shown in the document supports the change. Otherwise leave it and tell the user which figures disagree and where. Never convert between bases without a stated base (basis points cannot become dollars without the dollar base).

## Calibration

Topic title, mixed bases, unfinished thought:
> ❌ **Why the Street underestimates Acme** — Revenue grew 14%, gross margin rose 85 bps on automation savings, and EPS beat consensus by $0.12 because
> ✅ **The Street underestimates Acme because it overlooks automation savings** — Revenue grew 14% and gross margin rose 0.85 percentage points. EPS beat consensus by $0.12.
> Then tell the user: "The EPS beat stays in dollars because the document gives no consensus EPS to state it as a %. The unfinished 'because' was cut: what was the reason?"

Unreconciled figure with no source to settle it:
> Summary says Q3 revenue was `$41.2M`; the segment table adds to `$40.8M`. No source in the document says which is right.
> ✅ Leave both, and tell the user: "Q3 revenue: summary `$41.2M` vs segment table total `$40.8M`. Which is right?"
