#!/usr/bin/env bash
set -euo pipefail

modern_vm_tools_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source "${modern_vm_tools_dir}/common.sh"

for modern_required_command in curl gpg gpgv sha256sum; do
    if ! command -v "${modern_required_command}" >/dev/null 2>&1; then
        printf 'ModernLinux: required command not found: %s\n' \
            "${modern_required_command}" >&2
        exit 1
    fi
done

mkdir -p "${modern_iso_dir}"

printf 'ModernLinux: downloading Fedora signing certificates.\n'
curl --fail --location --silent --show-error \
    --output "${modern_keyring_path}" \
    'https://fedoraproject.org/fedora.gpg'

modern_fedora_fingerprints="$(
    gpg --batch --show-keys --with-colons "${modern_keyring_path}" \
        | rg '^fpr:'
)"
if ! rg -q "^fpr:::::::::${MODERN_FEDORA_SIGNING_FINGERPRINT}:" \
    <<< "${modern_fedora_fingerprints}"; then
    printf 'ModernLinux: Fedora 44 signing fingerprint is absent from the official keyring.\n' >&2
    exit 1
fi

printf 'ModernLinux: downloading and authenticating the signed checksum.\n'
curl --fail --location --silent --show-error \
    --output "${modern_checksum_path}" \
    "${MODERN_FEDORA_BASE_URL}/${MODERN_FEDORA_CHECKSUM}"

modern_verified_checksum="${modern_iso_dir}/${MODERN_FEDORA_CHECKSUM}.verified"
gpgv --keyring "${modern_keyring_path}" \
    --output "${modern_verified_checksum}" \
    "${modern_checksum_path}"

if ! rg -q "SHA256 \(${MODERN_FEDORA_ISO}\) = ${MODERN_FEDORA_SHA256}" \
    "${modern_verified_checksum}"; then
    printf 'ModernLinux: signed checksum does not match the pinned manifest.\n' >&2
    exit 1
fi

if [[ -f "${modern_iso_path}" ]] \
    && printf '%s  %s\n' "${MODERN_FEDORA_SHA256}" "${modern_iso_path}" \
        | sha256sum --check --status; then
    printf 'ModernLinux: Fedora ISO is already downloaded and verified.\n'
    printf '%s\n' "${modern_iso_path}"
    exit 0
fi

modern_partial_iso="${modern_iso_path}.part"
printf 'ModernLinux: downloading %s (resume supported).\n' "${MODERN_FEDORA_ISO}"
curl --fail --location --continue-at - \
    --output "${modern_partial_iso}" \
    "${MODERN_FEDORA_BASE_URL}/${MODERN_FEDORA_ISO}"

printf '%s  %s\n' "${MODERN_FEDORA_SHA256}" "${modern_partial_iso}" \
    | sha256sum --check
mv -- "${modern_partial_iso}" "${modern_iso_path}"

printf 'ModernLinux: verified Fedora ISO ready at %s\n' "${modern_iso_path}"
