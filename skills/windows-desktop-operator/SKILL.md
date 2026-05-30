---
name: windows-desktop-operator
description: Use when the user asks OpenClaw to inspect or operate native Windows desktop UI through the paired Windows-desktop node: screenshots, cursor/mouse, typing, hotkeys, window inspection, URL opening, and Windows node system commands for local PC administration. Use for local UI tasks, installed Windows apps, and desktop fallback when browser automation is insufficient.
---

# Windows Desktop Operator

Use this skill when the user asks OpenClaw to see or operate the Windows desktop.

The Windows desktop node is named `Windows-desktop`. Before using it, verify it is connected:

```bash
openclaw nodes describe --node Windows-desktop --json
```

Expected capabilities include `desktop` and commands such as:

- `desktop.screenshot`
- `desktop.analyze`
- `desktop.analyze-screen`
- `desktop.monitors`
- `desktop.cursor`
- `desktop.move`
- `desktop.click`
- `desktop.doubleclick`
- `desktop.rightclick`
- `desktop.scroll`
- `desktop.type`
- `desktop.key`
- `desktop.hotkey`
- `desktop.window-list`
- `desktop.process-list`
- `desktop.focus-window`
- `desktop.find-input`
- `desktop.find-text`
- `desktop.window-text`
- `desktop.set-text`
- `desktop.verify-text-visible`
- `desktop.clipboard-get`
- `desktop.clipboard-set`
- `desktop.copy-selection`
- `desktop.open-url`
- `desktop.open-app`
- `desktop.file-info`
- `desktop.file-list`
- `desktop.file-read`
- `desktop.file-write`
- `desktop.file-delete`
- `desktop.test`
- `system.run.prepare`
- `system.run`
- `system.which`
- `browser.proxy`

Use `openclaw nodes invoke` to operate the desktop:

```bash
openclaw nodes invoke --node Windows-desktop --command desktop.screenshot --params "{}" --json
openclaw nodes invoke --node Windows-desktop --command desktop.analyze-screen --params '{"monitor": 1, "maxChars": 12000}' --json
openclaw nodes invoke --node Windows-desktop --command desktop.monitors --params "{}" --json
openclaw nodes invoke --node Windows-desktop --command desktop.move --params '{"x": 960, "y": 540}' --json
openclaw nodes invoke --node Windows-desktop --command desktop.click --params '{"x": 960, "y": 540}' --json
openclaw nodes invoke --node Windows-desktop --command desktop.type --params '{"text": "hello"}' --json
openclaw nodes invoke --node Windows-desktop --command desktop.window-list --params "{}" --json
openclaw nodes invoke --node Windows-desktop --command desktop.process-list --params '{"filter": "codex|Code"}' --json
openclaw nodes invoke --node Windows-desktop --command desktop.focus-window --params '{"process": "Codex"}' --json
openclaw nodes invoke --node Windows-desktop --command desktop.find-input --params '{"process": "Codex"}' --json
openclaw nodes invoke --node Windows-desktop --command desktop.set-text --params '{"process": "Codex", "text": "draft text", "clear": true}' --json
openclaw nodes invoke --node Windows-desktop --command desktop.open-app --params '{"app": "codex", "project": "simulation"}' --json
openclaw nodes invoke --node Windows-desktop --command desktop.window-text --params '{"process": "Codex", "maxChars": 12000}' --json
openclaw nodes invoke --node Windows-desktop --command desktop.clipboard-set --params '{"text": "text to copy"}' --json
openclaw nodes invoke --node Windows-desktop --command desktop.clipboard-get --params '{"maxChars": 2000}' --json
```

Operating rules:

