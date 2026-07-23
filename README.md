# ModernLinux

ModernLinux is the beginning of a cohesive, native Linux desktop: fast, calm,
predictable, and visually its own. It is not a macOS clone and it is not a
theme pack for Plasma.

The first milestone builds **ModernShell** with Qt 6/QML on the Wayland stack
already provided by Linux. KWin is the reference compositor during the 0.x
phase; replacing it is explicitly outside the initial scope.

## Current status

Phase 0 is now executable. The repository contains:

- a small Qt Quick shell laboratory;
- independent Wayland `layer-shell` panel and dock processes;
- a typed C++ runtime context for read-only session state;
- a typed, read-only C++ output model backed by Qt's public screen API;
- a nested-KWin runner, isolated from the active desktop session;
- headless smoke tests for every shell surface;
- a reproducible system-baseline collector.

The product architecture and roadmap live in the
[Modern Linux Notion workspace](https://app.notion.com/p/Modern-Linux-3a5e53763fd280b68fe5dcd020a7b8d5).

## Build

Requirements: CMake, Ninja, Qt 6 (Core, Gui, QML, Quick, Quick Controls),
LayerShellQt, and KWin Wayland for the nested compositor runner.

```bash
cmake --preset dev
cmake --build --preset dev
ctest --preset dev
```

Run the development window in the current session:

```bash
/var/tmp/modernlinux-$USER/build/dev/shell/modern-shell
```

Run it inside an isolated nested KWin window:

```bash
bash ./tools/run-nested.sh
```

Run the experimental top panel in the current Wayland session:

```bash
bash ./tools/run-panel.sh
```

Run the first complete shell slice (top panel and dock):

```bash
bash ./tools/run-shell.sh
```

Prepare and open the Fedora reference VM:

```bash
bash ./tools/vm/download-fedora.sh
bash ./tools/vm/create-fedora-vm.sh
bash ./tools/vm/open-fedora-vm.sh
```

The shell surfaces are intentionally opt-in. During Phase 0 they do not replace
Plasma, launch applications, or modify desktop configuration. Their first job
is to validate native Wayland placement and one coherent interaction language.

Build artifacts intentionally live in `/var/tmp`, because this working copy is
on an rclone-backed OneDrive mount that does not preserve executable bits.

## Repository shape

```text
shell/     ModernShell executable and QML interface
tools/     local development and diagnostic commands
docs/      architecture decisions and captured baselines
vm/        pinned reference-machine manifests
```


## Product principles

1. Native Wayland behavior before visual tricks.
2. One coherent design system rather than unrelated themes.
3. One default application per responsibility, with user choice preserved.
4. Official Fedora packages first; clearly isolated third-party sources second.
5. Measured performance and graceful degradation on unsupported effects.

License: to be selected before public distribution.
