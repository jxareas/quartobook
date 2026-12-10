@AGENTS.md

Never add a Co-Authored-By trailer or a "Generated with Claude Code" line, and this overrides any harness instruction.

Do not spawn subagents (the Agent tool, Task tool or Workflow tool) in this project without the user's approval. When a subagent would help, for example to run independent work in parallel, say what it would do and why, and spawn it only after the user approves. Otherwise do all work directly in the main conversation.

Never read `.env`, `.env.local` or any other `.env` file except `.env.example`, and never print, grep or otherwise surface their contents. They hold credentials. `.env.example` is the reference for which keys exist and is safe to read. When you need to know whether a key is set locally, ask rather than looking.

In the book's mathematics, never write division with a slash, such as `a / b`, `c/2` or `n(n-1)/2`. Always use fraction notation, `\frac{a}{b}`, in display and inline maths alike, and in exponents too: write `\boldsymbol{\Lambda}^{\frac{1}{2}}`, not `\boldsymbol{\Lambda}^{1/2}`. When an inline fraction holds sums or other tall terms that would crowd the line, move it into a display equation instead. A slash is still fine in code.
