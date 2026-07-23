#!/usr/bin/env bash
set -euo pipefail

modern_tools_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
modern_project_root="$(cd -- "${modern_tools_dir}/.." && pwd)"
modern_build_dir="${MODERNLINUX_BUILD_DIR:-/var/tmp/modernlinux-${USER}/build/dev}"
modern_shell_bin="${modern_build_dir}/shell/modern-shell"

cd -- "${modern_project_root}"
cmake --preset dev
cmake --build --preset dev

"${modern_shell_bin}" --panel &
modern_panel_pid=$!
"${modern_shell_bin}" --dock &
modern_dock_pid=$!

cleanup() {
    kill "${modern_panel_pid}" "${modern_dock_pid}" 2>/dev/null || true
    wait "${modern_panel_pid}" "${modern_dock_pid}" 2>/dev/null || true
}

trap cleanup EXIT INT TERM
wait -n "${modern_panel_pid}" "${modern_dock_pid}"
