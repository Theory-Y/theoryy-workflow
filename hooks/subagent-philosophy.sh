#!/usr/bin/env bash
# subagent-philosophy.sh — plugin SubagentStart hook (design philosophy in every subagent).
#
# Subagents start with fresh context. This hook injects the ## Rules section of
# skills/philosophy/SKILL.md into each one via hookSpecificOutput.additionalContext.
# Requires python3.

SK="${CLAUDE_PLUGIN_ROOT:-}/skills/philosophy/SKILL.md"
[ -f "$SK" ] || exit 0

python3 - "$SK" <<'PY'
import json, re, sys
with open(sys.argv[1], encoding="utf-8") as f:
    body = f.read()
rules = re.search(r"^## Rules.*?(?=^## |\Z)", body, re.S | re.M)
if not rules:
    sys.exit(0)
ctx = ("Project design philosophy (TheoryY workflow). Apply these rules to every change. "
       "Invoke /philosophy for the full rubric.\n\n" + rules.group(0).strip())
print(json.dumps({"hookSpecificOutput": {
    "hookEventName": "SubagentStart",
    "additionalContext": ctx,
}}))
PY
