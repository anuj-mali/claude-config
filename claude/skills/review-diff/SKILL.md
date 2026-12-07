---
name: review-diff
description: Review current git diff for bugs, security issues, and missing edge-case tests without re-reading unchanged files.
disable-model-invocation: true
---

Run `git status --short` and `git diff` (plus `git diff --cached` if staged changes exist). Do not read unchanged files unless a specific line in the diff requires checking a caller or type definition.

Audit strictly for:

1. Logic bugs, race conditions, or unhandled error paths (including Rust ownership/unwrap risks or React hook/hydration issues)
2. Security or data-integrity defects
3. Missing targeted tests for changed behavior

Ignore formatting and style nits (handled by auto-format hooks). Output findings grouped by severity (`Critical`, `Warning`) with exact `file:line` references, or reply `LGTM` if clean.
