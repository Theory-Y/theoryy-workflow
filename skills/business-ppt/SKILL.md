---
name: business-ppt
description: "Builds business slide decks that are easy to follow: a storyline of claim titles, one message per slide, one accent colour taken from the deck's subject, a fixed type scale, and a rendered visual check. Open decks follow keynote and investor-event patterns; dense decks (pitches, equity research, slide caps) put several proven sub-points under one claim. Trigger: /business-ppt, or making a PowerPoint deck or slides for a business audience."
trigger: /business-ppt
---

# /business-ppt

Build a deck a busy reader understands from the titles alone and never has to decode. Work in order: pick the mode → storyline → slide spec → build → render → check. `/writing-style` sets the sentence rules and `/business-writing` supplies the consistency check.

## 0. Pick the mode

| | Open deck (default) | Dense deck |
|---|---|---|
| Use when | Shown on a big screen while someone speaks: keynotes, investor events, internal updates. | Read closely or questioned panel by panel: stock pitches, equity research, committees, and any deck with a slide cap. |
| Per slide | One message: a statement, one number, one chart, or one image. | One claim title over several panels on one fixed grid, each proving a sub-point. |
| Too much content | Split it into more slides; put the talk track in speaker notes. | Move detail and backup to the appendix. Never shrink text below the floors. |

Ask the user for the slide cap if the request does not say. Appendix slides in either mode follow the dense rules, because they are read, not presented.

**Example deck supplied:** its format overrides the visual defaults below, including the accent colour, the one-accent limit, panel and bullet counts, and the minimum sizes. Before designing, view its slides and measure the grid, fonts, sizes, colours, header style, bullet style, chart style, and title wording, then match them. Where the example contradicts itself, use its most common value everywhere. The storyline, consistency, and render checks still apply.

## 1. Storyline first

- Write every title before designing any slide. Each title is a claim, never a topic ("Margin outlook", "Why the Street underestimates Acme").
  - Dense decks and data slides: a full-sentence claim with its cause ("Acme's margin will keep rising because automation cuts unit costs 12%").
  - Open narrative slides: the claim in ≤ 8 words ("Automation lifts margin 3 points"), with the cause in a subline of ≤ 10 words.
  - Appendix slides: state what the slide shows and its result ("DCF bridge: perpetuity method implies $254.82"); a cause is optional.
- Order: the answer first, then the supporting points (3–5 in a full deck; fewer in a short one), then risks and the ask or next step.
- Test: read the titles (and sublines) in order with nothing else. They must give the whole argument. If one does not advance it, cut or merge that slide.
- If the data does not support a title, rewrite the title to say what the data shows, and tell the user. Never change a chart or figure to fit the argument.

## 2. Slide spec

For each slide, write down the title, the one message it proves, and what proves it. Then apply its slide type's limits. Minimum sizes assume a 13.333 × 7.5 in slide.

| | Open narrative (keynote style) | Open data (investor-event style) | Dense, and appendix |
|---|---|---|---|
| Content | ≤ 15 words besides title and subline; one key number, one chart of ≤ 4 bars, or one large image with text beside it | ≤ 2 charts or 1 table; open the data section with a highlights slide of 3–6 number tiles | ≤ 4 panels on one grid, each headed by its point; ≤ 4 bullets per panel, ≤ 2 lines each; the rest goes to the appendix with a reference ("See A3") |
| Title | ≥ 44 pt (≥ 60 pt on a slide with only a title and subline, which counts as its own slide type) | ≥ 32 pt | 28 pt |
| Subline, units line, panel headers | ≥ 28 pt | ≥ 18 pt | 16 pt |
| Body, labels | ≥ 28 pt | ≥ 18 pt | ≥ 14 pt |
| Tables | — | ≥ 16 pt | ≥ 12 pt |
| Key number | ≥ 96 pt | ≥ 54 pt | ≥ 36 pt |
| Sources, footnotes | ≥ 12 pt | ≥ 12 pt | ≥ 10 pt |

