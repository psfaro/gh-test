# preToolUse guard for Windows (Q40, Q126, Q144)
$inputJson = [Console]::In.ReadToEnd()
if ($inputJson -match 'sudo |rm -rf /|Remove-Item .*-Recurse .*[A-Z]:\\|curl[^|]*\|\s*(ba)?sh|\.\./\.\./|\.\.\\\.\.\\') {
  '{"permissionDecision":"deny","permissionDecisionReason":"Blocked by repository guardrail hook: high-risk command or path outside the repo."}'
} else {
  '{}'
}
