---
paths:
  - "**/*.{ts,tsx}"
  - "**/next.config.*"
  - "**/app.json"
---

# TypeScript, React, TanStack, Next.js & React Native

- Check installed package versions in `package.json` before using Next.js, TanStack, or React Native APIs; never guess across major versions.
- Rely on `typescript-lsp` diagnostics and definitions before running full `tsc` or `next build`.
- Run targeted verification (`npx tsc --noEmit` or single-file vitest/jest) instead of full production builds while iterating.
- Next.js: default to Server Components; add `"use client"` only at interactive leaves.
- React Native: verify platform-specific imports and avoid web-only DOM APIs.