- Use one font family, or two at most (headings and body). Each text role keeps one size per slide type on every slide. Never shrink text to fit: move the content to another slide (open) or the appendix (dense).
- Fill the slide with intent. Centre a lone statement or number, or pair the text with a visual on the other half. Never leave half a slide empty.

## 3. Visual rules

These rules follow *Storytelling with Data* (Cole Nussbaumer Knaflic) for focus, and the IBCS principle that the same thing always looks the same. Use the colours below, not IBCS's own colour notation.

**Focus: the eye lands on one thing**
- **Accent colour comes from the deck's subject.** A deck about a company uses its brand colour (valuing Coca-Cola → Coke red); a deck about a topic uses a colour that fits it (ocean protection → a clear blue). A colour or template from the user overrides this. Take a brand's hex value from its own site or brand guide; if you cannot confirm it there, say so.
- Use three colour tiers on a flat neutral background. The accent marks the one thing the reader should look at, and its value label: one mark per chart, and the same item in every chart on the slide. Other marks for the same company (today's price beside the target, consensus beside our forecast) stay grey. Dark grey marks the one reference the title compares against (consensus, peer average, today's price). Light grey marks everything else. Never use black or a second colour for emphasis, or the accent for decoration.
- Declutter charts. Put each value directly above its bar; if PowerPoint wraps a value label, draw the values as text boxes from the bar tops. Drop gridlines, axes, and legends unless several series need a legend.
- A callout sits next to the thing it explains, never in leftover space.

**Consistency: the same thing looks the same**
- Fix one grid per slide type and reuse it: same title box, margins (open: ≥ 8% of slide width; dense: ≥ 0.4 in), body area, units line, and source line at the bottom.
- One chart type per kind of comparison across the deck (bars to compare, lines for change over time); bars start at zero. A measure keeps one unit and number format on every slide: read `<skill dir>/../business-writing/SKILL.md` and run its consistency check on the whole spec before building.
- Side-by-side charts give every bar the same width, so size each panel by its bar count. Each panel's label sits under its bars, centred, with the period in parentheses ("Revenue growth (FY27E)").
- Tables: numbers right-aligned, unit and scale in the header, totals row last.
- A difference between two bars: a standalone square bracket in the gap, from the shorter bar's top to the taller bar's top, with the label beside it ("13 points faster").
- A move from one value to another (share price to target): grey start on the left, a grey arrow with the change above it, the accent end on the right, equal gaps to the arrow, the group centred.

## 4. Build

Use what the host offers: a PowerPoint add-in, a `pptx` skill, or `python-pptx`.

- **Template supplied:** use its slide master, layouts, placeholders, and theme fonts. Do not place free text boxes over placeholders.
- **No template:** set 16:9 (13.333 × 7.5 in). A blank `python-pptx` deck defaults to 4:3 and Office blue, so set the size and the colour of every text run, shape, and chart series yourself.

## 5. Render check

Export every slide to an image (PowerPoint export to PNG, LibreOffice → PDF → PNG, or the add-in's preview) and open each one. Deliver only when every slide passes all four checks:

1. **Fits:** no text overflows its box or the slide, and no third of the slide, or of any panel, is blank by accident. Fill a sparse panel with a larger font (one size for that role across the deck), another supporting point, or a smaller panel.
2. **Consistent:** fonts, sizes, and positions match the other slides of its type.
3. **Focused:** at most one accent item, everything else grey, and the eye lands on it first. With an example deck, colours follow its scheme instead.
4. **True:** the slide shows the title's claim, including any cause it names; every figure and unit matches the source and every other slide; nothing on the slide contradicts the title; a source line names only sources you opened, and figures from memory are marked unverified; uncommon abbreviations are spelled out at first use.

Fix, re-render, and check again after any edit. Report the result per slide in the delivery message. If you cannot render, say so and list the checks you could not run.
