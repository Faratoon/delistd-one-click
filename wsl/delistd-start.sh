#!/usr/bin/env bash
# Delistd one-click launcher (WSL side). Starts the server if it is not up
# and waits until it answers, so the browser opens on a ready page.
set -u
PORT="${DELISTD_PORT:-8080}"
BIN="$HOME/.local/bin/delistd"
LOG="$HOME/.delistd-serve.log"
URL="http://127.0.0.1:$PORT/"

if [ ! -x "$BIN" ]; then
  echo "delistd binary ma jiro: $BIN" >&2
  exit 2
fi

# Already running and answering? Nothing to do.
if curl -fs -o /dev/null --max-time 2 "$URL" 2>/dev/null; then
  exit 0
fi

pkill -x delistd 2>/dev/null
sleep 0.3

cd "$HOME/delistd" 2>/dev/null || cd "$HOME"
setsid nohup "$BIN" serve --listen 0.0.0.0 --port "$PORT" --allowed-hosts '*' >> "$LOG" 2>&1 < /dev/null &

for _ in $(seq 1 60); do
  sleep 0.5
  if curl -fs -o /dev/null --max-time 2 "$URL" 2>/dev/null; then
    exit 0
  fi
done

echo "Server-ku ma soo bixin 30 ilbiriqsi gudahood. Eeg $LOG" >&2
exit 1
