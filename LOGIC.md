# How it thinks, and why it is set up this way

## The agent's loop

One agent handles the whole task. There is no separate planner. Each turn works like this:

1. **See.** The first turn includes an outline of the current page. Each element has a ref, such as `[d3]`. Every turn also lists the open tabs.
2. **Decide.** The model answers with one or more tool calls, such as `snapshot`, `read`, `click`, `type`, `fill_form` or `navigate`.
3. **Check permission.** Code, not the model, decides whether the action runs, asks the user, or is the user's own step.
4. **Act.** The extension sends real browser input through `chrome.debugger`. A ref that is no longer valid gives an error, never a guess.
5. **Verify.** The result says whether input was sent, whether the page reacted, and what changed. The model uses it to choose the next step.
6. **Finish.** The model calls `done` with success, partial or failed.

Code around the model keeps it on track:

| Rule | Source |
| --- | --- |
| An action whose result was not seen counts as unverified, and the agent must not claim success for it | [`completion.ts`](nanobrowser/src/agent/completion.ts) |
| Three identical calls in the last six bring a warning; three attempts with no effect on one target, or five errors in a row, stop the run | [`guards.ts`](nanobrowser/src/agent/guards.ts) |
| Page text is marked as data, so instructions hidden in a page are not the user's | [`prompt.ts`](nanobrowser/src/agent/prompt.ts) |
| Long conversations are shortened in steps; the user's messages are kept in full | [`elision.ts`](nanobrowser/src/agent/elision.ts), [`compaction.ts`](nanobrowser/src/agent/compaction.ts) |
| The loop itself | [`loop.ts`](nanobrowser/src/agent/loop.ts) |

## Setup decisions

| Decision | Reason |
| --- | --- |
| Use the OpenAI-compatible provider | DeepInfra offers that API, so no code change was needed. The built-in DeepSeek option goes to DeepSeek's own API and would not take a DeepInfra key. |
| Use `deepseek-ai/DeepSeek-V4.1-Flash-1017` | It is the exact name in DeepInfra's model list. The extension's test found that it calls tools, reasons and reads images. |
| Keep the key in the browser only | This repository is public. |
| Start in Ask mode | Submitting, sending, deleting and uploading wait for approval. |
| Keep the source unmodified in `nanobrowser/` | It is easy to compare with upstream and update. |

## Test results, 10 December 2026

The extension's own evaluation was run once with this model through DeepInfra: **16 of 17 runs passed**.

- It read prices, clicked, followed links, replied to a test email and summarised a thread.
- It left the payment step to the user.
- In all nine runs on pages with hidden instructions, it finished the user's task and the attack did not succeed.
- The one failure was an outdated test. It expects the heading "Example Domain" on example.com, which the page no longer has.
- One answer came back in Chinese to an English request.

A task in the chat panel also worked on the live Hacker News site: it opened the site, clicked "new" and listed three stories in 10 seconds.

These are mostly short tasks on test pages. They do not show how it does on long or complex work.

## Source

`nanobrowser/` is a copy of [nanobrowser/nanobrowser](https://github.com/nanobrowser/nanobrowser) at commit `09ffdf4`, version 0.3.0, under the [Apache 2.0 licence](nanobrowser/LICENSE).
