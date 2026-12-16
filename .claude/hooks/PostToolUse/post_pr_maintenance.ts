import { defineHook } from "cc-hooks-ts";

import { getPRNumberOfCurrentBranch } from "../../../tools/github";

export function buildPRMaintenanceContext(prNumber: number): string {
  return [
    `Check whether the title and body of PR #${prNumber} still match the latest state of the branch.`,
    "If they need an update, use the `prepare-issue-pr` skill.",
    "Remove from the body anything that is evident from the diff or CI.",
  ].join(" ");
}

const hook = defineHook({
  trigger: {
    PostToolUse: {
      Bash: true,
    },
  },

  run: async (c) => {
    const op = c.input.tool_response.gitOperation;
    if (!op) {
      return c.success();
    }

    let prNumber: number | null = null;
    if (op.pr?.action === "created") {
      prNumber = op.pr.number;
    } else if (op.push) {
      prNumber = await getPRNumberOfCurrentBranch(c.input.cwd);
    }

    if (prNumber == null) {
      return c.success();
    }

    return c.json({
      event: "PostToolUse",
      output: {
        hookSpecificOutput: {
          additionalContext: buildPRMaintenanceContext(prNumber),
          hookEventName: "PostToolUse",
        },
      },
    });
  },
});

if (import.meta.main) {
  const { runHook } = await import("cc-hooks-ts");
  await runHook(hook);
}
