---
name: handoff
description: Write a compact HANDOFF.md summarizing current task state before running /clear.
disable-model-invocation: true
---

Write a concise `HANDOFF.md` in the repository root so a fresh session can resume this task with zero prior context.

Include only these sections (keep total length under 60 lines):

1. **Goal:** One-sentence summary of what we are building or fixing.
2. **Decisions Made:** Key architectural or API choices already settled.
3. **Modified Files:** Exact file paths changed so far and why.
4. **Remaining Steps:** Ordered checklist of exact next actions.
5. **Verification Command:** Exact targeted test/typecheck/cargo command to confirm completion.

Do not include chat transcripts, dead-end attempts, or code snippets already committed to disk. After writing `HANDOFF.md`, tell the user it is ready to `/clear` and resume with `Read HANDOFF.md and continue`.
