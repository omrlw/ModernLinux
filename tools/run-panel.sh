#!/usr/bin/env bash
set -euo pipefail

modern_tools_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
modern_project_root="$(cd -- "${modern_tools_dir}/.." && pwd)"
modern_build_dir="${MODERNLINUX_BUILD_DIR:-/var/tmp/modernlinux-${USER}/build/dev}"

cd -- "${modern_project_root}"
cmake --preset dev
cmake --build --preset dev

exec "${modern_build_dir}/shell/modern-shell" --panel
