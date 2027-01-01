<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/assets/wordmark-on-dark.svg">
    <img src=".github/assets/wordmark-on-light.svg" alt="TheoryY" width="360">
  </picture>
</p>

<h1 align="center">TheoryY Workflow</h1>

<p align="center"><b>Skills that keep AI coding agents writing plainly, building simply, and checking their plans before they act.</b></p>

<p align="center">
  <a href="https://github.com/Theory-Y/theoryy-workflow/actions/workflows/check.yml"><img src="https://img.shields.io/github/actions/workflow/status/Theory-Y/theoryy-workflow/check.yml?branch=main&label=checks&logo=github" alt="Checks"></a>
  <a href="https://github.com/Theory-Y/theoryy-workflow/actions/workflows/security.yml"><img src="https://img.shields.io/github/actions/workflow/status/Theory-Y/theoryy-workflow/security.yml?branch=main&label=security&logo=github" alt="Security"></a>
  <a href="https://github.com/Theory-Y/theoryy-workflow/releases/latest"><img src="https://img.shields.io/github/v/release/Theory-Y/theoryy-workflow?label=release&labelColor=0C1C33&color=D4A537" alt="Release"></a>
  <a href="LICENSE"><img src="https://img.shields.io/github/license/Theory-Y/theoryy-workflow?labelColor=0C1C33&color=D4A537" alt="License"></a>
</p>

<p align="center">
  <a href="#install-in-one-or-two-commands">Install</a> •
  <a href="#two-kinds-of-skills-workflow-core-and-on-demand-extras">Skills</a> •
  <a href="#update-with-one-command">Update</a> •
  <a href="#upgrading-from-v1">Upgrading from v1</a> •
  <a href="https://github.com/Theory-Y/theoryy-workflow/issues">Issues</a>
</p>

