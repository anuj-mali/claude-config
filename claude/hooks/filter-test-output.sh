#!/usr/bin/env bash
set -euo pipefail

command -v jq >/dev/null 2>&1 || exit 0

input="$(cat)"
cmd="$(printf '%s' "$input" | jq -r '.tool_input.command // empty')"

# Skip empty, multiline/heredoc, already-wrapped, or already-filtered commands
[ -n "$cmd" ] || exit 0
[ "$(printf '%s\n' "$cmd" | wc -l)" -eq 1 ] || exit 0
case "$cmd" in
*run-filtered.sh* | *"| tail"* | *"| head"* | *"| grep"*) exit 0 ;;
esac

# Match noisy test and Rust check runners
if printf '%s' "$cmd" | grep -Eq '(^|[[:space:]])(uv[[:space:]]+run[[:space:]]+pytest|pytest|vitest|jest|npx[[:space:]]+(vitest|jest)|(npm|pnpm|yarn|bun)[[:space:]]+(run[[:space:]]+)?test|cargo[[:space:]]+(test|check|clippy))([[:space:]]|$)'; then
  quoted_cmd="$(printf '%s' "$input" | jq -r '.tool_input.command | @sh')"
  wrapped="\"\$HOME/.claude/hooks/run-filtered.sh\" $quoted_cmd"

  printf '%s' "$input" | jq -c --arg cmd "$wrapped" '{
    hookSpecificOutput: {
      hookEventName: "PreToolUse",
      updatedInput: (.tool_input + {command: $cmd})
    }
  }'
fi

exit 0
