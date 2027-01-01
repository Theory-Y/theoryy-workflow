---
name: business-ppt
description: "Builds business slide decks that are easy to follow: a storyline of claim titles, one message per slide, one accent colour taken from the deck's subject, a fixed type scale, and a rendered visual check. Open decks follow keynote and investor-event patterns; slide-capped decks stay dense but legible. Trigger: /business-ppt, or making a PowerPoint deck or slides for a business audience."
trigger: /business-ppt
---

# /business-ppt

Build a deck a busy reader understands from the titles alone and never has to decode. Work in order: pick the mode → storyline → slide spec → build → render → check. `/writing-style` sets the sentence rules and `/business-writing` supplies the consistency check.

## 0. Pick the mode

| | Open deck (default) | Capped deck |
|---|---|---|
| Use when | No limit on main slides: keynotes, pitches, investor events, internal updates. | Main slides are capped (competitions, committees); the appendix is usually unlimited. |
| Per slide | One message: a statement, one number, one chart, or one image. | One claim title over up to 4 panels on one fixed grid. |
| Too much content | Split it into more slides; put the talk track in speaker notes. | Move detail and backup to the appendix. Never shrink text below the floors. |

Ask the user for the slide cap if the request does not say. Appendix slides in either mode follow the capped rules, because they are read, not presented.

## 1. Storyline first

- Write every title before designing any slide. Each title is a claim, never a topic ("Margin outlook", "Why the Street underestimates Acme").
  - Capped decks and data slides: a full-sentence claim with its cause ("Acme's margin will keep rising because automation cuts unit costs 12%").
  - Open narrative slides: the claim in ≤ 8 words ("Automation lifts margin 3 points"), with the cause in a subline of ≤ 10 words.
  - Appendix slides: state what the slide shows and its result ("DCF bridge: perpetuity method implies $254.82"); a cause is optional.
- Order: the answer first, then the supporting points (3–5 in a full deck; fewer in a short one), then risks and the ask or next step.
- Test: read the titles (and sublines) in order with nothing else. They must give the whole argument. If one does not advance it, cut or merge that slide.
- If the data does not support a title, rewrite the title to say what the data shows, and tell the user. Never change a chart or figure to fit the argument.

## 2. Slide spec

For each slide, write down the title, the one message it proves, and what proves it. Then apply the mode's limits.

**Open deck: narrative slides** (observed in Apple and Google keynotes)
- Besides the title and subline, ≤ 15 words on the slide, not counting chart labels and sources.
- A key number stands alone in large type with a label of ≤ 6 words.
- A comparison uses ≤ 4 bars: each labelled directly, one highlighted, the rest grey, no gridlines, axis, or legend; state the difference in words ("40% more").
- At most one image, large, with text beside it, not over it.
- Fill the slide with intent. A statement or key-number slide is centred, or pairs its text with a visual that uses the other half. Never leave half the slide empty because text is left-aligned in a wide layout.

**Open deck: data slides** (observed in Alphabet and Microsoft investor decks)
- Start the data section with a highlights slide of 3–6 equal tiles: big number, one-line label.
- Each later slide covers one topic with at most 2 charts or 1 table.
- Label values directly; use a legend only for several series. Show growth or margin under each period. Bars start at zero.
- A units line (`$ in millions`), when a slide needs one, sits in the same place on every data slide; reconciliations and definitions go to the appendix.
- Side-by-side charts: size each panel by its bar count so every bar has the same width. Put each panel's label under its bars, centred on them, with the period in parentheses ("Revenue growth (FY27E)").

**Capped deck**
- Up to 4 panels on one grid reused on every slide; each panel header states that panel's point.
- ≤ 4 bullets per panel, each ≤ 2 lines. If a panel needs more, its detail moves to the appendix with a reference ("See A3").
- Charts inside panels: label values directly, bars start at zero, and put the unit in the panel header instead of a separate units line.

**Both modes:**
- A callout sits next to the thing it explains, such as a note beside its data point. Never park a callout in leftover space.
- Put each bar's value directly above the bar, on every chart, so labels never depend on bar height. If PowerPoint wraps a value label (it limits label width on narrow charts), draw the values as text boxes positioned from the bar tops instead.
- To show the difference between two bars, draw a standalone square bracket in the gap between them, spanning from the shorter bar's top to the taller bar's top, with the label ("13 points faster") beside it. The bracket does not touch the bars.
- To show a change from one value to another (share price to target), put the starting value on the left in grey, a grey arrow in the middle with the change above it ("+33%"), and the end value on the right in the accent. Measure each number's rendered width so both sit the same distance from the arrow, and centre the group on the slide.
- One chart type per kind of comparison across the deck (bars to compare items, lines for change over time); same axis units and number format for the same measure on every slide. Read `<skill dir>/../business-writing/SKILL.md` and run its consistency check on the whole spec now, before building.

