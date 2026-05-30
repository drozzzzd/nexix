---
name: codex-desktop-operator
description: Use when the user asks OpenClaw to operate the native Codex desktop app on Windows: open Codex, choose or open a project, read the current Codex screen, type a draft into the Codex input box, take verification screenshots, or report what Codex last showed.
---

# Codex Desktop Operator

Use this skill for native Windows Codex app tasks. Do not improvise with blind coordinates first.

## Preflight

Verify the Windows node and Codex window:

```bash
openclaw nodes describe --node Windows-desktop --json
openclaw nodes invoke --node Windows-desktop --command desktop.process-list --params '{"filter":"Codex|codex"}' --json
openclaw nodes invoke --node Windows-desktop --command desktop.window-list --params '{}' --json
```

If Codex is not open, launch it:

```bash
openclaw nodes invoke --node Windows-desktop --command desktop.open-app --params '{"app":"codex","project":"simulation"}' --json
```

## Open Project

For "open project simulation / симуляция":

```bash
openclaw nodes invoke --node Windows-desktop --command desktop.open-app --params '{"app":"codex","project":"simulation"}' --json
```

Then verify with:

```bash
openclaw nodes invoke --node Windows-desktop --command desktop.focus-window --params '{"process":"Codex"}' --json
openclaw nodes invoke --node Windows-desktop --command desktop.screenshot --params '{"monitor":1}' --json
openclaw nodes invoke --node Windows-desktop --command desktop.analyze-screen --params '{"process":"Codex","monitor":1,"maxChars":12000}' --json
```

Send the screenshot only when the user asked for it, using the returned `wslPath`.

## Type Into Codex

Use UI Automation first:

```bash
openclaw nodes invoke --node Windows-desktop --command desktop.focus-window --params '{"process":"Codex"}' --json
openclaw nodes invoke --node Windows-desktop --command desktop.find-input --params '{"process":"Codex"}' --json
openclaw nodes invoke --node Windows-desktop --command desktop.set-text --params '{"process":"Codex","text":"<draft message>","clear":true}' --json
```

If `find-input` returns several candidates, prefer the visible `ControlType.Edit` candidate whose name starts with `Message` or contains `Enter to send`. Ignore large `ControlType.Document` candidates unless no edit candidate exists. Pass the edit center as `x`/`y` when needed:

```bash
openclaw nodes invoke --node Windows-desktop --command desktop.set-text --params '{"process":"Codex","x":123,"y":456,"text":"<draft message>","clear":true}' --json
```

To clear a Codex draft without sending it:

```bash
openclaw nodes invoke --node Windows-desktop --command desktop.set-text --params '{"process":"Codex","text":"","clear":true}' --json
```

Verify before claiming success:

```bash
openclaw nodes invoke --node Windows-desktop --command desktop.verify-text-visible --params '{"process":"Codex","text":"<unique fragment>"}' --json
openclaw nodes invoke --node Windows-desktop --command desktop.screenshot --params '{"monitor":1}' --json
```

If verification fails, say `НЕ РЕШЕНО` and report which step failed. Do not ask the user to circle the field until these attempts failed:

1. `focus-window`
2. `find-input`
3. `set-text` using UI Automation candidate
4. `set-text` using explicit candidate center
5. screenshot verification

## Report Last Codex State

For "what did Codex write last":

1. Focus Codex.
2. Prefer the combined observe command:

```bash
openclaw nodes invoke --node Windows-desktop --command desktop.analyze-screen --params '{"process":"Codex","monitor":1,"maxChars":20000}' --json
```

3. If the combined command is unavailable, read UI Automation text:

```bash
openclaw nodes invoke --node Windows-desktop --command desktop.window-text --params '{"process":"Codex","maxChars":20000}' --json
```

4. Analyze the returned `textLines`/`combinedText` as the current visible transcript. The newest visible Codex/assistant response is the latest assistant prose after the newest user request/status block, not the sidebar chat title, window title, toolbar labels, or command-log lines such as `Ran ...`, `Spawning ...`, or `Working for ...`.
5. If `truncated=true`, rerun with a larger `maxChars` before deciding what the last message is.
6. If UI Automation text does not expose enough transcript text, use the screenshot from `desktop.analyze-screen` or take a screenshot and honestly say text extraction is not verified.

Never invent Codex output from memory.

## Copy Last Codex Message

Keep this as separate primitives, not one hidden macro:

1. `desktop.focus-window` for Codex.
2. `desktop.window-text` with enough `maxChars`.
3. Analyze the latest assistant message from the returned text.
4. Copy exactly that text:

```bash
openclaw nodes invoke --node Windows-desktop --command desktop.clipboard-set --params '{"text":"<latest assistant message>"}' --json
openclaw nodes invoke --node Windows-desktop --command desktop.clipboard-get --params '{"maxChars":4000}' --json
```

Only claim the clipboard was updated when `clipboard-set` succeeds and `clipboard-get` returns the expected text or expected prefix.

## Send Last Codex Message To User

First identify the latest message by the `Report Last Codex State` workflow. Then deliver it through the active channel:

- If the request came from Telegram, reply in the same Telegram thread/channel using the normal OpenClaw channel response path.
- If sending manually through CLI is required, use the configured `message send` path and do not expose tokens or private dashboard URLs.
- Do not send screenshots or clipboard contents externally unless the user explicitly asked for that destination.

## Forward Telegram Request To A Codex Project

When the user asks from Telegram to send a request into a Codex project, treat these as independent steps:

1. Preserve the exact incoming Telegram request text as the payload.
2. Resolve the target project from the request. If the project is explicit, use it. If it is ambiguous, ask which project instead of guessing.
3. Open the target project:

```bash
openclaw nodes invoke --node Windows-desktop --command desktop.open-app --params '{"app":"codex","project":"<project>"}' --json
```

4. Focus Codex and set the input text with `desktop.set-text`.
5. Verify the draft is visible with `desktop.verify-text-visible` or screenshot.
6. Press Enter/send only if the user explicitly asked to send it. Otherwise leave it as a draft and report that it is ready.
