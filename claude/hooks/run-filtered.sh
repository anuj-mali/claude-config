#!/usr/bin/env bash
set -u

cmd="$1"
log_file="$(mktemp /tmp/claude-cmd-XXXXXX.log)"

bash -c "$cmd" >"$log_file" 2>&1
rc=$?

lines="$(wc -l <"$log_file" | tr -d ' ')"

if [ "$rc" -eq 0 ]; then
  if [ "$lines" -le 30 ]; then
    cat "$log_file"
    rm -f "$log_file"
  else
    echo "[filtered: $lines lines, exit 0 — showing last 20 lines; full log: $log_file]"
    tail -n 20 "$log_file"
  fi
else
  if [ "$lines" -le 120 ]; then
    cat "$log_file"
    rm -f "$log_file"
  else
    echo "[filtered: $lines lines, exit $rc — showing last 120 lines; full log: $log_file]"
    tail -n 120 "$log_file"
  fi
fi

exit "$rc"
