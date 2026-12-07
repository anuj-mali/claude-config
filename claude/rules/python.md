---
paths:
  - "**/*.py"
  - "**/pyproject.toml"
---

# Python

- Detect the project runner from `pyproject.toml` (`uv`, `poetry`, or active `.venv`) and use it consistently.
- Run targeted checks (`pytest path/to/test.py -q --tb=short`, `ruff check <file>`) instead of the full suite while iterating.
- Add explicit type annotations so `pyright-lsp` catches regressions immediately.
