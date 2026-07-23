#!/usr/bin/env bash
set -euo pipefail

modern_tools_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
modern_project_root="$(cd -- "${modern_tools_dir}/.." && pwd)"
modern_build_dir="${MODERNLINUX_BUILD_DIR:-/var/tmp/modernlinux-${USER}/build/dev}"
modern_shell_bin="${modern_build_dir}/shell/modern-shell"
modern_width="${MODERNLINUX_NESTED_WIDTH:-1280}"
modern_height="${MODERNLINUX_NESTED_HEIGHT:-800}"
modern_scale="${MODERNLINUX_NESTED_SCALE:-1}"

if ! command -v kwin_wayland >/dev/null 2>&1; then
    printf 'ModernLinux: kwin_wayland is required for the nested runner.\n' >&2
    exit 1
fi

if [[ -z "${WAYLAND_DISPLAY:-}" ]]; then
    printf 'ModernLinux: run this command from an existing Wayland session.\n' >&2
    exit 1
fi

cd -- "${modern_project_root}"
cmake --preset dev
cmake --build --preset dev

printf 'ModernLinux: starting an isolated %sx%s KWin compositor.\n' \
    "${modern_width}" "${modern_height}"

exec kwin_wayland \
    --wayland-display "${WAYLAND_DISPLAY}" \
    --socket "modernlinux-nested-${UID}-$$" \
    --width "${modern_width}" \
    --height "${modern_height}" \
    --scale "${modern_scale}" \
    --output-count 1 \
    --xwayland \
    --no-lockscreen \
    --no-global-shortcuts \
    --no-kactivities \
    --exit-with-session "${modern_shell_bin}"
