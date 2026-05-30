---
name: remote-browser-operator
description: Use when the user asks through Telegram, local chat, dashboard, or another remote channel to operate a browser, search/open pages, click/type, capture screenshots/media, or complete web UI workflows. Prefer Camofox anti-detection browser automation for web tasks, fall back to Windows-desktop only for native UI or browser surface failures, and apply safe confirmation/channel-delivery rules.
---

# Remote Browser Operator

Use Camofox browser tools for remote web tasks. Do not use the built-in Chromium browser as the normal browser; it is reserved only for explicit diagnostics.

## Browser workflow

1. Check Camofox readiness when needed:

```bash
openclaw camofox status
openclaw camofox start
```

2. For requests like "open browser, find X, screenshot it":

Use `camofox_create_tab` with a direct URL or search URL, then call `camofox_snapshot`. Use `camofox_screenshot` only when visual proof is needed.

Prefer direct known URLs when the user names a site. Use `camofox_snapshot` before clicking search results or page controls. Use ref-based actions from snapshot output:

Use `camofox_click`, `camofox_type`, `camofox_navigate`, and `camofox_scroll` for follow-up actions.

Camofox screenshots return image tool output. Attach or send that media through the originating channel if supported. If the user requested delivery to a channel that is not configured, say that channel is not available and send to the current channel instead.

## Desktop screen and mouse

Full desktop screen/mouse control requires the paired Windows node. Before promising it, check:

```bash
openclaw nodes status
openclaw nodes describe --node Windows-desktop --json
```

Use browser automation for web pages. Use `windows-desktop-operator` for installed Windows apps, OS dialogs, and browser fallback. The real desktop command path is:

```bash
openclaw nodes invoke --node Windows-desktop --command desktop.screenshot --params "{}" --json
openclaw nodes invoke --node Windows-desktop --command desktop.window-list --params "{}" --json
openclaw nodes invoke --node Windows-desktop --command desktop.open-app --params '{"app": "codex", "project": "simulation"}' --json
openclaw nodes invoke --node Windows-desktop --command desktop.open-url --params '{"url": "https://example.com"}' --json
```

For native app/browser-surface fallback, prefer `desktop.open-app` and `desktop.open-url`; do not use `system.run` just to open Codex, a browser, or a URL. Use the `project` parameter when opening Codex or VS Code into a project.

If no node is paired, or screenshot capture fails, state the exact blocker and continue with browser-only automation when possible.

## Safety

Ask for explicit confirmation before:

- logging into accounts or handling 2FA codes;
- sending messages/posts/files to third parties;
- purchases, payments, irreversible account changes, or deleting data;
- screenshots that visibly include private chats, credentials, financial data, or personal documents.

Never reveal tokens or config secrets. Do not paste hidden auth tokens into chat. Keep external delivery scoped to the user-approved channel and recipient.

## Channel behavior

Telegram is configured as a channel and uses pairing for direct messages. If a new sender appears, approve pairing before allowing PC administration. VK is not available in the current bundled channel set unless a separate VK bridge/plugin is installed. If asked to send to VK before that bridge exists, explain that VK delivery is not configured and offer Telegram or another configured channel.
