#!/usr/bin/env bash
# preToolUse guard (Q40, Q126, Q144): reads the tool call as JSON on stdin and
# denies high-risk shell commands. Exit 0 + JSON decision on stdout.
input="$(cat)"
if echo "$input" | grep -Eq 'sudo |rm -rf /|curl[^|]*\|[[:space:]]*(ba)?sh|\.\./\.\./'; then
  echo '{"permissionDecision":"deny","permissionDecisionReason":"Blocked by repository guardrail hook: high-risk command or path outside the repo."}'
else
  echo '{}'
fi
