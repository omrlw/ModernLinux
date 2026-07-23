#!/usr/bin/env bash
set -euo pipefail

modern_os_name="unknown"
modern_os_version="unknown"
if [[ -r /etc/os-release ]]; then
    source /etc/os-release
    modern_os_name="${NAME:-unknown}"
    modern_os_version="${VERSION_ID:-rolling}"
fi

printf 'Captured: %s\n' "$(date --iso-8601=seconds)"
printf 'OS: %s %s\n' "${modern_os_name}" "${modern_os_version}"
printf 'Kernel: %s\n' "$(uname -r)"
printf 'Session: %s / %s\n' \
    "${XDG_SESSION_TYPE:-unknown}" "${XDG_CURRENT_DESKTOP:-unknown}"

if command -v lscpu >/dev/null 2>&1; then
    lscpu | rg '^(Model name|CPU\(s\)|Thread\(s\) per core|Core\(s\) per socket)'
fi

if command -v lspci >/dev/null 2>&1; then
    lspci -nnk 2>/dev/null | rg -A3 \
        'VGA compatible controller|3D controller|Display controller' || true
fi

if command -v free >/dev/null 2>&1; then
    free -h | sed -n '1,2p'
fi

if command -v qmake6 >/dev/null 2>&1; then
    printf 'Qt: %s\n' "$(qmake6 -query QT_VERSION)"
fi

if command -v kwin_wayland >/dev/null 2>&1; then
    kwin_wayland --version
fi

if command -v glxinfo >/dev/null 2>&1; then
    glxinfo -B 2>/dev/null | rg \
        'OpenGL vendor|OpenGL renderer|OpenGL core profile version' || true
fi

if command -v kscreen-doctor >/dev/null 2>&1; then
    kscreen-doctor -o 2>/dev/null | sed -n '1,160p' || true
fi
