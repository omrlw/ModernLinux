#!/usr/bin/env bash

modern_vm_tools_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
modern_project_root="$(cd -- "${modern_vm_tools_dir}/../.." && pwd)"
modern_manifest="${modern_project_root}/vm/fedora-44/manifest.env"

if [[ ! -r "${modern_manifest}" ]]; then
    printf 'ModernLinux: missing VM manifest: %s\n' "${modern_manifest}" >&2
    exit 1
fi

source "${modern_manifest}"

modern_user_home="$(getent passwd "$(id -u)" | cut -d: -f6)"
if [[ -z "${modern_user_home}" ]]; then
    printf 'ModernLinux: unable to resolve the current user data directory.\n' >&2
    exit 1
fi

modern_cache_base="${XDG_CACHE_HOME:-${modern_user_home}/.cache}"
modern_data_base="${XDG_DATA_HOME:-${modern_user_home}/.local/share}"
modern_iso_dir="${MODERNLINUX_ISO_ROOT:-${modern_cache_base}/ModernLinux/iso}"
modern_iso_path="${modern_iso_dir}/${MODERN_FEDORA_ISO}"
modern_checksum_path="${modern_iso_dir}/${MODERN_FEDORA_CHECKSUM}"
modern_keyring_path="${modern_iso_dir}/fedora.gpg"
modern_vm_dir="${MODERNLINUX_VM_ROOT:-${modern_data_base}/ModernLinux/vm/${MODERN_VM_NAME}}"
modern_vm_disk="${modern_vm_dir}/${MODERN_VM_NAME}.qcow2"
modern_libvirt_uri="qemu:///session"
