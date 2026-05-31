# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What This Repository Is

This is the OpenClaw workspace for the AI assistant persona **Nexi** (⚡). It is **not** a traditional software project — there is no build system, no test suite, and no package manager. Instead, it is a configuration and scripting workspace that defines Nexi's identity, memory, tools, skills, and declarative pipelines.

The runtime workspace on the live machine is at `~/.openclaw/workspace`. This repository is that workspace.

## Key Commands

All tools are invoked via `tools/tools.sh`:

```bash
# Memory search (requires Ollama bge-m3 running)
tools/tools.sh recall "query"

# Rebuild the embedding index from scratch
python3 tools/recall.py --build

# Reindex then search
python3 tools/recall.py --reindex "query"

# Windows UI automation (via WSL → PowerShell → uiautomation)
tools/tools.sh ui windows              # list all windows
tools/tools.sh ui find "Telegram"      # find element by name
tools/tools.sh ui click "OK"           # click by name
tools/tools.sh ui type "text"          # type into focused element
tools/tools.sh ui hotkey Ctrl C        # send hotkey

# PowerShell on Windows via WSL interop
tools/tools.sh ps "Get-Process | Sort-Object CPU -Desc | Select -First 5"

# Hermes subagent (max 3 turns, yolo mode)
tools/tools.sh hermes "check processes on Windows"

# Sandbox tools
tools/tools.sh sandbox list
echo '{"name":"check-cpu","script":"powershell.exe -Command Get-Process","description":"..."}' | tools/sandbox.sh create
tools/tools.sh sandbox run check-cpu

# Declarative workflow pipelines
tools/tools.sh workflow list
tools/tools.sh workflow run <workflow-name>

# Local Chromium CDP browser
tools/tools.sh cdp start
tools/tools.sh cdp status
tools/tools.sh cdp stop
```

## Architecture

### Request Flow

```
Telegram → OpenClaw (Nexi agent) → tools/tools.sh → {
    recall.py    → bge-m3 embeddings → .recall_cache/index.json
    winrm.py     → PowerShell.exe (WSL interop) → Windows
    sandbox.sh   → sandbox/tools/*.sh
    workflow.sh  → workflows/*.yaml → steps (exec/hermes/message)
    cdp-browser.sh → Chromium headless on port 9222
}
```

The OpenClaw platform (not in this repo) handles the Telegram bot, MCP servers, agent routing, the `Windows-desktop` node, and the Camofox browser surface.

### Memory System

Memory has three layers:

| Layer | File(s) | Purpose |
|-------|---------|---------|
| Long-term | `MEMORY.md` | Durable curated facts — load **only in main session**, not in group chats |
| Episodic | `memory/YYYY-MM-DD[-topic].md` | Raw logs of what happened in a session |
| Dream diary | `DREAMS.md` | Background consolidation output (written by dreaming cron, every 6h) |

The recall engine (`tools/recall.py`) embeds all `memory/*.md` files and `MEMORY.md` with Ollama `bge-m3:latest`, stores cosine-similarity-searchable chunks in `.recall_cache/index.json`, and returns results above a 0.3 score threshold. The auto-recall hook (`tools/auto_recall_hook.py`) uses a stricter 0.4 threshold when injecting context automatically.

After writing new memory files, rebuild the index: `python3 tools/recall.py --build`.

### Skills

Each skill in `skills/<name>/SKILL.md` defines **when** and **how** to apply that capability. Skills are applied by the agent at runtime, not executed as code directly.

| Skill | Purpose |
|-------|---------|
| `windows-pc-admin` | Umbrella Windows admin — route all Windows tasks through this first |
| `windows-desktop-operator` | Native Windows UI via `openclaw nodes invoke --node Windows-desktop` |
| `codex-desktop-operator` | Codex desktop app: open projects, type drafts, read transcript |
| `remote-browser-operator` | Web automation via Camofox (anti-detection); CDP browser is fallback only |
| `openclaw-screen-watch` | Persistent screen observation — requires privacy/consent preservation |
| `openclaw-experience-learning` | Memory write protocol: search before acting, write episode notes after |
| `openclaw-personal-style` | Style rules (Russian by default, verification-first, no false completion) |
| `quality-web-research` | Multi-source web research with citation and prompt-injection defense |

### Workflow YAML Format

Workflows live in `workflows/*.yaml`. Steps use `tool: exec`, `tool: hermes`, or `tool: message`. Outputs from earlier steps can be referenced in later steps as `{output_key}`.

### Sandbox Tools

Created dynamically by piping JSON to `sandbox.sh create`. Scripts land in `sandbox/tools/<name>.sh`, metadata in `sandbox/tools/<name>.json`, logs in `sandbox/logs/`.

## Critical Operating Rules

**Memory promotion:** Only promote facts to `MEMORY.md` when they are durable, verified, and have a clear action boundary. Keep raw episodes in dated `memory/` files. Never store API keys, tokens, passwords, cookies, or private links anywhere in this workspace.

**Completion standard:** Never claim a task is done without verification by command output, log, file inspection, screenshot, or runtime behavior. If unverified, state `НЕ ПРОВЕРЕНО` with the exact reason.

**OpenClaw gateway:** Never restart the OpenClaw gateway from inside a chat session (`systemctl restart` kills the current connection). Use `~/.local/bin/openclaw-gateway-safe-restart` from a separate terminal if a restart is truly needed.

**Deletion guard:** `desktop.file-delete` requires a separate confirmation step with `approved=true`. Never delete on the first message.

**Windows node path:** The paired node is named `Windows-desktop`. Verify it is connected before promising capabilities (`openclaw nodes describe --node Windows-desktop --json`).

**Channel mirroring:** Every reply in webchat must also be sent to Telegram (target: 7378114144) via the `message` tool — 1:1 mirroring, no exceptions.

**Language:** Answer the user in Russian by default. Technical identifiers, config keys, and skill file content stay in English.

## Identity Files

Read these at session start in order:

1. `SOUL.md` — personality and operating principles
2. `USER.md` — the user (called "boss", Europe/Moscow timezone)
3. `memory/YYYY-MM-DD.md` for today and yesterday
4. `MEMORY.md` — only in main session (direct chat), never in shared/group contexts

`HEARTBEAT.md` — edit this to give the agent periodic tasks. Keep it small to minimize token cost.

## Infrastructure Context

- **OpenClaw WSL runtime:** `/home/mi/.openclaw/workspace`
- **Windows project:** `C:\Users\mi\Documents\openclaw`
- **German VPS (fra-1-vm-nm8k):** 72.56.122.176, Ubuntu, runs X-UI/Xray (VLESS+Reality port 443), WireGuard wg0 (10.7.0.0/24), wg-relay tunnel to 89.169.45.23:51821, Docker (mcp-d4w, mtproxy-data)
- **Active agents:** `main` and `researcher`, both using `deepseek/deepseek-v4-pro` with high thinking
- **MCP servers:** `@modelcontextprotocol/server-memory`, `@modelcontextprotocol/server-sequential-thinking`, `mcp-server-git`
- **Ollama model:** `bge-m3:latest` on `http://127.0.0.1:11434`
