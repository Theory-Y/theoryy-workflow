#!/usr/bin/env bash
# check.sh — maintainer gate: static and hook checks on the payload. Exit 1 on any failure.
#
# Run from anywhere: bash scripts/check.sh. Needs jq + python3.

cd "$(dirname "$0")/.." || exit 1
fails=0
fail() { echo "FAIL: $*"; fails=$((fails + 1)); }

# 1. Manifests and hook config parse; Claude and Codex plugin versions match.
for j in .claude-plugin/plugin.json .claude-plugin/marketplace.json .codex-plugin/plugin.json \
         .agents/plugins/marketplace.json hooks/hooks.json; do
  jq empty "$j" 2>/dev/null || fail "$j: invalid JSON"
done
[ "$(jq -r .version .claude-plugin/plugin.json)" = "$(jq -r .version .codex-plugin/plugin.json)" ] \
  || fail "plugin versions differ between .claude-plugin and .codex-plugin"

# 2. Hook commands point at existing scripts; every script parses.
for s in $(jq -r '.. | .command? // empty' hooks/hooks.json | grep -oE 'hooks/[A-Za-z0-9_.-]+\.sh'); do
  [ -f "$s" ] || fail "hooks.json: missing $s"
done
for s in hooks/*.sh scripts/*.sh; do
  bash -n "$s" 2>/dev/null || fail "$s: syntax error"
done

# 3. Skill frontmatter: opens with ---, has name + description, name matches folder.
check_fm() {  # file expected-name
  [ "$(head -1 "$1")" = "---" ] || { fail "$1: no frontmatter"; return; }
  fm="$(sed -n '2,/^---$/p' "$1")"
  name="$(sed -n 's/^name: *//p' <<<"$fm")"
  [ "$name" = "$2" ] || fail "$1: name '$name' != '$2'"
  grep -q '^description: ' <<<"$fm" || fail "$1: no description"
}
for f in skills/*/SKILL.md; do check_fm "$f" "$(basename "$(dirname "$f")")"; done

# 4. Dangling repo paths and wiki-links in shipped prose resolve.
scan=(core skills hooks README.md)
while IFS=: read -r src line ref; do
  [ -e "$ref" ] || fail "$src:$line: dangling path $ref"
done < <(grep -rnoP '(?<![\w./-])(core|hooks|skills|scripts)/[\w./-]*\w' "${scan[@]}")
for link in $(grep -rhoE '\[\[[^]]+\]\]' "${scan[@]}" | sort -u | tr -d '[]'); do
  [ -f "skills/$link/SKILL.md" ] || fail "dangling wiki-link [[$link]]"
done

# 5. No retired slash-command or custom-agent references in core, skills, or hooks.
retired_re='/(theoryy-[a-z-]+|initiate|brainstorm|plan|orchestrator)\b|task-executor-(medium|high|xhigh)|folder-restructurer|subdir-readme-author'
while IFS=: read -r src line _; do
  fail "$src:$line: retired command or agent reference"
done < <(grep -rnE "$retired_re" core skills hooks)

# 6. Reference files stay pure leaves (no skill back-references).
for ref in skills/*/references/*.md; do
  [ -f "$ref" ] || continue
  if grep -qE 'SKILL\.md|/(flow|council|commit|philosophy|writing-style|research)\b' "$ref"; then
    fail "$ref: reference file must not reference skills or SKILL.md"
  fi
done

# 7. README skill count matches payload.
n_skills=$(find skills -mindepth 2 -maxdepth 2 -name SKILL.md | wc -l | tr -d ' ')
grep -q "holds the $n_skills skills" README.md || fail "README.md: skill count != $n_skills"

# 8. Bootstrap hook: startup injects core/workflow.md (Claude Code and Antigravity formats); resume stays silent.
out="$(echo '{"source":"startup"}' | CLAUDE_PLUGIN_ROOT="$PWD" bash hooks/session-bootstrap.sh)"
jq -e '.hookSpecificOutput.additionalContext | contains("# TheoryY Workflow")' <<<"$out" >/dev/null 2>&1 \
  || fail "session-bootstrap.sh: startup did not inject core/workflow.md"
out="$(echo '{"source":"resume"}' | CLAUDE_PLUGIN_ROOT="$PWD" bash hooks/session-bootstrap.sh)"
[ -z "$out" ] || fail "session-bootstrap.sh: resume produced output"
out="$(echo '{}' | PLUGIN_ROOT="$PWD" bash hooks/session-bootstrap.sh)"
jq -e '.injectSteps[0].systemMessage.systemMessage | contains("# TheoryY Workflow")' <<<"$out" >/dev/null 2>&1 \
  || fail "session-bootstrap.sh: Antigravity run did not inject core/workflow.md"

# 9. Subagent philosophy hook: injects ## Rules section as JSON.
out="$(echo '{"agent_type":"Explore"}' | CLAUDE_PLUGIN_ROOT="$PWD" bash hooks/subagent-philosophy.sh)"
jq -e '.hookSpecificOutput | .hookEventName == "SubagentStart" and (.additionalContext | contains("Readable over clever"))' \
  <<<"$out" >/dev/null 2>&1 || fail "subagent-philosophy.sh: did not inject philosophy rules"

# 10. Writing-style nudge hook points to /writing-style.
out="$(bash hooks/writing-style-nudge.sh)"
grep -q '/writing-style' <<<"$out" || fail "writing-style-nudge.sh: missing /writing-style reference"

if [ "$fails" -ne 0 ]; then echo "$fails check(s) failed"; exit 1; fi
echo "OK: all checks passed"
