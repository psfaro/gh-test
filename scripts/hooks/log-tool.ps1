# postToolUse / postToolUseFailure / errorOccurred logger for Windows (Q6, Q43, Q126)
param([string]$EventName = "unknown")
$payload = [Console]::In.ReadToEnd().Trim()
if (-not $payload) { $payload = "null" }
New-Item -ItemType Directory -Force -Path logs | Out-Null
$line = '{"event":"' + $EventName + '","at":"' + (Get-Date).ToUniversalTime().ToString("o") + '","payload":' + ($payload -replace "`r?`n", "") + '}'
Add-Content -Path logs/copilot-tool-audit.jsonl -Value $line
'{}'
