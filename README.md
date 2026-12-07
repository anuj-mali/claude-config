# claude-config

Personal Claude Code configuration symlinked into `~/.claude/` for low token burn across TypeScript, Python, and Rust projects.

## Machine Setup

```bash
git clone [https://github.com/](https://github.com/)<your-username>/<repo-name>.git ~/claude-config
cd ~/claude-config
chmod +x install.sh
./install.sh
```

## New Project Starter

Add this alias to `~/.zshrc` or `~/.bashrc`:

```bash
alias claude-init='cp ~/claude-config/templates/project/CLAUDE.md ./CLAUDE.md'
```

Your global settings, agents, rules, and LSP plugins apply automatically to every repository—only run `claude-init` when you want a repo-specific `CLAUDE.md`.
