import { defineHook } from "cc-hooks-ts";

import { createOmakaseContext } from "../../tools/utils/omakase";

const DENY_ASK_USER_QUESTION = [
  "Omakase mode is ON for this working directory. The user has explicitly delegated decision-making to you.",
  "",
  "Do not ask the user via AskUserQuestion. Instead:",
  "- Research the options yourself. Use a subagent (Agent tool or codex:rescue) only for a large, independent investigation.",
  "- Proceed with the most reasonable action.",
  "- If you hit a genuine blocker that research cannot resolve, surface it as a plain text message with your tentative recommendation — do not fall back to AskUserQuestion.",
].join("\n");

function buildCompletionCheckReason(originalPrompt: string): string {
  return [
    "Before stopping, check that the user's request is complete.",
    "",
    "The user's most recent message was:",
    "---",
    originalPrompt,
    "---",
    "",
    "Ask yourself:",
    "1. Read together with the earlier conversation, is every part of the request addressed?",
    "2. Are there any loose ends, unfinished steps, or follow-up actions required?",
    "",
    "If the task is complete, you may stop. If not, continue working until it is done.",
    "Do not ask the user for confirmation. Proceed autonomously.",
  ].join("\n");
}

const hook = defineHook({
  trigger: {
    PreToolUse: {
      AskUserQuestion: true,
    },
    UserPromptSubmit: true,
    Stop: true,
  },

  run: async (c) => {
    const omakase = createOmakaseContext(c.input.cwd, c.input.session_id);

    switch (c.input.hook_event_name) {
      case "UserPromptSubmit": {
        if (!(await omakase.isEnabled())) {
          return c.success();
        }

        await omakase.setLastPrompt(c.input.prompt);
        return c.success();
      }

      case "PreToolUse": {
        if (!(await omakase.isEnabled())) {
          return c.success();
        }

        return c.json({
          event: "PreToolUse",
          output: {
            hookSpecificOutput: {
              hookEventName: "PreToolUse",
              permissionDecision: "deny",
              permissionDecisionReason: DENY_ASK_USER_QUESTION,
            },
          },
        });
      }

      case "Stop": {
        if (c.input.stop_hook_active) {
          return c.success();
        }
        if (!(await omakase.isEnabled())) {
          return c.success();
        }

        const originalPrompt = await omakase.getLastPrompt();
        if (originalPrompt === null) {
          return c.success();
        }

        return c.json({
          event: "Stop",
          output: {
            decision: "block",
            reason: buildCompletionCheckReason(originalPrompt),
          },
        });
      }
    }
  },
});

if (import.meta.main) {
  const { runHook } = await import("cc-hooks-ts");
  await runHook(hook);
}
