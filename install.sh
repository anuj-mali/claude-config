#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="$HOME/.claude"
LOCAL_BIN="$HOME/.local/bin"

mkdir -p "$CLAUDE_DIR"

backup_if_real() {
  local target="$1"
  if [ -e "$target" ] && [ ! -L "$target" ]; then
    local backup="${target}.bak.$(date +%Y%m%d%H%M%S)"
    mv "$target" "$backup"
    echo "Backed up existing $target -> $backup"
  fi
}

link_file() {
  local src="$REPO_DIR/claude/$1"
  local dst="$CLAUDE_DIR/$1"
  mkdir -p "$(dirname "$dst")"
  backup_if_real "$dst"
  ln -sfn "$src" "$dst"
  echo "Linked $dst -> $src"
}

link_dir_entries() {
  local dir="$1"
  local src_dir="$REPO_DIR/claude/$dir"
  local dst_dir="$CLAUDE_DIR/$dir"

  [ -d "$src_dir" ] || return 0

  # Convert any previous directory-level symlink into a real directory
  if [ -L "$dst_dir" ]; then
    rm "$dst_dir"
  fi
  mkdir -p "$dst_dir"

  shopt -s nullglob
  for item in "$src_dir"/*; do
    local name
    name="$(basename "$item")"
    [ "$name" = ".gitkeep" ] && continue
    backup_if_real "$dst_dir/$name"
    ln -sfn "$item" "$dst_dir/$name"
    echo "Linked $dst_dir/$name -> $item"
  done
  shopt -u nullglob
}

echo "Linking Claude Code config files..."
link_file "CLAUDE.md"
link_file "settings.json"
link_dir_entries "agents"
link_dir_entries "rules"
link_dir_entries "hooks"
link_dir_entries "skills"

# Expose rustup's rust-analyzer on PATH via ~/.local/bin wrapper if missing
if ! command -v rust-analyzer >/dev/null 2>&1; then
  if command -v rustup >/dev/null 2>&1 && rustup which rust-analyzer >/dev/null 2>&1; then
    mkdir -p "$LOCAL_BIN"
    cat <<'EOF' >"$LOCAL_BIN/rust-analyzer"
#!/usr/bin/env bash
exec "$(rustup which rust-analyzer)" "$@"
EOF
    chmod +x "$LOCAL_BIN/rust-analyzer"
    hash -r
    echo ""
    echo "Created rust-analyzer wrapper at $LOCAL_BIN/rust-analyzer"
  fi
fi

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
check_bin "pyright-langserver" "uv tool install pyright"
check_bin "rust-analyzer" "rustup component add rust-analyzer"

echo ""
if command -v claude >/dev/null 2>&1; then
  echo "Installing official Claude Code LSP plugins..."
  claude plugin marketplace add anthropics/claude-plugins-official || true
  claude plugin install typescript-lsp@claude-plugins-official || true
  claude plugin install pyright-lsp@claude-plugins-official || true
  claude plugin install rust-analyzer-lsp@claude-plugins-official || true

  echo ""
  echo "Validating custom agents..."
  claude plugin validate "$REPO_DIR/claude/agents"
else
  echo "Claude CLI not found on PATH; skipping plugin install and validation."
fi

echo ""
echo "Setup complete. Restart Claude Code and run /status, /agents, and /plugin to verify."
