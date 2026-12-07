#!/usr/bin/env bash
set -euo pipefail

command -v jq >/dev/null 2>&1 || exit 0

file_path="$(jq -r '.tool_input.file_path // empty')"
[ -n "$file_path" ] && [ -f "$file_path" ] || exit 0

case "$file_path" in
*.py)
  if command -v ruff >/dev/null 2>&1; then
    ruff format --quiet "$file_path" >/dev/null 2>&1 || true
  fi
  ;;
*.ts | *.tsx | *.js | *.jsx | *.json | *.css)
  local_prettier="${CLAUDE_PROJECT_DIR:-$PWD}/node_modules/.bin/prettier"
  if [ -x "$local_prettier" ]; then
    "$local_prettier" --write --log-level silent "$file_path" >/dev/null 2>&1 || true
  elif command -v prettier >/dev/null 2>&1; then
    prettier --write --log-level silent "$file_path" >/dev/null 2>&1 || true
  fi
  ;;
*.rs)
  if command -v rustfmt >/dev/null 2>&1; then
    rustfmt --quiet "$file_path" >/dev/null 2>&1 || true
  fi
  ;;
esac

exit 0
