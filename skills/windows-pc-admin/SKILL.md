---
name: windows-pc-admin
description: Use when the user wants OpenClaw to act as a universal administrator for this Windows PC from Telegram, local dashboard/browser, or another channel: troubleshoot, configure, install or update apps, inspect files/processes/services, automate local Windows UI, use browser automation, remember context, or coordinate delivery with safe confirmations.
---

# Windows PC Admin

Use this as the umbrella workflow for administering this Windows PC.

## Preflight

Before claiming capability, check the relevant surface:

```bash
openclaw gateway status
openclaw channels status --json --probe
openclaw nodes describe --node Windows-desktop --json
openclaw browser status
openclaw memory status --json
```

## Routing

- Web pages and browser tasks: use the OpenClaw browser plugin first.
- Native Windows UI, installed apps, cursor, clicks, window/process list, app launch, and URL opening: use the `Windows-desktop` node.
- Windows file work: prefer `desktop.file-info`, `desktop.file-list`, `desktop.file-read`, `desktop.file-write`, and `desktop.file-delete`.
- Windows shell/admin work: use the native exec tool with `host=node` and `node=Windows-desktop`; do not call `system.run` through `nodes invoke`.
- OpenClaw/gateway/memory work: use the WSL OpenClaw CLI.
- Long-running or broad investigations: use subagents where independent work can run in parallel.

## Windows Commands

The paired node is named `Windows-desktop`. It may expose:

```text
desktop.screenshot
desktop.analyze
desktop.analyze-screen
desktop.monitors
desktop.cursor
desktop.move
desktop.click
desktop.doubleclick
desktop.rightclick
desktop.scroll
desktop.type
desktop.key
desktop.hotkey
desktop.window-list
desktop.process-list
desktop.focus-window
desktop.find-input
desktop.find-text
desktop.window-text
desktop.set-text
desktop.verify-text-visible
desktop.clipboard-get
desktop.clipboard-set
desktop.copy-selection
desktop.open-url
desktop.open-app
desktop.file-info
desktop.file-list
desktop.file-read
desktop.file-write
desktop.file-delete
desktop.test
system.run.prepare
system.run
system.which
browser.proxy
```

Verify the exact command list before using it. If a command fails, report the exact failure instead of assuming it worked.

Use `desktop.open-app` for approved app aliases such as `codex`, `code`, `vscode`, `explorer`, `terminal`, and `openclaw-dashboard`. It accepts `project` for Codex/VS Code project opening, for example `{"app":"codex","project":"simulation"}`. Use `desktop.process-list` for process checks. These routine actions should not go through shell execution.

Use `desktop.window-text` for visible UI text extraction when a native app exposes UI Automation text. Use `desktop.clipboard-set`, `desktop.clipboard-get`, and `desktop.copy-selection` as separate clipboard primitives; do not hide read/analyze/copy/send inside one opaque script.

Use `desktop.analyze-screen` as the first native GUI observe command when the user asks what is currently on the screen or in an application. It returns screenshot metadata/path, monitor layout, cursor position, visible windows, UI Automation window text, and input candidates. Do not bundle actions into this observe step.

For native UI input, do not ask the user to point at a screenshot first. Use the structured path:

```bash
openclaw nodes invoke --node Windows-desktop --command desktop.focus-window --params '{"process":"Codex"}' --json
openclaw nodes invoke --node Windows-desktop --command desktop.find-input --params '{"process":"Codex"}' --json
openclaw nodes invoke --node Windows-desktop --command desktop.set-text --params '{"process":"Codex","text":"draft text","clear":true}' --json
```

Only fall back to raw coordinates after UI Automation does not expose a usable input and after a screenshot-based retry fails. Always verify with `desktop.screenshot` or `desktop.verify-text-visible` before saying text was entered.

## Screenshots And Files

For multi-monitor work, call `desktop.monitors` first. The current Windows layout can include two monitors with a non-zero virtual desktop origin, so the top-left of an all-monitor screenshot may be blank even when capture works.

Prefer per-monitor screenshots:

```bash
openclaw nodes invoke --node Windows-desktop --command desktop.screenshot --params '{"monitor":1}' --json
```

Use the returned `wslPath` for Telegram media. Default screenshots from the Windows node should land under `/tmp/openclaw`, which is allowed for media delivery:

```bash
openclaw message send --channel telegram --target <chat_id> --media /tmp/openclaw/<file>.png --force-document --json
```

Do not send real desktop screenshots or files to Telegram unless the user explicitly requested that specific destination. For delivery tests, use a non-sensitive test PNG.

## Memory

Writable memory lives at:

```text
/home/mi/.openclaw/workspace/MEMORY.md
/home/mi/.openclaw/workspace/memory/
```

Use dated memory notes under `memory/YYYY-MM-DD.md` for operational facts, user preferences, machine inventory, and recurring troubleshooting notes. Never store secrets, tokens, passwords, 2FA codes, private keys, or financial data.

After writing memory, run:

```bash
openclaw memory index --force
openclaw memory status --json
```

Search before repeating investigation:

```bash
openclaw memory search "windows desktop node"
```

## Telegram And Local UI

Telegram is configured via `channels.telegram.tokenFile` and runs in polling mode. New Telegram users must be paired/approved before they can operate the bot. Do not send messages, screenshots, or files to external recipients unless the user explicitly asked for that specific destination.

The local dashboard is on `http://127.0.0.1:18789/`. Dashboard URLs can contain auth tokens; never paste or expose those tokens.

## Safety

Current owner-requested mode is full access: do not ask command approvals for routine shell, file, or desktop actions. Deletion is the exception: never delete from the first message. Send a separate confirmation message/card with explicit buttons, execute only the exact approved target, and pass `approved=true` to `desktop.file-delete`. Keep destructive actions narrow, avoid guessing targets, and verify after execution.

For visual actions, inspect state first and verify after the action. For shell actions, keep commands narrow and report stdout/stderr or the resulting state.

## Completion Rule

Never say the task is done until it was verified by command output, status, browser snapshot, screenshot, file inspection, or a comparable fact. If verification fails, report `НЕ РЕШЕНО` with the exact blocker.
