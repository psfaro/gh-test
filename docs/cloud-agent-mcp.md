# Copilot coding agent MCP configuration (Q171, Litware Q10, quiz R3, F5, D6)

Paste `cloud-agent-mcp.json` into **Settings > Copilot > MCP servers** (it is NOT read from a file).

| Server | Type | How the secret gets in |
|---|---|---|
| github-local | `local` (command + args) | `env` mapping: `"GITHUB_PERSONAL_ACCESS_TOKEN": "$COPILOT_MCP_GITHUB_PAT"` |
| github-remote-readonly | `http` (url) | `headers` mapping: `"Authorization": "Bearer $COPILOT_MCP_GITHUB_PAT"` |

Rules to remember:
- Secret names must start with `COPILOT_MCP_`; only those are visible to the MCP configuration.
- Reference them with a plain `$NAME` (or `${NAME}`), never `${{ secrets.NAME }}` - that is workflow YAML syntax.
- List specific read-only tools (`["list_issues", "get_issue"]`) rather than `["*"]` when the agent must only read.
- Compare with `.vscode/mcp.json`, the VS Code format, which uses `"servers"` and `${input:...}` prompts instead.
