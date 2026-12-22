---
description: "Clarify ambiguities in plans with structured questions"
allowed-tools:
  - Write
  - Edit
  - Read
  - Grep
  - Glob
  - AskUserQuestion
# borrowed from https://github.com/fumiya-kume/claude-code/blob/a4da9358cc7b810e3ecec4f5f6b0b329eddce1c7/dig/commands/dig.md
# license is GPL-3.0
---

Read the current plan file and interview me with the `AskUserQuestion` tool until no open point would change the implementation. Cover the product spec, technical details, UI/UX, and anything else the plan leaves unclear.

- Give each option a brief pro and con.
- Offer options that fit the existing patterns in CLAUDE.md and the codebase.
- After each round of answers, write the decisions into the plan file, then re-read it for points those answers opened.

Finish by showing the decisions as a table (item, choice, reason, notes), followed by the next steps.
