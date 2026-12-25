#!/usr/bin/env bash
# Starts the Pulso terminal mixer on the Lyn checkout that has the TUI library.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
root="${LYN_ROOT:-/datos/Proyectos/lyn}"
export LYN_ROOT="$root"
lyn_bin="${LYN_BIN:-$root/target/debug/lyn}"
exec "$lyn_bin" "$here/pulso.lyn"
