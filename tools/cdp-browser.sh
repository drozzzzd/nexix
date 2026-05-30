#!/bin/bash
# Nexi Local CDP Browser — запуск локального Chromium с DevTools Protocol
# для Hermes (низкая latency, высокая приватность)
# Usage: cdp-browser.sh start    → запустить браузер с CDP на порту 9222
#        cdp-browser.sh status   → проверить статус
#        cdp-browser.sh stop     → остановить

CHROMIUM="/home/mi/.cache/ms-playwright/chromium-1217/chrome-linux64/chrome"
CDP_PORT=9222
PROFILE_DIR="/home/mi/.openclaw/browser-profiles/hermes-cdp"
PID_FILE="/tmp/nexicdp-browser.pid"

case "${1:-start}" in
  start)
    if [ -f "$PID_FILE" ] && kill -0 $(cat "$PID_FILE") 2>/dev/null; then
      echo '{"status":"already_running","port":'$CDP_PORT',"pid":'$(cat "$PID_FILE")'}'
      exit 0
    fi
    mkdir -p "$PROFILE_DIR"
    "$CHROMIUM" \
      --headless=new \
      --disable-gpu \
      --no-sandbox \
      --disable-dev-shm-usage \
      --remote-debugging-port=$CDP_PORT \
      --user-data-dir="$PROFILE_DIR" \
      --disable-blink-features=AutomationControlled \
      > /tmp/nexicdp-browser.log 2>&1 &
    PID=$!
    echo $PID > "$PID_FILE"
    sleep 2
    if kill -0 $PID 2>/dev/null; then
      echo '{"status":"started","port":'$CDP_PORT',"pid":'$PID',"wsUrl":"ws://127.0.0.1:'$CDP_PORT'"}'
    else
      echo '{"status":"failed","log":"'$(tail -1 /tmp/nexicdp-browser.log | tr '"' "'")'"}'
    fi
    ;;
  status)
    if [ -f "$PID_FILE" ] && kill -0 $(cat "$PID_FILE") 2>/dev/null; then
      echo '{"status":"running","port":'$CDP_PORT',"pid":'$(cat "$PID_FILE")'}'
      # Check CDP endpoint
      curl -s http://127.0.0.1:$CDP_PORT/json/version 2>/dev/null | python3 -c "import sys,json; d=json.load(sys.stdin); print(' CDP:', d.get('Browser','?'))" 2>/dev/null || echo ' (no CDP response)'
    else
      echo '{"status":"stopped"}'
    fi
    ;;
  stop)
    if [ -f "$PID_FILE" ]; then
      kill $(cat "$PID_FILE") 2>/dev/null && echo '{"status":"stopped"}' || echo '{"status":"already_stopped"}'
      rm -f "$PID_FILE"
    else
      echo '{"status":"not_running"}'
    fi
    ;;
esac
