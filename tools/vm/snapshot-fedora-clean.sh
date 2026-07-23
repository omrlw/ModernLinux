#!/usr/bin/env bash
set -euo pipefail

modern_vm_tools_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source "${modern_vm_tools_dir}/common.sh"

modern_vm_state="$(virsh --connect "${modern_libvirt_uri}" domstate "${MODERN_VM_NAME}")"
if [[ "${modern_vm_state}" != "shut off" ]]; then
    printf 'ModernLinux: shut down Fedora before creating fedora-clean.\n' >&2
    exit 1
fi

if virsh --connect "${modern_libvirt_uri}" snapshot-info \
    "${MODERN_VM_NAME}" fedora-clean >/dev/null 2>&1; then
    printf 'ModernLinux: snapshot fedora-clean already exists.\n'
    exit 0
fi

virsh --connect "${modern_libvirt_uri}" snapshot-create-as \
    "${MODERN_VM_NAME}" fedora-clean \
    --description "Fedora ${MODERN_FEDORA_RELEASE} updated; ModernShell toolchain verified" \
    --disk-only --atomic

printf 'ModernLinux: snapshot fedora-clean created.\n'
