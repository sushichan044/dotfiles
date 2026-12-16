import { defineHook } from "cc-hooks-ts";

import { createShell } from "../../../tools/utils/bun-sh";

declare module "cc-hooks-ts" {
  interface ToolSchema {
    mcp__deepwiki__ask_wiki_question: {
      input: {
        question: string;
        repoName: string | string[];
      };
      response: unknown;
    };
    mcp__deepwiki__read_wiki_contents: {
      input: {
        repoName: string;
      };
      response: unknown;
    };
    mcp__deepwiki__read_wiki_structure: {
      input: {
        repoName: string;
      };
      response: unknown;
    };
  }
}

const hook = defineHook({
  trigger: {
    PreToolUse: {
      mcp__deepwiki__ask_wiki_question: true,
      mcp__deepwiki__read_wiki_contents: true,
      mcp__deepwiki__read_wiki_structure: true,
    },
  },

  run: async (c) => {
    const sh = createShell({ cwd: c.input.cwd });

    if (Bun.which("gh") == null) {
      return c.json({
        event: "PreToolUse",
        output: {
          hookSpecificOutput: {
            hookEventName: "PreToolUse",
            permissionDecision: "deny",
            permissionDecisionReason:
              "Cannot check repository visibility since user has not installed GitHub CLI (gh).",
          },
          stopReason:
            "GitHub CLI (gh) is not installed. Please install it to check repository visibility on Claude Code Hooks.",
        },
      });
    }

    // ask_wiki_question accepts a list of repositories; every one must be public.
    const repoNames = [c.input.tool_input.repoName].flat();
    const checks = await Promise.all(
      repoNames.map(async (repoName) => {
        const result = await sh`gh repo view ${repoName} --json visibility --jq '.visibility'`;
        // "PUBLIC\n" -> "public"
        const isPublic = result.exitCode === 0 && result.text().trim().toLowerCase() === "public";
        return { isPublic, repoName };
      }),
    );

    const blocked = checks.find((check) => !check.isPublic);
    if (blocked == null) {
      return c.success();
    }

    return c.json({
      event: "PreToolUse",
      output: {
        hookSpecificOutput: {
          hookEventName: "PreToolUse",
          permissionDecision: "deny",
          permissionDecisionReason: `The GitHub repository "${blocked.repoName}" is not public or does not exist.`,
        },
      },
    });
  },
});

if (import.meta.main) {
  const { runHook } = await import("cc-hooks-ts");
  await runHook(hook);
}
