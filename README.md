# ⚡ Nexi — OpenClaw AI Assistant Workspace

**Один клик до умного ассистента.** Скачай → запусти → готово.

## Что внутри

| Компонент | Описание |
|-----------|----------|
| 🧠 **Recall Engine** | Векторная память bge-m3 — авто-recall прошлых решений |
| 🖥️ **UI Scanner** | uiautomation — видит 19+ окон, кликает по имени |
| 🔧 **Sandbox** | Создание инструментов на лету |
| ⚙️ **Workflow** | Декларативные пайплайны |
| 🌐 **CDP Browser** | Локальный Chromium (без облака) |
| ⚡ **WinRM/PowerShell** | Прямое управление Windows |
| 🔌 **MCP Servers** | memory, git, sequential-thinking |
| 🎯 **8 Skills** | windows-pc-admin, desktop-operator, remote-browser, screen-watch, etc |

## Быстрый старт

```bash
git clone https://github.com/drozzzzd/openclaw-nexi.git ~/.openclaw/workspace
```

### Требования
- OpenClaw 2026.5+ с Telegram-ботом
- Ollama с моделью `bge-m3:latest`
- Python 3.12+ на Windows (для uiautomation)
- PowerShell (для WinRM)

### Установка зависимостей

```bash
# Ollama (память)
ollama pull bge-m3:latest

# Python (Windows)
pip install uiautomation

# MCP-серверы
npm install -g @modelcontextprotocol/server-memory @modelcontextprotocol/server-sequential-thinking
uvx mcp-server-git --help

# Сборка индекса памяти
python3 tools/recall.py --build
```

### Команды

```bash
tools.sh recall "запрос"        # 🧠 поиск в памяти
tools.sh ui windows             # 🖥️ окна Windows
tools.sh ui find "Notepad"      # 🔍 найти элемент
tools.sh ui click "OK"          # 👆 клик
tools.sh ps "Get-Process"       # ⚡ PowerShell
tools.sh hermes "задача"        # 🤖 задача Hermes
tools.sh cdp status             # 🌐 CDP браузер
tools.sh sandbox list           # 🔧 sandbox-инструменты
tools.sh workflow run morning   # ⚙️ workflow
```

## Архитектура

```
Telegram → OpenClaw (Nexi) → tools.sh → {
    recall (bge-m3) → память
    ui (uiautomation) → Windows
    ps (WinRM) → PowerShell
    cdp → Chromium
    hermes → WSL backend
    sandbox → инструменты на лету
    workflow → пайплайны
}
```

## Безопасность

⚠️ **Никогда** не коммитьте `secrets/`, `.env`, API-ключи, токены.
`.gitignore` уже настроен.

---

Built by Nexi + Hermes | 30.05.2026
