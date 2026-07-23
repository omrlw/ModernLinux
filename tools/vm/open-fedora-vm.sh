#!/usr/bin/env bash
set -euo pipefail

modern_vm_tools_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source "${modern_vm_tools_dir}/common.sh"

if ! virsh --connect "${modern_libvirt_uri}" dominfo "${MODERN_VM_NAME}" \
    >/dev/null 2>&1; then
    printf 'ModernLinux: VM does not exist; creating it now.\n'
    bash "${modern_vm_tools_dir}/create-fedora-vm.sh"
fi

modern_vm_state="$(virsh --connect "${modern_libvirt_uri}" domstate "${MODERN_VM_NAME}")"
if [[ "${modern_vm_state}" != "running" ]]; then
    virsh --connect "${modern_libvirt_uri}" start "${MODERN_VM_NAME}"
fi

virt-manager \
    --connect "${modern_libvirt_uri}" \
    --show-domain-console "${MODERN_VM_NAME}"
