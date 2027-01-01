---
name: business-ppt
description: "Builds business slide decks that are easy to follow: a storyline of claim titles, one message per slide, one accent colour taken from the deck's subject, uniform layout and numbers, and a rendered visual check. Trigger: /business-ppt, or making a PowerPoint deck or slides for a business audience."
trigger: /business-ppt
---

# /business-ppt

Build a deck a busy reader understands from the titles alone and never has to decode. Work in order: storyline → slide spec → build → render → check. `/writing-style` sets the sentence rules and `/business-writing` supplies the consistency check.

## 1. Storyline first

- Write every slide title before designing any slide. Each title is a full-sentence claim with its cause ("Acme's margin will keep rising because automation cuts unit costs 12%"), never a topic ("Margin outlook").
- Order: the answer first, then the supporting points (3–5 in a full deck; fewer in a short one), then risks and the ask or next step.
- Test: read the titles in order with nothing else. They must give the whole argument. If one does not advance it, cut or merge that slide.
- If the data does not support a title, rewrite the title to say what the data shows, and tell the user. Never change a chart or figure to fit the argument.

## 2. Slide spec

For each slide, write down the title, the one message it proves, and the single chart, table, or set of bullets that proves it.

- One message per slide. Anything that does not support the title leaves the slide.
- Limits: title ≤ 2 lines; body is ≤ 5 bullets, or 1 chart or table plus 1 short callout.
- One chart type per kind of comparison across the deck: bars for comparing items, lines for change over time. Same axis units and number format for the same measure on every slide.
- Read `<skill dir>/../business-writing/SKILL.md` and run its consistency check on the whole spec now, before building.

## 3. Colour

- **Accent colour comes from the deck's subject.** A deck about a company uses that company's brand colour (valuing Coca-Cola → Coke red). A deck about a topic uses a colour that fits it (ocean protection → a clear blue). A colour or template the user supplies overrides this. Take a brand's hex value from its own site or brand guide; if you cannot confirm it there, say so in the delivery message.
- Everything else is neutral: near-black text, greys for secondary data, white or very light backgrounds.
- The accent marks only the one thing the reader should look at on a slide: the key bar, number, or row. At most one accented item per slide; a slide with no single key item has none. Never use it for decoration.
- Check that the accent and greys have enough contrast on the background, then name the chosen colour and the reason in your delivery message.

## 4. Build

Use what the host offers: a PowerPoint add-in, a `pptx` skill, or `python-pptx`.

- **Template supplied:** use its slide master, layouts, placeholders, and theme fonts. Do not place free text boxes over placeholders.
- **No template:** set 16:9 (13.333 × 7.5 in). A blank `python-pptx` deck defaults to 4:3 with Office-blue colours, so never rely on its defaults. Fix one grid and reuse it on every slide: same title box position and size, same margins, same body area, same fonts and sizes. Set colours directly on text, shapes, and every chart series.
- Tables: numbers right-aligned, unit and scale in the header, totals row last.
- Source line at the bottom of any slide with data, in the same place every time.

## 5. Render and inspect

Export every slide to an image and look at each one. Routes: PowerPoint export to PNG, LibreOffice → PDF → PNG, or the add-in's own preview.

Check on every slide: no text overflows its box or the slide; titles sit in the same place; the accent appears only on the one highlighted item; number formats, fonts, and chart styles match the rest of the deck. Fix, then re-render. After any text edit, re-render and re-inspect.

If you cannot render, say so in the delivery message and list which of these checks you could not run.

## Anti-patterns

- Topic titles ("Overview", "Financials", "Why the Street underestimates Acme").
- A slide carrying two messages, or a chart with no title stating what it shows.
- Several accent colours, or the accent used for logos, borders, or decoration.
- Mixing basis points, percentages, and prices across slides for the same measure.
- Delivering a deck nobody rendered and looked at.