AI agents write code fast, but on their own they tend to over-build, bury the answer in long replies, and approve their own plans. TheoryY Workflow gives them a small set of rules and skills that prevent this. It works in T3 Code, Claude Code, Codex, and Antigravity, and is inspired by [Caveman](https://github.com/JuliusBrussee/caveman) and [Superpowers](https://github.com/obra/superpowers) with fewer moving parts.

## Install in one or two commands

### Claude Code

```sh
claude plugin marketplace add Theory-Y/theoryy-workflow
claude plugin install theoryy-workflow@theoryy
```

The core rules load at the start of every session (requires `python3`). Call a skill with `/flow`, or `/theoryy-workflow:flow` if another skill has the same name.

### Codex

```sh
codex plugin marketplace add Theory-Y/theoryy-workflow
codex plugin add theoryy-workflow@theoryy
```

Codex plugins add skills only, so also copy [core/workflow.md](core/workflow.md) into your project's `AGENTS.md` to load the core rules. Call a skill with `$flow`.

### Antigravity CLI

```sh
agy plugin install https://github.com/Theory-Y/theoryy-workflow
```

The core rules load at the start of every session (requires `python3`). Call a skill with `/theoryy-workflow:flow`.

### T3 Code

T3 Code runs Claude Code and Codex underneath, so install the plugin for each provider you use, using the commands above.

### Other agents (Cursor, Gemini CLI; untested)

1. Copy the folders in `skills/` into the agent's skills folder.
2. Copy [core/workflow.md](core/workflow.md) into `AGENTS.md` or the agent's rules file.
3. If a skill name such as `commit` clashes with an existing skill, rename the copied folder (for example `theoryy-commit`) and the `name:` line in its `SKILL.md`.

## Two kinds of skills: workflow core and on-demand extras

### Workflow core

These guide every session.

| Skill            | What it does                                                                                                                                             | Use it when                                                                                                |
| ---------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------- |
| `/writing-style` | Puts the answer first, uses plain words, keeps one unit per number, and cuts filler.                                                                     | Writing chat replies, docs, code comments, or business documents.                                          |
| `/philosophy`    | Keeps designs simple: readable code, few moving parts, root-cause fixes, and nothing built "for later".                                                  | Before you design, add, or refactor anything.                                                              |
| `/commit`        | Splits unrelated changes into separate commits, each with a one-line message that says what changed.                                                     | Committing work.                                                                                           |
| `/flow`          | Moves work through brainstorm → plan → review → execute, and stops for your approval before it changes files. Plans go in GitHub issues and PRs.         | Any task bigger than a quick edit. Run one stage with `/flow brainstorm`, `/flow plan`, or `/flow review`. |
| `/council`       | Asks a reviewer from a different AI provider to find problems in a plan: risk, scope, simplicity, and alternatives. `/council heavy` asks two providers. | Before you approve a plan that is hard to undo.                                                            |

### On-demand extras

These stay out of everyday sessions until you call them.

| Skill               | What it does                                                                                                                                  | Use it when                                                    |
| ------------------- | --------------------------------------------------------------------------------------------------------------------------------------------- | -------------------------------------------------------------- |
| `/research`         | Researches a topic from several angles, checks sources, adds a skeptic's review, and saves a PDF briefing to `research/<title>/briefing.pdf`. | You need a market, competitor, technology, or policy briefing. |
| `/business-writing` | Shapes emails, memos, and reports answer-first, then checks the whole draft: titles state a claim, one metric basis, figures that add up.    | You are writing a business document for someone to act on.     |
| `/business-ppt`     | Builds decks whose titles alone tell the story: keynote-style for a big screen, dense for stock pitches and slide caps, or matched to your example deck. Checked as images. | You are making slides for a business audience.                 |

## Update with one command

| Agent           | Command                                                                                         |
| --------------- | ----------------------------------------------------------------------------------------------- |
| Claude Code     | `claude plugin update theoryy-workflow@theoryy`                                                 |
| Codex           | `codex plugin marketplace upgrade theoryy`                                                      |
| Antigravity CLI | `agy plugin install https://github.com/Theory-Y/theoryy-workflow` (same as the install command) |

## What is in the repo

- `skills/` holds one folder per skill, each with a `SKILL.md`.
- [core/workflow.md](core/workflow.md) holds the core rules that load at session start.
- `.claude-plugin/` and `hooks/` package the plugin for Claude Code. Antigravity converts this package when it installs it.
- `.codex-plugin/` and `.agents/plugins/` package the plugin for Codex.
- Plans and the backlog live in [GitHub Issues](https://github.com/Theory-Y/theoryy-workflow/issues), not in files in the repo.

## Upgrading from v1

Version 1 had 10 Claude-only skills and 9 custom agents. It is archived in the [v1.7.1 release](https://github.com/Theory-Y/theoryy-workflow/releases/tag/v1.7.1).

| v1.7.1                                                   | v2                                                       |
| -------------------------------------------------------- | -------------------------------------------------------- |
| `/initiate`, `/brainstorm`, `/plan`, `/orchestrator`     | `/flow` (`/flow brainstorm\|plan\|review`)               |
| `/council` + 4 critic agents                             | `/council` (1 provider) · `/council heavy` (2 providers) |
| `/theoryy-speak`, `/theoryy-docstyle`                    | `/writing-style`                                         |
| `/theoryy-philosophy`                                    | `/philosophy`                                            |
| `/theoryy-commit`                                        | `/commit`                                                |
| `/theoryy-research`                                      | `/research`                                              |
| `agents/*`, `ROADMAP.md`, `OVERRIDE.md`, `action-plans/` | Removed. Use GitHub Issues, PRs, and chat.               |

## Team

- **Lead author — [aier9500](https://github.com/aier9500).** Previouslys finance, now economics major with minors in Business and Mathematics @ NYU. Linux and IT as hobbies since 2022.
- **Assistant dev — [lunear01](https://github.com/lunear01).** CS + Math at the University of Toronto.
- **Special thanks** to [Frederick Yip](https://linkedin.com/in/fyip) whose feedback shaped `/writing-style`.

## Maintaining

- Run `bash scripts/check.sh` before you push. It checks the manifests, hooks, skill files, repo paths, and that the README lists every skill, and needs `jq` and `python3`.
- CI runs the same check on every push and PR. The `security` workflow scans the full git history with gitleaks and lints shell scripts with `shellcheck`.

Licensed under [AGPL-3.0](LICENSE).
