#!/bin/bash
# ⚡ Nexi + Hermes Tool Runner v2
# Единая точка вызова всех инструментов
TOOLS_DIR="$HOME/.openclaw/workspace/tools"
PYTHON_WIN="/mnt/c/Users/mi/AppData/Local/Programs/Python/Python314/python.exe"
PSHELL="/mnt/c/Windows/System32/WindowsPowerShell/v1.0/powershell.exe"

run_ps() { "$PSHELL" -Command '$env:PYTHONIOENCODING="utf-8"; '"$*" 2>/dev/null; }

case "${1:-}" in
  recall)   shift; python3 "$TOOLS_DIR/recall.py" "$@" 2>/dev/null ;;
  
  ui)
    shift
    case "${1:-}" in
      windows)    run_ps "& '$PYTHON_WIN' C:\\temp\\ui_action.py windows" ;;
      find)       run_ps "& '$PYTHON_WIN' C:\\temp\\ui_action.py find '$2'" ;;
      click)      run_ps "& '$PYTHON_WIN' C:\\temp\\ui_action.py click '$2' ${3:+'$3'}" ;;
      type)       run_ps "& '$PYTHON_WIN' C:\\temp\\ui_action.py type '$2' ${3:+'$3'}" ;;
      hotkey)     shift; run_ps "& '$PYTHON_WIN' C:\\temp\\ui_action.py hotkey $*" ;;
      *)          echo "ui {windows|find <t>|click <n>|type <t>|hotkey <k>}" ;;
    esac
    ;;
    
  hermes)   shift; hermes chat -q "$*" -Q --yolo --max-turns 3 2>&1 | tail -1 ;;
  ps)       shift; python3 "$TOOLS_DIR/winrm.py" "$@" 2>/dev/null ;;
  sandbox)  shift; bash "$TOOLS_DIR/sandbox.sh" "$@" ;;
  workflow) shift; bash "$TOOLS_DIR/workflow.sh" "$@" ;;
  cdp)      shift; bash "$TOOLS_DIR/cdp-browser.sh" "${1:-status}" ;;
  
  *) echo "⚡ Nexi Tools v2:"
     echo "  recall <q>    — память (bge-m3)"
     echo "  ui windows    — окна Windows"
     echo "  ui find <t>   — найти элемент"
     echo "  ui click <n>  — клик"
     echo "  ui type <t>   — ввод текста"
     echo "  ps <cmd>      — PowerShell на Windows"
     echo "  hermes <q>    — задача Hermes"
     echo "  cdp status    — локальный CDP браузер"
     echo "  sandbox ...   — создать/запустить tool"
     echo "  workflow ...  — пайплайны" ;;
esac
