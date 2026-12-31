<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/assets/wordmark-on-dark.svg">
    <img src=".github/assets/wordmark-on-light.svg" alt="TheoryY" width="360">
  </picture>
</p>

<h1 align="center">TheoryY Workflow</h1>

<p align="center"><b>Agent-agnostic skills for clear writing, maintainable engineering, and cross-provider review — built primarily for T3 Code, with a thin Claude Code plugin adapter.</b></p>

<p align="center">
  <a href="https://github.com/Theory-Y/theoryy-workflow/actions/workflows/check.yml"><img src="https://img.shields.io/github/actions/workflow/status/Theory-Y/theoryy-workflow/check.yml?branch=main&label=checks&logo=github" alt="Checks"></a>
  <a href="https://github.com/Theory-Y/theoryy-workflow/actions/workflows/security.yml"><img src="https://img.shields.io/github/actions/workflow/status/Theory-Y/theoryy-workflow/security.yml?branch=main&label=security&logo=github" alt="Security"></a>
  <a href="https://github.com/Theory-Y/theoryy-workflow/releases/latest"><img src="https://img.shields.io/github/v/release/Theory-Y/theoryy-workflow?label=release&labelColor=101216&color=E8BC54" alt="Release"></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/Theory-Y/theoryy-workflow?labelColor=101216&color=E8BC54" alt="License"></a>
</p>

<p align="center">
  <a href="#two-lane-design">Skills</a> •
  <a href="#setup">Setup</a> •
  <a href="#migrating-from-v1x">v1 → v2 Migration</a> •
  <a href="https://github.com/Theory-Y/theoryy-workflow/releases">Releases</a> •
  <a href="https://github.com/Theory-Y/theoryy-workflow/issues">Issues</a>
</p>

