---
name: research
description: "On-demand deep topic briefing and analysis (market, competitive, technology, policy) with credible-source verification, skeptic challenge, and themed PDF output. Trigger: /research, 'research X', 'get me up to speed on'."
trigger: /research
---

# /research

Take the user from not knowing a topic to understanding it: core ideas, how the parts fit, what matters, disputed points, and non-obvious insights. Deep enough for market, competitive, technology, or policy analysis.

- **Insight:** a non-obvious takeaway that follows from cited facts and changes how the user sees or acts on the topic. A restated fact is not an insight.
- **Credible source:** an identifiable, accountable publisher (official body, primary document, peer-reviewed work, established publication/research firm, or a company for its own figures) that discloses its method for numbers. Blogs, SEO pages, anonymous posts, press-release mills, and AI summaries only lead to credible sources; never cite them.
- **Citation bar:** every factual claim cites a credible source, or is cut / logged under Gaps. Mark inferences explicitly and build them on cited claims.

## Execution mode

- **Inline (narrow topic):** follow `references/researcher.md` directly and answer in chat per `/writing-style`. No files.
- **Multi-angle (broad topic or analysis):** run the process below with parallel subagents (1 per angle, 3–5 standard, up to 8 for analysis; standard/capable worker tier, frontier for analysis checker/challenger). Do not search or draft the briefing yourself when delegating.
- **Sequential fallback:** if the harness cannot spawn subagents, execute each angle sequentially into `research/<title>/notes/<angle>.md`, then run the writer, checker, and challenger passes yourself. Never skip verification or challenge steps.

## Multi-angle process

### 1. Frame and pick angles
- Restate the topic in one sentence; confirm (from chat or one question) the user's familiarity and purpose. Read any user-provided material first as a source.
- Choose angles that serve the purpose:
  - *General:* Fundamentals · Landscape · History & trajectory · Debates & open questions · Practice.
  - *Analysis tasks:* replace with analysis angles and always include a **Numbers** angle (e.g., Size & growth · Segments & customers · Competitors · Pricing & economics · Regulation & risks · Outlook); brief researchers to **deep** depth.

### 2. Set up files and resume support
- Pick a unique hyphenated title (`research/<title>/`), create `notes/`, and write `plan.md` (framed topic, familiarity, purpose, angles, per-angle briefs) **before** dispatching. Re-read `plan.md` after context compaction.
- **Resuming:** read `plan.md`, check `notes/`, and run only angles missing a notes file.

### 3. Run researchers (plus at most 1 gap-fill round)
Dispatch 1 subagent per angle in parallel (or run sequentially on fallback) with a self-contained brief:
- Angle, topic, user familiarity and purpose, 3–5 questions, out-of-scope angles, starting material, time/region constraints, depth (`standard` or `deep`).
- Output path: `research/<title>/notes/<angle>.md`.
- Instruction: read `<skill dir>/references/researcher.md` first and follow it; do not spawn further subagents; return under 100 words (top takeaway, gaps, Verified by).
- Run at most one targeted gap-fill round if a core part or key analysis number remains unsourced.

### 4. Write, verify, and challenge
Run sequentially:
1. **Writer:** reads all `notes/*.md` (and any prior briefing to build on), follows `<skill dir>/references/writer.md`, writes `research/<title>/briefing.md`, returns under 100 words (one-paragraph picture + top insight).
2. **Consistency check (you, not a subagent):** read `<skill dir>/../business-writing/SKILL.md` and run its consistency check on `briefing.md`. Fix wording, formats, and content headings in place. Leave the `# <topic>` title, the fixed headings (Key terms, Insights, Gaps, Go deeper, Verified by), and the mixed-unit Value column of the numbers table as they are; flag any figure that disagrees with another instead of changing it, so the checker settles it against the source.
3. **Checker:** opens cited sources for every number, insight, and supporting fact (up to 20, most important first), including every figure flagged in step 2. Confirms support and credibility: unsupported → rewrite or cut; non-credible → replace or cut; unreachable → mark `(source unreachable)`. Fills `## Verified by`. Returns counts and a list of every figure it changed or cut.
4. **Challenger (analysis tasks only):** skeptical domain expert searches for counter-evidence against each insight, checks source independence (five articles echoing one press release = one source) and balance, weakens/cuts unsupported insights, adds cited counter-evidence to the disputed section, flags one-sided sourcing in Gaps, logs results under `## Verified by`, and returns a list of every figure it changed or cut.

When the checker or challenger changes or cuts a figure, carry that change to every place the figure appears (opening picture, body, tables, insights), then re-run the consistency check without introducing new figures. If an insight is weakened or cut, update the opening picture so it still follows.

### 5. Render PDF and deliver
Render after verification finishes (`briefing.md` remains the source):
```bash
python3 "<skill dir>/scripts/render_pdf.py" research/<title>/briefing.md
```
Uses `references/pdf-theme.css` via Playwright Chromium (first run installs Python deps + Chromium into user cache; later runs take seconds). If it fails, **report the error visibly** and fall back to unthemed LibreOffice:
```bash
soffice --headless --convert-to pdf --outdir research/<title> research/<title>/briefing.md
```
Check page 1 for raw `#`/`|` characters. If no renderer works, deliver `briefing.md` and explain why PDF rendering was skipped.

Deliver in chat per `/writing-style`: one-paragraph picture, top 2–3 insights, output path, and 2–3 follow-up directions.

## Anti-patterns

- Dumping facts instead of explaining for the user's purpose, or pitching at the wrong level.
- Labelling restated facts as insights, or citing snippets/secondary articles instead of primary publishers.
- Presenting one disputed market figure as fact instead of giving the range and why definitions differ.
- Skipping the challenger on analysis tasks because the checker passed — checker checks facts, challenger checks conclusions.
