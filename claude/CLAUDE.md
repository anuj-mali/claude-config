# Global Claude Code Workflow

## Delegation & Token Discipline

- Use the `Explore` subagent for codebase discovery and symbol lookup.
- For non-trivial changes, plan first (lock down file paths, types/interfaces, edge cases, and verification commands), then delegate implementation to the `coder` subagent.
- If `coder` fails to fix an error after 2 attempts, stop retrying on Haiku and resolve the blocker directly.
- Review changes via `git diff` rather than re-reading unchanged files.
- Keep responses concise; never echo entire files back in chat.
- Always run targeted single-file tests or fast typechecks before full build suites.
- Delegate large external docs, sprawling modules, or huge logs to `distiller` so raw bulk stays out of the main context.
- After completing a milestone or slice, invoke the `evaluator` subagent for independent verification before marking work done or committing.