## 3. Type

- One font family, or two at most (one for headings, one for body). Each text role has one size per slide type (open narrative, open data, capped or appendix), used on every slide of that type. Never resize a text box's font to make content fit.
- Minimum sizes on a 13.333 × 7.5 in slide:

| Role | Open narrative | Open data | Capped, and appendix |
|---|---|---|---|
| Title | ≥ 44 pt (≥ 60 pt on a statement-only slide: title and subline, nothing else) | ≥ 32 pt | 28 pt |
| Subline, units line | ≥ 28 pt | ≥ 18 pt | panel headers 16 pt |
| Body, labels | ≥ 28 pt | ≥ 18 pt | ≥ 14 pt |
| Tables | — | ≥ 16 pt | ≥ 12 pt |
| Key number | ≥ 96 pt | ≥ 54 pt in tiles | ≥ 36 pt |
| Sources, footnotes | ≥ 12 pt | ≥ 12 pt | ≥ 10 pt |

- Content that does not fit at these sizes goes to another slide (open) or the appendix (capped).

## 4. Colour

- **Accent colour comes from the deck's subject.** A deck about a company uses that company's brand colour (valuing Coca-Cola → Coke red). A deck about a topic uses a colour that fits it (ocean protection → a clear blue). A colour or template the user supplies overrides this. Take a brand's hex value from its own site or brand guide; if you cannot confirm it there, say so in the delivery message.
- Everything else is neutral: one flat background (white, very light grey, or black for keynote-style decks), near-black or white text.
- Chart bars, lines, and markers other than the accent are grey: dark grey for the one reference the title compares against (consensus, peer average, today's price), light grey for the rest. Never black or a second colour for emphasis.
- The accent marks only the one thing the reader should look at on a slide: the key bar, number, or row. At most one accented item per slide, though the same entity keeps the accent in each chart on that slide; a slide with no single key item has none. Its value label uses the accent too. Never use it for decoration.
- Check that the accent and greys have enough contrast on the background, then name the chosen colour and the reason in your delivery message.

## 5. Build

Use what the host offers: a PowerPoint add-in, a `pptx` skill, or `python-pptx`.

- **Template supplied:** use its slide master, layouts, placeholders, and theme fonts. Do not place free text boxes over placeholders.
- **No template:** set 16:9 (13.333 × 7.5 in). A blank `python-pptx` deck defaults to 4:3 with Office-blue colours, so never rely on its defaults. Fix one grid and reuse it on every slide: same title box, margins (open: ≥ 8% of slide width; capped: ≥ 0.4 in), body area, and panel positions. Set colours directly on text, shapes, and every chart series.
- Tables: numbers right-aligned, unit and scale in the header, totals row last.
- Source line at the bottom of any slide with data, in the same place every time.

## 6. Render and self-review before delivery

Export every slide to an image. Routes: PowerPoint export to PNG, LibreOffice → PDF → PNG, or the add-in's own preview. Then open each image and review it as the audience would see it. Do not deliver until every slide passes both scans.

**Visual scan**
- No text overflows its box or the slide.
- No large empty region: if a third or more of the slide is blank and the slide is not a deliberate centred statement, rebalance (centre the content, enlarge the chart, or add the supporting visual).
- Every callout and label sits next to what it describes.
- Every text role uses its one size, at or above the floor, in the deck's font family.
- Titles, panels, and source lines sit in the same place, with the same alignment, as on other slides of the same type.
- The accent appears only on the one highlighted item; no black or second-colour bars or lines.
- Number formats and chart styles match the rest of the deck.

**Content scan**
- The title's claim is what the slide shows; every element on the slide supports it. A cause named in the title is shown on this slide, or the slide points to the one that shows it.
- Each figure matches the source and every other place it appears.
- Every uncommon abbreviation is spelled out at its first visible use, per the `/business-writing` check; no invented shortenings.
- The eye lands first on the one thing that matters (usually the accent), then reads in a natural order.

Fix, re-render, and scan again; repeat after any edit. Report the result per slide in the delivery message (pass, or what you fixed). If you cannot render, say so and list which checks you could not run.

## Anti-patterns

- Topic titles, or a slide carrying two messages.
- Shrinking fonts to fit a slide cap instead of moving detail to the appendix.
- Several fonts or ad-hoc sizes for the same role across slides.
- Several accent colours, or the accent used for logos, borders, or decoration.
- Copying investor-relations reading decks (paragraph bullets, 10 pt body) into a presented deck.
- Mixing basis points, percentages, and prices across slides for the same measure.
- Delivering a deck nobody rendered and looked at.