> [!NOTE]
> Looking for the legacy Claude-only bundle (`10` skills, `9` custom agents, `ROADMAP.md` workflow)? See the archived [v1.7.1 release](https://github.com/Theory-Y/theoryy-workflow/releases/tag/v1.7.1).

AI agents ship code fast, but left unchecked they over-engineer structures, bury the takeaway in verbose prose, and rubber-stamp their own plans. TheoryY Workflow packages the minimum set of portable skills needed to prevent that — inspired by [Caveman](https://github.com/JuliusBrussee/caveman) and [Superpowers](https://github.com/obra/superpowers), without the bloat.

## Two-lane design

The repo is split into two clear lanes so domain tools never clutter day-to-day work:

### 1. Core workflow and standards

Used across normal development and writing:

- **`/writing-style`** — Straightforward, takeaway-first writing for chat replies, docs, code comments, and business deliverables. Plain literal language (no idioms or filler), balanced user impact and mechanics, consistent metrics, and uniform formatting.
- **`/philosophy`** — Design judgment applied before building or refactoring: readable over clever, right-sized structure, short dependency chains, zero speculative machinery, delete first, fix root causes, measure before optimizing, finish before expanding.
- **`/commit`** — Splits unrelated working-tree changes into separate commits with one-line, effect-first commit messages.
- **`/flow`** — Adaptive lifecycle for non-trivial work (`brainstorm → plan → review → execute`). Auto-detects stage or runs one stage via `/flow [brainstorm|plan|review]`, checks GitHub Issues/Projects during planning, keeps plans in issues/PRs/chat, and carries lean delegation rules.
- **`/council`** — Adversarial plan review across feasibility/risk, scope, simplicity, and alternatives. Dispatches 1 cross-provider frontier reviewer at `high` effort by default, or 2 different providers in parallel via `/council heavy`, with an explicit fallback ladder when cross-provider delegation is unavailable.

### 2. On-demand superpowers

Standalone domain skills kept completely out of [core/workflow.md](core/workflow.md) until invoked:

- **`/research`** — Multi-angle topic briefings and analysis (market, competitive, technology, policy) with credible-source verification, a skeptic challenger pass, and themed PDF output (`research/<title>/briefing.pdf`). Falls back sequentially if subagents are unavailable.

Future business and communication skills (emails, slides, memos) slot into this lane inside the same repo with zero overhead on dev sessions.

## Under the hood

- `skills/` holds the 6 skills (standard `SKILL.md` + pure-leaf `references/` layout, zero custom `agents/`).
- `core/workflow.md` holds the portable standing rules for `AGENTS.md`, `CLAUDE.md`, or hooks.
- `.claude-plugin/` and `hooks/` form a thin optional adapter for Claude Code; Antigravity converts the same adapter on install.
- `.codex-plugin/` and `.agents/plugins/` package the skills for Codex.
- Backlog and work tracking use GitHub Issues and GitHub Projects rather than repo-root tracking files.

## Setup

T3 Code is the primary target. Claude Code, Codex, and Antigravity install from this repo in one or two commands.

| Harness | Status | Skills install | Ambient rules | Invocation |
|---|---|---|---|---|
| **T3 Code** | Primary | Copy or symlink `skills/*` into the project's `.claude/skills/` (Claude provider) and `.agents/skills/` (Codex provider) | Copy `core/workflow.md` into `AGENTS.md` (both providers read it natively) | `/skill` (cross-provider `/council` via `delegate_task`) |
| **Claude Code** | Plugin adapter | `claude plugin marketplace add Theory-Y/theoryy-workflow` then `claude plugin install theoryy-workflow@theoryy` | Automatic via `hooks/` (requires `python3`) | `/<skill>`, or `/theoryy-workflow:<skill>` if a name collides (update via `claude plugin update theoryy-workflow@theoryy`) |
| **Codex** | Plugin | `codex plugin marketplace add Theory-Y/theoryy-workflow` then `codex plugin add theoryy-workflow@theoryy` | Copy `core/workflow.md` into `AGENTS.md` | `$<skill>` (update via `codex plugin marketplace upgrade theoryy`) |
| **Antigravity CLI** | Plugin (converted from the Claude Code adapter) | `agy plugin install https://github.com/Theory-Y/theoryy-workflow` | Automatic via the `SessionStart` hook (requires `python3`) | `/theoryy-workflow:<skill>` |
| **Other skill-compatible agents** (Cursor, Gemini CLI) | Portable, untested | Copy or symlink `skills/*` into the host skills folder | Include `core/workflow.md` in `AGENTS.md` or host rules | Host syntax (`/` or `$`) |

**Bare-name collision fallback:** if a bare name like `commit` or `research` collides in a flat skills directory, rename the copied skill folder (for example `theoryy-commit`) and update `name:` in its `SKILL.md` frontmatter.

## Migrating from v1.x

| v1.7.1 | v2.0.0 |
|---|---|
| `/initiate`, `/brainstorm`, `/plan`, `/orchestrator` | `/flow` (`/flow brainstorm\|plan\|review`) |
| `/council` + 4 critic agents | `/council` (1 provider) · `/council heavy` (2 providers) |
| `/theoryy-speak`, `/theoryy-docstyle` | `/writing-style` (single style, no level flags) |
| `/theoryy-philosophy` | `/philosophy` |
| `/theoryy-commit` | `/commit` |
| `/theoryy-research` | `/research` |
| `agents/*`, `ROADMAP.md`, `OVERRIDE.md`, `action-plans/` | Removed (use GitHub Issues/Projects, PRs, and chat) |

## Team

- **Lead author — [aier9500](https://github.com/aier9500).** Ex-business-finance; economics major with a business minor at NYU. Codes as a passion, with a Linux and IT background.
- **Assistant dev — [lunear01](https://github.com/lunear01).** CS + Math at the University of Toronto.
- **Special thanks** to the non-engineering teammates whose feedback shaped `/writing-style`.

## Maintaining

- `bash scripts/check.sh` — static and hook checks: manifests, hook syntax and output, skill frontmatter, dangling paths, retired command refs, pure-leaf references, and README counts. Requires `jq` and `python3`.
- CI runs `check.sh` on every push and PR; the `security` workflow scans full history with gitleaks and lints shell scripts with `shellcheck`.

Licensed under [AGPL-3.0](LICENSE).
