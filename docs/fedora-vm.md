# Fedora reference VM

ModernLinux uses Fedora KDE 44 as its first certified build and integration
environment. The VM uses the per-user libvirt connection, so creating or
running it does not require a system libvirt daemon and does not change the
CachyOS installation.

## Machine contract

| Setting | Value |
|---|---|
| Hypervisor | QEMU/KVM via `qemu:///session` |
| Firmware / machine | UEFI / Q35 |
| CPU | host-passthrough, 8 vCPU |
| Memory | 12 GiB |
| Disk | 80 GiB sparse qcow2, Virtio |
| Network | unprivileged user-mode networking, Virtio |
| Display | SPICE + Virtio GPU + 3D acceleration |
| Repository | read-only VirtioFS tag `modernlinux` |

The image is pinned in `vm/fedora-44/manifest.env`. The download script checks
the Fedora OpenPGP signature, the Fedora 44 signing fingerprint, and SHA-256
before the ISO can be used.

## Host workflow

```bash
bash tools/vm/download-fedora.sh
bash tools/vm/create-fedora-vm.sh
bash tools/vm/open-fedora-vm.sh
```

Install Fedora normally in the graphical installer. This keeps locale,
keyboard layout, username, password, and disk-encryption choices under the
owner's control rather than storing credentials in the repository.

After the installed system has booted, eject the ISO from the host:

```bash
bash tools/vm/eject-fedora-iso.sh
```

## Guest bootstrap

Inside Fedora, update the system and install the first build dependencies:

```bash
sudo dnf upgrade --refresh
sudo dnf install git cmake ninja-build gcc-c++ qt6-qtbase-devel \
    qt6-qtdeclarative-devel qt6-qtwayland-devel extra-cmake-modules \
    layer-shell-qt-devel qemu-guest-agent
sudo systemctl enable --now qemu-guest-agent
```

Mount the repository shared by the host and compile out-of-tree:

```bash
sudo mkdir -p /mnt/modernlinux
sudo mount -t virtiofs modernlinux /mnt/modernlinux
cmake -S /mnt/modernlinux -B "$XDG_CACHE_HOME/modernlinux-build" -G Ninja
cmake --build "$XDG_CACHE_HOME/modernlinux-build"
```

Once Fedora is updated, ModernShell builds, and the VM is powered off, create
the clean checkpoint:

```bash
bash tools/vm/snapshot-fedora-clean.sh
```
