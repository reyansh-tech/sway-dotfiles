#!/usr/bin/env bash
set -euo pipefail

ws_json="$(swaymsg -t get_workspaces)"
focused_rep="$(printf '%s' "$ws_json" | jq -r '.[] | select(.focused) | .representation // ""')"

if [ -n "$focused_rep" ]; then
    used_nums="$(printf '%s' "$ws_json" | jq -r '.[].num')"
    next_ws=1
    while printf '%s\n' "$used_nums" | grep -qx "$next_ws"; do
        next_ws=$((next_ws + 1))
    done
    swaymsg "workspace number $next_ws" >/dev/null
fi

exec "$@"
