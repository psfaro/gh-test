#!/usr/bin/env bash
# postToolUse / postToolUseFailure / errorOccurred logger (Q6, Q43, Q126).
mkdir -p logs
input="$(cat | tr -d '\n')"
printf '{"event":"%s","at":"%s","payload":%s}\n' "$1" "$(date -u +%FT%TZ)" "${input:-null}" >> logs/copilot-tool-audit.jsonl
echo '{}'
