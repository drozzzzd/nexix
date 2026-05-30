# ⚡ Nexi Command Center

## Быстрый доступ ко всем инструментам

```bash
# Поиск в памяти (bge-m3, 56 чанков)
tools.sh recall "запрос"

# Управление Windows (uiautomation через PowerShell)
tools.sh ui windows                     # список всех окон
tools.sh ui find "Telegram"             # найти окно по имени
tools.sh ui click "OK"                  # клик по элементу
tools.sh ui type "привет"               # ввод текста
tools.sh ui hotkey Ctrl C               # горячие клавиши

# Задачи через Hermes
tools.sh hermes "проверь процессы на Windows"

# Sandbox — создание инструментов на лету
tools.sh sandbox list                   # список созданных инструментов
echo '{"name":"check-cpu","script":"powershell.exe -Command Get-Process | Sort-Object CPU -Descending | Select-Object -First 5","description":"Top 5 CPU processes"}' | sandbox.sh create
tools.sh sandbox run check-cpu          # запустить

# Workflow — декларативные пайплайны
tools.sh workflow list                  # список workflow
tools.sh workflow run morning-brief     # запустить workflow
```

## Состояние на 30.05.2026

| Компонент | Статус | Технология |
|-----------|--------|------------|
| Активная память | ✅ 56 чанков, recall работает | Ollama bge-m3 + косинусное сходство |
| Computer Use (UI) | ✅ 19 окон, клики/поиск по имени | uiautomation 2.0.29 + Python 3.14 |
| Sandbox | ✅ create/run/list | Bash + JSON |
| Workflow | ✅ декларативные пайплайны | YAML + subprocess |
| Auto-recall в loop | 🟡 script готов, ждёт интеграции | recall_hook.py |
| Multi-agent | 🟡 subagents есть, общая память — WIP | OpenClaw subagents |
