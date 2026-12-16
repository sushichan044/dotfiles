import { defineHook } from "cc-hooks-ts";
import { Temporal } from "temporal-polyfill-lite";

const hook = defineHook({
  trigger: {
    UserPromptSubmit: true,
  },

  run: (c) => {
    const timestamp = Temporal.Now.zonedDateTimeISO("Asia/Tokyo").toLocaleString("ja-JP");

    return c.json({
      event: "UserPromptSubmit",
      output: {
        hookSpecificOutput: {
          additionalContext: `Current time (JST): ${timestamp}`,
          hookEventName: "UserPromptSubmit",
        },
      },
    });
  },
});

if (import.meta.main) {
  const { runHook } = await import("cc-hooks-ts");
  await runHook(hook);
}
