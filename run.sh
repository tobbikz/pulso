#!/usr/bin/env bash
# Optional wrapper. Pulse starts with lyn pulse.lyn.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
root="${LYN_ROOT:-/datos/Proyectos/lyn}"
export LYN_ROOT="$root"
lyn_bin="${LYN_BIN:-$root/target/debug/lyn}"
exec "$lyn_bin" "$here/pulse.lyn"
