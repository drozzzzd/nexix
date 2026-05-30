# OpenClaw Durable Memory

## Operating Style

- The user wants Russian replies by default, direct factual status, and no false completion. Claims about results must be backed by a command, log, file inspection, screenshot, or runtime behavior.
- Keep secrets out of chat, memory, docs, reports, and skill files. Do not store Telegram bot tokens, API keys, passwords, cookies, session files, or one-time private links.
- For multi-step OpenClaw work, report what was done, what was not done, what was verified, what was not verified, risks, and the next concrete step.

## Current OpenClaw Setup

- The OpenClaw runtime workspace is `/home/mi/.openclaw/workspace`; the Windows helper project is `C:\Users\mi\Documents\openclaw`.
- Agents `main` and `researcher` use `deepseek/deepseek-v4-pro` as primary with `deepseek/deepseek-chat` as fallback, with high thinking. Both agents are configured with the `quality-web-research`, `openclaw-personal-style`, `openclaw-experience-learning`, and `openclaw-screen-watch` skills. Model was switched from `openai-codex/gpt-5.4` to `deepseek/deepseek-v4-pro` on 2026-05-30. The old gpt-5.5 runtime patch is archived under `/home/mi/.openclaw/runtime-patches/20260528-gpt55/` and no longer active.
- OpenClaw memory search is enabled with source `memory`. On 2026-05-27 it was verified as FTS-only because no embedding provider API key or local embedding provider is configured.
- The bundled `session-memory` hook is enabled and saves context on `/new` and `/reset`. The `memory-core` plugin provides `memory_search`, `memory_get`, and the `dreaming` command.
- `memory-core` dreaming was enabled on 2026-05-27 with frequency `0 */6 * * *` for reviewable background consolidation into `DREAMS.md` and qualified promotion into `MEMORY.md`.

## Preferences

- Technical specifications (ТЗ) must be written in English as downloadable `.md` files, with a short non-technical description in Russian.
- The user prefers direct, factual status reports — what was done, what was not done, what was verified, what was not verified, risks, next step.
- CRITICAL: Every message sent in webchat MUST also be sent to Telegram (target: 7378114144) via `message` tool. The user wants 1:1 mirroring — webchat and Telegram show the same content. This includes all replies, tool outputs, status updates. No exceptions.

## Safety Boundaries

- **CRITICAL: Never restart the OpenClaw gateway from inside a chat session.** `systemctl restart` or any inline restart command kills the current connection and interrupts the user's flow. If a restart is needed, use `~/.local/bin/openclaw-gateway-safe-restart` from a separate terminal/session, or ask the user to run it. Config changes hot-reload — a restart is almost never needed mid-conversation. If you already broke this rule and the user says "продолжи", pick up where you left off and apologize briefly.
- The Telegram user watcher is enabled because the user explicitly wants incoming Telegram user-account messages to be forwarded while other bot/CAS work continues. Keep it scoped: private chats plus the configured watched forum chats only, with no broad group indexing.
- If the user asks naturally to return to the last Telegram message/reply flow, treat that as a request for the watcher function, not as a normal LLM answer. Supported verified paths are the natural trigger handled by the watcher inbound claim, for example "вернуться к сообщению", and the explicit `/tgu_resume` command.
- Slash commands such as `/cas_resume` must pass through normal OpenClaw/CAS routing even when a Telegram watcher custom reply is waiting. Do not convert `/cas_resume` into a watcher action.
- If the user asks naturally to return to Codex/CAS, for example "вернись в Codex", the installed CAS plugin should show the same picker flow as `/cas_resume --projects` when the conversation is not already bound.
- `/cas_resume` in the installed CAS plugin should show `LIVE: ...` choices above normal thread/project choices when default Codex turns are active in the current CAS process and have a thread id. Choosing LIVE watches the active turn without stopping it; `/cas_detach` leaves watcher mode without interrupting the run. This was verified by runtime tests/typecheck/restart on 2026-05-27, but a real Telegram LIVE button click was not live-tested in that Codex session.
- `/cas_resume` live progress should keep one Telegram `Codex live log` message,
  edit it with new substeps, include summarized assistant `agentmessage`
  progress text, and send the final Codex report as a separate message. This
  assistant-progress patch was verified by CAS runtime tests/typecheck/restart
  on 2026-05-27, but a real owner-authored Telegram `/cas_resume` turn after the
  patch was not live-tested in the Telegram UI.
- The Windows `Windows-desktop` node can operate desktop UI, but desktop actions should be verified with node status, UI Automation output, screenshots, logs, or returned command results as appropriate.
- For native Windows screen/app questions, prefer `desktop.analyze-screen`
  (`desktop.analyze` alias) before acting. On 2026-05-27 it was verified through
  `nodes invoke` to return screenshot metadata/path, monitor layout, visible
  windows, active Codex UI Automation text, input candidates, and safety flags.
- Deletion is not allowed from the first message. `desktop.file-delete` now
  requires a separate confirmation step and `approved=true`; the bridge rejects
  deletion outside safe roots, directories, and reparse points. This low-level
  guard was verified with a temporary file under `D:\OpenClaw\tmp`.

## Infrastructure

### German VPS (fra-1-vm-nm8k)
- IP: 72.56.122.176, Ubuntu 6.8.0-117, root access via SSH key
- SSH key stored at `~/.ssh/tmp_keys/germany_vps_key` (do not store key material in memory)
- **X-UI/Xray**: VLESS + XTLS-Reality on port 443, ~60 clients, panel on 127.0.0.1:2096, Xray config at `/usr/local/x-ui/bin/config.json`
- **WireGuard wg0**: 10.7.0.0/24, port 51820, one client peer (10.7.0.2/32), NAT via wg-iptables.service
- **WireGuard wg-relay**: tunnel to 89.169.45.23:51821 (upstream relay), 10.200.0.2/30, keepalive 25s
- **Docker**: mcp-d4w, mtproxy-data containers; Docker networks on 172.17-19 ranges
- **Monitoring**: Zabbix agent on 127.0.0.1:10050
- Last major incident 2026-05-29: wg-quick@wg0 was masked since April 15, wg-relay was down. Bringing up wg-relay restored service per user confirmation.

## Learning Loop

- Before non-trivial work, check relevant memory or handoff files when the task may depend on previous OpenClaw setup, known limits, or user preferences.
- After meaningful work, write a dated `memory/*.md` experience note with outcome, evidence, lesson, and remaining risks.
- Promote only durable verified facts into `MEMORY.md`; keep detailed episodes in dated memory files.
- Procedural improvements belong in skills or docs only after the workflow is stable and verified.
