#!/usr/bin/env bash
set -euo pipefail

modern_vm_tools_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source "${modern_vm_tools_dir}/common.sh"

for modern_required_command in qemu-img virsh virt-install; do
    if ! command -v "${modern_required_command}" >/dev/null 2>&1; then
        printf 'ModernLinux: required command not found: %s\n' \
            "${modern_required_command}" >&2
        exit 1
    fi
done

if [[ ! -r /dev/kvm || ! -w /dev/kvm ]]; then
    printf 'ModernLinux: KVM is not available to the current user.\n' >&2
    exit 1
fi

if [[ ! -f "${modern_iso_path}" ]]; then
    bash "${modern_vm_tools_dir}/download-fedora.sh"
fi

if ! printf '%s  %s\n' "${MODERN_FEDORA_SHA256}" "${modern_iso_path}" \
    | sha256sum --check --status; then
    printf 'ModernLinux: refusing to create the VM from an unverified ISO.\n' >&2
    exit 1
fi

if virsh --connect "${modern_libvirt_uri}" dominfo "${MODERN_VM_NAME}" \
    >/dev/null 2>&1; then
    printf 'ModernLinux: VM %s already exists.\n' "${MODERN_VM_NAME}"
    exit 0
fi

mkdir -p "${modern_vm_dir}"
if [[ ! -f "${modern_vm_disk}" ]]; then
    qemu-img create -f qcow2 "${modern_vm_disk}" "${MODERN_VM_DISK_GIB}G"
fi

printf 'ModernLinux: defining %s on the per-user libvirt connection.\n' \
    "${MODERN_VM_NAME}"

virt-install \
    --connect "${modern_libvirt_uri}" \
    --name "${MODERN_VM_NAME}" \
    --description "ModernLinux Fedora ${MODERN_FEDORA_RELEASE} reference VM" \
    --memory "${MODERN_VM_MEMORY_MIB}" \
    --vcpus "${MODERN_VM_VCPUS}" \
    --cpu host-passthrough,cache.mode=passthrough \
    --machine q35 \
    --boot uefi,firmware.feature0.name=secure-boot,firmware.feature0.enabled=no \
    --osinfo fedora-unknown \
    --disk "path=${modern_vm_disk},format=qcow2,bus=virtio,cache=none,discard=unmap" \
    --cdrom "${modern_iso_path}" \
    --network type=user,model=virtio \
    --graphics spice,listen=none,gl.enable=yes \
    --video model.type=virtio,model.acceleration.accel3d=yes \
    --sound ich9 \
    --channel spicevmc \
    --controller usb,model=qemu-xhci \
    --input tablet,bus=usb \
    --rng /dev/urandom \
    --memorybacking source.type=memfd,access.mode=shared \
    --filesystem "source.dir=${modern_project_root},target.dir=modernlinux,driver.type=virtiofs,readonly=yes" \
    --noautoconsole \
    --wait 0

printf 'ModernLinux: VM defined and started. Open it with:\n'
printf '  bash tools/vm/open-fedora-vm.sh\n'