- Prefer `desktop.screenshot` before and after actions that depend on visual state.
- For questions such as "what is on the screen / in that app", prefer `desktop.analyze-screen` first. It returns screenshot metadata/path, monitor layout, cursor, visible windows, UI Automation text, and UI Automation input candidates in one JSON result.
- Prefer `desktop.monitors` before coordinate work on multi-monitor layouts. The current PC can report two displays and the full virtual desktop may contain blank areas between monitor rectangles.
- `desktop.screenshot` accepts `{ "monitor": 0 }` or `{ "monitor": 1 }` to capture one display. Use this instead of all-monitors capture when the user refers to one screen.
- `desktop.screenshot` returns `path`, `wslPath`, `screens`, `origin`, and `image.appearsBlack`. Use `wslPath` for Telegram media delivery when present.
- If `desktop.screenshot` is unavailable, use `desktop.window-list`, browser automation, or command output and report the screenshot blocker.
- Use coordinates from the screenshot dimensions and keep cursor movements deliberate.
- When a screenshot is saved under `/tmp/openclaw`, it can be sent through Telegram with `openclaw message send --channel telegram --target <chat_id> --media <wslPath>`.
- Avoid destructive actions unless the user explicitly asks and the target is clear.
- Never delete files or GUI content from the first message. For deletion, send a separate Telegram/local confirmation message with explicit buttons for "delete" and "cancel"; execute only the exact approved action, and pass `approved=true` to `desktop.file-delete`.
- For text entry in native apps, prefer UI Automation before raw coordinates:
  1. `desktop.focus-window` by `process`, `title`, or `processId`.
  2. `desktop.find-input` for visible input candidates.
  3. `desktop.set-text` with `process`/`title`, or with explicit `x`/`y` from `find-input`.
  4. Verify with `desktop.screenshot` and, when UI Automation exposes text, `desktop.verify-text-visible`.
- Use raw `desktop.click` + `desktop.type` only after `find-input` cannot see a usable field.
- For reading visible app text, use `desktop.window-text` before OCR/screenshot guessing. It reads UI Automation names and TextPattern text where the app exposes it. Treat `truncated=true` as incomplete and rerun with a higher `maxChars` before deciding what the latest message is.
- For clipboard work, keep it as its own step: use `desktop.clipboard-set` only after you have already identified the exact text to copy, and verify with `desktop.clipboard-get` when safe. Use `desktop.copy-selection` only when a visible selection already exists or after you deliberately created one.
- Never ask the user to mark a field on a screenshot until `focus-window`, `find-input`, `set-text`, Tab-focus, and a screenshot retry were attempted and reported.
- For app launches, prefer `desktop.open-app` instead of shelling out through PowerShell. Supported app aliases include `codex`, `code`, `vscode`, `explorer`, `terminal`, and `openclaw-dashboard`. For Codex/VS Code project opening, pass `project` as a path or project name, for example `{"app":"codex","project":"simulation"}`.
- For process inspection, prefer `desktop.process-list` instead of shelling out through PowerShell.
- For file work, prefer `desktop.file-info`, `desktop.file-list`, `desktop.file-read`, `desktop.file-write`, and `desktop.file-delete` instead of shelling out through PowerShell. `desktop.file-delete` is expected to fail unless the separate confirmation step already happened and `approved=true` is present.
- Current owner-requested mode is full access: do not ask command approvals for routine shell, file, or desktop actions. Keep destructive actions narrow and verify after execution.
- Do not call `system.run` or `system.run.prepare` through `nodes invoke`; OpenClaw reserves those for the exec tool path. If shell/admin execution is needed, use the native exec tool with `host=node`/`node=Windows-desktop`.
- Ask confirmation before clicks/typing that submit forms, delete data, change settings, send messages, install/uninstall software, or expose private data.
- `desktop.test` is not read-only: it moves the mouse, creates a screenshot, and injects a keyboard self-test. Use it only when interactive movement/input is acceptable.
- If `desktop.test` fails, do not claim full desktop control works; inspect the payload and logs.

Verification command:

```bash
openclaw nodes invoke --node Windows-desktop --command desktop.test --params "{}" --json
```
