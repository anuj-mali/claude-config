#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="$HOME/.claude"
mkdir -p "$CLAUDE_DIR"

link_item() {
  local src="$REPO_DIR/claude/$1"
  local dst="$CLAUDE_DIR/$1"

  if [ -e "$dst" ] && [ ! -L "$dst" ]; then
    local backup="${dst}.bak.$(date +%Y%m%d%H%M%S)"
    mv "$dst" "$backup"
    echo "Backed up existing $dst -> $backup"
  fi

  ln -sfn "$src" "$dst"
  echo "Linked $dst -> $src"
}

link_item "CLAUDE.md"
link_item "settings.json"
link_item "agents"
link_item "rules"
link_item "hooks"
link_item "skills"

echo ""
echo "Checking required LSP binaries on PATH..."
check_bin() {
  if command -v "$1" >/dev/null 2>&1; then
    echo "  [OK] $1 ($(command -v "$1"))"
  else
    echo "  [MISSING] $1 -> install with: $2"
  fi
}

check_bin "typescript-language-server" "npm install -g typescript-language-server typescript"
check_bin "pyright-langserver" "npm install -g pyright   (or: uv tool install pyright)"
check_bin "rust-analyzer" "rustup component add rust-analyzer"

echo ""
if command -v claude >/dev/null 2>&1; then
  echo "Installing official Claude Code LSP plugins..."
  claude plugin marketplace add anthropics/claude-plugins-official || true
  claude plugin install typescript-lsp@claude-plugins-official || true
  claude plugin install pyright-lsp@claude-plugins-official || true
  claude plugin install rust-analyzer-lsp@claude-plugins-official || true
else
  echo "Claude CLI not found on PATH; skipping plugin install."
fi

echo ""
echo "Setup complete. Restart Claude Code and run /status, /agents, and /plugin to verify."
