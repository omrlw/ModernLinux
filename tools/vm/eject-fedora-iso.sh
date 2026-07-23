#!/usr/bin/env bash
set -euo pipefail

modern_vm_tools_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source "${modern_vm_tools_dir}/common.sh"

modern_cdrom_target="$(
    virsh --connect "${modern_libvirt_uri}" domblklist "${MODERN_VM_NAME}" --details \
        | awk '$2 == "cdrom" { print $3; exit }'
)"

if [[ -z "${modern_cdrom_target}" ]]; then
    printf 'ModernLinux: no virtual CD-ROM was found.\n' >&2
    exit 1
fi

modern_vm_state="$(virsh --connect "${modern_libvirt_uri}" domstate "${MODERN_VM_NAME}")"
set +e
if [[ "${modern_vm_state}" == "running" ]]; then
    virsh --connect "${modern_libvirt_uri}" change-media \
        "${MODERN_VM_NAME}" "${modern_cdrom_target}" --eject --live --config
else
    virsh --connect "${modern_libvirt_uri}" change-media \
        "${MODERN_VM_NAME}" "${modern_cdrom_target}" --eject --config
fi
modern_change_media_status=$?
set -e

modern_cdrom_source="$(
    virsh --connect "${modern_libvirt_uri}" domblklist "${MODERN_VM_NAME}" --details \
        | awk '$2 == "cdrom" { print $4; exit }'
)"
if [[ -n "${modern_cdrom_source}" && "${modern_cdrom_source}" != "-" ]]; then
    printf 'ModernLinux: the installer ISO is still attached.\n' >&2
    exit "${modern_change_media_status}"
fi

printf 'ModernLinux: Fedora installer ISO ejected.\n'
