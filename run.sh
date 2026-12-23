#!/usr/bin/env bash
# Arranca Pulso en el workspace 5, sin foco y sin tocar special:GAMES.
set -euo pipefail
hyprctl eval 'hl.window_rule({ name = "pulso-dev", match = { title = "^(Pulso)$" }, workspace = "5 silent", no_initial_focus = true })' >/dev/null || true
here="$(cd "$(dirname "$0")" && pwd)"
if [ "${1-}" = "tui" ]; then
  exec lyn "$here/pulso.lyn" tui
fi
export LYN_GUI_DIR="${LYN_GUI_DIR:-${XDG_RUNTIME_DIR:-/tmp}/pulso_gui}"
if pgrep -af "lyn .*pulso\\.lyn$" | grep -v pgrep >/dev/null 2>&1; then
  echo "Pulso is already open on workspace 5."
  exit 0
fi
exec lyn "$here/pulso.lyn"
