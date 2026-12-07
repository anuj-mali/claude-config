---
paths:
  - "**/*.py"
  - "**/pyproject.toml"
---

# Python (uv)

- Always use `uv` for environment and package management (`uv add`, `uv add --dev`, `uv sync`, `uv run`); never invoke raw `pip` or global `python`.
- Run targeted checks via `uv run pytest path/to/test.py -q --tb=short` and `ruff check <file>` instead of the full test suite while iterating.
- Add explicit type annotations so `pyright-lsp` catches regressions immediately.
- If `pyright-lsp` cannot resolve installed imports, ensure `pyproject.toml` sets `[tool.pyright]` with `venvPath = "."` and `venv = ".venv"` and run `uv sync`.
